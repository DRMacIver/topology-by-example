Arrange two rows of finite chains. Each row begins with a singleton,
then a two-point chain, then a three-point chain, and so on. Give
each chain the topology in which the open sets are the upper sets.
Keep the chains separate, except that at the end of the first row
we add a point $\infty$. A set in this row containing $\infty$ is
open exactly when it meets each chain in an open set and misses only
finitely many points.

Each row is rigid, meaning that its only self-homeomorphism is the
identity. In any one chain every nonempty open set contains the
largest point, so the chain is connected. In the second row the
chains are the components, each recognisable by its size. The open
sets recover the order, and a finite linear order has no symmetries
other than the identity. In the first row we can recognise $\infty$
as the only point with no finite open neighbourhood. Remove it and
the same argument applies.

Put the rows together. We can now exchange a chain with its twin in
the other row. Can a homeomorphism take a point to a third destination?

## How far can a point move?

Suppose a homeomorphism $h$ sends $x$ from the first row to the
second. Could $h$ send a point $w$ of the first row to $x$?
Look at the points which, like $w$, stay in that row for
one step and leave on the next. They form a clopen set $T$, a
set both closed and open. Its image $h(T)$ is disjoint from it, since points
of $h(T)$ leave on the very first step. Exchanging $T$ with $h(T)$
would move $w$ within the first row, contradicting rigidity.

The argument works for either row and also for $h^{-1}$. Thus
$h^2$ preserves the two rows. On each row the set of points that stay
in it for one step is invariant and clopen. We can keep $h$ there and fix
the rest of the row. Rigidity forces $h$ to fix every point that
stays in its row. Thus two distinct points in the same row can
never belong to one orbit. Every point with a twin has exactly
two possible destinations. That leaves $\infty$ fixed.

## Which exchanges can happen together?

A whole chain must go together by connectedness. Since $\infty$
is fixed, the inverse image of the first row contains a neighbourhood
of $\infty$. Only finitely many chains can cross. Conversely each
exchange is a homeomorphism, so any finite choice works.
Composing two choices exchanges precisely the
chains chosen once.

What if the rows have symmetries of their own? Suppose these
commute within each row. The paper shows that all symmetries of
the sum commute exactly when each homeomorphism between clopen
parts of opposite rows pairs points fixed by all the symmetries
of their respective rows.

For our two rows the compact-open topology on the group is discrete.
Replace all the chains by singletons and the same arrangement
gives [Robert Israel’s example](https://mathoverflow.net/a/58725)
of discontinuous inversion.
