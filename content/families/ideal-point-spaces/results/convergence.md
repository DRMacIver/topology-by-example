---
name: 'Convergence and orthogonality'
order: 2
status: lean
lean: TopologyByExample.IdealPoint.System.tendsto_iff
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: 'Section 9, Theorem 9.2(i)'
---
## Statement

A sequence of distinct labels converges to $p$ exactly when its
range belongs to $\mathcal I^\perp$.

## Proof

Test convergence against $\{p\}\cup(D\setminus A)$ for each small
$A$. An injective sequence eventually avoids $A$ exactly when its
range meets $A$ in a finite set. $\blacksquare$

The same test shows that any sequence of labels converges to $p$ if and
only if it eventually avoids every small set. For any convergent sequence of
labels, taking $A$ to be a singleton shows that each label occurs
only finitely often, so the range is infinite.
