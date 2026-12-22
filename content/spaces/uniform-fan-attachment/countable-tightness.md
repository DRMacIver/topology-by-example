---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_countablyTightSpace
---
Fix $a\in A$ and let $S=A\setminus\{a\}$. By the definition of the topology, every open neighbourhood $U$ of $a$
has $U\cap A\in\mathcal F$, and $S\in\mathcal F$ because it is cocountable, so $U$ meets $S$. Hence
$a\in\overline S$. Now let $C\subseteq S$ be countable. The set $A\setminus C$ is cocountable in $A$, hence a
member of $\mathcal F$, and its trace on $D$ is empty, so it is an open neighbourhood of $a$ missing $C$. Thus
$a\notin\overline C$ for every countable $C\subseteq S$, and the space is not countably tight. $\blacksquare$
