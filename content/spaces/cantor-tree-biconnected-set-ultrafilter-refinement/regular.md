---
value: false
status: lean
lean: TopologyByExample.LiphamRefined.UltrafilterRefinement.not_regularSpace
---
## Proof

We show that some open neighbourhood of $p$ contains no closed neighbourhood of
$p$. Split $S$ into two disjoint infinite sets. One of them, call it $C$, does
not belong to $\mathcal{U}$. Then $S \setminus C \in \mathcal{U}$, so
$N = M \setminus C$ is an open neighbourhood of $p$ in $R$.

Let $T$ be any neighbourhood of $p$ in $R$, and choose $V$ and $A$ with
$V \setminus (S \setminus A) \subseteq T$. All but finitely many points of $S$
lie in $V$, so there is a point $c \in C \cap V$. Each neighbourhood of $c$ in
$R$ is a neighbourhood of $c$ in $M$, so it contains points of $V \setminus S$,
because $c$ is not isolated in $M$ and has a neighbourhood meeting $S$ only in
$c$. These points lie in $T$. Hence $c \in \overline{T}$, while $c \notin N$.
$\blacksquare$
