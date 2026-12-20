---
name: Open extensions preserve and reflect pseudoradiality
kind: transfer
operator: open-extension
rule: iff-all
property: pseudoradial
status: lean
lean: TopologyByExample.OpenExtension.pseudo_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
is [pseudoradial](../properties/pseudoradial.md) if and only if $X$ is.

## Proof

*If $X$ is pseudoradial.* Let $A$ be radially closed in the extension.
Its trace on $X$ is radially closed in $X$, hence closed there.
If $A$ is nonempty then a constant sequence in $A$ converges to the
new point $p$, so $p\in A$. Thus $A$ is closed in the extension.

*If the extension is pseudoradial.* Let $B$ be radially closed in $X$.
A transfinite sequence in $B\cup\{p\}$ converging to a point of $X$
has a tail in $X$ since $X$ is open. This tail lies in $B$ and converges
to the same point in $X$, so the limit belongs to $B$.
Thus $B\cup\{p\}$ is radially closed in the extension and hence closed.
Its trace $B$ is closed in $X$. $\blacksquare$
