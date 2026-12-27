---
name: 'Finite approximations with minimal support'
order: 1
status: lean
lean: TopologyByExample.PointwisePerm.Data.approximate
---
## Statement

Every nonempty basic cylinder contains a finitary permutation
whose support is contained in the support of every permutation
in that cylinder.

## Proof

Consider the cylinder $[g|_D]$, where $D$ is finite. We can
realise the required values by a permutation $f$ supported on
$D\cup g[D]$. Start with the identity and insert one requirement
at a time. If the current permutation $h$ must be changed at
$x\in D$, compose on the left with the transposition exchanging
$h(x)$ and $g(x)$. Neither value is the image of an earlier
input, by injectivity. Both belong to $D\cup g[D]$.

Every point of $D$ moved by $f$ must be moved by every member
of the cylinder. A point $y\in g[D]\setminus D$ already has a
prescribed preimage different from $y$, so it too must be moved. $\blacksquare$
