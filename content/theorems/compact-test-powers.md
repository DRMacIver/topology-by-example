---
name: "Testing torsion in the fundamental group on compact domains"
kind: general
concerns:
  properties: [torsion-free-fundamental-group, compact, locally-connected, metrizable]
status: lean
lean: TopologyByExample.CurveTests.Factors.power
---
## Statement

Fix an integer $m>0$. Suppose $X$ passes the
[compact factorisation test](compact-test-iteration.md) for a class
$\mathcal C$ in which $a^m=1$ implies $a=1$ in every fundamental
group. Then the same implication holds at every basepoint of $X$.

## Proof

A loop representing $a$ defines a map $f:S^1\to X$. With $d(z)=z^m$
the circle map $fd$ represents $a^m$. A circle map contracts freely
if and only if its loop class is trivial. Indeed a based contraction
descends through the endpoint identifications. Conversely, cutting a
free contraction along the basepoint track shows that following the
loop by the track gives the track up to homotopy relative to endpoints.
Cancel the track.

Form $M$ from $I\times S^1$ by collapsing the top to one point and
identifying $(0,z)$ with $(0,w)$ whenever $z^m=w^m$. This is the
image of the cylinder under
$(t,z)\mapsto (t,(1-t)z^m,t(1-t)z)$, since this compact-to-Hausdorff
surjection makes exactly the prescribed identifications.
It is compact metrizable and locally connected. For the last point,
components of open sets in the quotient have preimages that are unions
of open components of the corresponding preimages.

If $a^m=1$, a contraction of $fd$ gives a map $F:M\to X$ agreeing
with $f$ on the base circle, parametrised by $b(z^m)=[0,z]$.
Factor $F\simeq ig$ through a member of $\mathcal C$. The cylinder
contracts $gbd$, hence $gb$ contracts by hypothesis. Thus $f=Fb$
also contracts, giving $a=1$. $\blacksquare$
