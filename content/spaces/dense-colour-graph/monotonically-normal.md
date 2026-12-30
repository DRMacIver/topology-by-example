---
value: false
status: lean
lean: TopologyByExample.ColourGraph.not_monotonically_normal
---
Fix $x$ and suppose $F$ is a [neighbourhood assignment at
$x$](../../theorems/monotonically-normal-local-assignment.md)
given by monotone normality. At each $y$, take a
[supported horizontal prescription](../../theorems/supported-prescriptions-retain-colours.md)
$Q_y$ about its base point such that every solution in the colour
of $y$ gives a graph point in $F(y)$. This is possible by taking a
rectangle at $y$ inside $F(y)$ and shrinking its horizontal side.

The $\mathfrak c$ countable prescriptions together mention only
boundedly many stages by König's theorem. Choose a later test $j$
scheduled for $(\varnothing,D)$ and let $U$ be the clopen side
of this test containing $x$.

For any open neighbourhood $W$ of $x$ choose a supported
prescription $P$ about its base point which suffices for membership
in $W$ in the colour of $x$. Write $P^-$ for its part before $j$,
including all original membership tests. Realize $P^-$ in the
colour of $x$ by a graph point $y$ whose answer to test $j$ is
opposite to that of $x$. Then $y\notin U$.

Now $P^-\cup Q_y$ is consistent since $y$ realizes both. Hence
$P\cup Q_y$ is also consistent, since $Q_y$ uses only tests before
$j$. It is supported because each positive entry retains all its
witnesses. Realizing it in the common colour of $x$ and $y$ gives a
point of $W\cap F(y)$. This contradicts the assignment property for
$U$. $\blacksquare$
