---
value: true
status: lean
lean: TopologyByExample.CocountableColumnSpace.semiregularSpace
---
We show that every open set $U$ contains, around each point $x \in U$, a regular open set.

*Column points.* For $(b, n) \in U$, the singleton $\{(b, n)\}$ is open, and its complement contains
all of $F$ and all of $D_b$ past $n$, so $\{(b, n)\}$ is clopen and therefore regular open.

*Base points.* For $a \in U \cap F$, let
$$W = (U \cap F) \cup \bigcup_{b \in U \cap F} (U \cap D_b).$$
Then $a \in W \subseteq U$ and $W$ is open, since $F \setminus W = F \setminus U$ is countable and
$W \cap D_b = U \cap D_b$ for each $b \in U \cap F$. Because $W$ is open,
$W \subseteq \operatorname{int} \overline{W}$.
Conversely, let $y \in \operatorname{int} \overline{W}$. If $y = (b, n) \in D$, then since
$\{(b, n)\}$ is open and meets $W$, we have $y \in W$. If $y = b \in F$, then
$\operatorname{int} \overline{W}$ is an open neighbourhood of $b$, so it contains some $(b, n)$ in
$D_b$; then $(b, n) \in \overline{W}$ implies $(b, n) \in W$, hence $b \in U \cap F$ and $b \in W$.
Thus $\operatorname{int} \overline{W} = W$, so $W$ is regular open. $\blacksquare$
