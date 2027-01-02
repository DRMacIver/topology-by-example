---
name: Compact sets are finite
order: 3
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.finite_of_isCompact
---
## Statement

Every compact subset of $Y$ is finite.

## Proof

Suppose that $K_0\subseteq Y$ is compact and infinite. By Step 1 in the proof of the result on [displacements](finite-displacements.md), which does not use that $F$ is nonempty, there is a sequence $(x_n)$ of distinct points of $K_0$ such that for every $A\subseteq\mathbb N$ there is a clopen set $C_A$ of the group topology with $x_n\in C_A$ if and only if $n\in A$.

*The closure $N$ of $\{x_n:n\in\mathbb N\}$ in the group topology has empty interior.* Otherwise the interior contains some $x_n$. Let $C=C_{\{n\}}$. The open set $C\setminus\{x_n\}$ contains none of the $x_m$, so it does not meet $N$. Hence $N\cap C=\{x_n\}$, and $x_n$ is an isolated point of $Y$ in the group topology. This contradicts (F) in the [definition](../index.md).

*Limits.* Let $v$ be an [ultrafilter](../../../glossary/filter-and-ultrafilter.md) on $\mathbb N$. As $K_0$ is compact, there is $k_v\in K_0$ such that $\{n:x_n\in U\}\in v$ for every open set $U$ of the space with $k_v\in U$. We show that this holds also for every set $U$ that is open in the group topology and contains $k_v$. The set $N\setminus U$ is closed and has empty interior in the group topology, so it is
closed in the space. It does not contain $k_v$. Hence $\{n:x_n\notin N\setminus U\}\in v$, and this is the set $\{n:x_n\in U\}$.

*Conclusion.* Let $v\ne v'$ be ultrafilters on $\mathbb N$, and let $A\in v$ with $\mathbb N\setminus A\in v'$. Then $k_v\in C_A$ and $k_{v'}\notin C_A$, since $C_A$ is clopen in the group topology. So $k_v\ne k_{v'}$. But there are $2^{2^{\aleph_0}}$ ultrafilters on $\mathbb N$, and $|Y|\le|K|=2^{\aleph_0}$. This is a contradiction. $\blacksquare$
