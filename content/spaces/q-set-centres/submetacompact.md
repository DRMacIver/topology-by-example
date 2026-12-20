---
value: false
status: lean
lean: TopologyByExample.QSetCentres.not_submetacompact
---
Cover the space by the sets $\{b_j:j\in Q\}\cup\{c_i\}$ for $i\in Q$.
Given an open refinement, choose a member $W_i$ containing each $c_i$.
These members are distinct since each contains only one centre.

Fix a countable base for $Q$, obtained by restricting the cylinders
in Cantor space. Since $W_i$ contains $b_i$, choose a basis member
$B_i$ containing $i$ with $b_j\in W_i$ for every $j\in B_i$.
If $b_i$ lies in only finitely many members of the refinement, there
are only finitely many $j$ with $B_j=B_i$, since $b_i$ belongs to
every such $W_j$. There are only countably many possible $B_i$,
so only countably many base points have finite order. A sequence
of refinements can therefore give finite order at only countably
many base points, whereas $Q$ is uncountable. $\blacksquare$
