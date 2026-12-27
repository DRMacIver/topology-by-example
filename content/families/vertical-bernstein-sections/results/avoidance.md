---
name: 'Keeping a trajectory out of a countable set'
order: 13
status: lean
lean: TopologyByExample.VerticalBernstein.protect_run
---
## Statement

Let $Q$ be a countable $G$-invariant set. Fix either choice of allowed
motions in the [interpolation result](interpolation.md) and a finite
table with both ends outside $Q$, obeyed by the current motion.
Starting outside $Q$, follow any finite list of steps as in
[the word description](words.md). After an arbitrarily small allowed
change preserving the table, a larger finite table fixes the endpoint
outside $Q$.

## Proof

Follow the steps in order. Whenever the table already determines a
step of the variable or its inverse, the prescribed value misses $Q$.
Otherwise interpolate a nearby value outside $Q$ and record this pair.
Every allowed neighbourhood of values contains uncountably many points,
even in a single fibre. The intervening old motions preserve the
complement of $Q$. All changes can be made within the original open
restriction, since the path has only finitely many steps. $\blacksquare$
