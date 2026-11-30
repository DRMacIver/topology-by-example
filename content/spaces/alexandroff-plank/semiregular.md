---
value: true
status: lean
lean: TopologyByExample.AlexandroffPlank.semiregularSpace
---
A set $R$ is *regular open* if it is the interior of its closure. Let $z \in W$ with $W$ open in
$X$; we find a regular open set $R$ with $z \in R \subseteq W$. Closures and interiors below are
taken in $X$.

*Case $z \ne c$.* The set $W \setminus \{c\}$ is a neighbourhood of $z$ in $P$. The space $P$ is
compact Hausdorff, hence regular, so there is a set $F$, closed in $P$, that is a neighbourhood of
$z$ in $P$ and lies in $W \setminus \{c\}$. Then $F$ is closed in $X$, as the topology of $X$ is
finer, and a neighbourhood of $z$ in $X$, as $z \ne c$. Let
$R = \operatorname{int} \overline{\operatorname{int} F}$. The interior of the closure of any set is
regular open, since $\operatorname{int} \overline{\operatorname{int} \overline{A}} = \operatorname{int} \overline{A}$
for every set $A$. Now $z \in \operatorname{int} F \subseteq R$, and
$R \subseteq \overline{\operatorname{int} F} \subseteq F \subseteq W$, as $F$ is closed.

*Case $z = c$.* Then $W$ contains some $U = U(\alpha, n)$, and we show that $U$ is regular open.
As $U$ is open, $U \subseteq \operatorname{int} \overline{U}$. Conversely, let
$$A = \{(s, y) : \alpha < s \le \omega_1,\ 0 \le y \le 1/n\}.$$
It is closed in $P$, as $\{s : \alpha < s \le \omega_1\}$ is closed in $[0, \omega_1]$ (its
complement $[0, \alpha]$ is open), so it is closed in $X$, and it contains $U$; hence
$\overline{U} \subseteq A$. Let $u = (s, y) \in \operatorname{int} \overline{U}$ with $u \ne c$.
Then $A$ is a neighbourhood of $u$ in $X$, hence in $P$, so the set of $t \in J$ with
$(s, t) \in A$ is a neighbourhood of $y$ in $J$. If $y = 0$, this neighbourhood contains some
$t < 0$, and if $y = 1/n$, some $t > 1/n$ (here $1/n < 1$); neither has $(s, t) \in A$. So
$0 < y < 1/n$, and $\alpha < s$ since $u \in A$; thus $u \in U$. Hence
$\operatorname{int} \overline{U} = U$. $\blacksquare$

The bound $n \ge 2$ matters here: the set $\{c\} \cup \{(s, y) : \alpha < s \le \omega_1,\ 0 < y < 1\}$
is open, but the interior of its closure also contains the points $(s, 1)$ with $\alpha < s$.
