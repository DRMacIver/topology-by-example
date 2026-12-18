---
value: false
status: lean
lean: TopologyByExample.SumOfEuclideanSpaces.not_finitelyManyOrbitsSpace
---
## Proof

Suppose for contradiction that $\Sigma = \bigsqcup_{n \ge 1} \mathbb{R}^n$ has only finitely many homeomorphism orbits.

Each summand $\mathbb{R}^n$ is clopen and connected, so the connected component of any point in the $n$-th summand is that summand. Every $\mathbb{R}^n$ has finite covering dimension: it is covered by $2^n$ families of pairwise disjoint open cubes of side length $2$, each contained in a closed cube homeomorphic to $I^n$, and $I^n$ has finite covering dimension.

Choose a representative from each of the finitely many homeomorphism orbits and let $D$ be the maximum of the covering dimensions of their connected components. The connected component $\mathbb{R}^{D+1}$ of the origin in the $(D + 1)$-st summand is homeomorphic to the connected component of the representative of its orbit, since any autohomeomorphism carries connected components homeomorphically onto connected components. Hence $\mathbb{R}^{D+1}$ has covering dimension at most $D$. Since $I^{D+1}$ embeds as a closed subspace of $\mathbb{R}^{D+1}$, the cube $I^{D+1}$ also has covering dimension at most $D$, contradicting the fact that $I^{D+1}$ does not have covering dimension at most $D$. $\blacksquare$
