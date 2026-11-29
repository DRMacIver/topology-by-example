---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_countableExtent_prod
---
## Proof

We show that the antidiagonal $L = \{(x, -x) : x \in \mathbb{R}\}$ is an
uncountable closed discrete subset of the plane. It is uncountable, as
$x \mapsto (x, -x)$ is injective.

*$L$ is closed.* Let $(a, b) \notin L$, so $a + b \ne 0$. If $a + b > 0$, every
point of $[a, a + 1) \times [b, b + 1)$ has coordinate sum $\ge a + b > 0$. If
$a + b < 0$, choose $\varepsilon > 0$ with $a + b + 2\varepsilon < 0$; every
point of $[a, a + \varepsilon) \times [b, b + \varepsilon)$ has coordinate sum
$< a + b + 2\varepsilon < 0$. Either way an open neighbourhood of $(a, b)$
misses $L$.

*$L$ is discrete.* The open set $Q_x = [x, x + 1) \times [-x, -x + 1)$ contains
$(x, -x)$. If $(y, -y) \in Q_x$ then $y \ge x$ and $-y \ge -x$, so $y = x$.
Hence $Q_x \cap L = \{(x, -x)\}$. $\blacksquare$

The same argument applies to every antidiagonal $\{(x, y) : x + y = c\}$. So
the plane is not Lindelöf, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md).
