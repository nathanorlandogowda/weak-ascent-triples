/-!
# Weak ascent sequences avoiding {000, 012, 100}

D. Callan and T. Mansour, *Wilf classes for weak ascent sequences avoiding a pair or triple of
length-3 patterns*, Discrete Math. 348(6) (2025) 114438, Table 4, list the five triples
`{000,012,x}`, `x ∈ {100,102,120,201,210}`, as one Wilf class (Class 21) with counting sequence
`1, 2, 4, 5, 2, 1, 0, …`.

Kernel-checked facts (plain Lean 4, no Mathlib, only `decide`):
* `{000,012,100}` has counts `1, 2, 4, 5, 1, 0` for `n = 1..6`, and its only avoider of length 5
  is `00221`;
* `{000,012,102}` has counts `1, 2, 4, 5, 2, 1` for `n = 1..6`;
* so the two triples are not WA-Wilf-equivalent;
* among all 286 triples of length-3 patterns, `{000,012,100}` is the only one whose counts for
  `n = 1..5` are `1, 2, 4, 5, 1`. Hence its counting sequence differs from that of every other
  triple, so it forms a Wilf class on its own.

A weak ascent sequence is `a₁ ⋯ aₙ` with `a₁ = 0` and `aᵢ ≤ 1 + wasc(a₁ ⋯ aᵢ₋₁)`, where `wasc`
counts positions `j` with `aⱼ ≤ aⱼ₊₁`. A pattern `pqr` occurs if some subsequence `(a,b,c)`
(positions `i < j < k`) is order-isomorphic to it.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace WeakAscent

/-- number of weak ascents -/
def wasc : List Nat → Nat
  | a :: b :: t => (if a ≤ b then 1 else 0) + wasc (b :: t)
  | _ => 0

/-- all weak ascent sequences of length `n` -/
def was : Nat → List (List Nat)
  | 0 => [[]]
  | 1 => [[0]]
  | n + 2 => (was (n + 1)).flatMap fun s => (List.range (wasc s + 2)).map fun x => s ++ [x]

/-- all subsequences of length 2 / 3 (positions in increasing order) -/
def pairs : List Nat → List (Nat × Nat)
  | [] => []
  | b :: t => t.map (fun c => (b, c)) ++ pairs t

def triples : List Nat → List (Nat × Nat × Nat)
  | [] => []
  | a :: t => (pairs t).map (fun bc => (a, bc.1, bc.2)) ++ triples t

/-- `(a,b,c)` is order-isomorphic to the pattern `(p,q,r)` -/
def iso (t p : Nat × Nat × Nat) : Bool :=
  compare t.1 t.2.1 == compare p.1 p.2.1 &&
  compare t.1 t.2.2 == compare p.1 p.2.2 &&
  compare t.2.1 t.2.2 == compare p.2.1 p.2.2

def avoids (B : List (Nat × Nat × Nat)) (s : List Nat) : Bool :=
  B.all fun p => (triples s).all fun t => !iso t p

def avoiders (B : List (Nat × Nat × Nat)) (n : Nat) : List (List Nat) :=
  (was n).filter (avoids B)

def counts (B : List (Nat × Nat × Nat)) (N : Nat) : List Nat :=
  (List.range N).map fun i => (avoiders B (i + 1)).length

-- the 13 patterns of length 3
def p000 := (0,0,0)
def p001 := (0,0,1)
def p010 := (0,1,0)
def p011 := (0,1,1)
def p012 := (0,1,2)
def p021 := (0,2,1)
def p100 := (1,0,0)
def p101 := (1,0,1)
def p102 := (1,0,2)
def p110 := (1,1,0)
def p120 := (1,2,0)
def p201 := (2,0,1)
def p210 := (2,1,0)

def pats : List (Nat × Nat × Nat) :=
  [p000, p001, p010, p011, p012, p021, p100, p101, p102, p110, p120, p201, p210]

/-- all 3-element subsets of a list, in order -/
def choose3 : List (Nat × Nat × Nat) → List (List (Nat × Nat × Nat))
  | [] => []
  | a :: t =>
    ((choose3_2 t).map fun bc => [a, bc.1, bc.2]) ++ choose3 t
where
  choose3_2 : List (Nat × Nat × Nat) → List ((Nat × Nat × Nat) × (Nat × Nat × Nat))
    | [] => []
    | b :: t => t.map (fun c => (b, c)) ++ choose3_2 t

def B : List (Nat × Nat × Nat) := [p000, p012, p100]
def B' : List (Nat × Nat × Nat) := [p000, p012, p102]

/-- sanity: the numbers of weak ascent sequences of length 1..6 are 1, 2, 6, 23, 106, 567 -/
theorem was_lengths : (List.range 6).map (fun i => (was (i + 1)).length) = [1, 2, 6, 23, 106, 567] := by
  decide +kernel

theorem triples_count : (choose3 pats).length = 286 := by decide +kernel

theorem counts_B : counts B 6 = [1, 2, 4, 5, 1, 0] := by decide +kernel

theorem avoiders_B_5 : avoiders B 5 = [[0, 0, 2, 2, 1]] := by decide +kernel

theorem counts_B' : counts B' 6 = [1, 2, 4, 5, 2, 1] := by decide +kernel

/-- `{000,012,100}` and `{000,012,102}` are not WA-Wilf-equivalent. -/
theorem not_wilf_equivalent : (avoiders B 5).length ≠ (avoiders B' 5).length := by decide +kernel

/-- Among all 286 triples, only `{000,012,100}` has counts `1,2,4,5,1` for `n = 1..5`. -/
theorem unique_prefix :
    (choose3 pats).filter (fun T => counts T 5 == [1, 2, 4, 5, 1]) = [B] := by
  decide +kernel

end WeakAscent

#print axioms WeakAscent.counts_B
#print axioms WeakAscent.not_wilf_equivalent
#print axioms WeakAscent.unique_prefix
