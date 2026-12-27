---
name: Representing homotopy classes by functions on labels
kind: general
concerns:
  properties: [contractible, connected]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.exists_reindex
---
## Statement

Let $B$ be nonempty. Every continuous map $X_A\to X_B$ of
[finite-range function spaces](../spaces/finite-range-evaluations/index.md)
is homotopic to one of the maps
$$
R_p(x)(S)=x(p^{-1}(S)),\qquad p:A\to B.
$$

## Proof

Each $R_p$ is continuous since it sends $e_a$ to $e_{p(a)}$
by reading individual coordinates and does not increase uniform
distances. For the given map $f$ choose $p(a)=b$ whenever
$f(e_a)=e_b$ and use a fixed label $b_0$ otherwise. Then
$E(f,R_p)$ is empty and $E(R_p,f)$ is contained in $\{b_0\}$.
Apply the [homotopy criterion](finite-range-homotopy.md).
$\blacksquare$
