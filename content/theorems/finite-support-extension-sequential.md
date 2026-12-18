---
name: Sequentiality of finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.FiniteSupportExtension.sequential_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
is sequential if and only if $X$ is sequential.

## Proof

Suppose $X$ is sequential and $S\subseteq F(X)$ is sequentially closed.
Then $S\cap X$ is sequentially closed in $X$, hence closed there.
If $v_A\notin S$, every point supported in $A$ lies outside $S$, since
the constant sequence at such a point converges to $v_A$. Thus the
complement of $S$ is open.

Conversely, suppose $F(X)$ is sequential. If $T$ is sequentially closed
in $X$, adjoining all vertices gives a sequentially closed set in
$F(X)$. Indeed, a sequence converging to an original point eventually
lies in the [open copy of $X$](finite-support-extension-open-embedding.md).
The enlarged set is therefore closed and its trace $T$ is closed in
$X$. $\blacksquare$
