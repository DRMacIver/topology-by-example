---
name: 'When a power is Baire'
order: 22
status: lean
lean: TopologyByExample.MichaelScale.baire_iff
---
## Statement

For nonempty $I$, $M_s^I$ is Baire exactly when $A_s$ is dense
in Cantor space.

## Proof

*Dense codes imply Baireness.* If the codes are dense, they form a dense discrete subspace of
$M_s$. Their product is dense in $M_s^I$ and is Baire. Indeed,
in a product of discrete spaces one can respond in the strong
Choquet game by fixing finitely many coordinates at the marked
point. All these restrictions together are consistent.

*Baireness implies density.* If a nonempty cylinder misses $A_s$, its trace in $M_s$ consists
of finite sets. This countable open subspace has no isolated
points, so $M_s$ is not Baire. A nonempty power maps openly and
continuously onto $M_s$, and an open continuous image of a Baire
space is Baire. $\blacksquare$
