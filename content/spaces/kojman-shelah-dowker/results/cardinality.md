---
name: The cardinality of the space
status: lean
lean: TopologyByExample.KojmanShelah.cardinality
references:
- {source: kojman-shelah-dowker, locator: "§3, Claims 8–16 and Theorem 3"}
---
## Statement

The space $X$ has cardinality $\aleph_{\omega+1}$.

## Proof

Every rank with all scale values of cofinality $\aleph_1$ is realized
by using those values on $S$ and $\omega_1$ elsewhere. Such ranks are
cofinal in $\lambda$, since they suffice to dominate every scale function.
Different ranks give different points, and $\lambda$ is regular. For the
upper bound, a point of a fixed rank varies only on a finite subset of
$S$. There are countably many choices of this subset and at most
$\aleph_\omega$ choices for the finitely many values. Thus
$|X|\le\aleph_{\omega+1}\cdot\aleph_\omega=\aleph_{\omega+1}$. $\blacksquare$
