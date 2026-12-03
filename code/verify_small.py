# Independent check: generate ALL weak ascent sequences of length n (no pruning), test pattern
# containment over all index triples with itertools, and list the avoiders.
import itertools, sys
def was(n):
    out=[[0]]
    for _ in range(n-1):
        new=[]
        for s in out:
            wa=sum(1 for a,b in zip(s,s[1:]) if a<=b)
            for x in range(wa+2): new.append(s+[x])
        out=new
    return out
def std(t):  # standardise a triple to a pattern word
    vals=sorted(set(t)); return ''.join(str(vals.index(v)) for v in t)
def avoids(s,B):
    return all(std(t) not in B for t in itertools.combinations(s,3))
B=set(sys.argv[1:])
for n in range(1,8):
    A=[s for s in was(n) if avoids(s,B)]
    print(n,len(A),[''.join(map(str,s)) for s in A] if len(A)<=12 else '')
