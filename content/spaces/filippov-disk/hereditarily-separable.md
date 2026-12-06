---
value: true
status: lean
lean: TopologyByExample.CompactHausdorff.filippovDisk_hereditarilySeparable
lean_proof: TopologyByExample.CompactHausdorff.filippovDisk_hereditarilySeparable required_pos_ch
---
Let $A \subseteq F(L)$ be any subspace. The part $A_0 = A \cap \pi^{-1}(\overline{D} \setminus L)$ embeds into the second-countable space $\overline{D} \setminus L$ and is therefore separable. For $A_1 = A \cap \pi^{-1}(L)$, put $B = \pi(A_1) \subseteq L$. Fix a countable basis $\{I_m : m \in \mathbb{N}\}$ of nonempty open arcs in $S^1$ and a countable sequence of positive radii $r_k = 1/(k + 1)$. For each $(m, k)$, the set
$$
\operatorname{Bad}(B, I_m, r_k) = \{p \in B : \text{no } q \in B \setminus \{p\} \text{ satisfies } |q - p| < r_k \text{ and } (q - p)/|q - p| \in I_m\}
$$
is nowhere dense in $D$: inside any nonempty open ball $W \subseteq D$ of diameter less than $r_k$, if $W$ meets $\operatorname{Bad}(B, I_m, r_k)$ at $p$, then the nonempty open sector $W \cap \{q \ne p : (q - p)/|q - p| \in I_m\}$ is disjoint from $B$.

Because $L$ is a Luzin set, $B_{\text{bad}} = B \cap \bigcup_{m, k} \operatorname{Bad}(B, I_m, r_k)$ is countable. Choose a countable dense subset $E \subseteq B$ in the Euclidean topology on $D$, lift each $e \in E$ to one point of $A_1 \cap \pi^{-1}(\{e\})$, and for each $p \in B_{\text{bad}}$ add a countable dense subset of the second-countable circle subspace $A_1 \cap \pi^{-1}(\{p\})$. The resulting countable subset $C \subseteq A_1$ is dense in $A_1$: every point over $B_{\text{bad}}$ is approximated within its fibre, while for any $(p, \omega) \in A_1$ with $p \notin B_{\text{bad}}$, every basic open sector $U(p, I_m, r_k)$ around $(p, \omega)$ projects onto a nonempty open wedge in $D$ meeting $B$ and hence meeting $E$, whose lift lies in $C \cap U(p, I_m, r_k)$. Combining $C$ with a countable dense subset of $A_0$ shows that $A$ is separable. $\blacksquare$
