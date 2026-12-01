---
name: Completely metrizable locally connected spaces are locally path connected
kind: implication
hypotheses: [completely-metrizable, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
references:
  - {source: fremlin-1992-finite-length, locator: 'Lemma 3A, p. 454'}
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md),
[locally connected](../properties/locally-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Choose a compatible complete metric on $X$. The assertion is vacuous when
$X$ is empty. Otherwise fix a point $o$ and send $x$ to the
bounded continuous function $z\mapsto d(x,z)-d(o,z)$. With the supremum norm
this is an isometric embedding into a Banach space. Its image is closed,
since $X$ is complete.

Let $V$ be a connected open subset and let $x,y\in V$. For each positive
$\varepsilon$, local connectedness gives small connected open neighbourhoods
inside $V$, with diameter at most $\varepsilon$. Points reachable from $x$
by finite chains of these neighbourhoods form a relatively clopen subset of
$V$. Hence every point of $V$ is reachable.

Use such chains to construct polygonal paths in the Banach space from $x$ to
$y$, with each segment labelled by a connected open set containing its
endpoints. Refine every segment using chains inside its labelled set. Choose
the labels at stage $n$ to have diameter at most $2^{-n}$. Preserve the
parameter intervals of the old pieces when concatenating their replacements.
The change from stage $n$ to stage $n+1$ is then bounded uniformly by
$2^{1-n}$. The polygonal paths therefore converge uniformly to a continuous
path with the same endpoints.

Every point on the $n$th polygon lies within $2^{-n}$ of a vertex in $V$.
The limiting path thus lies in the closure of the embedded $V$. Transfer it
back to $X$ using the embedding.

Finally, given a neighbourhood $O$ of $x$, choose a connected open
neighbourhood $V$ of $x$ whose closure lies in $O$. The construction joins
$x$ to every point of $V$ inside $O$. Thus the path component of $x$ in $O$
is a path connected neighbourhood of $x$ contained in $O$. These path
components give the required neighbourhood basis. $\blacksquare$
