---
name: Locally countable paracompact spaces have a σ-locally finite network
kind: implication
hypotheses: [locally-countable, paracompact]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.SatN.sigmaLocallyFiniteNetwork_of_paracompactSpace
---
## Statement

Every [locally countable](../properties/locally-countable.md) [paracompact](../properties/paracompact.md) space has a [σ-locally finite network](../properties/sigma-locally-finite-network.md), which can be taken to consist of singletons. No separation axiom is assumed.

## Proof

Every point has a countable open neighbourhood, so the cover of $X$ by countable open sets has a locally finite open refinement $\mathcal V$; each $V \in \mathcal V$ is countable. For each nonempty $V \in \mathcal V$ fix a surjection $v_V : \omega \to V$ and put $\mathcal N_n = \{\{v_V(n)\} : V \in \mathcal V,\ V \neq \varnothing\}$. A point has a neighbourhood meeting only finitely many members of $\mathcal V$; a singleton $\{v_V(n)\}$ lies in $V$, so this neighbourhood meets only finitely many members of $\mathcal N_n$. Thus each $\mathcal N_n$ is locally finite. Every point $x$ lies in some $V \in \mathcal V$ and equals $v_V(n)$ for some $n$, so $\{x\}$ belongs to $\bigcup_n \mathcal N_n$. The family of all singletons is a network, so $\bigcup_n \mathcal N_n$ is a σ-locally finite network. $\blacksquare$
