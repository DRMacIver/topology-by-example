---
value: false
status: lean
lean: TopologyByExample.RigidTreeRefinement.not_semiregular
---
*Neighbourhoods of the root.* Let $U$ be open with $\varnothing \in U$, and let $V$ be an open
neighbourhood of $\varnothing$ in the rigid tree layer with $V \setminus L \subseteq U$. Then
$V \subseteq \overline{U}$. Points of $V \setminus L$ lie in $U$. If $x \in V \cap L$ and $W$ is an
open set containing $x$, then $W$ and $V$ both contain $xd$ for $u_x$-almost all letters $d$; such a
two-letter word $xd$ lies in $V \setminus L \subseteq U$, so $W$ meets $U$. Since $V$ is open in the
layer, it is open here, so $V \subseteq \operatorname{int} \overline{U}$. And $V$ contains one-letter
words, since it contains $d$ for $u_\varnothing$-almost all $d$.

*Failure of semiregularity.* The first level $L$ is closed: a nonempty word outside $L$ has no
children in $L$, and $T \setminus L$ satisfies the condition at the root with $V = T$. So
$T \setminus L$ is an open neighbourhood of $\varnothing$. If $U \subseteq T \setminus L$ were a
regular open set containing $\varnothing$, then $U = \operatorname{int} \overline{U}$ would contain a
one-letter word by the first part. So no regular open neighbourhood of $\varnothing$ lies in
$T \setminus L$, and the regular open sets do not form a base. $\blacksquare$
