---
name: 'Remembering one prior cover'
order: 12
when: [compact]
status: lean
lean: TopologyByExample.CountableDeletion.two_markov
---
## Statement

If $X$ is compact and $|X|\le\aleph_1$, then $X'$ is
[2-Markov Menger](../../../properties/2-markov-menger.md).

## Proof

Use the [2-Markov strategy](../../../spaces/fortissimo-aleph-one/2-markov-menger.md)
on the Fortissimo space on $\omega_1$. The
[transfer argument](fortissimo-games.md) works with any injection
from $X'$ to this space. Surjectivity is unnecessary since only
the images of points of $X'$ need to be covered. $\blacksquare$
