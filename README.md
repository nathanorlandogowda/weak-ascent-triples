# Weak ascent sequences avoiding a triple of length-3 patterns: WAS₃ ≥ 151

**A correction to Table 4 and Conjecture 1.2 of D. Callan and T. Mansour, *Wilf classes for weak ascent
sequences avoiding a pair or triple of length-3 patterns*, Discrete Mathematics 348(6) (2025) 114438,
doi:10.1016/j.disc.2025.114438.**

Author: Nathan Orlando Gowda (Universitas Padjadjaran). Zenodo: [doi:10.5281/zenodo.24770105](https://doi.org/10.5281/zenodo.24770105). Note: [paper/gowda_weak_ascent_triples.pdf](paper/gowda_weak_ascent_triples.pdf).

## Result

Callan and Mansour proved 150 ≤ WAS₃ ≤ 155 for the number of WA-Wilf classes among the 286 triples of
length-3 patterns, and conjectured WAS₃ = 150 (Conjecture 1.2). Their Table 4 lists the five triples
{000,012,x}, x ∈ {100,102,120,201,210}, as one class (Class 21) with counting sequence 1, 2, 4, 5, 2, 1, 0, ….

For B = {000,012,100} the true counting sequence is **1, 2, 4, 5, 1, 0, 0, …**:

* the only weak ascent sequence of length 5 avoiding B is `00221`;
* `00211`, which avoids the other four triples, contains 100 (via `2,1,1`);
* no sequence of length 6 avoids B (every extension of `00221` contains 000, 100 or 012).

So {000,012,100} is a class of its own, the 286 triples have 151 distinct counting sequences, and
**WAS₃ ≥ 151**: the conjectured value 150 is not correct. With this change the paper's argument gives
151 ≤ WAS₃ ≤ 156. All other pair and triple entries agree with the paper. The open equivalences of
the paper's Section 5 all hold numerically up to length 16, which suggests WAS₂ = 59 and WAS₃ = 151.

## Verification

| Check | Method | Range |
|---|---|---|
| Counting sequences of all 78 pairs, 286 triples, 715 quadruples (59 / **151** / 228 distinct) | `code/was.c` (C, depth-first search) | n ≤ 12 (`data/all{2,3,4}_n12.txt`) |
| Explicit lists of avoiders, no pruning, all index triples tested | `code/verify_small.py` (Python) | n ≤ 7 |
| Comparison of all 286 triples with the paper's Table 4 | browser-based JavaScript enumeration (not included) | n ≤ 10 |
| Open equivalences of the paper's Section 5 | `code/was.c` | n ≤ 16 (`data/brute16.txt`) |
| Hand proof (table of all one-letter extensions) | `paper/` | n ≤ 6 |
| Kernel-checked proof: counts of {000,012,100} and {000,012,102}, non-equivalence, and uniqueness of 1,2,4,5,1 among all 286 triples | `lean/WeakAscent.lean` (Lean 4, no Mathlib, `decide +kernel`; axioms: `propext` only) | n ≤ 6 |

## Reproduce

```
gcc -O2 -o was code/was.c
./was 8 000 012 100          # 1 2 4 5 1 0 0 0
./was 8 000 012 102          # 1 2 4 5 2 1 0 0
./was 12 all3 > triples.txt  # 286 lines, 151 distinct sequences
python code/verify_small.py 000 012 100
lean lean/WeakAscent.lean   # Lean 4.36.0, takes about 10 seconds
```

Computations and drafting were assisted by an AI system; all results were checked as described above.
