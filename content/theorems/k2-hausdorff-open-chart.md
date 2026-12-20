---
name: Testing closed coincidence sets on an open subspace
kind: general
concerns:
  properties: [k2-hausdorff, t2]
status: lean
lean: TopologyByExample.CompactTests.KTwoHausdorff.of_open_chart
---
## Statement

Suppose $h:X\to Z$ is continuous, $Z$ is [Hausdorff](../properties/t2.md),
and $U$ is an open [$k_2$-Hausdorff](../properties/k2-hausdorff.md)
subspace of $X$ containing every fibre of $h$ of size at least two.
Then $X$ is $k_2$-Hausdorff.

## Proof

Take continuous $f,g:K\to X$ on a compact Hausdorff space. At each
$x$ in the closure of their coincidence set we have $hf(x)=hg(x)$,
since $Z$ is Hausdorff. If $f(x)\ne g(x)$, both values belong to $U$.
Choose a closed neighbourhood $D$ of $x$ inside the open set
$f^{-1}(U)\cap g^{-1}(U)$ by regularity. Now $D$ is compact Hausdorff.
The coincidence set on $D$ is closed there by the hypothesis on $U$,
so is closed in $K$. It has $x$ in its closure because $D$ is a
neighbourhood, contradicting $f(x)\ne g(x)$. $\blacksquare$
