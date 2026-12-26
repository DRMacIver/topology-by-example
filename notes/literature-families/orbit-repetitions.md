# Repeating all the homeomorphism orbits

Banič, Erceg, Kennedy, Mouron and Nall, *Transitive mappings on the
Cantor fan* (arXiv:2304.03350v2, Definition 2.6 on p. 4, Definition
3.34 and Observation 3.35 on p. 17), describe the fan by segments and
by collapsing one end of a cylinder. Write a segment point as $(t,tb)$,
with $b$ a point of a binary cube. Height zero is the collapsed end.
We use their description of the fan and allow the index set of the
cube to be arbitrary.

## Why repeat the orbits?

A cone is easy to contract but its apex can prevent homogeneity.
In the subspace of sequences visiting every orbit infinitely often,
two sequences can be matched orbit by orbit. Combine the bijections
on index sets, then apply one homeomorphism to each coordinate.
The inverse preserves the same condition. One may also vary a free
coordinate in a basic open set, so the factor is a retract and its
failure of local connectedness persists.

Given homotopies in all the coordinates, run the $i$th at speed
$i+1$, stopping at its endpoint. For any positive time the tuple
differs in finitely many positions from its final value. Thus it
stays in the subspace. Continuity follows coordinate by coordinate.
Conversely a single nullhomotopic basic neighbourhood contracts
the factor by restricting to a free coordinate and projecting.

## Covers and category

Suppose the factor is $T_1$ and has at least two orbits. Fix a point
$a$. At stage $n$ use open sets requiring a tuple to differ from $a$
on a specified set of $n+1$ indices. Every tuple has infinitely many
such indices. Against finite selections, insert a repeating tuple at
strictly increasing indices, choosing the $k$th to avoid every index
used in the first $k+1$ selections. Fill the gaps with $a$. This
tuple escapes every selection.

For the fans, the apex orbit is nowhere dense. Its inverse images
under the open projections cover the repetition space, making it
meagre. The orbits are $F_\sigma$ by the action on heights and the
transitivity of flips at each height. A countable list of witnesses
for repeated visits to the closed pieces gives a closed set in the
product of a Polish selector space with the compact power. Projection
gives K-analyticity even for the nonseparable example.

The three fan examples also give the combination asked for in
TBE-OP-11479. Pull request #1839 already supplies a witness, so the
family carries no additional claim for that problem.

## Verification

The family and its four examples passed 115 original claim checks.
The review covered the mathematical statements and proofs of 62
records, including the circle example where the repetition condition
is automatic.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
