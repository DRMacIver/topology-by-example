---
name: 'Two sequential closures in a countable product'
kind: general
concerns:
  properties: [sequentially-compact, frechet-urysohn, sequential]
  operators: [countable-power, product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.twice
---
## Statement

Suppose the spaces in a countable product are
[sequentially compact](../properties/sequentially-compact.md)
and every finite subproduct is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).
For each subset $A$ of the product, let $s(A)$ consist of all
limits of sequences in $A$. Then $s(s(A))=\overline A$.

## Proof

Take $x\in\overline A$ and write $p_J$ for restriction to a finite
set of coordinates $J$. Since $p_J(x)\in\overline{p_J(A)}$,
there is a sequence $a_n\in A$ with $p_J(a_n)\to p_J(x)$.
By the [subsequence argument](countable-product-sequentially-compact-finite-test.md)
we obtain a point of $s(A)$ agreeing with $x$ on $J$. Taking an
increasing sequence of finite sets exhausting the coordinates gives
a sequence in $s(A)$ converging to $x$. The reverse inclusion holds
because $\overline A$ is closed. $\blacksquare$
