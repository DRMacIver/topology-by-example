---
name: Compact transitive actions and the centre of the fundamental group
kind: general
concerns:
  properties: [compact, connected, cw-complex, homogeneous, abelian-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.centre_finite_index_of_compact_transitive
---
## Statement

Suppose a compact topological group acts continuously and transitively
on a [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) $X$. At every point of $X$ the
centre of the fundamental group has finite index.

## Proof

Fix $o\in X$. Let $p:E\to X$ be the universal cover, with deck group
$\Gamma$, and choose $e\in p^{-1}(o)$. We show that every conjugacy class
of $\Gamma$ is finite.

*The orbit map.* Write $G$ for the acting group. The orbit map
$a:G\to X$ given by $a(g)=go$ is a quotient map, being a continuous
surjection from a compact space to a Hausdorff space. It is open, since
$a^{-1}a(U)$ is a union of right translates of $U$ by elements fixing $o$.
Put
$$
Z=\{(g,u)\in G\times E:go=p(u)\},\qquad q(g,u)=u.
$$
The projection $q:Z\to E$ is open, since it carries
$Z\cap(U\times V)$ onto $p^{-1}a(U)\cap V$. It is also closed since
$Z$ is closed in the product and $G$ is compact.

*Translating a loop.* For $s\in\Gamma$ choose a path $\alpha$ from $e$
to $se$. At each $(g,u)\in Z$ lift the loop $t\mapsto g p(\alpha(t))$
starting at $u$. By homotopy lifting its endpoint $F(g,u)$ depends
continuously on the pair. The endpoint and $u$ lie over the same point.

For $d\in\Gamma$ let $Z_d=\{(g,u)\in Z:F(g,u)=du\}$. Equality of the
two lifts is a clopen condition. Locally the lifts lie in sheets of a
common evenly covered neighbourhood, where they agree precisely when
the sheets coincide. Hence $q(Z_d)$ is clopen in the connected space
$E$. If $d=ksk^{-1}$, the path $k\alpha$ gives
$(1,ke)\in Z_d$. Consequently $q(Z_d)=E$ and $de=F(g,e)$ for some
$g$ fixing $o$.

The stabiliser of $o$ is compact, so these endpoints lie in a compact
subset of the discrete fibre over $o$. There are only finitely many,
and $de$ determines $d$ since deck transformations act freely.
This proves the assertion about conjugacy classes.

Finally $\Gamma$ is isomorphic to the fundamental group, which is
[finitely generated](cw-compact-implies-finitely-generated-pi1.md).
Each inner automorphism takes each of finitely many generators into a
finite set. Hence there are only finitely many inner automorphisms,
and the conjugation homomorphism has the centre as its kernel.
$\blacksquare$
