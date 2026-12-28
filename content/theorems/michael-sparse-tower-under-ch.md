---
name: An uncountable sparse tower under CH
kind: general
concerns: {properties: [gamma-space]}
status: lean
axioms: [ch]
lean: TopologyByExample.MichaelTower.exists_family
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md) there is a
[sparse tower](michael-sparse-tower-gamma.md) of length $\omega_1$.
Thus adjoining the finite supports and isolating the tower members
gives a γ-space with uncountably many isolated points.

## Proof

List the strictly increasing sequences of natural numbers in order
type $\omega_1$. At stage $\alpha$ choose an infinite set $a$ almost
contained in all earlier tower members. For this, exhaust the
countably many earlier members by finite families. Each finite
intersection is infinite, since it contains all but finitely many
points of the member with largest index. Choose successively larger
numbers from the successive intersections.

Thin $a$ to an infinite set $x_\alpha$ leaving infinitely many points
of $a$ unused and missing infinitely many intervals of each sequence
listed up to and including $\alpha$. To do so, schedule each of those
sequences infinitely often. At each step reserve a fresh point of $a$,
pass beyond a whole interval of the scheduled sequence, and take a
point of $a$ beyond it. Continue above the point just taken. The
reserved points ensure that $x_\alpha$ differs from each earlier
member even modulo finite sets.

This constructs the required tower. The [interval argument](michael-sparse-tower-gamma.md)
gives the γ property, and the distinct tower members are all isolated.
$\blacksquare$
