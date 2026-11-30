---
name: The closed extension of an Alexandrov space is Alexandrov
kind: transfer
operator: closed-extension
rule: all-implies
property: alexandrov
status: lean
lean: TopologyByExample.ClosedExtension.instAlexandrovDiscrete
---
## Statement

If $X$ is [Alexandrov](../properties/alexandrov.md), then so is its closed extension $X^+$.

## Proof

Let $\mathcal{W}$ be a family of open subsets of $X^+$ and $W = \bigcap \mathcal{W}$. Its
trace $W \cap X = \bigcap_{V \in \mathcal{W}} (V \cap X)$ is an intersection of open
subsets of $X$, so it is open in $X$, since $X$ is Alexandrov. If $W$ is nonempty, every
member of $\mathcal{W}$ is a nonempty open set and so contains the new point $p$; hence
$p \in W$. So $W$ is empty or has open trace on $X$ and contains $p$, and is open in $X^+$. $\blacksquare$

In particular the closed extension of a discrete space, a particular point topology, is
Alexandrov, since discrete spaces are.
