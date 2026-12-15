---
value: true
status: lean
lean: TopologyByExample.SpineOfQuadrants.semiHausdorffSpace
---
Let $x, y \in Z$ be distinct points. Whenever $x$ and $y$ have disjoint open neighbourhoods $U$ and
$V$, the set $\operatorname{int} \overline{U}$ is regular open, contains $x$, and omits $y$.

Define the projection $\pi : Z \to I$ by $\pi(t) = t$ on $I$ and $\pi(q) = a_k$ on $Q_k$. Then
$\pi$ is continuous: for any open $U \subseteq I$, $\pi^{-1}(U)$ has trace $U$ on $I$, trace
$Q_k$ or $\emptyset$ on each $Q_k$, and if $0 \in U$ then $[0, \varepsilon) \subseteq U$ gives
$Q_k \subseteq \pi^{-1}(U)$ whenever $a_k < \varepsilon$.

- *Case $\pi(x) \ne \pi(y)$.* Separate $\pi(x)$ and $\pi(y)$ by disjoint open sets in $I$ and pull
  them back along $\pi$ to obtain disjoint open neighbourhoods of $x$ and $y$.
- *Case $\pi(x) = \pi(y)$.* Then both $x$ and $y$ lie in the same copy $Q_k$. If
  $\{x, y\} \ne \{c_k, r_k\}$, then $x$ and $y$ have disjoint open neighbourhoods $U_1, U_2$ in
  $Q_k$. Any open set $U \subseteq Q_k$ omitting $o_k$ is open in $Z$, while an open set
  $U \subseteq Q_k$ containing $o_k$ extends to an open set $U \cup J$ in $Z$ where $J \subseteq I$
  is an open interval around $a_k$ containing neither $0$ nor any other $a_j$ ($j \ne k$). Thus $x$
  and $y$ have disjoint open neighbourhoods in $Z$.
- *Case $\{x, y\} = \{c_k, r_k\}$.* The basic neighbourhood $U_1 = \{c_k\} \cup \{x > 1\}$ of $c_k$
  in $Q_k$ omits $o_k$, so it is open in $Z$. Because $Q_k$ is closed in $Z$,
  $\overline{U_1}^Z = \overline{U_1}^{Q_k} \subseteq Q_k \setminus \{o_k\}$ (the neighbourhood
  $\{x < 1\}$ of $o_k$ in $Q_k$ misses $U_1$). Since $Q_k \setminus \{o_k\}$ is open in $Z$,
  $\operatorname{int}_Z \overline{U_1}^Z = \operatorname{int}_{Q_k} \overline{U_1}^{Q_k} = U_1$.
  Thus $U_1$ is regular open in $Z$, contains $c_k$, and omits $r_k$. Symmetrically,
  $V_1 = \{r_k\} \cup \{y > 1\}$ is regular open in $Z$, contains $r_k$, and omits $c_k$.

Hence $Z$ is [semi-Hausdorff](../../properties/semi-hausdorff.md). $\blacksquare$
