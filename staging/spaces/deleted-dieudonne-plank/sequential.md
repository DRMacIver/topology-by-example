---
value: false
status: lean
lean: TopologyByExample.DeletedDieudonnePlank.not_sequentialSpace
---
Let $A = \omega_1 \times \{0\}$, the points of the row of $0$ other than $(p, 0)$. A set is
*sequentially closed* if it contains the limit of every convergent sequence of its points. We show
that $A$ is sequentially closed but not closed, so that $D$ is not
[sequential](../../properties/sequential.md).

*$A$ is sequentially closed.* Let $(x_i, 0)$ be a sequence of points of $A$ converging to a point
$(z, k)$ of $D$. Since the projections are continuous, $x_i \to z$ in $F$ and the constant sequence
$0$ converges to $k$ in the Hausdorff space $[0, \omega]$, so $k = 0$. In $F$
[a convergent sequence is eventually equal to its limit](../../families/fortissimo-spaces/results/convergent-sequences.md),
so $z = x_i$ for some $i$, and $z$ is a countable ordinal. Hence $(z, k) = (z, 0) \in A$.

*$A$ is not closed.* The point $(p, 0)$ of $D$ is not in $A$. Every neighbourhood of $p$ in $F$
omits only countably many countable ordinals, so it contains one: $p$ lies in the closure of
$\omega_1$ in $F$. The map $z \mapsto (z, 0)$ from $F$ to $D$ is continuous and sends $\omega_1$
into $A$, so $(p, 0)$ lies in the closure of $A$. $\blacksquare$
