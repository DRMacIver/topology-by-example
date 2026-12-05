---
name: Paracompact scattered spaces with a dispersion point are compact
kind: implication
hypotheses: [paracompact, scattered, has-dispersion-point]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_paracompactSpace_of_scatteredSpace_of_hasDispersionPoint
---
## Statement

Every [paracompact](../properties/paracompact.md) [scattered](../properties/scattered.md) space
with a [dispersion point](../properties/has-dispersion-point.md) is
[compact](../properties/compact.md).

## Proof

Let $X$ be a paracompact scattered space with a dispersion point $p \in X$, so $X$ is connected
and $X \setminus \{p\}$ is totally disconnected. We show first that every open neighbourhood of $p$
is dense in $X$, and then deduce compactness.

*Claim: every open neighbourhood of $p$ meets every nonempty open set.* Suppose for contradiction
that $U$ is an open neighbourhood of $p$ and $V$ is a nonempty open set disjoint from $U$. Because
$X$ is scattered, $V$ contains a point $x \in V$ that is isolated in $V$; since $V$ is open in
$X$, the singleton $\{x\}$ is open in $X$. Let $F = \overline{\{x\}}$ be its closure. Because
$U$ is an open neighbourhood of $p$ disjoint from $V$ and $x \in V$, the set $U$ does not contain
$x$, so $p \notin F$. Hence $F \subseteq X \setminus \{p\}$. Moreover, $F = \overline{\{x\}}$ is connected
(being the closure of a connected singleton), so total disconnectedness of $X \setminus \{p\}$
forces $F = \{x\}$. Thus $\{x\}$ is clopen in $X$, nonempty, and proper (since $p \notin \{x\}$),
contradicting connectedness of $X$.

*Deduction of compactness.* Let $\mathcal{U}$ be an open cover of $X$. Since $X$ is paracompact,
$\mathcal{U}$ has a locally finite open refinement $\mathcal{V}$ covering $X$. Choose an open
neighbourhood $W$ of $p$ that meets only finitely many members $V_1, \dots, V_k$ of $\mathcal{V}$.
By the claim, every nonempty member $V \in \mathcal{V}$ meets $W$, so $\mathcal{V}$ has only
finitely many nonempty members. Picking one member of $\mathcal{U}$ containing each nonempty member
of $\mathcal{V}$ yields a finite subcover of $\mathcal{U}$. Therefore $X$ is compact. $\blacksquare$
