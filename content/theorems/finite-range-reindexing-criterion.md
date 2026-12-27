---
name: When two functions on labels give homotopic maps
kind: general
concerns:
  properties: [contractible, connected]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.reindex_homotopic_iff
---
## Statement

For $p,q:A\to B$ put $D=\{a:p(a)\ne q(a)\}$. The
[reindexing maps](finite-range-reindexing.md) $R_p,R_q:X_A\to X_B$
are homotopic if and only if $p(D)$ and $q(D)$ are countable.

## Proof

Since $R_p(e_a)=e_{p(a)}$, the sets $E(R_p,R_q)$ and $E(R_q,R_p)$
in the [homotopy criterion](finite-range-homotopy.md) are exactly
$p(D)$ and $q(D)$. $\blacksquare$
