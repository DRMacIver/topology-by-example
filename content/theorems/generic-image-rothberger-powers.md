---
name: 'Hereditary Rothberger selection from an injection into a generic set'
kind: general
concerns:
  properties: [rothberger, omega-rothberger, second-countable]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanLuzin.rothberger_of_generic
---
## Statement

Let $A$ be second countable and let $e:X\to A$ be an injection into
the range of a sequence [generic in finite powers](dense-generic-sequences.md).
Suppose that whenever $x\in U$ with $U$ open in $X$, there is an open
$V\subseteq A$ satisfying
$$
e(x)\in\overline V,\qquad e^{-1}(V)\subseteq U. \tag{1}
$$
Then every subspace of every finite power of $X$ is
[Rothberger](../properties/rothberger.md).

## Proof

The coordinatewise map $p:X^m\to A^m$ also satisfies (1). Take an
open rectangle inside the prescribed neighbourhood and apply (1)
to each coordinate. The closure of a product is the product of
the closures.

Fix $T\subseteq X^m$ and a sequence of nonempty open families, each
covering $T$. If $T$ is empty, choose arbitrarily. Otherwise choose
a sequence $t_k\in T$ with $p(t_k)$ dense in $p(T)$, using second
countability and allowing repetitions. In the $k$th family choose
$U_k$ containing $t_k$. Take $V_k$ as in (1) for $p$, $t_k$ and $U_k$.

The open set $V=\bigcup_k V_k$ satisfies
$p(T)\subseteq\overline V$ and $p^{-1}(V)\subseteq\bigcup_k U_k$.
The boundary of $V$ is nowhere dense. By
[residual avoidance for tuples](generic-image-exceptions.md),
the missed points of $T$ lie on diagonals and countably many
coordinate slices. The [induction on tuple length](rothberger-exceptional-tuples.md)
now gives the result. $\blacksquare$
