---
name: 'A continuous self-map of an ultrafilter closed extension with large image fixes a large set'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [fixed-point-property]
status: lean
lean: TopologyByExample.CantorUltrafilter.fixed_of_large
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with all of $R$ marked and an ultrafilter $\mathcal U$ on $\mathbb N$.
Suppose $f:E\to E$ is continuous and
$f(E)\cap\mathbb N\in\mathcal U$. Then
$\{n\in\mathbb N:f(n)=n\}$ belongs to $\mathcal U$.

## Proof

For each $A\in\mathcal U$, the set $A$ itself is open in $E$ and
meets $f(E)$. Hence $f^{-1}(A)$ is nonempty open and has large trace
on $\mathbb N$.

Use the [finite colouring argument](biconnected-common-fixed-points.md)
to give different colours to $x$ and $f(x)$ whenever they differ.
It applies to any function. One colour class has large trace $A$ on
$\mathbb N$. Then $A\cap f^{-1}(A)$ is large and consists of fixed
points. $\blacksquare$
