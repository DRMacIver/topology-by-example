---
name: Matching dense collections in the Hilbert cube
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.Unknot.DenseFamily.match_sets
references:
  - {source: van-mill-2008-rigid-open, locator: 'Proposition 3.1(b), p. 94'}
---
## Statement

Let $K$ be compact and $Q$ the [Hilbert cube](../spaces/hilbert-cube/index.md).
A collection $\mathcal F$ of subsets of $Q$ is *$K$-dense* if it is a
countable pairwise disjoint collection of [Z-sets](hilbert-cube-z-set-approximation.md)
homeomorphic to $K$, and every continuous map $K\to Q$ is a uniform limit of
embeddings onto members of $\mathcal F$.

For any two $K$-dense collections $\mathcal F$ and $\mathcal G$, there
are homeomorphisms $h$ of $Q$ arbitrarily close to the identity with
$$
  \{h(S):S\in\mathcal F\}=\mathcal G,\qquad
  h\Bigl(\bigcup\mathcal F\Bigr)=\bigcup\mathcal G.
$$
The closeness can be prescribed uniformly on both maps and inverses.

## Proof

Keep a homeomorphism $h$ matching finitely many members of $\mathcal F$
to members of $\mathcal G$. Initially take the identity and no matches.
To add an unmatched $S\in\mathcal F$, choose a parametrization $f\colon K\to S$.
The union $A$ of the matched target sets is a Z-set by
[finite union](hilbert-cube-relative-unknotting.md), and $h(S)$ misses $A$.
Approximate $h\circ f$ by an embedding $g$ onto a member of $\mathcal G$.
By compactness, a sufficiently close approximation still misses $A$.
By [relative unknotting](hilbert-cube-relative-unknotting.md), the
approximation can be chosen so that an arbitrarily small homeomorphism
$t$ of $Q$ fixes $A$ pointwise and satisfies $t\circ h\circ f=g$.
Replace $h$ by $t\circ h$. All the earlier matches are unchanged pointwise.
Applying the same argument to the inverse allows the addition of any
unmatched target member.

Enumerate both collections and at stage $n$ treat the $n$th member of
each, skipping members already matched. Use a
[compatible complete metric on the homeomorphism group](hilbert-cube-controlled-unknotting.md).
Both moves together can be made to change the homeomorphism by less than
$r/2^{n+1}$ for any fixed $r>0$, since composition and inversion are
continuous. The homeomorphisms converge to one at distance at most $r$
from the identity. On each source member the maps are eventually constant,
and the same holds for the inverses on each target member. Thus the limit
matches the collections in both directions. $\blacksquare$
