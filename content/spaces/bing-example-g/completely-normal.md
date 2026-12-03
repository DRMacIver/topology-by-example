---
value: true
status: lean
lean: instance
---
Let $S, T \subseteq X$ be separated sets, so $\overline{S} \cap T = \emptyset$ and $S \cap \overline{T} = \emptyset$. Set $E = \{r \in \mathbb{R} : x_r \in S\} \in P$. Every $x_r \in S \cap M$ has $r \in E$ and thus lies in $C^+(E)$; every $x_r \in T \cap M$ has $x_r \notin S$ (since $S \cap T = \emptyset$), hence $r \notin E$, and thus lies in $C^-(E)$.

Define
$$U = \bigl(C^+(E) \setminus \overline{T}\bigr) \cup (S \setminus M), \qquad V = \bigl(C^-(E) \setminus \overline{S}\bigr) \cup (T \setminus M).$$
Both $U$ and $V$ are open in $X$: the cylinders $C^+(E)$ and $C^-(E)$ are open, subtracting closed sets leaves open sets, and $S \setminus M$ and $T \setminus M$ consist of isolated points. We have $S \subseteq U$ because $S \cap M \subseteq C^+(E) \setminus \overline{T}$ (since $S \cap \overline{T} = \emptyset$), and symmetrically $T \subseteq V$. Finally $U \cap V = \emptyset$: $C^+(E)$ and $C^-(E)$ are disjoint, $C^+(E) \setminus \overline{T}$ misses $T \setminus M$ (as $T \subseteq \overline{T}$), $S \setminus M$ misses $C^-(E) \setminus \overline{S}$ (as $S \subseteq \overline{S}$), and $(S \setminus M) \cap (T \setminus M) = \emptyset$ (as $S \cap T = \emptyset$). Thus $X$ is completely normal. $\blacksquare$
