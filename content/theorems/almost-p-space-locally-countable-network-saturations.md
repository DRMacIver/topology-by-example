---
name: Singleton saturations in almost P-spaces with local countable networks
kind: general
concerns: {properties: [almost-p-space, locally-countable-network]}
status: lean
lean: TopologyByExample.AlmostPSpace.interior_saturation_of_localNetwork
---
## Statement

If an [almost P-space](../properties/almost-p-space.md)
[locally has a countable network](../properties/locally-countable-network.md),
the saturation of each singleton has nonempty interior.

## Proof

Fix $x$ and let $H$ be the intersection of all open neighbourhoods of $x$.
Take a neighbourhood $S$ of $x$ with a countable network $\mathcal N$
in its subspace topology. For every $N\in\mathcal N$ with $N\not\subseteq H$,
choose an open neighbourhood $U_N$ of $x$ missing some point of $N$.

The intersection of $\operatorname{int}S$ and all these $U_N$ is
a $G_\delta$ set containing $x$, so its interior $W$ is nonempty.
Every $y\in W$ belongs to some $N\in\mathcal N$ with $N\subseteq W$.
Such an $N$ must lie in $H$, since otherwise $W\subseteq U_N$ would
force $N\subseteq U_N$. Hence $W\subseteq H$. $\blacksquare$
