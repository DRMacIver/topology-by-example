---
name: Weak Lindelöfness for path-connected spaces with a countable dispersion set
kind: implication
hypotheses: [path-connected, has-countable-dispersion-set]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.PathDispersion.weaklyLindelof_of_path
---
## Statement

Every [path-connected](../properties/path-connected.md) space with
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

We show more generally that countably many path components suffice.
Adjoin to a countable dispersion set $D$ one point of each path
component, giving a countable set $A$. We claim that each point
belongs to $\overline A$ or specialises to a member of $A$.

Suppose $x\notin\overline A$. If $x$ is closed, consider any path
starting at $x$. The inverse image of $\{x\}$ is closed. It is also
open, since each parameter mapping to $x$ has a connected neighbourhood
mapping into $X\setminus\overline A$. Its image lies in the totally
disconnected complement of $D$ and must be a singleton. Connectedness
of the interval makes the path constant. Thus $x$ forms a singleton
path component, contrary to the choice of $A$.

Hence there is a point $y\ne x$ in $\overline{\{x\}}$. The pair
$\{x,y\}$ is connected since every neighbourhood of $y$ contains $x$.
As $x\notin D$, this forces $y\in D$, proving the claim.

Given an open cover, choose countably many members covering $A$.
Their union contains each point specialising to a member of $A$,
so its closure is the whole space. $\blacksquare$
