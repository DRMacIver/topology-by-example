---
name: Every Artinian space is convergently strongly Choquet
kind: implication
hypotheses: [artinian]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_artinian
---
## Statement

Every [Artinian](../properties/artinian.md) space is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

An Artinian space is [Alexandrov](artinian-implies-alexandrov.md).
Reply to each mark $x_n$ with its least open neighbourhood $V_n$.
The replies form a decreasing sequence, so some $V_m$ is least among
them. Thus $x_m$ lies in every reply and every marked set. Each
neighbourhood of $x_m$ contains $V_m$ and hence the next marked set.
$\blacksquare$
