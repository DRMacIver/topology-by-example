---
value: true
status: lean
lean: TopologyByExample.BetaNCofiniteArcs.prespectralSpace
---
For each clopen subset $V \subseteq \beta\mathbb{N}$, the set $B_V$ is open in $X$, and it is compact by the same argument as for [compactness of $X$](compact.md): any open cover of $B_V$ has a finite subcollection covering the compact set $V$, and by the third openness condition that subcollection also covers every $I_{\{x, y\}}$ meeting $B_V$. For each pair $\{x, y\}$ of distinct points of $\beta\mathbb{N}$, every cofinite subset of $I_{\{x, y\}}$ is open in $X$ and compact because $I_{\{x, y\}}$ carries the cofinite subspace topology.

Let $U \subseteq X$ be open and $z \in U$. If $z \in \beta\mathbb{N}$, then $U \cap \beta\mathbb{N}$ is an open neighbourhood of $z$ in $\beta\mathbb{N}$, so there is a basic clopen set $V \subseteq \beta\mathbb{N}$ with $z \in V \subseteq U \cap \beta\mathbb{N}$; by the third openness condition, $z \in B_V \subseteq U$. If $z \in I_{\{x, y\}}$, then $U \cap I_{\{x, y\}}$ is a cofinite subset of $I_{\{x, y\}}$ containing $z$ and contained in $U$. Thus the compact open sets form a basis. $\blacksquare$
