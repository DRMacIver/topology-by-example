---
name: 'Countable extent, Lindelöfness and the Rothberger property agree on subspaces of nodec spaces of countable π-weight'
kind: general
concerns:
  properties: [nodec, countable-pi-weight, countable-extent, countable-spread, hereditarily-separable, hereditarily-lindelof, lindelof, rothberger]
status: lean
lean: TopologyByExample.RigidTraces.equivalent
---
## Statement

Let $Y$ be any subspace of a [nodec](../properties/nodec.md)
space $X$ with [countable π-weight](../properties/countable-pi-weight.md).
The following conditions on $Y$ are equivalent.

* It has [countable extent](../properties/countable-extent.md).
* It has [countable spread](../properties/countable-spread.md).
* It is [hereditarily separable](../properties/hereditarily-separable.md).
* It is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
* It is [Lindelöf](../properties/lindelof.md).
* It is [Rothberger](../properties/rothberger.md).
* Every subspace of $Y$ is Rothberger.
* $Y$ meets every nowhere dense subset of $X$ in a countable set.

## Proof

If $Y$ has countable extent, it meets every nowhere dense subset
of $X$ countably, since all subsets of a nowhere dense set are
closed in $X$. The last condition gives hereditary separability by
the [π-base argument](nodec-countable-pi-weight-countable-extent-imply-hereditarily-separable.md).
For each $A\subseteq Y$ that argument only needs the remainder
$A\setminus\overline D$ to be countable. It is nowhere dense in $X$
and contained in $Y$.

Hereditary separability gives countable spread since every
separable discrete space is countable. Countable spread gives
countable extent in every subspace. Also every subspace of $X$ is
nodec, since a relatively nowhere dense set is nowhere dense in $X$.
Hence in the hereditarily separable case
[every subspace of $Y$ is Rothberger](separable-nodec-countable-extent-imply-rothberger.md).

Every Rothberger space is Lindelöf, and Lindelöf spaces have
countable extent. This closes both the hereditary and ordinary
chains of implications. $\blacksquare$
