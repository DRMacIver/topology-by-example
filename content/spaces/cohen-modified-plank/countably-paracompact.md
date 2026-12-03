---
value: true
status: lean
lean: TopologyByExample.CohenModifiedPlank.countablyParacompactSpace
---
The [top edge](results/top-edge.md) $E$ is homeomorphic to $\omega_1$ and therefore countably compact, while its complement $X \setminus E$ consists of isolated points. Let $\mathcal{U}$ be a countable open cover of $X$. Since $E$ is countably compact, finitely many members $U_1, \dots, U_k \in \mathcal{U}$ cover $E$. Let $W = U_1 \cup \dots \cup U_k$, and set
$$\mathcal{V} = \{U_1, \dots, U_k\} \cup \{\{x\} : x \in X \setminus W\}.$$
Every point $x \in X \setminus W$ is isolated and lies in some member of $\mathcal{U}$, so $\mathcal{V}$ is an open refinement of $\mathcal{U}$ covering $X$. It is locally finite: every point of $W$ has the open neighbourhood $W$, which meets only the finitely many sets $U_1, \dots, U_k$, and every point $x \in X \setminus W$ has the open neighbourhood $\{x\}$, which meets only $\{x\}$. $\blacksquare$
