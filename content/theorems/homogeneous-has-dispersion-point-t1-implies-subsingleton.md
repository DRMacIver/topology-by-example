---
name: Homogeneous T₁ spaces with a dispersion point have at most one point
kind: implication
hypotheses:
- homogeneous
- has-dispersion-point
- t1
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_hasDispersionPoint_t1_subsingleton
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [$T_1$](../properties/t1.md) space that [has a dispersion point](../properties/has-dispersion-point.md) [has at most one point](../properties/subsingleton.md).

## Proof

Suppose for contradiction that $p \ne q$. Homogeneity makes every point a dispersion point, and connectedness forces a third point $r \notin \{p, q\}$. Because $X \setminus \{p\}$ is totally disconnected and has at least two points, it splits into two nonempty clopen pieces $C$ and $D$ with $q \in C$. Then $D \cup \{p\}$ is a nondegenerate connected subset of $X \setminus \{q\}$, contradicting that $q$ is a dispersion point. $\blacksquare$
