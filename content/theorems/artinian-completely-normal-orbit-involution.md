---
name: Exchanging two points in an orbit of a completely normal Artinian $T_0$ space
kind: general
concerns:
  properties: [artinian, completely-normal, t0, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.ArtinianSpace.involution_through
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) [$T_0$ space](../properties/t0.md).
For any homeomorphism $h$ of $X$ onto itself and any $x \in X$, there
is a homeomorphism $f$ with $f(x)=h(x)$ and $f^2=\mathrm{id}_X$.

## Proof

Write $s \leq t$ when $s \in \overline{\{t\}}$, and let
$\downarrow t = \overline{\{t\}}$. Put $y=h(x)$. If $y=x$, take $f$
to be the identity. Otherwise $x,y$ are incomparable, since
[comparable points in an orbit are indistinguishable](artinian-comparable-orbit-points.md)
and $X$ is $T_0$.

*The common part is fixed.* Put $D=\downarrow x \cap \downarrow y$.
For $a \in D$, both $a$ and $h(a)$ lie in $\downarrow y$.
They are [comparable by complete normality](completely-normal-comparable-specialisations.md)
and hence equal.

*The two branches are disjoint.* Let $U$ consist of all points above
some member of $\downarrow x \setminus D$, and $V$ of all points above
some member of $\downarrow y \setminus D$, allowing equality. We have
$x \in U$, $y \in V$ and $h(U)=V$ since $h$ fixes $D$ pointwise.
A point lying in both would have below it some
$a \in \downarrow x \setminus D$ and $b \in \downarrow y \setminus D$.
By complete normality $a,b$ would be comparable, putting the smaller
of them in $D$.

*Exchanging the branches.* Define $f$ to be $h$ on $U$, $h^{-1}$ on
$V$ and the identity elsewhere. Then $f^2=\mathrm{id}_X$ and $f(x)=y$.
We check that $f$ preserves the order. It does so within each of the
three regions, and the upward closed sets $U,V$ have no comparisons
between them. Suppose $s \leq t$ with $t \in U$ and $s \notin U \cup V$.
Choose $a \in \downarrow x \setminus D$ with $a \leq t$. The points
$s,a$ are comparable, and $a \leq s$ would put $s$ in $U$. Thus
$s \leq a \leq x$, and $s \notin U$ gives $s \in D$.
Hence $f(s)=s=h(s) \leq h(t)=f(t)$. For $t \in V$ the same comparison
with a member of $\downarrow y \setminus D$ gives $s \in D$, so
$f(s)=h^{-1}(s) \leq h^{-1}(t)=f(t)$.

The space is [Alexandrov](artinian-implies-alexandrov.md). Its open sets
are exactly the upward closed sets, since the least open neighbourhood
of $s$ consists of all $t \geq s$. Thus $f$ is continuous, and being
its own inverse it is a homeomorphism. $\blacksquare$
