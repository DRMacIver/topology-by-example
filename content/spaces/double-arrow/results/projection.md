---
name: The projection onto the unit interval
status: lean
lean: TopologyByExample.DoubleArrow.continuous_surjective_proj_and_fibres
order: 1
---
## Statement

The projection $\pi : D \to [0, 1]$, $\pi(x, i) = x$, is continuous and
surjective. For $0 < x < 1$ its fibre $\pi^{-1}(x)$ is $\{(x, 0), (x, 1)\}$, and
its fibres over $0$ and $1$ are $\pi^{-1}(0) = \{(0, 1)\}$ and
$\pi^{-1}(1) = \{(1, 0)\}$.

## Proof

The fibres are read off from the definition of $D$: the points of $D$ with first
coordinate $x$ are $(x, 0)$, present when $x > 0$, and $(x, 1)$, present when
$x < 1$. Every fibre is nonempty, so $\pi$ is surjective.

For continuity it suffices to show that the preimages of the open rays
$\{t : t < c\}$ and $\{t : t > c\}$ of $[0, 1]$, $c \in [0, 1]$, are open, since
these rays form a subbase of the topology of $[0, 1]$. If $c = 0$, the preimage
of $\{t : t < c\}$ is empty. If $c > 0$, it is the open ray
$\{s : s < (c, 0)\}$ of $D$: a point $(y, j)$ satisfies $(y, j) < (c, 0)$ iff
$y < c$. In the same way the preimage of $\{t : t > c\}$ is empty if $c = 1$ and
is the open ray $\{s : s > (c, 1)\}$ if $c < 1$. $\blacksquare$
