---
name: 'Simulating the strong Choquet game'
order: 8
when: [t1]
status: lean
lean: TopologyByExample.CountableDeletion.strongly_choquet
---
## Statement

If $X$ is $T_1$ and [strongly Choquet](../../../properties/strongly-choquet.md),
then $X'$ is strongly Choquet.

## Proof

Fix a winning strategy for the second player on $X$. In the game on
$X'$ write $(x_n,U_n)$ for the first player's move in round $n$.
Choose an open neighbourhood $O_n$ of $x_n$ in $X$ such that
$C_n=O_n\setminus U_n$ is countable. Also choose increasing finite sets
$C_n(k)$ with union $C_n$. Make all such choices by fixed rules.

*The simulated game.* In round $n$ play against the strategy on $X$
by marking $x_n$ in
$$
\left(O_n\setminus\bigcup_{i<n} C_i(n)\right)
\cap \bigcap_{i<n} V_i,
$$
where $V_i$ is the earlier reply in $X$, taken open by passing to its
interior if necessary. This set is open since $X$ is $T_1$.
If the strategy replies with $V_n$, play $U_n\cap V_n$ in $X'$.

*Legality and the win.* Inductively, $x_n$ belongs to each earlier
$U_i\cap V_i$, so it avoids $C_i(n)$ and lies in the displayed set.
This gives a legal play of the game on $X$. A point in all the simulated
moves belongs to every $O_i$ and avoids every $C_i$, since each element
of $C_i$ is removed by some later move. It belongs to every $U_i$, as
required. $\blacksquare$
