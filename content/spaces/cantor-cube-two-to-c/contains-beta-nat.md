---
value: true
status: lean
lean: TopologyByExample.CantorCubeTwoToC.containsBetaNat
---
Map each ultrafilter $u \in \beta\mathbb{N}$ to the point $f(u) \in \{0, 1\}^{\mathcal{P}(\mathbb{R})}$ defined by $f(u)(S) = 1$ if $\{n \in \mathbb{N} : n \in S\} \in u$ and $0$ otherwise. Each coordinate map is the characteristic function of a basic clopen set in $\beta\mathbb{N}$ and is therefore continuous, so $f$ is continuous. Distinct ultrafilters $u \ne v$ disagree on some subset $A \subseteq \mathbb{N}$ and hence on the coordinate $S = \{n \in \mathbb{R} : n \in A\} \in \mathcal{P}(\mathbb{R})$, so $f$ is injective. Since $\beta\mathbb{N}$ is compact and $\{0, 1\}^{\mathcal{P}(\mathbb{R})}$ is Hausdorff, $f$ is a topological embedding. $\blacksquare$
