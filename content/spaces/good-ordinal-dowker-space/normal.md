---
value: true
status: lean
lean: instance
---
## Proof

If a closed set $F$ meets $L_n$ uncountably, then $F$ contains $C\cap L_{n+1}$
for some club $C$. Apply [club guessing](../../axioms/club-guessing-star.md)
to $F\cap L_n$. At each $\alpha\in C\cap L_{n+1}$, cofinally many ladder
points belong to $F\cap L_n$. They occur as centres of retained pieces
in every basic neighbourhood of $\alpha$, so $\alpha\in F$.

The intersection of a club with a stationary set is uncountable. Repeating
the argument, any uncountable closed set contains the intersection of
each sufficiently high level with some club. Two such sets meet, since
the intersection of two clubs is a club.

Of two disjoint closed sets, one therefore lies in a countable initial
segment $[0,\alpha]$. This segment is clopen by the bounds on the basic
sets. It is regular by the [clopen base](zero-dimensional.md) and Lindelöf
by countability, hence normal. Separate the traces there and add the
complement of the segment to the neighbourhood of the second set.
$\blacksquare$
