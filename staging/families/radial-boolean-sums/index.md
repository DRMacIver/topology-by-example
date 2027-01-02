---
name: Radial topologies on a Boolean direct sum
parameters: 'whether the origin belongs to the space'
conditions:
  - id: origin-kept
    statement: 'the origin belongs to the space'
    lean: '(origin = true)'
  - id: origin-deleted
    statement: 'the origin is deleted'
    lean: '(origin = false)'
lean:
  binders: '(origin : Bool)'
  space: TopologyByExample.RadialTopology.BooleanSum origin
  module: TopologyByExample.Spaces.RadialTopology.Spaces
forms:
  subject: 'a Boolean direct sum with its radial topology'
---
## Definition

**The coordinates.** Write $\beth_\alpha$ for the beth numbers, and identify each cardinal with the least ordinal of its cardinality. The ordinals $\alpha$ with $\beth_\alpha=\alpha$ form a closed and
unbounded class. Let $I$ be the $\omega_1$-th element of this class. So $I$ is an ordinal with $I=\beth_I$ and cofinality $\omega_1$, and as a cardinal it is a strong limit.

Let $V$ be the direct sum of copies of the two-element group $\mathbb Z/2$ indexed by $I$. Its elements are the functions $x:I\to\mathbb Z/2$ with finite support, and $x+x=0$ for all $x$. For $i\in I$ let
$u_i$ be the function with value $1$ at $i$ and $0$ elsewhere.

**The blocks.** We have $|V|=|I|$. Since $I$ is a strong limit cardinal of uncountable cofinality, $|V|^{\aleph_0}=|I|$. Hence there is an injective function $r$ from the set of injective sequences $s=(s_n)_{n\in\mathbb N}$ in $V$ to
$I$. For each such sequence let
$$
B_s=\{i\in I:i<\beth_{r(s)+1}\},\qquad P_s=\{i\in I:i<\beth_{r(s)}\}.
$$
These sets have cardinalities $\beth_{r(s)+1}$ and $\beth_{r(s)}$, since $\beth_\alpha<\beth_I=I$ for $\alpha<I$. Therefore

- (B1) $B_s$ is uncountable and $|P_s|<|B_s|$;
- (B2) if $s\ne t$ and $|B_t|\le|B_s|$, then $r(t)<r(s)$ and $B_t\subseteq P_s$.

**The topology.** Let $X=V$ or $X=V\setminus\{0\}$. The *product topology* on $X$ is the topology as a subspace of the product of discrete spaces $(\mathbb Z/2)^I$. For $F\subseteq X$, an injective sequence $s$ in $V$ and $c\in V$ let
$$
R_s(c,F)=\{i\in B_s:c+u_i\in F\}.
$$
The set $F$ has *small traces* if for all $s$ and all $v\in V$ the inequality $|R_s(s_n+v,F)|<|B_s|$ holds for all but finitely many $n$. The closed sets of the space $X$ are $X$ itself and the sets with small traces that are closed in the
product topology.

This is a topology. Subsets of sets with small traces have small traces, which deals with intersections. As the sets $B_s$ are infinite, a union of two sets with small traces has small traces.

**Two remarks.** The following facts are used throughout.

- (C) *Countable sets have small traces.* If $F$ is countable, then so is $R_s(c,F)$. For countable $D\subseteq I$ let $X_D$ be the set of all $x\in X$ whose support is contained in $D$. It is countable and closed in the product topology. Hence every
  subset of $X_D$ that is closed in the product topology is closed in $X$. Every countable subset of $X$ is contained in such a set $X_D$.
- (X) *The set $X$ does not have small traces.* For $c\in V$ at most one of the elements $c+u_i$ is $0$. So $|R_s(c,X)|=|B_s|$ for all $s$.

## Description

The space is [T₁](values/t1.md) and [hyperconnected](values/hyperconnected.md). Its homeomorphisms can be prescribed at single points: the space is
[strongly locally homogeneous](values/strongly-locally-homogeneous.md) and [strongly 2-homogeneous](values/strongly-2-homogeneous.md). On the other hand, for every homeomorphism $e$ the sum
$e(x)+x$ [takes only finitely many values](results/finite-displacements.md), and therefore [every homeomorphism has finite order](values/torsion-homeomorphism-group.md).

The space is [not separable](values/not-separable.md), so it is
[countable dense homogeneous](../../theorems/not-separable-implies-countable-dense-homogeneous.md) for lack of countable dense sets. It is [not compact](values/not-compact.md), and its homeomorphism group is
[not a topological group in the compact-open topology](values/not-compact-open-homeo-group.md).

If the origin belongs to the space, then [the translations have no fixed points](values/not-homeomorphism-fixed-point-property.md). If it is deleted, then
[every homeomorphism has a fixed point](values/homeomorphism-fixed-point-property.md).
