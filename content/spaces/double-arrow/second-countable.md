---
value: false
status: lean
lean: TopologyByExample.DoubleArrow.not_secondCountableTopology
---
## Proof

Suppose that $\mathcal{B}$ is a countable base of $D$. For $0 < x < 1$ the ray
$V_x = \{s : s > (x, 0)\}$ is open and contains $(x, 1)$, so there is
$B_x \in \mathcal{B}$ with $(x, 1) \in B_x \subseteq V_x$. Every point of $V_x$
is at least $(x, 1)$, since nothing lies strictly between $(x, 0)$ and $(x, 1)$.
So $(x, 1)$ is the least element of $B_x$. Hence $x \mapsto B_x$ is injective on
$(0, 1)$: if $B_x = B_y$, then $(x, 1) = (y, 1)$. This gives an injection of the
uncountable set $(0, 1)$ into the countable set $\mathcal{B}$, which is
impossible. $\blacksquare$
