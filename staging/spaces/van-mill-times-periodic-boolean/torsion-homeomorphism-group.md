---
value: true
status: lean
lean: TopologyByExample.VanMillProduct.torsionHomeomorphismGroup
---
Let $h$ be a homeomorphism of $V\times Z$.

*The action on components.* The group $V$ is connected, and every connected subset of $Z$ has at most one point, as $Z$ is
[zero-dimensional](../periodic-boolean-group/zero-dimensional.md) and [Hausdorff](../periodic-boolean-group/t2.md). So for fixed $z$ the
second component of $h(v,z)$ does not depend on $v$. Call it $b(z)$. The same applies to $h^{-1}$, so $b:Z\to Z$ is a bijection, and $b$ and its inverse are
continuous, as $b(z)$ is the second component of $h(0,z)$.

*The action on a component.* For each $z$ the map $v\mapsto h(v,z)$ is a homeomorphism from $V\times\{z\}$ onto $V\times\{b(z)\}$. As
[all homeomorphisms of $V$ are translations](../van-mill-boolean-group/results/translations.md), there is $a(z)\in V$ with
$$
h(v,z)=(v+a(z),b(z))\qquad(v\in V).
$$
It follows by induction on $m$ that for all $m$ and $z$ there is $a_m(z)\in V$ with $h^m(v,z)=(v+a_m(z),b^m(z))$ for all $v\in V$.

*Finite order.* By the [periodicity of the homeomorphisms of $Z$](../periodic-boolean-group/torsion-homeomorphism-group.md) there is $n>0$ such that
$b^n$ is the identity. Then $h^n(v,z)=(v+a_n(z),z)$ and $h^{2n}(v,z)=(v+a_n(z)+a_n(z),z)=(v,z)$. $\blacksquare$
