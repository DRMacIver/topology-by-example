---
value: false
status: lean
lean: TopologyByExample.Cayley.not_hasCountableDispersionSet
lean_proof: >-
  TopologyByExample.Cayley.not_hasCountableDispersionSet
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 0 ℕ true
---
Suppose that $D$ is a countable subset of the
network with totally disconnected complement. Fix an edge, with inclusion $i$ of the
rigid square $K$. Since $i$ is injective, $i^{-1}(D)$ is countable. If
$C\subseteq K\setminus i^{-1}(D)$ is connected, then $i(C)$ is a connected subset of
the complement of $D$, so $i(C)$ and $C$ have at most one point. So
$i^{-1}(D)$ is a countable subset of $K$ with totally disconnected complement, but
[$K$ has no such subset](../rigid-square/has-countable-dispersion-set.md).
$\blacksquare$
