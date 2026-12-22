---
name: Locally relatively compact anticompact spaces have a σ-locally finite base
kind: implication
hypotheses: [locally-relatively-compact, anticompact]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.sigmaLocallyFiniteBase_of_locallyRelativelyCompactSpace_of_anticompactSpace
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[anticompact](../properties/anticompact.md) space has a
[σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

Because $X$ is anticompact and weakly locally compact, every point has a finite
neighbourhood, so $X$ is Alexandrov: each point $x$ has a smallest open
neighbourhood $C_x = \bigcap \{U : x \in U,\; U \text{ open}\}$, and
$\{C_x : x \in X\}$ is a base for $X$. For any $x \in X$, choose an open
neighbourhood $K$ with compact closure $\overline{K}$. If $z \in K \cap C_y$,
then $y \in \overline{\{z\}} \subseteq \overline{K}$. Since $X$ is anticompact,
$\overline{K}$ is finite, so $K$ meets $C_y$ for only finitely many $y \in X$.
Thus $\{C_y : y \in X\}$ is a locally finite base, and in particular a
σ-locally finite base. $\blacksquare$
