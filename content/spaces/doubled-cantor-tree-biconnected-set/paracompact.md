---
value: true
status: lean
lean: TopologyByExample.LiphamDoubled.DoubledPlanar.paracompactSpace
---
## Proof

Let an open cover of $Y$ be given. Choose members $A$ and $A'$ of it containing
$p$ and $p'$, and an open neighbourhood $W$ of $p$ in $X$ with
$W \subseteq A$ and $W \setminus \{p\} \subseteq A'$.

The set $W$, together with the sets $(C \cap X) \setminus \{p\}$ for the members
$C$ of the cover, is an open cover of $X$. Since $X$ is metrizable, hence
paracompact, it has a locally finite open refinement $\mathcal{V}$ covering $X$.
Take the sets $V \in \mathcal{V}$, regarded as subsets of $X$, and, for each
$V \in \mathcal{V}$ containing $p$, also the set
$(V \setminus \{p\}) \cup \{p'\}$.

These sets are open and cover $Y$. They refine the given cover: a member of
$\mathcal{V}$ containing $p$ can only lie in $W$, and then it lies in $A$ and
its modified copy lies in $A'$. The family is locally finite, because
a neighbourhood $N$ of $\pi(y)$ meeting finitely many members of $\mathcal{V}$
gives the neighbourhood $\pi^{-1}(N)$ of $y$ meeting at most twice as many of
the new sets. $\blacksquare$
