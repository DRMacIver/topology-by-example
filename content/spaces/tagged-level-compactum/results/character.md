---
name: 'Character and weight'
order: 4
status: lean
lean: TopologyByExample.TaggedLevels.Compactum.character_weight
---
## Statement

The *weight* of a space is the least infinite cardinal bounding the
size of some base. Its *character* is the least infinite cardinal
$\kappa$ such that each point has a local base of size at most
$\kappa$. For the *pseudocharacter* replace the local base by a family
of open neighbourhoods whose intersection is the singleton.

The weight of $X$ is $\mathfrak b$. Both $X$ and its first derivative
$X'$ have character and pseudocharacter $\mathfrak b$.

## Proof

*Lower bound.* A neighbourhood of $\infty$ in $X'$ contains all but
finitely many of the [$\mathfrak b$ tips](derivatives.md). The intersection
of fewer than $\mathfrak b$ such neighbourhoods therefore contains a tip.
Thus the pseudocharacter of $X'$ is at least $\mathfrak b$.
The same bound holds in $X$ by restriction. In both Hausdorff spaces
a local base at a point has that point as its intersection, so this
also bounds the character from below.

*Upper bound.* At the countably many natural points and the $\mathfrak b$
tips, take countable local bases as in the
[derivative calculation](derivatives.md). At $\infty$ take complements
of finite unions of natural singletons and sets $\{p_f\}\cup C_f$.
These form a local base by the [compact cover argument](convergence.md).
Together all these families give a base of size at most $\mathfrak b$.
It restricts to a base on $X'$, giving the same upper bound for
character and pseudocharacter there. $\blacksquare$
