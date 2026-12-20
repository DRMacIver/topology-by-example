---
name: Rectangles in the upper Vietoris game
kind: general
status: lean
lean: TopologyByExample.CoverGames.Rule.prod
concerns:
  properties: [k-menger, omega-menger, strategically-k-menger, omega-lindelof]
  operators: [product]
---
## Statement

Let $X,Y$ be nonempty and let $\mathcal T$ denote the singletons,
finite subsets or compact subsets, with the upper Vietoris topology.
For every [observation rule and response size](scheduled-upper-vietoris.md)
the second player wins on the targets of $X\times Y$ exactly when the
second player wins the ordinary game on
$\mathcal T(X)\times\mathcal T(Y)$.

## Proof

Pass to the [ordinary game on the target space](scheduled-upper-vietoris.md).
A continuous map between upper spaces transfers wins from its domain
to its codomain if each target is contained in some image target.
The same holds for a pair of targets with coordinatewise containment.
Indeed, pull back each offer and lift each selected set to an original
member. Every open neighbourhood of a target contains all smaller
targets. Covering the image therefore covers the codomain. Lifts can
be fixed for each current offer.

*From pairs to the product.* Send $(K,L)$ to $K\times L$.
An open set containing $K\times L$ contains an open rectangle about it
by compactness of both targets and the tube lemma. This gives continuity.
Every product target is contained in the product of its projections.

*From the product to pairs.* Send a target to its projections. The
preimage of $\Box U\times\Box V$ is $\Box(U\times V)$. Every pair of
nonempty targets occurs by taking their product. When a trace is empty,
enlarge it by one point of its factor, using nonemptiness. This is
needed only for finite or compact targets. The image is thus cofinal in
the required sense. $\blacksquare$
