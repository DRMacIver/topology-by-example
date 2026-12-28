---
name: A $\lambda'$-set which is a continuous image of a Polish space is countable
kind: general
concerns:
  properties: [polish, countable]
status: lean
lean: TopologyByExample.LambdaBranches.countable_polish_image
---
## Statement

Let $f\colon Y\to 2^{\mathbb N}$ be continuous, with $Y$
[Polish](../properties/polish.md). If $f[Y]$ is a
[$\lambda'$-set](uncountable-lambda-prime-set.md), then $f[Y]$ is
[countable](../properties/countable.md).

## Proof

Let $W$ be the union of all open subsets of $Y$ with countable image.
Second countability reduces this union to a countable one,
so $f[W]$ is countable. On the closed subspace $Z=Y\setminus W$
every nonempty relatively open set has uncountable image. Indeed,
if $U$ is open and $f[U\cap Z]$ is countable, then so is $f[U]$
because $f[W]$ is countable. Thus $U\subseteq W$.

Take a countable dense set $D$ in $Z$ and put $C=f[D]$.
The $\lambda'$ property gives countably many closed sets disjoint
from $C$ covering $f[Z]\setminus C$. Their inverse images in $Z$
are closed and miss $D$, so they are nowhere dense.
Each fibre over a point of $C$ is likewise closed and nowhere dense in $Z$,
by the uncountable image property.

These two countable families cover $Z$. Since $Z$ is Polish and
hence Baire, it must be empty. Thus $f[Y]=f[W]$ is countable.
$\blacksquare$
