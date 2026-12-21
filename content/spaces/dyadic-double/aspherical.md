---
value: true
status: lean
lean: TopologyByExample.DyadicDouble.aspherical
---
The [cutoff homotopy](../step-induced-labels/aspherical.md) contracts
$E$. Distinct translates of each function by constants have distance
one, so balls of radius less than $1/2$ give covering charts for
both quotients. Thus $X$ and $Y$ are aspherical. A lift to $E$ of a
loop in $Y$ also lifts its image in $X$. If that image is nullhomotopic,
the lift closes and contracts in $E$. Hence $f$ induces an injection
on fundamental groups.

Folding both copies of $X$ together and mapping $Y$ by $f$ gives a
continuous map $D\to X$. On the two [open sets](results/fundamental-group.md)
it is a homotopy equivalence, and on their intersection it induces
the injection just proved. Thus all three inclusions into $D$ are
injective on fundamental groups. The aspherical union theorem applies
since $D$ is [locally contractible](locally-contractible.md) and
has a simply connected covering space. $\blacksquare$
