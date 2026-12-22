---
name: 'Specialisations in a door space share a point'
kind: general
concerns: {properties: [door]}
status: lean
lean: TopologyByExample.DoorSpace.specializes_share
---
## Statement

Let $X$ be a [door space](../properties/door.md) and let $a \neq b$ and $c \neq d$ be points of $X$ with $b \in \overline{\{a\}}$ and $d \in \overline{\{c\}}$. Then $a = c$ or $b = d$.

## Proof

Every open set containing $b$ contains $a$, and every open set containing $d$ contains $c$. Suppose that $a \neq c$ and
$b \neq d$. Then $c \notin \{a, d\}$ and $b \notin \{a, d\}$. The set $\{a, d\}$ is not open, because it contains $d$ and not
$c$. It is not closed, because it contains $a$ and not $b$. This contradicts the door property. $\blacksquare$
