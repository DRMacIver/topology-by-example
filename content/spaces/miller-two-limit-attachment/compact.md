---
value: false
status: lean
lean: TopologyByExample.CompactParacompactProfiles.millerTwoLimit_not_compactSpace
lean_proof: TopologyByExample.CompactParacompactProfiles.millerTwoLimit_not_compactSpace required_pos_ch
---
## Proof

Define $\pi : X \to M$ by $\pi(z) = z$ for $z \in M^{\circ}$ and $\pi(x) = p_0$ for $x \in D$. Because $D$ is nonempty, $\pi$ is surjective. We check that $\pi$ is continuous: for any open set $V \subseteq M$, the intersection $\pi^{-1}(V) \cap M^{\circ} = V \cap M^{\circ}$ is open in $M^{\circ}$, and if $x \in \pi^{-1}(V) \cap D$ then $p_0 \in V$, so there exists $\varepsilon > 0$ with $B_M(p_0, \varepsilon) \subseteq V$, whence the collar $C(D, \varepsilon, 1)$ is contained in $\pi^{-1}(V)$.

Suppose for contradiction that $X$ is compact. Since [continuous images of compact spaces are compact](../../theorems/continuous-image-compact.md), $M$ would be compact. However, [Miller's biconnected set](../miller-biconnected-set/index.md) $M$ is Hausdorff, biconnected, and has more than one point, contradicting the theorem that [compact Hausdorff biconnected spaces have at most one point](../../theorems/compact-t2-biconnected-implies-subsingleton.md). Hence $X$ is not compact. $\blacksquare$
