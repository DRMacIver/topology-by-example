---
name: Pseudoradiality of one-point Lindelöf extensions
kind: transfer
operator: one-point-lindelof-extension
rule: all-implies
property: pseudoradial
status: lean
lean: TopologyByExample.LindelofExtension.pseudo
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ of a [pseudoradial](../properties/pseudoradial.md) space $X$ is
pseudoradial.

## Proof

Let $A$ be radially closed in $L(X)$. Its trace on $X$ is radially
closed in $X$, hence closed there. If the added point belongs to $A$,
this suffices. Otherwise $A$ is countable. Indeed, an injection of
$\omega_1$ into $A$ would converge to the added point, since each
neighbourhood omits at most countably many terms and their indices
are bounded in $\omega_1$. So in this case too the complement of $A$
is open. $\blacksquare$
