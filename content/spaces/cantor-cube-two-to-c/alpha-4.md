---
value: false
status: lean
lean: TopologyByExample.CantorCubeTwoToC.not_alphaFour
---
## Justification

Label the coordinates by functions $d:\mathbb N\to\mathbb N$, allowing
repetitions and using every function at least once. Let $p_{n,k}$ have
value $1$ at coordinates labelled by $d$ with $d(n)=k$ and $0$ elsewhere.
All these points are distinct. For each fixed $n$ the sequence $(p_{n,k})_k$
converges to the constant zero point by coordinatewise convergence.

Choose one point from each of infinitely many sequences. Extend the resulting
choice of indices $k$ to a function $d$ on all the natural numbers. At a
coordinate labelled by $d$ every selected point has value $1$, so no set
containing them converges to the constant zero point. $\blacksquare$
