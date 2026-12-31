---
name: Countable type of a finite support extension
kind: transfer
operator: finite-support-extension
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.FiniteSupportExtension.countableType_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ is of [countable type](../properties/countable-type.md) if and
only if $X$ is.

## Proof

For each compact $K\subseteq F(X)$ the union $S(K)$ of the supports
of its points is [compact in $X$](finite-support-extension-compact-supports.md).
Moreover $K$ has [countable character](finite-support-extension-countable-character.md)
in $F(X)$ if and only if $S(K)$ has countable character in $X$.

Suppose $X$ is of countable type. Enlarge $S(K)$ to a compact set
$L\subseteq X$ of countable character. Then $K\cup L$ is compact in
$F(X)$ and $S(K\cup L)=L$, so $K\cup L$ has countable character.

Conversely, suppose $F(X)$ is of countable type. Each compact subset
of $X$ is [compact in $F(X)$](finite-support-extension-open-embedding.md)
and thus lies in a compact set $K$ of countable character there. Now
$S(K)$ is a compact set of countable character in $X$ containing the
original subset. $\blacksquare$
