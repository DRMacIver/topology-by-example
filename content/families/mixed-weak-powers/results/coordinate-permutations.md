---
name: 'Permuting coordinates with equal central entries'
order: 10
status: lean
lean: TopologyByExample.WeakProduct.Switch.many_homeomorphisms
---
## Statement

The homeomorphism group of $M(G,I,L)$ has at least $2^{|I|}$
elements.

## Proof

One of $L$ and $I\setminus L$ has cardinality $|I|$. Every permutation
of this set extends by the identity on the remaining indices and acts
by a homeomorphism on $M(G,I,L)$. It preserves $b$, carries finite
supports to finite supports and permutes the coordinate projections.
The action is faithful, as we can detect the image of each coordinate
by changing its activity alone at $b$.

Split the chosen set into $|I|$ pairs. Swapping the members of any
chosen collection of pairs gives $2^{|I|}$ distinct homeomorphisms. $\blacksquare$
