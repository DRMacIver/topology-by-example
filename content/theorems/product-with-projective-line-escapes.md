---
name: 'The product of a sparse action and a projective line escapes'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.ProjectiveProduct.escaping
---
## Statement

Let a countable group $G$ act transitively on a countable set $X$, and
suppose there is an infinite set $D\subseteq X$ in which each $g\ne1$ has
only finitely many fixed points. Let $K$ be a countable algebraically closed
field of characteristic other than $2$. Let $G\times\mathrm{PGL}_2(K)$ act
coordinatewise on $X\times P(K)$, where $P(K)$ is the
[projective line](projective-line-permutations.md).

This group and this set are countable, and the action is transitive. There is
an infinite subset of $X\times P(K)$ in which each element other than the
identity has only finitely many fixed points. The action
[escapes](escaping-colour-sequence.md) at some point.

## Proof

Countability and transitivity hold in each factor.

*Fixed points.* Let $j:X\to P(K)$ be injective and put
$D'=\{(x,j(x)):x\in D\}$. Let $(g,h)$ be different from the identity. If
$g\ne1$, a fixed point $(x,j(x))$ in $D'$ has $gx=x$, so there are finitely
many. If $g=1$, then $h\ne1$ has
[finitely many fixed points](projective-line-permutations.md), and $j$ is
injective.

*Escape.* Let $x_0\in X$. We show that the action escapes at
$(x_0,\infty)$. Let $A$, $E$ and $S$ be finite, and let $A'$, $E'$ and $S'$
be their projections to the second coordinate. The projective group
[escapes at $\infty$](projective-group-escapes.md), as shown in the proof
there. Take $h\in\mathrm{PGL}_2(K)$ for $A'$, $E'$ and $S'$, and put
$g=(1,h)$. The second coordinates show that $g^{-1}(x_0,\infty)\notin S$, and
that $ag(x,y)$ is neither in $S$ nor equal to $g^{-1}(x_0,\infty)$ for
$a\in A$ and $(x,y)\in E$. Suppose $(a,a')g(x,y)=(b,b')g(u,v)$ with both
group elements in $A$ and both points in $E$. Then $ax=bu$. Also
$a'h(y)=b'h(v)$, hence $a'(y)=b'(v)$. So $(a,a')(x,y)=(b,b')(u,v)$.
$\blacksquare$
