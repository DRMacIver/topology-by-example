---
name: 'Expanding decreasing families of tips'
order: 9
status: lean
lean: TopologyByExample.PsiPartitions.Data.countablyParacompactSpace_iff
---
## Statement

The space $\Psi(\mathcal A)$ is
[countably paracompact](../../../properties/countably-paracompact.md)
if and only if the following holds. For each decreasing sequence
$(S_n)$ of subsets of $I$ with empty intersection there are sets
$Z_n\subseteq\mathbb N$ such that
$$
\begin{aligned}
i\in S_n&\implies A_i\setminus Z_n\text{ is finite},\\
\text{for each }i&\text{ there is an }n\text{ with }A_i\cap Z_n
\text{ finite}.
\end{aligned}
$$

## Proof

*Sufficiency.* Use the
[closed sequence criterion](../../../theorems/countably-paracompact-closed-sequence-criterion.md).
Let $(F_n)$ be decreasing closed sets with empty intersection.
Take $S_n=\{i:p_i\in F_n\}$ and choose $Z_n$ as above. Set
$$
U_n=F_n\cup\{k\in Z_n:k\ge n\}.
$$
These sets are open by the first condition. Each natural number
eventually lies outside $U_n$, hence outside its closure. Given
$i$, take $n$ from the second condition. Since $A_i$ is infinite,
$i\notin S_n$. Thus $p_i$ misses $F_n$ and by the
[closure criterion](closure.md) also misses $\overline{Z_n}$,
so $p_i\notin\overline{U_n}$.

*Necessity.* Apply the closed sequence criterion to the
[closed sets of tips](tips.md) with labels in $S_n$. Take open
expansions $U_n$ whose closures have empty intersection. Then
$Z_n=U_n\cap\mathbb N$ works. Indeed $U_n$ contains almost all of
$A_i$ when $i\in S_n$, and for each $i$ some $\overline{U_n}$
misses $p_i$, forcing $A_i\cap Z_n$ to be finite. $\blacksquare$
