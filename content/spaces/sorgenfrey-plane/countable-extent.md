---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_countableExtent_prod
---
## Proof

Let $L = \{(x, -x) : x \in \mathbb{R}\}$ be the antidiagonal. We show that $L$
is an uncountable closed discrete subset of $\mathbb{S} \times \mathbb{S}$. A
closed discrete set has no accumulation point (see the definition of
[countable extent](../../properties/countable-extent.md)), so the plane does not
have countable extent.
The set $L$ is uncountable because $x \mapsto (x, -x)$ is injective.

*$L$ is closed.* Let $(a, b) \notin L$, so $a + b \ne 0$.
- If $a + b > 0$, every point of $[a, a + 1) \times [b, b + 1)$ has coordinate
  sum at least $a + b > 0$.
- If $a + b < 0$, choose $\varepsilon > 0$ with $a + b + 2\varepsilon < 0$.
  Every point of $[a, a + \varepsilon) \times [b, b + \varepsilon)$ has
  coordinate sum less than $a + b + 2\varepsilon < 0$.

In either case $(a, b)$ has an open neighbourhood that misses $L$.

*$L$ is discrete.* Let $x \in \mathbb{R}$. The open set
$Q_x = [x, x + 1) \times [-x, -x + 1)$ contains $(x, -x)$. If $(y, -y) \in Q_x$,
then $y \ge x$ and $-y \ge -x$, so $y = x$. Hence $Q_x \cap L = \{(x, -x)\}$.
$\blacksquare$

Every antidiagonal $\{(x, y) : x + y = c\}$ is uncountable, closed and
discrete too: the map $(x, y) \mapsto (x, y - c)$ is a homeomorphism of the
plane, since translation by $-c$ maps each basic interval $[a, b)$ of
$\mathbb{S}$ onto the basic interval $[a - c, b - c)$, and it maps this
antidiagonal onto $L$. Since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md),
the plane is not Lindelöf.
