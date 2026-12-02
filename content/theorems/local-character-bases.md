---
name: Local character and open neighbourhood bases
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.exists_open_localBase_cardinal_eq
references:
  - {source: juhasz-1980-cardinal, locator: 'p. 7, Definition 1.14'}
---
## Statement

A *local base at a point* $x$ is a family of neighbourhoods of $x$ such
that every neighbourhood of $x$ contains a member of the family.
The *local character* $\chi(x,X)$ is the least cardinality of a local base
at $x$. The *character* of $X$ is
$\chi(X)=\sup_{x\in X}\chi(x,X)$.

Every point $x$ has an open local base of cardinality exactly $\chi(x,X)$.

## Proof

The family of all neighbourhoods of $x$ is a local base, so the least
cardinality of such a family exists. Choose a local base $\mathcal B$
attaining that minimum. For each $B\in\mathcal B$, choose an open
neighbourhood $V_B$ of $x$ contained in $B$. The family of sets $V_B$ is
an open local base with cardinality at most $|\mathcal B|$. Minimality
makes its cardinality exactly $\chi(x,X)$. $\blacksquare$

Every local base is nonempty, since it must refine the neighbourhood $X$.
Consequently an isolated point has character one: its singleton alone is
a local base. The supremum defining the character of the empty space is zero.
