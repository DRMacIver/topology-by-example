---
name: Clopen branches
order: 1
status: lean
lean: TopologyByExample.CantorBranchDouble.isClopen_stem
---
## Statement

For each branch $b$, the set $H(b,0)$ of all its initial words
together with $u_b$ is clopen.

## Proof

It is open since $u_b$ is its only point at which a neighbourhood
condition must be checked. Its complement contains $L(b,0)$ at
$\ell_b$ by definition.

For $c\ne b$ choose $n$ with $c|n\ne b|n$. Then $V(c,n)$ misses
$H(b,0)$. Indeed, its only upper points are indexed by branches
in $[c|n]$ and every word in it extends $c|n$. Thus both $H(c,n)$
and $L(c,n)$ lie in the complement. All remaining points of the
complement are isolated. $\blacksquare$
