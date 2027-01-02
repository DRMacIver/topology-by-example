---
name: 'For the projective group of a line, composition is discontinuous'
order: 3
status: lean
lean: TopologyByExample.ProjectiveAction.escaping_not_continuous_comp
---
## Statement

Let $K$ be a countable algebraically closed field of characteristic other than
$2$. Give the projective line $P(K)=K\cup\{\infty\}$ the escaping contact
topology of its [projective group](../../../theorems/projective-group-escapes.md).
Then composition of homeomorphisms of $P(K)$ is not continuous in the
compact-open topology.

## Proof

Suppose that composition is continuous. Give $K$ the subspace topology from
$P(K)$. The space $P(K)$ is [Hausdorff](../values/hausdorff.md), so $K$ is
open in $P(K)$. Projective permutations
[are homeomorphisms](homeomorphisms.md) of $P(K)$. In particular this holds
for the translations $\tau_t(x)=x+t$ with $t\in K$, which fix $\infty$.

*The map $t\mapsto\tau_t$ is continuous on $K$.* Let $C\subseteq P(K)$ be
compact and $U\subseteq P(K)$ open. Then
$$
\{t\in K:\tau_t(C)\subseteq U\}=\bigcap_{x\in C}\{t\in K:\tau_t(x)\in U\}.
$$
For $x\in K$ the map $t\mapsto\tau_t(x)=\tau_x(t)$ is continuous, and for
$x=\infty$ it is constant. So each set on the right is open in $K$. As
[compact sets are finite](../values/anticompact.md), the intersection is open.

*$K$ is a topological group under addition.* The map
$(s,t)\mapsto\tau_t\circ\tau_s$ is continuous by the assumption on
composition. Evaluation at $0$ is continuous on the homeomorphism group, since
$\{0\}$ is compact. Hence $(s,t)\mapsto\tau_t(\tau_s(0))=s+t$ is continuous on
$K$. The projective permutation $x\mapsto-x$ restricts to a continuous map
of $K$.

*A clopen set.* The group $K$ is countable and Hausdorff, so
[its clopen sets separate points](../../../theorems/admits-topological-group-structure-countable-implies-ultranormal.md).
Take $S\subseteq K$ clopen in $K$ with $1\in S$ and $0\notin S$. Since $K$ is
open in $P(K)$, both $S$ and $K\setminus S$ are open in $P(K)$. Hence
$T=S\cup\{\infty\}$ is closed in $P(K)$.

Let $\iota(x)=1/x$, which exchanges $0$ and $\infty$ and fixes $1$. We claim
that
$$
S\cap\iota^{-1}(S)=T\cap\iota^{-1}(T).
$$
Let $x$ belong to the right side. If $x=\infty$ then $\iota(x)=0\notin T$,
which is impossible. So $x\in S$, and in particular $x\ne0$. Then
$\iota(x)\ne\infty$, so $\iota(x)\in S$. This proves the claim.

The left side is open in $P(K)$ and the right side is closed. So this set is
clopen. It contains $1$ but not $\infty$. This is a contradiction, since
$P(K)$ is [connected](../values/connected.md). $\blacksquare$
