---
name: Pseudocompact topological groups satisfy the countable chain condition
kind: implication
hypotheses: [admits-topological-group-structure, pseudocompact]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.GroupCellularity.ccc_of_pseudocompact
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Fix a compatible group structure on $G$. We first show that finitely many
left translates of any identity neighbourhood $W$ cover $G$. Otherwise
choose $x_n$ recursively outside all $x_m W$ for $m<n$. Choose open
identity neighbourhoods $D,V$ with $DD^{-1}\subseteq V$ and
$V^{-1}V\subseteq W$. Every $zD$ meets at most one $x_n D$. Indeed,
such a meeting gives $z^{-1}x_n\in DD^{-1}$, so two meetings for $m<n$
would give $x_m^{-1}x_n\in W$. This infinite locally finite family of
nonempty opens is impossible. By complete regularity we could choose
a continuous real function equal to $n$ at $x_n$ and zero off $x_nD$.
Their locally finite sum would be continuous and unbounded.
By translation, every nonempty open set also has finitely many left
translates covering $G$.

Now let $(O_i)$ be a disjoint family of nonempty open sets. Choose
nonempty open $U_i$ and identity neighbourhoods $W_i$ with
$U_iW_i\subseteq O_i$. Group the indices by the number $k$ of left
translates of $U_i$ chosen to cover $G$.

Take a finite set $S$ of indices in one group. Choose an open identity
neighbourhood $D$ with $D^{-1}D\subseteq\bigcap_{i\in S} W_i$. Cover
$G$ by the least possible number $N$ of left translates of $D$.
Let $m_i$ count the translates in this cover meeting $U_i$.
They cover $U_i$, so translating this subfamily by each of the $k$
chosen elements covers $G$. Hence $N\le k m_i$.
Moreover, any translate meeting $U_i$ lies in
$U_iD^{-1}D\subseteq O_i$. Disjointness therefore gives
$$|S|N\le k\sum_{i\in S}m_i\le kN.$$
Since $N>0$, each group has at most $k$ indices. There are only countably
many groups. $\blacksquare$
