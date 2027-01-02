---
name: 'For the affine group of a field, composition is discontinuous'
order: 2
status: lean
lean: TopologyByExample.AffineProfile.escaping_not_continuous_comp
---
## Statement

Let $K$ be a countably infinite field, and give $K$ the escaping contact
topology of its [affine group](../../../theorems/affine-group-escapes.md).
Then composition of homeomorphisms of $K$ is not continuous in the
compact-open topology.

## Proof

Suppose that composition is continuous. We show that $K$ is then a
topological group under addition.

Affine maps [are homeomorphisms](homeomorphisms.md). In particular this holds
for the translations $\tau_t(x)=x+t$.

*The map $t\mapsto\tau_t$ is continuous.* Let $C\subseteq K$ be compact and
$U\subseteq K$ open. Then
$$
\{t:\tau_t(C)\subseteq U\}=\bigcap_{x\in C}\{t:x+t\in U\}.
$$
Each set on the right is open, since $t\mapsto x+t$ is continuous. As
[compact sets are finite](../values/anticompact.md), the intersection is open.

*Addition is continuous.* The map $(s,t)\mapsto\tau_t\circ\tau_s$ is
continuous by the assumption on composition. Evaluation at $0$ is continuous
on the homeomorphism group, since $\{0\}$ is compact. Hence
$(s,t)\mapsto\tau_t(\tau_s(0))=s+t$ is continuous.

The map $x\mapsto-x$ is affine and therefore continuous. So $K$ is a
topological group under addition. It is countable and
[Hausdorff](../values/hausdorff.md), and so
[its clopen sets separate points](../../../theorems/admits-topological-group-structure-countable-implies-ultranormal.md).
But $K$ is [connected](../values/connected.md) and has more than one point,
which is a contradiction. $\blacksquare$
