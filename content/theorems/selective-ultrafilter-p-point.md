---
name: Selective ultrafilters are P-points of the remainder
kind: general
status: lean
lean: TopologyByExample.UltrafilterProperties.IsSelective.isPPoint
references:
- source: blass-rupprecht-ultrafilters
  locator: Definition 30 and the following discussion, pp. 16–17
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

Every free [selective ultrafilter](selective-ultrafilter-finite-partitions.md) on $\mathbb{N}$ is a P-point of the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\mathbb{N}^*$: every countable intersection of its neighbourhoods in $\mathbb{N}^*$ is again a neighbourhood.

## Proof

Let $p \in \mathbb{N}^*$ be a free selective ultrafilter, and let $\mathcal{S}$ be a countable family of neighbourhoods of $p$ in $\mathbb{N}^*$. If $\mathcal{S}$ is empty, its intersection is $\mathbb{N}^*$, which is a neighbourhood of $p$.

Otherwise, enumerate $\mathcal{S}$ as $(S_n)_{n \in \mathbb{N}}$, repeating entries if $\mathcal{S}$ is finite. The sets $A^* = \{q \in \mathbb{N}^* : A \in q\}$ for $A \subseteq \mathbb{N}$ form a base of clopen sets for $\mathbb{N}^*$, so for each $n \in \mathbb{N}$ there is a set $A_n \in p$ with $A_n^* \subseteq S_n$. By the pseudointersection step in the proof of [selectivity and finite partition properties](selective-ultrafilter-finite-partitions.md), selectivity yields a member $H \in p$ such that $H \setminus A_n$ is finite for every $n \in \mathbb{N}$.

For any $q \in H^*$ and any $n \in \mathbb{N}$, since $q$ is a free ultrafilter it contains no finite set, so $\mathbb{N} \setminus (H \setminus A_n) \in q$; intersecting with $H \in q$ gives $H \cap A_n \in q$ and hence $A_n \in q$. Thus $H^* \subseteq A_n^* \subseteq S_n$ for all $n \in \mathbb{N}$, so the open neighbourhood $H^*$ of $p$ is contained in $\bigcap \mathcal{S}$. $\blacksquare$
