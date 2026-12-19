Start with a family of sets closed under finite unions and finite
intersections. Take all countable unions, then all countable
intersections, then all countable unions again, and keep going.

Suppose the union of the finite levels is itself closed under both
countable operations. Every set in that union has a finite rank, the first
step at which it appears. Can you stop after a fixed number of steps?

Arnold W. Miller asked this in *Descriptive Set Theory and Forcing*,
Question 4.4 (TBE-OP-0572). The answer is no. In fact every single
step can add sets.

### Why a countable union might lose complexity

Take disjoint nonempty sets $X_0,X_1,\ldots$, each with its own family of
allowed subsets including the empty set and the whole component.
A set is allowed in the sum if its part in each component belongs
to the corresponding family and it obeys one further rule.
Whenever it meets $X_j$, it must contain
all of $X_0,\ldots,X_{j-1}$. Only one component can be partially
filled.

Imagine taking the union of a sequence of such sets, each harder
to describe than its predecessor. If the sets meet components
with arbitrarily large indices, the union is the whole space.
If $X_j$ is the last component met, the union contains every
earlier component in full. Only the union inside $X_j$ needs
work.

That is the point of an ordinal sum. In the paper we prove that
it works over any linear order. Each finite level can be read off
one component at a time, and so can the union of the levels.
Closure under complements would change the problem. Even the
complement of the first component breaks the rule.

### How long can one component take?

We want each example to finish in a finite number of steps,
taking longer as the index increases. Miller himself studied how to
generate sets of prescribed complexity by observing leaves of
labelled trees, allowing errors on meagre sets. Our version uses
two kinds of vertex. An unmarked vertex has all children marked.
A marked vertex has exactly one unmarked child.

At depth one, seeing one unmarked child tells you that the root
is marked. Take the union over all possible positions of
the unmarked child and you have detected every marked root.
Detecting an unmarked root requires ruling out every exception.

The paper proves the exact cost at arbitrary positive depth $h$.
Starting with finite Boolean combinations of clopen tests on
the leaves and allowing meagre changes, it takes $h+1$ alternating
steps to reach all sets with the Baire property. The lower bound
comes from finding a child whose value is unrestricted in an open
set. Varying just that child turns a proposed short description
into one on a tree of smaller depth. Choosing the remaining marked children’s sequences
generically keeps the meagre errors under control.
