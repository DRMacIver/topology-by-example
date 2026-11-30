---
value: false
status: lean
lean: TopologyByExample.CircleTwoOrigins.not_semiregularSpace
---
We show that every regular open set $V$ containing $a$ contains $b$. Then the open set
$X \setminus \{b\}$, a neighbourhood of $a$, contains no regular open set containing $a$, and
the regular open sets do not form a base.

Since $V$ is open and contains $a$, it contains $\{a\} \cup \{e^{it} : 0 < |t| < \varepsilon\}$ for
some $\varepsilon > 0$. Every neighbourhood of $b$ contains a set
$\{b\} \cup \{e^{it} : 0 < |t| < \delta\}$, which meets $V$, so $b \in \overline{V}$. Hence the
open set $W = \{b\} \cup \{e^{it} : 0 < |t| < \varepsilon\}$ lies in $\overline{V}$, and
$b \in W \subseteq \operatorname{int} \overline{V} = V$. $\blacksquare$
