---
value: false
status: lean
lean: TopologyByExample.MichaelLine.not_countableExtent
---
We find an uncountable set $K \subseteq \mathbb{R}$ of irrational numbers that
is closed in the Euclidean topology, and show that no point of $M$ is an
accumulation point of $K$.

*The set $K$.* List the rationals as $q_0, q_1, \dots$ and let
$U = \bigcup_n (q_n - 2^{-n-3}, q_n + 2^{-n-3})$, a Euclidean open set containing
every rational, of Lebesgue measure at most $\sum_n 2^{-n-2} = 1/2$. The set
$K = [0, 1] \setminus U$ is closed in the Euclidean topology, contains only
irrationals, and has Lebesgue measure at least $1 - 1/2 > 0$. A countable set
has measure $0$, so $K$ is uncountable.

*No accumulation point.* An irrational point $x$ is isolated, so its
neighbourhood $\{x\}$ contains no point of $K$ other than $x$. A rational point
$q$ is not in $K$, and $\mathbb{R} \setminus K$ is open in the Euclidean topology,
hence a neighbourhood of $q$ in $M$ that misses $K$. $\blacksquare$
