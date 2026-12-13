---
name: 'Every $k_{\omega,3}$-space is $k_1$-Hausdorff'
kind: implication
hypotheses: [k-omega-3-space]
conclusion: k1-hausdorff
status: lean
lean: TopologyByExample.CompactTests.omega_k1h
---
## Statement

Every $k_{\omega,3}$-space is $k_1$-Hausdorff.

## Proof

Each singleton has closed trace on each Hausdorff stage, so the space
is $T_1$. The [cofinality argument](k-omega-1-space-t1-implies-hemicompact.md)
then puts every compact subset inside a stage. There it inherits
Hausdorffness. $\blacksquare$
