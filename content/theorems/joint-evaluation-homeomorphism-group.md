---
name: Jointly continuous evaluation makes the homeomorphism group topological
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.compactOpenHomeoGroup_of_eval
concerns:
  properties: [compact-open-homeo-group]
---
## Statement

Let $X$ be a space and give $\mathrm{Homeo}(X)$ the compact-open topology. If the maps
$$
\mathrm{Homeo}(X)\times X\to X,\qquad (f,x)\mapsto f(x)\quad\text{and}\quad(f,x)\mapsto f^{-1}(x)
$$
are continuous, then $X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

*Claim: if $Z$ is a space and $u\colon Z\times X\to X$ is continuous, then $z\mapsto u(z,\cdot)$ is a continuous map from $Z$ to the space $C(X,X)$ of continuous maps with the
compact-open topology.* Let $C\subseteq X$ be compact, let $O\subseteq X$ be open and let $u(\{z\}\times C)\subseteq O$. Each $x\in C$ has an open
neighbourhood $G_x$ and $z$ has an open neighbourhood $N_x$ with $u(N_x\times G_x)\subseteq O$. Finitely many of the sets $G_x$ cover $C$. The intersection $N$ of the corresponding
sets $N_x$, or $N=Z$ if $C$ is empty, is a neighbourhood of $z$ with $u(N\times C)\subseteq O$.

For composition apply the claim to $Z=\mathrm{Homeo}(X)\times\mathrm{Homeo}(X)$ and $u((f,g),x)=g(f(x))$, which is continuous by the first hypothesis. For
inversion apply it to $Z=\mathrm{Homeo}(X)$ and $u(f,x)=f^{-1}(x)$. $\blacksquare$
