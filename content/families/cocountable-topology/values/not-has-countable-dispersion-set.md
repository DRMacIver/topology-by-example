---
property: has-countable-dispersion-set
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.FamilyMainClosures.cocountable_not_hasCountableDispersionSet
---
Let $D \subseteq X$ be countable. Since $X$ is uncountable, $X \setminus D$ is uncountable and
hence contains at least two points. Any two nonempty open sets $U$ and $V$ have countable
complements, so $D \cup (X \setminus U) \cup (X \setminus V)$ is countable and cannot cover $X$;
thus $(X \setminus D) \cap U \cap V \neq \emptyset$. Hence $X \setminus D$ is connected and not
totally disconnected. $\blacksquare$
