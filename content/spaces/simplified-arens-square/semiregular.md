---
value: true
status: lean
lean: TopologyByExample.SimplifiedArensSquare.instSemiregularSpace
---
We show that every point $p$ and open set $U \ni p$ admit a regular open set $V$ with
$p \in V \subseteq U$; then the regular open sets form a base and the space is
[semiregular](../../properties/semiregular.md).

We use three closed sets. The height $p \mapsto p_y$ is continuous (every $U_\varepsilon(q)$ lies
within $\varepsilon$ of $q_y$), so closed horizontal bands are closed. The set of points with
$p_x \le \tfrac12$ is closed: its complement contains $U_1(R)$ and, around each of its points of
$S$, a small square. Likewise the set of points with $p_x \ge \tfrac12$ is closed. Finally, for
$s \in S$ and $0 < r < s_y$, the set $C$ of points within distance $r$ of $s$ (in the maximum
metric) is closed: a point of $S$ outside $C$ has a small square around it outside $C$, and for a
corner $q$ the neighbourhood $U_{s_y - r}(q)$ lies below height $s_y - r$, so outside $C$.

Choose $\varepsilon > 0$ with $U_\varepsilon(p) \subseteq U$, and if $p \in S$ also
$\varepsilon < p_y$. Let $V = \operatorname{int} \overline{U_{\varepsilon/2}(p)}$. It is regular
open, being the interior of a closure, and $p \in U_{\varepsilon/2}(p) \subseteq V$. We show
$V \subseteq U_\varepsilon(p)$. Let $w \in V$, so that $w \in \overline{U_{\varepsilon/2}(p)}$ and
some $U_\delta(w)$ lies in $\overline{U_{\varepsilon/2}(p)}$.

*Case $p = L$.* The closure lies in the closed set of points with $x \le \tfrac12$ and
$y \le \varepsilon/2$. So $w \ne R$, and if $w = L$ we are done. Otherwise $w \in S$, with
$w_x \le \tfrac12$ and $w_y \le \varepsilon/2 < \varepsilon$. If $w_x = \tfrac12$, the
neighbourhood $U_\delta(w)$ contains points of $S$ with $x > \tfrac12$, which are not in the
closure; so $w_x < \tfrac12$ and $w \in U_\varepsilon(L)$.

*Case $p = R$.* In the same way the closure lies in the closed set of points with
$x \ge \tfrac12$ and $y \le \varepsilon/2$; so $w \ne L$, and if $w = R$ we are done. Otherwise
$w \in S$, with $w_x \ge \tfrac12$ and $w_y \le \varepsilon/2 < \varepsilon$. If $w_x = \tfrac12$, then $U_\delta(w)$
contains points of $S$ with $x < \tfrac12$, which are not in the closure; so $w_x > \tfrac12$ and
$w \in U_\varepsilon(R)$.

*Case $p \in S$.* The closure lies in the closed set $C$ for $r = \varepsilon/2 < p_y$. So $w$ is
within $\varepsilon/2$ of $p$ in both coordinates; in particular $w_y > 0$, so $w \in S$, and
$w \in U_\varepsilon(p)$. $\blacksquare$
