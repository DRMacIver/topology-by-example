---
name: 'Every nonempty crowded Polish space contains a dense $G_\delta$ copy of Baire space'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.exists_isEmbedding_baire_dense_gdelta
concerns:
  properties: [polish, has-isolated-point]
references:
- source: engelking
  locator: §4.3
- source: blass-2003-combinatorial-cardinal
  locator: §5
---
## Statement

Every nonempty [Polish](../properties/polish.md) space $P$ with [no isolated points](../properties/has-isolated-point.md) admits a topological embedding $e : \mathbb{N}^{\mathbb{N}} \to P$ whose range is a dense $G_\delta$ subset of $P$.

## Proof

Equip $P$ with a complete compatible metric $d$. First observe that every nonempty open subset $V \subseteq P$ and radius $r > 0$ admit a countably infinite pairwise disjoint family $(U_k)_{k \in \mathbb{N}}$ of nonempty bounded open sets with $\overline{U_k} \subseteq V$, $\operatorname{diam}(U_k) \le r$, and $V \subseteq \overline{\bigcup_{k \in \mathbb{N}} U_k}$. Indeed, pick $x_0 \in V$ and apply Zorn’s lemma to obtain a maximal pairwise disjoint family $\mathcal{M}$ of open balls $B(z, \varepsilon)$ with $z \in V \setminus \{x_0\}$, $0 < \varepsilon \le r / 4$, and $\overline{B(z, \varepsilon)} \subseteq V \setminus \{x_0\}$. Because $P$ is separable, $\mathcal{M}$ is countable. Maximality forces $V \setminus \{x_0\} \subseteq \overline{\bigcup \mathcal{M}}$; since $x_0$ is not isolated, $V \subseteq \overline{\bigcup \mathcal{M}}$ as well. If $\mathcal{M}$ were finite, $V \setminus \bigcup_{B \in \mathcal{M}} \overline{B}$ would be an open neighbourhood of $x_0$ meeting no member of $\mathcal{M}$, and since $x_0$ is not isolated it would contain a point $z \ne x_0$, contradicting $V \setminus \{x_0\} \subseteq \overline{\bigcup \mathcal{M}}$. Thus $\mathcal{M}$ is countably infinite and can be enumerated as $(U_k)_{k \in \mathbb{N}}$.

By recursion on $n \in \mathbb{N}$, construct for each finite sequence $w \in \mathbb{N}^n$ a nonempty open set $U(w) \subseteq P$ with $U(\emptyset) = P$ such that for every $w \in \mathbb{N}^n$, the children $(U(w^\frown k))_{k \in \mathbb{N}}$ are pairwise disjoint, bounded, of diameter at most $2^{-(n+1)}$, satisfy $\overline{U(w^\frown k)} \subseteq U(w)$, and satisfy $U(w) \subseteq \overline{\bigcup_{k \in \mathbb{N}} U(w^\frown k)}$. By induction on $n$, sets $U(w_1)$ and $U(w_2)$ at the same level with $w_1 \ne w_2$ are disjoint.

For each $f \in \mathbb{N}^{\mathbb{N}}$, the nested closed sets $\overline{U(f\restriction n)}$ have diameters tending to $0$, so completeness yields a unique point $e(f) \in \bigcap_{n \in \mathbb{N}} \overline{U(f\restriction n)} = \bigcap_{n \in \mathbb{N}} U(f\restriction n)$. Levelwise disjointness makes $e$ injective, diameter decay makes $e$ continuous, and $e^{-1}(U(w))$ is the basic cylinder $[w]$, so $e$ is a topological embedding. Finally, writing $W_n = \bigcup_{w \in \mathbb{N}^n} U(w)$, each $W_n$ is open and (by induction on $n$) dense in $P$, and levelwise disjointness together with $\operatorname{diam}(U(w)) \to 0$ gives $e[\mathbb{N}^{\mathbb{N}}] = \bigcap_{n \in \mathbb{N}} W_n$. Thus $e[\mathbb{N}^{\mathbb{N}}]$ is a $G_\delta$ set and, by the Baire category theorem, dense in $P$. $\blacksquare$
