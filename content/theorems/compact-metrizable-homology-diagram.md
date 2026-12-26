---
name: Representing a homology class and its image on compact metrizable spaces
kind: general
concerns: {properties: [compact, metrizable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.finite_homology_diagram
---
## Statement

Let $f:X\to Y$ be continuous, $R$ a commutative ring and
$v\in H_n(X;R)$ a [singular homology](../glossary/singular-homology.md)
class, where $n\geq0$. There exist
[compact](../properties/compact.md) [metrizable](../properties/metrizable.md)
spaces $A,B$, continuous maps $i:A\to X$, $j:B\to Y$, $r:A\to B$
and a class $w\in H_n(A;R)$ such that
$$
 jr=fi,\qquad i_*w=v,\qquad r_*w=0\ \Longleftrightarrow\ f_*v=0.
$$

## Proof

Choose a cycle $z$ representing $v$. When $f_*v=0$ choose a
chain $c$ with $\partial c=f_\#z$, where $f_\#$ denotes the map
on chains. Otherwise take $c=0$.

*Two finite families of simplices.* For each simplex of $z$ take
an $(n+1)$-simplex mapping into $X$ by first adding the first two
barycentric coordinates and then applying the given simplex.
The original simplex is a face of this extension. For the family
mapping into $Y$, take the composites of these extensions with
$f$, together with the simplices of $c$.

Apply the [finite face construction](finite-homology-support.md)
to each family. In a disjoint union of copies of the standard
simplex, identify points related by a vertex permutation under
which the two maps agree on the smallest face containing the
first point. This relation is closed. For each pair of copies
and permutation it uses a finite union of graphs on closed faces
on which the maps agree identically. The resulting quotients
$A,B$ are compact metrizable, as in that construction, and
evaluation gives $i,j$.

*The map of quotients.* Send each source simplex to the corresponding
copy of its composite with $f$. Every face identification remains
valid after composition, so this descends to a continuous $r:A\to B$
with $jr=fi$.

*The classes.* Each parametrised face has a unique lift among
its occurrences in a given family. Indeed, the matching of its
vertices extends to a permutation of the full vertex sets. These
lifts respect face restrictions, so lifting the terms of $z$
preserves the cycle equation, including in degree zero. Write
$w$ for the lifted class. Then $i_*w=v$.

*If $f_*v=0$*, lift the terms of $c$ in the second family. The
boundary of the lifted chain is the image of the lifted cycle
under $r_\#$, since composition and lifting agree on each
represented face. Hence $r_*w=0$.

*If $r_*w=0$*, the identity $f_*v=j_*r_*w$ gives $f_*v=0$.
$\blacksquare$
