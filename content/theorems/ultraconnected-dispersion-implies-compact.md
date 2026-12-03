---
name: Ultraconnected spaces with dispersion points are compact
kind: implication
hypotheses: [ultraconnected, has-dispersion-point]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space with a
[dispersion point](../properties/has-dispersion-point.md) is
[compact](../properties/compact.md).

## Proof

Let $p \in X$ be a dispersion point. For any $q \ne p$, we have $\overline{\{q\}} \subseteq \{p, q\}$: if some $z \in \overline{\{q\}}$ differed from both $p$ and $q$, then $\{q\} \subseteq \{q, z\} \subseteq \overline{\{q\}}$ would make $\{q, z\}$ a two-point [connected](preconnected-between-closure.md) subset of $X \setminus \{p\}$, contradicting that $X \setminus \{p\}$ is totally disconnected.

If $X \setminus \{p\}$ has at most one point, then $X$ is [finite and therefore compact](finite-implies-compact.md).
Otherwise, for each $q \ne p$ choose $r \in X \setminus \{p, q\}$. Because $X$ is ultraconnected, the nonempty closed sets $\overline{\{q\}}$ and $\overline{\{r\}}$ intersect. Since $\overline{\{q\}} \subseteq \{p, q\}$ and $\overline{\{r\}} \subseteq \{p, r\}$ with $q \ne r$, their intersection is contained in $\{p\}$, forcing $p \in \overline{\{q\}}$.

Consequently every open neighbourhood $U$ of $p$ meets $\{q\}$, so $q \in U$ for every $q \ne p$; hence $U = X$. Given any open cover of $X$, a member containing $p$ already equals $X$, yielding a one-element subcover. $\blacksquare$
