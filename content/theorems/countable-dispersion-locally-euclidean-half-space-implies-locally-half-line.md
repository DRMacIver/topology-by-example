---
name: Non-discrete spaces with a countable dispersion set and half-space charts of one fixed dimension are locally half-lines
kind: implication
hypotheses: [has-countable-dispersion-set, locally-n-euclidean-half-space, ~discrete]
conclusion: locally-half-line
status: lean
lean: TopologyByExample.locallyHalfLine_of_countableDispersion_of_not_discrete_of_fixedHalf
---
## Statement

Every non-[discrete](../properties/discrete.md) fixed-dimension [locally Euclidean (possibly with boundary)](../properties/locally-n-euclidean-half-space.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) is [locally a Euclidean half-line](../properties/locally-half-line.md).

## Proof

Since $X$ is not discrete, $X$ is nonempty and dimension $0$ is excluded because a locally $0$-Euclidean space is discrete. If the dimension is at least $2$, write it as $m + 2$ with $m \ge 0$, take a half-space chart at some point, and choose an open Euclidean ball $B$ inside its interior $\mathbb{R}^{m+1} \times (0, \infty)$. Since the dispersion set $D$ is countable, its trace $C$ in $B$ is countable. Pick two points on opposite sides of the centre of $B$ along the first coordinate axis avoiding $C$, and consider a continuum-sized family of two-segment broken lines joining them through midpoints displaced along the second coordinate axis. Each point of $C$ lies on at most one such path (away from the endpoints), so uncountably many paths miss $C$ completely. Each such path gives a connected subset of $X \setminus D$ containing two distinct points, contradicting total disconnectedness of $X \setminus D$. Hence the dimension must be $1$, so $X$ is locally a Euclidean half-line. $\blacksquare$
