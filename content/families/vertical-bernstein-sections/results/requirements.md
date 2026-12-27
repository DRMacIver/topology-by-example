---
name: 'Meeting countably many requirements'
order: 17
status: lean
lean: TopologyByExample.VerticalBernstein.realize_tasks
---
## Statement

Choose either class of [allowed motions](interpolation.md) and a set
of legal pairs. Start with a finite table of legal pairs fitted by
some allowed motion. Suppose each of countably many requirements has
the following property for every such table and motion.

Within every neighbourhood of the motion one can find an allowed
motion fitting an enlarged legal table, such that every sufficiently
nearby motion fitting the enlarged table satisfies the requirement.

Then one allowed motion fitting the original table satisfies all
the requirements.

## Proof

Use a [complete metric](motions.md) on the motion group. The allowed
class is closed, since the multiplier condition is a family of
pointwise equations. Enumerate the requirements, repeating a vacuous
one as needed. At stage $n$ choose a motion and enlarged table as
above inside the preceding open neighbourhood. Choose an open
neighbourhood of the new motion whose closure is contained in the
preceding open set, in the ball of radius $1/(n+1)$ about the motion
and in the neighbourhood enforcing the requirement given the table.

The centres form a Cauchy sequence. Its limit is allowed, belongs
to each chosen closure and fits every table by continuity of
evaluation. It satisfies every requirement. $\blacksquare$
