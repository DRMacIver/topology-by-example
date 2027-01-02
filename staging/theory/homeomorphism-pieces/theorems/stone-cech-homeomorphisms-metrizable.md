---
name: Homeomorphisms of the Stone–Čech compactification of a metrizable space
kind: general
status: lean
lean: TopologyByExample.StoneCechHomeomorphisms.exists_mulEquiv
concerns:
  properties: [metrizable, first-countable]
---
## Statement

Let $X$ be a [metrizable](../properties/metrizable.md) space. Every homeomorphism of the [Stone–Čech compactification](../glossary/stone-cech-compactification.md)
$\beta X$ maps $X$ onto itself. Restriction to $X$ is an isomorphism from the homeomorphism group of $\beta X$ to that of $X$.

## Proof

*Points of $X$ have countable neighbourhood bases in $\beta X$.* Let $x\in X$ and let $(G_n)$ be a neighbourhood base at $x$ in $X$. We show that the closures $\overline{G_n}$ in
$\beta X$ form a neighbourhood base at $x$. Choose an open set $V_n$ in $\beta X$ with $x\in V_n$ and $V_n\cap X\subseteq G_n$. Since $X$ is dense, $V_n\subseteq\overline{V_n\cap X}\subseteq\overline{G_n}$. So
$\overline{G_n}$ is a neighbourhood of $x$. Let $U$ be any neighbourhood of $x$ in $\beta X$. As $\beta X$ is regular, $U$ contains a closed neighbourhood $U'$ of $x$. There is an $n$ with $G_n\subseteq U'$, and so $\overline{G_n}\subseteq U$.

By the theorem on the [remainder](stone-cech-remainder-uncountable-character.md) the other points of $\beta X$ have no countable neighbourhood base. So every homeomorphism of $\beta X$ maps $X$ onto itself. Its
restriction to $X$ is a homeomorphism, and determines it since $X$ is dense.

Conversely let $f$ be a homeomorphism of $X$. The maps $f$ and $f^{-1}$, regarded as maps to $\beta X$, have continuous extensions to $\beta X$. Their compositions are the identity on $X$, and hence on
$\beta X$. So the extension of $f$ is a homeomorphism. $\blacksquare$
