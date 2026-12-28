---
name: Strategically Menger spaces are productively Lindelöf
kind: implication
hypotheses: [strategically-menger]
conclusion: productively-lindelof
status: lean
lean: TopologyByExample.ProductivelyLindelof.of_strategicallyMenger
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
space is [productively Lindelöf](../properties/productively-lindelof.md).

## Proof

Fix a winning strategy for the second player on $X$, a Lindelöf space
$Y$ and an open cover of $X\times Y$. We may assume both spaces are
nonempty. Build a tree of plays starting with the empty history.

At a given history, fix $y\in Y$. For each $x\in X$ choose an open
rectangle $A_x\times B_x$ about $(x,y)$ inside a member of the cover.
Offer the sets $A_x$ to the strategy as the next move. For each of its
finitely many choices retain one corresponding rectangle. Intersecting
their second factors gives an open neighbourhood $V_y$ of $y$, with
$V_y=Y$ if there were no choices.

Do this for every $y$. Countably many of the $V_y$ cover $Y$. For each
of these keep the proposed move as a successor in the tree and record
the original cover members containing the retained rectangles. Over all
finite histories in the tree we record only countably many sets.

Given $(x,z)\in X\times Y$, follow a branch by always choosing a successor
with $z\in V_y$. At some round the strategy selects a set containing $x$.
The corresponding rectangle contains $(x,z)$, so the recorded sets cover
the product. $\blacksquare$
