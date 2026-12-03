---
value: true
status: lean
lean: TopologyByExample.ArensSquare.instSemiregularSpace
---
We use the notation from the definition of the space. We show that every point $p \in X$ and open
set $U \ni p$ admit a regular open set $V$ with $p \in V \subseteq U$; then the regular open sets
form a base and the space is [semiregular](../../properties/semiregular.md).

We first collect four facts.

1. *The height map $q \mapsto q_y$ is continuous*, since every point of $U_\varepsilon(q)$ has
   height within $\varepsilon$ of $q_y$. In particular, the closure of a subset of any closed band
   $\{q \in X : |q_y - c| \le r\}$ stays in that band.
2. *The sets $\{q \in X : q_x < \tfrac14\}$, $\{q \in X : q_x < \tfrac34\}$,
   $\{q \in X : q_x > \tfrac14\}$ and $\{q \in X : q_x > \tfrac34\}$ are open*: each contains a
   basic neighbourhood of every point in it (the neighbourhood $U_1(L)$ or $U_1(R)$ for a corner,
   the strips $U_\varepsilon(m)$ for a point $m \in M$, all of whose points satisfy
   $\tfrac14 < q_x < \tfrac34$, and a sufficiently small square $U_\varepsilon(s)$ for $s \in S$).
   Taking complements shows that the sets defined by $q_x \ge \tfrac14$, $q_x \ge \tfrac34$,
   $q_x \le \tfrac14$ and $q_x \le \tfrac34$ are closed.
3. *Let $s \in S$ and $0 < r < s_y$. The set $C$ of points $q \in X$ with $|q_y - s_y| \le r$ and
   either $q \in M$ or $|q_x - s_x| \le r$ is closed.* Let $q \notin C$. If $|q_y - s_y| > r$, the
   open set of points satisfying this inequality contains $q$ and misses $C$, by 1. Otherwise
   $q_y \ge s_y - r > 0$, so $q$ is neither corner, and $q \notin M$, so $q \in S$ with
   $|q_x - s_x| > r$; then $U_\delta(q)$ with $\delta = |q_x - s_x| - r$ misses $C$, since all its
   points belong to $S$ and lie at horizontal distance strictly greater than $r$ from $s$.
4. *Every nonempty open box $(a, b) \times (c, d) \subseteq (0, 1)^2$ contains a point of $S$*, by
   the density of the rationals (choose two distinct rationals in $(a, b)$, at least one of which
   is not $\tfrac12$, and a rational in $(c, d)$).

Now let $p \in X$ and let $U \ni p$ be open. Choose $\varepsilon$ with $0 < \varepsilon \le \tfrac18$
and $U_\varepsilon(p) \subseteq U$, and if $p \in S$ also $\varepsilon < p_y$. Set
$V = \operatorname{int} \overline{U_{\varepsilon/2}(p)}$. The interior of any closed set is regular
open, and $p \in U_{\varepsilon/2}(p) \subseteq V$ since $U_{\varepsilon/2}(p)$ is open. We show
that $V \subseteq U_\varepsilon(p)$. Let $w \in V$; then $w \in \overline{U_{\varepsilon/2}(p)}$,
and some basic neighbourhood $U_\delta(w)$ lies in $\overline{U_{\varepsilon/2}(p)}$.

*Case $p = L$.* By 1 and 2, $\overline{U_{\varepsilon/2}(L)}$ lies in the closed set
$\{q \in X : q_x \le \tfrac14,\ q_y \le \varepsilon/2\}$. Hence $w \notin M$ and $w \ne R$, and if $w = L$ then
$w \in U_\varepsilon(L)$. Otherwise $w \in S$ with $w_x \le \tfrac14$ and
$w_y \le \varepsilon/2 < \varepsilon$. If $w_x = \tfrac14$, then by 4 the square $U_\delta(w)$
would contain a point of $S$ with first coordinate greater than $\tfrac14$, contradicting
$U_\delta(w) \subseteq \overline{U_{\varepsilon/2}(L)}$. Hence $w_x < \tfrac14$ and
$w \in U_\varepsilon(L)$.

*Case $p = R$.* The reflection $\varphi(x, y) = (1 - x, y)$ is a homeomorphism of $X$ onto itself:
it preserves $S$, $M$ and the strips, exchanges $L$ and $R$, and satisfies
$\varphi(U_\eta(q)) = U_\eta(\varphi(q))$ for every $q \in X$ and $\eta > 0$. Applying $\varphi$
reduces this case to the case $p = L$.

*Case $p \in M$.* Write $h = p_y$. By 1 and 2, $\overline{U_{\varepsilon/2}(p)}$ lies in the closed
set $\{q \in X : \tfrac14 \le q_x \le \tfrac34,\ |q_y - h| \le \varepsilon/2\}$. Thus $w$ is not a
corner. If $w \in M$, then $|w_y - h| \le \varepsilon/2 < \varepsilon$ gives $w \in U_\varepsilon(p)$.
If $w \in S$, then $w_x \ne \tfrac14$, since otherwise by 4 the square $U_\delta(w)$ would contain
a point of $S$ with first coordinate less than $\tfrac14$; likewise $w_x \ne \tfrac34$. Thus
$\tfrac14 < w_x < \tfrac34$ and $w \in U_\varepsilon(p)$.

*Case $p \in S$.* By 3 with $r = \varepsilon/2 < p_y$, the closure $\overline{U_{\varepsilon/2}(p)}$
lies in the closed set $C$. If $w$ were a corner, then since $p_y - \varepsilon/2 > 0$, the
neighbourhood $U_\delta(w)$ would contain all points of $S$ in a nonempty open box inside $(0, 1)^2$
of height strictly below $p_y - \varepsilon/2$, hence by 4 a point of $S$ outside $C$. If $w$ were
in $M$, then since $0 < w_y < 1$, the strip $U_\delta(w)$ would contain all points of $S$ in a
nonempty open box inside $(\tfrac58, \tfrac34) \times (0, 1)$ when $p_x \le \tfrac12$ and inside
$(\tfrac14, \tfrac38) \times (0, 1)$ when $p_x > \tfrac12$, hence by 4 a point $q \in S$ with
$|q_x - p_x| > \tfrac18 \ge \varepsilon/2$, so $q \notin C$. Therefore $w \in S \cap C$, which
gives $|w_x - p_x| \le \varepsilon/2 < \varepsilon$ and $|w_y - p_y| \le \varepsilon/2 < \varepsilon$,
so $w \in U_\varepsilon(p)$. $\blacksquare$
