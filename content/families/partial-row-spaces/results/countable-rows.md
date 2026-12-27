---
name: 'Countably many dense rows'
order: 9
status: lean
lean: TopologyByExample.InitialRows.dense_family
---
## Statement

If $|L|\le\mathfrak c$, then $2^L$ has a countable dense subset.

## Proof

Assign distinct binary sequences $c_i$ to the positions $i\in L$.
For every natural number $n$ and map $g:2^n\to 2$, take the row
$i\mapsto g(c_i|_n)$. This gives countably many rows. For a given
finite set of positions, choose $n$ so that their first $n$ bits
distinguish the associated sequences. A suitable $g$ now gives any
prescribed pattern at these positions. $\blacksquare$
