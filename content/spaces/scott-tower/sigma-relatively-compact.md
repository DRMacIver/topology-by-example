---
value: true
status: lean
lean: TopologyByExample.ScottTower.sigma_relative
---
For each $c\in C$, take a member $U$ of the given open cover
containing $(n+1,z_c)$. Its trace on $X_n$ contains an ordinary
Cantor neighbourhood of $c$. Otherwise, for each $i$ choose a
missed code $a_i$ agreeing with $c$ on its first $i$ bits.
Encode these terms by a code $x$ centred at $c$.

In level $n+1$ the successive cuts of $x$ increase to $z_c$ in
the order. Indeed, they converge to $z_c$ in the Cantor topology,
and the [order graph between any two levels is closed](results/order.md),
so every upper bound of the cuts is above $z_c$. Scott openness
therefore puts a cut $x^{(k)}$ in $U$ at level $n+1$. It lies below
$(n,a_k)$, contradicting the choice of $a_k$.

These Cantor neighbourhoods for all $c$ cover the compact space
$C$. Finitely many suffice, so the corresponding members cover
$X_n$. The levels form a countable cover of the tower. $\blacksquare$
