---
property: realcompact
value: false
when: [second-countable, hausdorff]
status: lean
lean: TopologyByExample.HomogeneousSigma.not_realcompact
---
Suppose $e$ embeds $S(X,I)$ as a closed subspace of a real power.
By [extension](../results/extension.md), all its coordinate functions
extend continuously to $X^A$. Combine these extensions into a map $G$.
The subspace $S(X,I)$ is dense, since any finite prescription of
entries can be completed using $b$. Hence $G$ has image in the
closed image of $e$.

Composing with $e^{-1}$ gives a retraction of $X^A$ onto $S(X,I)$.
In a Hausdorff space a retract is closed, being the equalizer of the
retraction and the identity. This contradicts density, since choosing
a different value from $b$ at every coordinate gives a tuple outside
$S(X,I)$. $\blacksquare$
