---
name: Covering a topological group by continuous word images
kind: general
concerns:
  properties: [admits-topological-group-structure, lindelof, sigma-compact]
  operators: [free-topological-group, free-abelian-topological-group]
status: lean
lean: TopologyByExample.MarkovFree.word_images
---
## Statement

Let $\iota\colon X\to G$ be a continuous map into a topological group
whose image generates $G$ algebraically. For each $n\ge 0$ and choice
of signs $\varepsilon\in\{-1,1\}^n$, the word map
$$
W_\varepsilon\colon X^n\to G,\qquad
(x_1,\ldots,x_n)\longmapsto
\iota(x_1)^{\varepsilon_1}\cdots\iota(x_n)^{\varepsilon_n}
$$
is continuous. The images of these maps cover $G$. Consequently,

* if every finite power of $X$ is [Lindelöf](../properties/lindelof.md),
  so is $G$,
* if $X$ is [σ-compact](../properties/sigma-compact.md), so is $G$.

## Proof

The empty word gives the identity, even if $X$ is empty. Prepending
a letter or its inverse multiplies the previous word on the left by
the image of a coordinate or by its inverse. Both operations preserve
continuity. Since the letters generate $G$, every element arises from
a word in this way.

There are countably many finite lists of signs. Continuous images and
countable unions preserve Lindelöfness and σ-compactness. In the second
case every finite power is σ-compact, since products of members of a
countable compact cover give a countable compact cover of the power.
$\blacksquare$
