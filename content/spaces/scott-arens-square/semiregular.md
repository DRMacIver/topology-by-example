---
value: true
status: lean
lean: TopologyByExample.ScottArensSquare.instSemiregularSpace
---
We use the notation of the definition of the space. We show that every point $p$ and open set
$U \ni p$ admit a regular open set $V$ with $p \in V \subseteq U$; then the regular open sets form
a base and the space is [semiregular](../../properties/semiregular.md).

We first collect four facts.

1. *The height is continuous*, since every $U_\varepsilon(q)$ lies within $\varepsilon$ of $q_y$.
   So the closure of a set lying in a closed band $\{p : |p_y - c| \le r\}$ lies in the band.
2. *The sets $\{p : p_x < \tfrac14\}$, $\{p : p_x < \tfrac34\}$, $\{p : p_x > \tfrac14\}$ and
   $\{p : p_x > \tfrac34\}$ are open*: each contains a basic neighbourhood of each of its points
   (a corner it contains together with $U_1$ of it, a point of $M$ together with its strips,
   which lie in $\tfrac14 < x < \tfrac34$, and a point of $S$ together with a small square). So
   the sets defined by $p_x \ge \tfrac14$, $p_x \ge \tfrac34$, $p_x \le \tfrac14$ and
   $p_x \le \tfrac34$ are closed.
3. *Let $s \in S$ and $0 < r < s_y$. The set $C$ of points $q$ with $|q_y - s_y| \le r$ and either
   $q \in M$ or $|q_x - s_x| \le r$ is closed.* Let $q \notin C$. If $|q_y - s_y| > r$, the set of
   points with this property is an open neighbourhood of $q$ missing $C$, by 1. Otherwise
   $q_y \ge s_y - r > 0$, so $q$ is not a corner, and $q \notin M$, so $q \in S$ with
   $|q_x - s_x| > r$; then $U_\delta(q)$ with $\delta = |q_x - s_x| - r$ misses $C$, since its
   points lie in $S$ at horizontal distance more than $r$ from $s$.
4. *Every open box $(a, b) \times (c, d)$ inside the unit square contains a point of $S$*: choose
   a rational $q \in (a, b)$ other than $\tfrac12$ and some $r \in Q_q \cap (c, d)$, which exists
   since $Q_q$ is dense in $(0, 1)$.

Now let $p \in X$ and $U \ni p$ be open. Choose $\varepsilon \le \tfrac18$ with
$U_\varepsilon(p) \subseteq U$, and if $p \in S$ also $\varepsilon < p_y$. Let
$V = \operatorname{int} \overline{U_{\varepsilon/2}(p)}$. The interior of a closure is regular
open, and $p \in U_{\varepsilon/2}(p) \subseteq V$ since $U_{\varepsilon/2}(p)$ is open. We show
$V \subseteq U_\varepsilon(p)$. Let $w \in V$; then $w \in \overline{U_{\varepsilon/2}(p)}$, and
some $U_\delta(w)$ lies in $\overline{U_{\varepsilon/2}(p)}$.

*Case $p = L$.* By 1 and 2, $\overline{U_{\varepsilon/2}(L)}$ lies in the closed set of points $q$ with
$q_x \le \tfrac14$ and $|q_y| \le \varepsilon/2$. So $w \ne R$, and if $w = L$ we are done.
Otherwise $w \in S$ with $w_x \le \tfrac14$ and $w_y \le \varepsilon/2 < \varepsilon$. If
$w_x = \tfrac14$, then $U_\delta(w)$ contains, by 4, a point $q \in S$ with $q_x > \tfrac14$, which is
not in the closure; so $w_x < \tfrac14$ and $w \in U_\varepsilon(L)$.

*Case $p = R$.* In the same way $\overline{U_{\varepsilon/2}(R)}$ lies in the closed set of points $q$
with $q_x \ge \tfrac34$ and $|q_y| \le \varepsilon/2$. So $w \ne L$, and if $w = R$ we are done.
Otherwise $w \in S$ with $w_x \ge \tfrac34$ and $w_y \le \varepsilon/2 < \varepsilon$. If
$w_x = \tfrac34$, then $U_\delta(w)$ contains, by 4, a point $q \in S$ with $q_x < \tfrac34$, which is
not in the closure; so $w_x > \tfrac34$ and $w \in U_\varepsilon(R)$.

*Case $p \in M$.* By 1 and 2, $\overline{U_{\varepsilon/2}(p)}$ lies in the closed set of points $q$
with $\tfrac14 \le q_x \le \tfrac34$ and $|q_y - p_y| \le \varepsilon/2$. So $w$ is not a corner. If
$w \in M$, then $w \in U_\varepsilon(p)$. If $w \in S$, then $w_x \ne \tfrac14$, since otherwise
$U_\delta(w)$ would contain, by 4, a point $q \in S$ with $q_x < \tfrac14$; likewise
$w_x \ne \tfrac34$. So $\tfrac14 < w_x < \tfrac34$ and $w \in U_\varepsilon(p)$.

*Case $p \in S$.* By 3, with $r = \varepsilon/2 < p_y$, the closure of $U_{\varepsilon/2}(p)$
lies in the closed set $C$. If $w$ were a corner, $U_\delta(w)$ would contain, by 4 (since
$p_y - \varepsilon/2 > 0$), a point of $S$ of height less than $p_y - \varepsilon/2$, which is not in
$C$. If $w$ were in $M$, its strip $U_\delta(w)$ would contain, by 4, a point $q \in S$ with
$\tfrac58 < q_x < \tfrac34$ if $p_x \le \tfrac12$, and with $\tfrac14 < q_x < \tfrac38$ otherwise;
then $|q_x - p_x| > \tfrac18 \ge \varepsilon/2$, so $q \notin C$. So $w \in S \cap C$, which gives
$|w_x - p_x| \le \varepsilon/2 < \varepsilon$ and $|w_y - p_y| \le \varepsilon/2 < \varepsilon$, and
$w \in U_\varepsilon(p)$.
$\blacksquare$
