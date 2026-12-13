---
property: countable-tightness
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.FamilyMainClosures.cocountable_not_countablyTightSpace
---
Pick any point $x \in X$ and let $A = X \setminus \{x\}$. Since $X$ is uncountable, $A$ is
uncountable and therefore its closure is $X$, so $x \in \overline{A}$. Every countable subset
$C \subseteq A$ is closed in the cocountable topology, so $\overline{C} = C \not\ni x$. $\blacksquare$
