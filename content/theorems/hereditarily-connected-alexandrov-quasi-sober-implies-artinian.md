---
name: Quasi-sober hereditarily connected Alexandrov spaces are Artinian
kind: implication
hypotheses: [hereditarily-connected, alexandrov, quasi-sober]
conclusion: artinian
status: lean
lean: TopologyByExample.artinianSpace_of_hereditarilyConnected_quasiSober
---
## Statement

A [quasi-sober](../properties/quasi-sober.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md)
space is [Artinian](../properties/artinian.md).

## Proof

We show that every nonempty family $\mathcal{U}$ of open sets has a minimal member. The set
$C=\bigcup_{U\in\mathcal{U}}(X\setminus U)$ is closed, because $X$ is Alexandrov. If $C$ is
empty, then $X$ is the only member of $\mathcal{U}$. Otherwise $C$ is irreducible, because the
open sets form a chain. So $C=\overline{\{p\}}$ for some $p\in C$. Choose $U\in\mathcal{U}$
with $p\notin U$. The closed set $X\setminus U$ contains $p$, so it contains $C$. Hence
$X\setminus V\subseteq X\setminus U$ for every $V\in\mathcal{U}$, and $U$ is the least member
of $\mathcal{U}$. $\blacksquare$
