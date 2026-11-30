---
value: false
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace
---
Let $A = \omega_1 \times \{0\}$, the points of the row of $0$ with countable first coordinate. We
show that $A$ is sequentially closed but not closed. A set is *sequentially closed* if it contains
the limit of every convergent sequence of its points.

*$A$ is sequentially closed.* Let $(x_i, 0)$ be a sequence of points of $A$ converging to a point
$(y, k)$ of $D$. The projections are continuous, so $x_i \to y$ in $[0, \omega_1]$ and the constant
sequence $0$ converges to $k$ in the Hausdorff space $[0, \omega]$, so $k = 0$. The set
$\{x_i : i \in \mathbb{N}\}$ is countable, so
[it has an upper bound $b < \omega_1$](../omega-one/results/countable-sets-bounded.md). The set
$[0, b]$ is [compact in $\omega_1$](../omega-one/results/closed-initial-segments-compact.md), hence
compact in $[0, \omega_1]$, and so closed there, as $[0, \omega_1]$ is Hausdorff. Every $x_i$ lies
in $[0, b]$, so $y$ does too, and $(y, k) = (y, 0) \in A$.

*$A$ is not closed.* The point $(\omega_1, 0)$ lies in $D$ but not in $A$. The map
$s \mapsto (s, 0)$ from $[0, \omega_1]$ to $D$ is continuous and sends the countable ordinals into
$A$. The point $\omega_1$ lies in the closure of the set of countable ordinals in
$[0, \omega_1]$: every neighbourhood of it contains a set $\{s : b < s \le \omega_1\}$ with
$b < \omega_1$, since [$[0, \omega_1]$ carries the order topology](../omega-one-plus-one/results/ordinal-space.md),
and that set contains the countable ordinal $b + 1$. So $(\omega_1, 0)$ lies in the closure of $A$.

So $D$ has a sequentially closed set that is not closed, and it is not
[sequential](../../properties/sequential.md). $\blacksquare$
