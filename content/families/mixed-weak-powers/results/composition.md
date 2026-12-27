---
name: 'Discontinuity of composition at the identity'
order: 16
status: lean
lean: TopologyByExample.WeakProduct.Switch.composition_discontinuous
---
## Statement

With the [compact-open topology](../../../properties/compact-open-homeo-group.md)
on the homeomorphism group of $M(G,I,L)$, composition is discontinuous
at the pair of identity maps.

## Proof

Choose countably many coordinates where the centre has the same entry.
Distinguish one coordinate $j$ and arrange the others in rows indexed
by $\mathbb N$, with positions $0,1,\dots$ in each row. Write $x_n$ for
the tuple obtained from $b$ by interchanging $1$ and $\star$ at
positions $0$ through $n$ of row $n$. Then $x_n\to b$ since every
finite test misses all but finitely many of these rows. Thus
$K=\{b\}\cup\{x_n:n\in\mathbb N\}$ is compact. Let $U$ be the open set
of tuples retaining the activity of $b$ at $j$. The identity sends
$K$ into $U$.

We show that for any two neighbourhoods of the identity one can find
$f,g$ in the respective neighbourhoods with $g(f(x_n))\notin U$ for
some $n$.

*The first neighbourhood.* It contains every homeomorphism preserving
the entries on a suitable finite set of coordinates. Indeed, for each
of finitely many subbasic requirements $f(C)\subseteq V$ with $C$
compact in the open set $V$, cover $C$ by finitely many basic cylinders
inside $V$ and retain their coordinates. Choose a row $r$ avoiding all
retained coordinates. For all sufficiently large $n$, exchanging rows
$r$ and $n$ gives a [permutation](coordinate-permutations.md) $f$
in this neighbourhood.

*The second neighbourhood.* Define $g$ to exchange $j$ and position
$n$ of row $r$ if every position before $n$ in that row has changed
activity from $b$, and to do nothing otherwise. The condition is clopen
and invariant under the exchange, so $g$ is a homeomorphism. For fixed
$r$ the conditions decrease to the empty set as $n$ grows, by finite
support. They eventually miss any compact set. Hence $g$ belongs to
the second neighbourhood for all sufficiently large $n$.

For such a common $n$, the tuple $f(x_n)$ changes activity at every
position through $n$ in row $r$. Applying $g$ therefore changes the
activity at $j$, as required. $\blacksquare$
