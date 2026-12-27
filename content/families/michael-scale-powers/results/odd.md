---
name: 'A retraction to the countable core'
order: 23
status: lean
lean: TopologyByExample.MichaelScale.Scale.not_strong_choquet
---
## Statement

If each range meets the odd numbers, no nonempty power of $M_s$
is strongly Choquet.

## Proof

Embed $\mathrm{Fin}$ by doubling every element. For $a\in M_s$,
return the set of $n$ for which $2n\in a$ and $a$ contains no odd
number at most $2n+1$. This is finite by hypothesis, and each
membership test uses only finitely many coordinates. It is a
continuous left inverse to doubling. Compose with a coordinate
projection and use the constant tuples for the embedding into
a power. Strong Choquet passes to retracts, whereas the core is
countable, crowded and Hausdorff and hence fails to be Baire. $\blacksquare$
