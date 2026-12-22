---
value: false
status: lean
lean: TopologyByExample.CantorSpike.not_countablyMetacompactSpace
---
## Proof

Enumerate $D = \{d_n : n \in \mathbb{N}\}$ and cover the space by the countable open family consisting of $U_n = \{d_n\} \cup (C \setminus D) \cup \{s_{d_n,k} : k \in \mathbb{N}\}$ together with the complement of $D$. In any open refinement, each $d_n$ belongs to a member containing $V_n \setminus D$ for an open neighbourhood $V_n$ of $d_n$ in $C$; by the Baire category theorem in $C$, the dense open sets $\bigcup_{m \ge n} V_m$ intersect in a nonempty set outside $D$, whose points lie in infinitely many members of the refinement. $\blacksquare$
