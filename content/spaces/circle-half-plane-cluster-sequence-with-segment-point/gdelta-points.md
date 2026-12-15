---
value: false
status: lean
lean: TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_gdelta_points
---
We show that $\{z\}$ is not a $G_\delta$ set. Suppose $\{z\} = \bigcap_{n \in \mathbb{N}} U_n$
with each $U_n \in \tau$. For every $n \in \mathbb{N}$, $z \in U_n$ implies that $B \setminus U_n$
is finite, so $\bigcup_{n \in \mathbb{N}} (B \setminus U_n)$ is countable. Since
$B = [1, 2] \times \{0\}$ is uncountable, there exists
$b \in B \setminus \bigcup_{n \in \mathbb{N}} (B \setminus U_n)$; then
$b \in \bigcap_{n \in \mathbb{N}} U_n = \{z\}$, contradicting $z \notin B$. $\blacksquare$
