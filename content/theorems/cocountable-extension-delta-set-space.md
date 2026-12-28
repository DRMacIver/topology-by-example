---
name: 'The $\Delta$ property of co-countable extensions'
kind: transfer
operator: cocountable-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.delta-set-space, arg1.finite]
  - [~result.delta-set-space, arg2.delta-set-space]
  - [~arg1.finite, ~arg2.delta-set-space, result.delta-set-space]
status: lean
lean: TopologyByExample.CocountableExtension.deltaSet_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CocountableExtension.deltaSet_iff.mp h).1,
   fun h ↦ (TopologyByExample.CocountableExtension.deltaSet_iff.mp h).2,
   fun h k ↦ TopologyByExample.CocountableExtension.deltaSet_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $N$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is [finite](../properties/finite.md) and $N$ is a $\Delta$-space.

## Proof

Suppose $C(X,N)$ is a $\Delta$-space. Then $N$ is one by
[heredity](delta-set-space-continuous-injections.md). If $X$ were
infinite, choose $u\colon C(X,N)\to\mathbb N$ unbounded on $X$.
Let $g$ be a [majorant](delta-set-space-majorants.md) with closed
sublevel sets. Each open set $\{g>n\}$ meets $X$, so contains all
but countably many free copies of $N$. A single free copy therefore
lies in all these open sets. As $N$ is nonempty this contradicts
$\bigcap_n\{g>n\}=\emptyset$.

Conversely, given $u$, choose a common bound $m$ for $u$ on $X$.
On each open copy of $N$ take a majorant with closed sublevel sets
and raise it to at least $m$ by taking the maximum with $m$.
Together with the constant $m$ on $X$, these give a majorant
whose strict upper level sets are either the whole space or unions
of open subsets of the copies. $\blacksquare$
