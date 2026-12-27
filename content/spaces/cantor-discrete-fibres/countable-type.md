---
value: false
status: lean
lean: TopologyByExample.CantorDiscreteFibres.not_countableType
---
The traces of the basic neighbourhoods on $C$ give its ordinary
topology, so $C$ is compact. Every open neighbourhood of $C$ contains
all but finitely many entire fibres $D_y$. Indeed, finitely many basic
neighbourhoods contained in the given one cover $C$, and only their
centres can have fibres missing from the union in whole or in part.

Suppose $K\supseteq C$ is compact with a countable outer base.
Since $C$ is uncountable, some $y\in C$ lies outside the countable union
of the finite exceptional sets. Every member of the base contains $D_y$,
so $D_y\subseteq K$. Otherwise the complement of a
[clopen singleton](t2.md) in $D_y\setminus K$ would be a neighbourhood
of $K$ containing no member of the base. But $D_y$ is closed and discrete.
Its complement is open by the same neighbourhoods used to miss $(y,n)$,
and each of its points is isolated. This contradicts compactness of $K$.
$\blacksquare$
