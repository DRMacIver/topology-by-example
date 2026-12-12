---
name: Locally finite spaces are quasi-sober
kind: implication
hypotheses: [locally-finite]
conclusion: quasi-sober
cross_ids:
  pi-base: [T000513]
status: lean
lean: TopologyByExample.LocallyFiniteSpace.quasiSober
---
## Statement

Every [locally finite](../properties/locally-finite.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. Take a finite open
neighbourhood $U$ of one of its points. The closed sets $X\setminus U$
and $\overline{\{y\}}$ for $y\in F\cap U$ form a finite cover of $F$.
By irreducibility, one of them contains $F$, by induction on the number
of sets in the cover. Since $F$ meets $U$, it must be contained in
$\overline{\{y\}}$ for some $y\in F\cap U$. The reverse inclusion
holds because $F$ is closed. $\blacksquare$
