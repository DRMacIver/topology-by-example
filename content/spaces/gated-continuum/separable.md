---
value: true
status: lean
lean: instance
---
## Proof

Take independent parameters for every coordinate, clamping each proposed
$z_j$ to its permitted interval at the corresponding stage. Every
nonempty open set is reached on a set of parameters with nonempty
interior. Indeed, at a successor take a point in an open box and move
fresh auxiliary coordinates to their endpoints as in the definition.
Keep the specified $z_j$ at their old values and clamp the other
coordinates to their new intervals. This keeps the point in the box.
Near the moved
base point only finitely many constraints affect the specified $z_j$,
so clamping those parameters is continuous there. This gives an open
box of earlier points and new parameters, to which the induction
hypothesis applies. At limits a basic open set involves only finitely
many stages.

There are at most continuum many interval parameters. Their product
has a countable dense set, whose image is dense by the preceding
argument. $\blacksquare$
