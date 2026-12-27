---
name: Nonempty compact sets of countable character under proper surjections
kind: general
concerns:
  properties: [has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.preimage
---
## Statement

Let $f\colon X\to Y$ be a continuous closed surjection with compact fibres.
If $Y$ has [a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md), then so does $X$.

## Proof

For a compact $L\subseteq Y$, its preimage is compact.
Indeed, for each $y\in L$ finitely many members of an open cover of
$f^{-1}(L)$ cover the fibre over $y$. Their union contains the preimage
of a neighbourhood of $y$ since $f$ is closed. Finitely many such
neighbourhoods cover $L$. Moreover if $W$ is open and contains $f^{-1}(L)$,
then $Y\setminus f[X\setminus W]$ is an open neighbourhood of $L$
whose preimage lies in $W$. Thus a countable outer base at $L$
pulls back to one at $f^{-1}(L)$.

Choose $L$ nonempty of countable character. Its preimage is nonempty
by surjectivity. $\blacksquare$
