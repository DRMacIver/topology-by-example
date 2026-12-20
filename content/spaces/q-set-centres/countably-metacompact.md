---
value: true
status: lean
lean: TopologyByExample.QSetCentres.countablyMetacompact
lean_proof: TopologyByExample.QSetCentres.countablyMetacompact required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
---
Use the [open envelope criterion](../../theorems/countably-metacompact-open-envelopes-converse.md).
Let $(F_n)$ be a decreasing sequence of closed sets with empty
intersection. Write $\pi(b_i)=\pi(c_i)=i$. The map $\pi$ is continuous
by the definition of the topology. If $b_i\in F_n$ then $c_i\in F_n$,
since every open neighbourhood of $c_i$ contains $b_i$. Hence
$\pi(F_n)=\{i:c_i\in F_n\}$, and these projections have empty
intersection.

By the [relative $G_\delta$ theorem](../../theorems/cantor-subsets-relative-gdelta.md)
write $\pi(F_n)=\bigcap_m G_{n,m}$ with $G_{n,m}$ open in $Q$.
List the pairs $(n,m)$ in order of increasing sum, starting at
position $0$. At the position $k$ of $(n,m)$ put
$U_k=\pi^{-1}(G_{n,m})$. Since $k\ge n$, the open set $U_k$ contains
$F_n$ and hence $F_k$. The intersection of all the $U_k$ is empty,
as required. $\blacksquare$
