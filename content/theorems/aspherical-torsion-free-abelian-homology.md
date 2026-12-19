---
name: Integral homology of aspherical spaces with torsion-free abelian fundamental groups
kind: implication
hypotheses: [aspherical, abelian-fundamental-group, torsion-free-fundamental-group]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.AveragedCones.torsionFreeHomology
---
## Statement

Every [aspherical](../properties/aspherical.md) space with
[torsion-free](../properties/torsion-free-fundamental-group.md)
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

It suffices to work in [one path component](torsion-free-homology-of-path-components.md)
at a time. Passing to the component preserves the positive-degree homotopy groups
at its points, since based spheres and their homotopies have
path connected images. Assume then that $X$ is path connected and
fix $x\in X$. Write $G=\pi_1(X,x)$.

Use the [path markings](aspherical-finite-pi1-positive-rational-homology.md)
on singular simplices. A mark on $\sigma$ assigns to each $t$ a path
class from $x$ to $\sigma(t)$, with the assignments related by transport
along $\sigma$. A choice at one point determines the entire mark,
so restriction to any face is bijective on marks.

Form the free abelian groups on marked simplices with the usual
alternating boundary, restricting the mark along each face map.
The face identities still hold because restriction respects composition.
Prepending loops at $x$ gives an action of $G$ commuting with the
boundary. It acts freely and transitively on the marks of each simplex,
as can be seen by evaluating at one vertex. Thus forgetting the marks
identifies the orbits of generators with ordinary singular simplices.

The [cone construction](aspherical-finite-pi1-positive-rational-homology.md)
uses asphericity to fill each successive boundary and works for any
number of marks. Give the cone on a marked simplex the unique mark
extending the prescribed one on its face opposite $x$. Each remaining
face is the marked cone on the corresponding face of the base,
since its mark too is determined by restriction to that face of the
base. For a marked vertex the cone is a path representing its mark,
so at the starting point $x$ it carries the constant path class.

Consequently the resulting operator $C$ satisfies
$\partial C+C\partial=1$ in positive degrees. In degree zero,
$\partial C$ takes each marked vertex to that vertex minus the same
marked vertex over $x$. The boundaries in degree zero are therefore
exactly the chains with coefficient sum zero. The
[free action on these acyclic chains](abelian-acyclic-chains-torsion-free-homology.md)
now gives the result. $\blacksquare$
