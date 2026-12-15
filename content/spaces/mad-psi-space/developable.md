---
value: true
status: lean
lean: TopologyByExample.SatX2.developable_psiSpace
---
Let $\mathcal{A}$ be the family and write the space as $\mathbb{N} \sqcup P$. For each $n$ take the cover consisting of the singletons $\{m\}$, $m \in \mathbb{N}$, together with the basic neighbourhoods $\{p_A\} \cup (A \setminus \{0, \dots, n-1\})$, one for each $A \in \mathcal{A}$; all of these are open. For $m \in \mathbb{N}$, the only members of the $n$th cover containing $m$ are $\{m\}$ and the neighbourhoods of the added points $p_A$ with $m \in A$ and $m \ge n$; once $n > m$ the star of $m$ is just $\{m\}$. The star of $p_A$ in the $n$th cover is the single set $\{p_A\} \cup (A \setminus \{0, \dots, n-1\})$, because no other member contains $p_A$, and these sets form a neighbourhood base at $p_A$ as $n$ varies. So the covers form a development. $\blacksquare$
