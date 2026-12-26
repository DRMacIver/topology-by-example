---
name: Metacompactness of crossed extensions
kind: transfer
operator: crossed-extension
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.CrossedExtension.metacompact_iff
---
## Statement

The [crossed extension](../operators/crossed-extension.md) $\mathcal C(X)$
is [metacompact](../properties/metacompact.md) if and only if $X$ is.

## Proof

*Suppose $X$ is metacompact.* Given an open cover of the
extension, restrict it to the columns $Z$ and take the
[point-finite refinement using column bottoms](../spaces/crossed-columns/metacompact.md).
The argument works with any set of roots since labels still have only
finitely many subexpressions. These open sets of $Z$ are open in the
extension and miss $X$.

Take a point-finite open refinement on $X$ of the original cover restricted
to $X$. For each member $V$ choose an original cover member $U_V$ containing
$V$. Adjoin the open sets
$$
E(V)\cap U_V
$$
to the family on $Z$. Their traces on $X$ are precisely the $V$.
In a column with label $q$, only sets for which $V$ contains some $x$
with $r_x$ a subexpression of $q$ can contribute. There are only finitely
many such $x$, each in only finitely many $V$. Hence the combined family
is a point-finite open refinement.

*Conversely,* metacompactness [passes to the closed subspace](closed-subspace-metacompact.md) $X$. $\blacksquare$
