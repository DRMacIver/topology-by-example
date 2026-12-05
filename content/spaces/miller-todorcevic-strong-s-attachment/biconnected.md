---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.biconnectedSpace required_pos_ch
---
## Proof

The map $q : X \to M$ fixing $M^{\circ}$ pointwise and collapsing $D$ to $p_0$ is continuous and
surjective: every open ball $B_M(p_0, \varepsilon)$ pulls back to an open set containing the collar
$C(D, \varepsilon, 1)$.

*Connectedness.* Any clopen set $U \subseteq X$ meeting $D$ contains a collar $C(V, \varepsilon, s)$
with $V \ne \emptyset$ and hence meets $M^{\circ}$. If $U$ and $X \setminus U$ were disjoint
nonempty clopen sets, their restrictions to $M^{\circ}$ would be disjoint nonempty clopen subsets
of $M^{\circ}$. Because $M \setminus \{p_0\}$ is connected (Miller’s biconnected set has no
dispersion point), this is impossible. Thus $X$ is connected.

*Indecomposability into two nondegenerate disjoint connected subsets.* Suppose $X = A \cup B$ with
$A$ and $B$ disjoint connected sets, each having at least two points. Neither $A$ nor $B$ can be
contained in $D$, because
[Todorčević’s strong S-space is zero-dimensional](../todorcevic-strong-s-space/zero-dimensional.md)
and Hausdorff, hence totally disconnected. Thus both $A$ and $B$ meet $M^{\circ}$. Their images
$q(A)$ and $q(B)$ are connected subsets of $M$ covering $M$ whose intersection lies in $\{p_0\}$.
If $q(A)$ and $q(B)$ are disjoint, both are nondegenerate, contradicting that
[Miller’s biconnected set is biconnected](../miller-biconnected-set/biconnected.md). Otherwise
$p_0 \in q(A) \cap q(B)$, so both $A \cap M^{\circ}$ and $B \cap M^{\circ}$ are nonempty subsets of
$M^{\circ}$ separated by the strong biconnectedness of $M$ away from its seed $\Delta_0$, forcing
one of $q(A)$ or $q(B)$ to be contained in $\{p_0\}$, contradicting that both meet $M^{\circ}$.
Hence $X$ is biconnected. $\blacksquare$
