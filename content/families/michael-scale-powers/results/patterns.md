---
name: 'Prescribing finite patterns'
order: 20
status: lean
lean: TopologyByExample.MichaelScale.Scale.dense_codes
---
## Statement

There are scales whose ranges are dense in Cantor space. They can
also be required to meet the odd numbers, and to be dominating if
$\mathfrak b=\mathfrak d$.

## Proof

Start with a scale $f$ and assign to its indices all pairs $(F,k)$
with $F$ finite and $k\in\mathbb N$, allowing repetitions. Put
$h=\max(F\cup\{k\})$. At the index $\alpha$ assigned $(F,k)$, list
$F$ in increasing order, then for $n\ge |F|$ use
$$
  s_\alpha(n)=2\big((n+1)(f_\alpha(n)+1)+h\big)+1.
$$
This changes the prescribed prefix and makes all subsequent entries
odd. The multiplier $n+1$ eventually absorbs any fixed difference
of heights, so the strict eventual inequalities persist. Each new
term eventually dominates the original one. Every cylinder is met
by prescribing its finite support and length.

To construct the starting scale, enumerate an unbounded family of
size $\mathfrak b$, taking a dominating family when the two
cardinals agree. At each stage choose a strictly increasing function
eventually greater than the prescribed function and every earlier
choice. There are fewer than $\mathfrak b$ constraints at that stage. $\blacksquare$
