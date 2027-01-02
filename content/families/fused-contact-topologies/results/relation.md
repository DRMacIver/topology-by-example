---
name: 'The relation between points'
order: 1
status: lean
lean: TopologyByExample.ContactRigid.FusedContact.relation_facts
---
## Statement

The group $G$ and the set $X$ are countable, and $G$ acts transitively on $X$.
The relation $R$ is an equivalence relation preserved by $G$, and some two
distinct points are related. There is an infinite set $D\subseteq X$ with the
following properties.

* For each $x\in X$ there are only finitely many $y\in D$ with
  $y\mathrel R x$.
* For each $g\ne1$ in $G$ there are only finitely many $x\in D$ with
  $gx\mathrel R x$.

Let $z\in X$ have second coordinate $\infty$. For all finite $A\subseteq G$
and $E,S\subseteq X$ there is $g\in G$ such that

* $g^{-1}z$ is not related to any point of $S$,
* for $a\in A$ and $x\in E$ the point $agx$ is not related to $g^{-1}z$ or to
  any point of $S$, and
* for $a,b\in A$ and $x,y\in E$, if $agx=bgy$ then $ax=by$, and if
  $agx\mathrel R bgy$ then $ax\mathrel R by$.

## Proof

*The action.* The group $H$ is countable and
[transitive on the countable set $W$](../../../theorems/finitary-permutations-sparse.md),
and the projective group is countable and
[transitive on $P(K)$](../../../theorems/projective-group-escapes.md).

*The relation.* It is an equivalence relation by its definition. An element of
$H$ permutes the positions of letters, so it preserves agreement after $0$ and
$1$ are identified. Hence $G$ preserves $R$. Let $w_0$ be the word
$(i,j)\mapsto i$, and let $w$ be obtained from it by exchanging the letters at
$(0,0)$ and $(1,0)$. Then $(w_0,\infty)$ and $(w,\infty)$ are distinct and
related.

*The set $D$.* There is an
[infinite set $D_0$ of words](../../../theorems/finitary-permutations-words.md)
such that, for each $h\ne1$ in $H$, only finitely many $w\in D_0$ agree with
$hw$ after the identification. Take an injection $j:W\to P(K)$ and let
$D=\{(w,j(w)):w\in D_0\}$. Distinct points of $D$ have distinct second
coordinates, so at most one point of $D$ is related to a given point. Let
$g=(h,k)\ne1$. If $h\ne1$, then $gx\mathrel R x$ for finitely many $x\in D$ by
the choice of $D_0$. If $h=1$, then $k\ne1$ has
[finitely many fixed points](../../../theorems/projective-line-permutations.md),
and a point $x\in D$ with $gx\mathrel R x$ has one of these as its second
coordinate.

*Moving points.* Let $A'$, $E'$ and $S'$ be the projections of $A$, $E$ and
$S$ to the second coordinate. The projective group
[escapes at $\infty$](../../../theorems/projective-group-escapes.md), as shown
in the proof there. So there is a projective permutation $k$ such that

* $k^{-1}(\infty)\notin S'$,
* $a'k(y)\notin S'$ and $a'k(y)\ne k^{-1}(\infty)$ for $a'\in A'$ and
  $y\in E'$, and
* $a'k(y)=b'k(v)$ implies $a'(y)=b'(v)$ for $a',b'\in A'$ and $y,v\in E'$.

Put $g=(1,k)$. Related points have the same second coordinate, so the first
two properties follow. The element $g$ does not change words. So for
$a,b\in A$ and $x,y\in E$ the words of $agx$ and $bgy$ are those of $ax$ and
$by$. If $agx\mathrel R bgy$, then the second coordinates of $ax$ and $by$
agree as well, and $ax\mathrel R by$. The same argument applies to equality.
$\blacksquare$
