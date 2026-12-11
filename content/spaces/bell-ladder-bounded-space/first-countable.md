---
value: true
status: lean
lean: TopologyByExample.BellLadder.instFirstCountableTopology
---
Let $y \in X$ be bounded at $\alpha < \omega_1$. Let $L$ be the set of coordinates in $D$ together with the coordinates
$(\beta, t)$ with $\beta \le \alpha$. It is countable, since $\alpha$ is a countable ordinal and there are countably
many finite subsets of $D$. For a finite $E \subseteq L$ put
$$V_E = \{z \in X : z(i) = y(i) \text{ for all } i \in E\}.$$
The sets $V_E$ are countably many open neighbourhoods of $y$. We show that every neighbourhood of $y$ contains one of them.

*Claim: for each coordinate $j = (\beta, t)$ with $\beta > \alpha$ there is a finite $E_j \subseteq L$ such that $z(j) = y(j)$ for all
$z \in V_{E_j}$.* Here $y(j) = 0$ since $y$ is bounded at $\alpha$. Let $f$ be the function that agrees with $f_y$ off
$D_\beta$ and has pattern $t$ at level $\beta$. By Fact 2 it has some pattern $s$ at level $\alpha$. Let $E_j$
consist of the coordinate $(\alpha, s)$ and the points of $D$ in the finite set $D_\alpha \setminus D_\beta$. Let
$z \in V_{E_j}$ and suppose that $z(j) = 1$. Since $z \in K$, $f_z$ has pattern $t$ at level $\beta$ by Fact 3(1), so
$f_z = f$ on $D_\beta$. On $D_\alpha \setminus D_\beta$, $f_z$ agrees with $f_y = f$, since $z \in V_{E_j}$. Hence
$f_z$ has pattern $s$ at level $\alpha$, and by Fact 3(2) $z$ is positive at $(\alpha, s)$. But $z$ agrees with $y$ at
$(\alpha, s)$, where $y$ has coordinate $0$. This contradiction proves the claim.

Now let $U$ be a neighbourhood of $y$ in $X$. It contains a set $\{z \in X : z(j) = y(j)\ \text{for}\ j \in J\}$ with $J$ finite.
Put $E = \bigcup_{j \in J} E_j$, where $E_j = \{j\}$ if $j \in L$. Then $V_E \subseteq U$. So $\{V_E\}$ is a countable
neighbourhood base at $y$. $\blacksquare$
