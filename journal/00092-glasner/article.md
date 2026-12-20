Can a group move every point of a compact space even when every
continuous homomorphism from it to the circle is trivial?

The last section of [our survey of topological groups](https://topologybyexample.com/journal/00066/)
left two versions of this question open. We can now answer both.
**There is such a group, even one generated densely by a single
element** (TBE-OP-0079). This refutes the proposed fixed-point
theorem for abelian groups (TBE-OP-0078).

The solution is a compact shift from the [proof project maintained
by Sohail Farhangi](https://github.com/Sohail-Farhangi/Lean-Certificates/tree/edd249e3a16cdc65c8fc4aa1650309e15cfd32ec).
Evgenii Pavlov brought it to Topology by Example. Here we explain
how its periodic approximations fit together and how to obtain a
free action, in which *every* element except the identity moves
*every* point.

## Test the generator

Think of a circle character as a way to assign a rotation to each
group element, continuously and respecting multiplication. If $t$
generates densely, a character is determined by the angle
$\alpha\in\mathbb R/\mathbb Z$ it assigns to $t$.

What if we can find integers $u_k$ with
$$
          t^{u_k}\longrightarrow t,\qquad
          u_k\alpha\longrightarrow 0?
$$
Continuity would force the character to assign angle zero to $t$.
The trick is to build a single shift $t$ with this property for
every proposed angle. The sequence of integers can depend on the
angle. In fact it can handle any countable list of angles at once.

For a dense generator in a first countable group, this test works
both ways. If all the characters are trivial, there must be such a
sequence for each countable list. We prove this by pairing each
power of the generator with the corresponding rotations and taking
the closure of the pairs.

## A step bounded away from zero

Our points are two-sided sequences of points on a three-sphere.
The shift moves the entry in position one to position zero. To
rule out fixed points we keep those two entries a definite distance
apart.

At a finite stage we have a periodic sequence. We want a finite
list of shifts, each of which looks almost like moving by one
place, and between them returning every test vector of angles
close to zero. The number of angles tested together grows at
each stage.

A periodic function supplies the extra motion. Over short times it
hardly changes. At each selected time it undergoes nearly the same
rotation. Multiply it by a fast rotation that completes a whole
number of turns at each selected time. Now the short times
reproduce the old motion and the selected times reproduce one
step. With summable errors we can keep both promises indefinitely.

## Why take the closure last?

The shift moves every point of the resulting compact space. Pass
to a minimal closed invariant subset, where each two-sided orbit
is dense. Only now take the closure of the powers of the restricted
shift in its homeomorphism group.

If an element of this closure fixes one point, it fixes the whole
orbit, since it commutes with the shift. By density it fixes the
entire space, so it is the identity. This gives the free action
asked for in Pestov’s Question 3 (TBE-OP-0482). The group is Polish and the space is
compact metrizable.

There is also a consequence on the integers. Record the times
a point visits a sufficiently small open neighbourhood of itself.
These times have bounded gaps. Yet their pairwise differences have
empty interior in the Bohr topology, the topology of simultaneous
tests by finitely many circle rotations. The same two limits give
a direct route to the negative answer to the difference-set question
recorded by Pestov as Question 2 (TBE-OP-0050).
