---
name: 'Many limits of homogeneous levels in a pseudocompact Mrówka space'
kind: general
concerns:
  spaces: [mad-psi-space, cantor-set]
  properties: [t2, pseudocompact]
status: lean
lean: TopologyByExample.ParameterizedHL.psi_hits
---
## Statement

Let $\mathcal A$ be an
[infinite maximal almost-disjoint family](infinite-maximal-almost-disjoint-family.md)
on $\mathbb N$. Then [$\Psi(\mathcal A)$](psi-compact-traces.md)
is Hausdorff and pseudocompact. Call $S\subseteq\mathbb N$ *positive*
if it lies in no compact subset of $\Psi(\mathcal A)$. The whole of
$\mathbb N$ is positive.

For any positive $S$ and any finite colouring $g(k,t,u)$ as in
[parametrised Halpern–Läuchli](parametrised-halpern-lauchli.md),
there are an infinite $B\subseteq S$, a colour $e$ and nonempty perfect
sets $P_j\subseteq 2^{\mathbb N}$ for $j<d$ such that
$$
H(B)=\{k\in B:g(k,B\cap[0,k),u)=e
\text{ for all }u\in\prod_{j<d}(P_j\mathbin{\upharpoonright}k)\}
$$
is positive and has at least $\mathfrak a$ distinct
[added limits](psi-large-limit-set.md).

## Proof

Distinct added points have disjoint neighbourhoods after removal of
the finite intersection of the corresponding members. Isolated points
can be excluded individually. This proves Hausdorffness, and maximality
gives [pseudocompactness](mad-psi-pseudocompact.md).
A [compact bound](psi-compact-traces.md) for $\mathbb N$ would give a
finite subfamily covering cofinitely many integers. Another member of
$\mathcal A$ would meet their union only finitely, a contradiction.

The ideal of compact traces admits
[positive diagonals](almost-disjoint-positive-diagonals.md).
Apply the [positive level theorem](halpern-lauchli-positive-levels.md)
to get a positive $A\subseteq S$, $e$ and the $P_j$, so $H(B)$ is infinite
for all infinite $B\subseteq A$. Deciding a level uses only the
input through that level, and $H(B)\subseteq B$. Thus we can
[prescribe the successful levels](prescribing-selected-indices.md).
Taking all of the resulting positive set $T$ as the prescription gives
a $B\subseteq A$ with $H(B)=T$. The [bound for added limits](psi-large-limit-set.md)
applies to $T$. $\blacksquare$
