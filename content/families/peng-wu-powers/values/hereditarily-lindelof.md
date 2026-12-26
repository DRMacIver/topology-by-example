---
property: hereditarily-lindelof
value: true
status: lean
lean: TopologyByExample.PengWuPowers.hereditary_power
when: [lower]
---
For $k\leq n$ extend a tuple by zeros to embed $G_n^k$ into $G_n^n$.
Suppose the latter contains a subspace with an open cover having no
countable subcover. Recursively choose $x_\xi$ outside the previously
chosen cover members, and a basic neighbourhood of $x_\xi$ inside a
cover member relative to the subspace, for $\xi<\omega_1$. Thus no
later point belongs to an earlier neighbourhood.

Record the finitely many rows tested, the columns in the expression
for $x_\xi$, and $\xi$ itself. Thin these finite sets to an uncountable
$\Delta$-system and arrange the remainders in successive blocks above
the common root. Thin again so that the positions in the ordered sets
have fixed roles, the vector coefficients are fixed elements of $D^n$
and the open tests at each position come from a fixed countable base
of $\mathbb R^n$ and are the same throughout.

All points now pass the tests on the root. On the remaining rows the
root columns vanish. For each row test the target meets the span of
the remaining coefficient vectors evaluated there, since $x_\xi$
passes its own tests. Apply [simultaneous approximation](../results/simultaneous.md)
to the ordered remainders as both row and column families. Use zero
coefficients at positions unused as columns and the whole space at
untested rows. The remainders may be taken nonempty since they
contain the distinct indices off the root. We obtain a later point
passing all the tests of an earlier neighbourhood, a contradiction. $\blacksquare$
