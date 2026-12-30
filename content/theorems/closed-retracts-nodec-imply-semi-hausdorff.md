---
name: Regular open separation by testing one-point identifications
kind: implication
hypotheses: [closed-retracts, nodec]
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.NodecSpace.semiHausdorff_of_closedRetracts
---
## Statement

Every [nodec](../properties/nodec.md) space with
[closed retracts](../properties/closed-retracts.md) is
[semi-Hausdorff](../properties/semi-hausdorff.md).

## Proof

Suppose $x\ne y$ and every regular open neighbourhood of $x$ contains
$y$. For every open $U$ containing $x$, its regularization
$\operatorname{int}\overline U$ then contains $y$. Since the boundary
of $U$ is nowhere dense, each of its subsets is closed. Consequently
$$
U\cup\{y\}=\operatorname{int}\overline U
              \setminus(\partial U\setminus\{y\})
$$
is open.

Send $y$ to $x$ and fix all other points. An open set $U$ containing
$x$ has preimage $U\cup\{y\}$. For any other open set $U$ the
preimage $U\setminus\{y\}$ is open too, since [singletons are closed](closed-retracts-implies-t1.md). Thus $X\setminus\{y\}$ is a retract, so it is
closed. Its being clopen now gives a regular open neighbourhood of
$x$ omitting $y$, a contradiction. $\blacksquare$
