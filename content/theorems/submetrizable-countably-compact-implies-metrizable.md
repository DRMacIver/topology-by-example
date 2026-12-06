---
name: Countably compact submetrizable spaces are metrizable
kind: implication
hypotheses: [submetrizable, countably-compact]
conclusion: metrizable
status: lean
lean: TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace
references:
  - {source: engelking, locator: "Theorem 3.1.13 and Section 3.10"}
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[submetrizable](../properties/submetrizable.md) space is
[metrizable](../properties/metrizable.md).

## Proof

Let $(X, \tau)$ be countably compact and submetrizable, and let $\sigma$ be a
coarser metrizable topology on $X$. We show that $\tau = \sigma$, i.e. that
every $\tau$-closed set $F \subseteq X$ is $\sigma$-closed.

Because $(X, \sigma)$ is metrizable, it is first countable, Hausdorff, and
sequential. Let $(x_n)_{n \in \mathbb{N}}$ be a sequence in $F$ converging to
$x \in X$ in $\sigma$. Since $F$ is $\tau$-closed in the countably compact space
$(X, \tau)$, $F$ is $\tau$-countably compact, so $(x_n)$ has a $\tau$-cluster
point $z \in F$. Because $\sigma$ is coarser than $\tau$, $z$ is also a
$\sigma$-cluster point of $(x_n)$. Since $(x_n)$ converges to $x$ in the
Hausdorff topology $\sigma$, we have $z = x$, whence $x \in F$. Thus $F$ is
sequentially closed, and hence closed, in $\sigma$. Therefore $\tau = \sigma$ is
metrizable. $\blacksquare$
