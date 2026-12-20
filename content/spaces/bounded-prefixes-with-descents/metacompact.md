---
value: false
status: lean
lean: TopologyByExample.PrefixDescents.not_metacompact
---
Cover by all open sets in which any two branches have the same
first coordinate. This is a cover since it includes the
[basic neighbourhoods](index.md) of length one and all isolated
singletons. In an open refinement choose a member $V_x$ at each
branch $x$. In $V_x$ choose a basic neighbourhood of positive
length $d(x)$ with finite set of colours $F_x$.

Apply the [common point lemma](../bounded-prefixes/results/common-dot.md)
in the ambient space with the length function $d$ and the enlarged
sets of colours $F_x\cup\{d\}$. The lemma does not require these
colours to be constant on the cylinders. It gives branches $x^j$
with pairwise distinct first coordinates and an isolated point
$(b,t)$ satisfying the bounds and colour tests at each of them.
In particular $d(x^j)=t(d)$ for every $j$.

Put $n=t(d)$. Replace $b_n$ and $b_{n+1}$ by $1$ and $0$ respectively.
The resulting point belongs to the subspace because its bounds
have a descent. It still satisfies all the tests, since only the
first $n$ entries of $b$ were used. It therefore lies in every
$V_{x^j}$. These members are distinct, so the refinement is not
point finite. $\blacksquare$
