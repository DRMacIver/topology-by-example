---
value: false
status: lean
lean: TopologyByExample.CollapsedErdosInfinity.not_sigmaCompactSpace
---
Suppose $Y$ were σ-compact. Because $Y$ is [T₁](t1.md) and [perfectly normal](perfectly-normal.md), the closed singleton $\{q\}$ is a $G_\delta$ set, so its complement $Y \setminus \{q\}$ is a countable union of closed sets. Each closed subset of $Y$ is σ-compact (intersecting it with a countable cover of $Y$ by compact sets gives a countable cover by closed subsets of compact sets, which are compact), and a countable union of σ-compact sets is σ-compact. Hence $Y \setminus \{q\}$ is σ-compact.

The restriction of $\pi$ gives a homeomorphism $X \setminus A \to Y \setminus \{q\}$, as shown in the [dispersion-point proof](has-dispersion-point.md), so $X \setminus A$ is σ-compact. The countable set $A$ is also σ-compact, being a countable union of compact singletons. Therefore $X = (X \setminus A) \cup A$ would be σ-compact, contradicting that $X$ is [not σ-compact](../complete-erdos-dispersion-space/sigma-compact.md). $\blacksquare$
