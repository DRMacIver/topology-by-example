---
name: Locally compact well-filtered quasi-metrizable spaces are convergently strongly Choquet
kind: implication
hypotheses: [locally-compact, well-filtered, quasi-metrizable]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.convergentlyStronglyChoquet
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md)
[quasi-metrizable](../properties/quasi-metrizable.md) space is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Fix a compatible quasi-metric $d$. At move $n$ with mark $x_n$ in
$U_n$, take a compact neighbourhood inside
$U_n\cap B_d(x_n,1/(n+1))$. Its saturation $K_n$ is still compact and
lies in the same open set. Reply with the interior of $K_n$.

The sets $K_n$ decrease. Each contains a cluster point of the marks
since it contains a tail. The set of cluster points is closed, so
[well-filteredness](../properties/well-filtered.md) puts some cluster
point $z$ in $\bigcap_n K_n$. Indeed, otherwise the open complement of
the cluster points would contain some $K_n$.

Every $y\in\bigcap_n K_n$ satisfies $d(z,y)=0$. The triangle inequality
gives $d(z,y)\le d(z,x_n)+1/(n+1)$, and we can make the right hand
side arbitrarily small. Thus every open neighbourhood of $z$ contains
$\bigcap_n K_n$. By well-filteredness it contains some $K_n$ and hence
the next move. This proves convergence to $z$. $\blacksquare$
