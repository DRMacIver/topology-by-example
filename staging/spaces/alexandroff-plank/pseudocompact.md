---
value: true
status: lean
lean: TopologyByExample.AlexandroffPlank.pseudocompactSpace
---
Let $f : X \to \mathbb{R}$ be continuous, and let $E = \omega_1 \times J$, the points with
countable first coordinate. We show that $f$ is bounded above; applying this to $-f$ shows that it
is bounded below.

*$E$ is dense in $X$.* Let $W$ be a nonempty open set and $z \in W$. If $z \in E$ there is nothing
to show. If $z = c$, then $W$ contains some $U(\alpha, n)$, and so the point $(\alpha + 1, y)$ of
$E$ for any $0 < y < 1/n$. Otherwise $z = (\omega_1, y)$ with $y \ne 0$; the map
$s \mapsto (s, y)$ from $[0, \omega_1]$ to $X$ is continuous, since its image avoids $c$ and it is
continuous into $P$, so $W$ contains $(s, y)$ for all countable $s$ above some countable ordinal.

*$f$ is bounded above.* Suppose not. For each natural number $k$ the open set
$\{x : f(x) > k\}$ is nonempty, so it meets the dense set $E$, in a point $(s_k, t_k)$. The
countable ordinals $s_k$ have
[an upper bound $\alpha < \omega_1$](../omega-one/results/countable-sets-bounded.md). The set
$[0, \alpha] \times J$ is compact in $P$, as
[$[0, \alpha]$ is compact](../omega-one/results/closed-initial-segments-compact.md), and the map
$(s, t) \mapsto (s, t)$ from $\omega_1 \times J$ to $X$ is continuous, since its image avoids $c$;
so $K = [0, \alpha] \times J$ is compact in $X$. Then $f$ is bounded on $K$, by $M$ say, while
$f(s_k, t_k) > k$ for every $k$ and every $(s_k, t_k)$ lies in $K$. Taking $k > M$ gives a
contradiction. $\blacksquare$
