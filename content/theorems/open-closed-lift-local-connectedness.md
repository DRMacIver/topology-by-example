---
name: 'Lifting local connectedness through finite-to-one maps'
kind: general
concerns: {properties: [locally-connected, regular, t2, finite]}
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_open_closed_finite_fibres
---
## Statement

Let $f:X\to Y$ be continuous, open and closed with finite fibres.
If $X$ is regular Hausdorff and $Y$ is locally connected, then $X$
is locally connected.

## Proof

Fix $x$ and a neighbourhood $U$ of $x$. Put $y=f(x)$. Take a closed
neighbourhood $K\subseteq U$ meeting $f^{-1}(y)$ only in $x$.
This is possible by regularity and finiteness of the fibre. The set
$$V=f(\operatorname{int}K)\setminus f(\partial K)$$
is an open neighbourhood of $y$. For every $W\subseteq V$ we have
$$A=K\cap f^{-1}(W)=\operatorname{int}K\cap f^{-1}(W).$$
Hence $f:A\to W$ is closed by the first description and open by the
second. It is onto by the choice of $V$.

Choose $W$ to be a connected neighbourhood of $y$ in $V$.
Then $A$ is a neighbourhood of $x$ contained in $U$. In a separation
of $A$ both pieces would have nonempty clopen images in $W$.
Both images would therefore contain $y$, impossible as $x$ is its
only preimage in $A$. Thus $x$ has a basis of connected neighbourhoods. $\blacksquare$
