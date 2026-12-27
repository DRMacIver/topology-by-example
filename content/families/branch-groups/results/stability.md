---
name: 'Stability at and above the size of the alphabet'
order: 18
status: lean
lean: TopologyByExample.ThinBranch.stable_iff
---
## Statement

Call a space *$\kappa$-stable* if every continuous Hausdorff
image admitting a continuous bijection onto a Hausdorff space
of weight at most $\kappa$ has network weight at most $\kappa$.
For $\kappa\ge |I|$, the group $G$ is $\kappa$-stable if and
only if $|B|\le\kappa$.

## Proof

*From the size bound to stability.* By the [size formula](sizes.md),
every image has at most $\kappa$ points. The singletons give a network.

*From stability to the size bound.* Send each point to its indicator
in the ordinary product $2^T$. Each coordinate is continuous.
With the range as target this gives a continuous bijection to a
Hausdorff space of weight at most $|T|=|I|$ by counting finite
tests. Apply stability to the identity image of $G$, whose
[network weight](sizes.md) is at least $|B|$. $\blacksquare$
