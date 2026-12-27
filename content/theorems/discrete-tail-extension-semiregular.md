---
name: 'Regular open sets in a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [result.semiregular]
status: lean
lean: TopologyByExample.DiscreteTailExtension.semiregular
---
## Statement

Every [discrete tail extension](../operators/discrete-tail-extension.md)
is [semiregular](../properties/semiregular.md).

## Proof

Each leaf singleton is clopen. Consider a basic set
$B=p^{-1}(U)\cap T_n$ around a root. Each leaf outside $B$ has an
open singleton missing $B$, so it lies outside $\overline B$.
If a root $x$ lies outside $B$, then $x\notin U$. The leaves $d(x,k)$
all lie outside $\overline B$ and converge to $x$.
Thus $x$ lies outside the interior of $\overline B$. We conclude that
$B=\operatorname{int}\overline B$, giving a base of regular open sets. $\blacksquare$
