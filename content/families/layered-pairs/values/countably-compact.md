---
property: countably-compact
value: true
status: lean
lean: TopologyByExample.LayeredPairing.value_countablyCompact
---
Let $\{a_n,\sigma(a_n)\}$ for $n\in\mathbb N$ be different orbits. The sequences $a$ and $\sigma\circ a$ are injective. By the first property of a layered pairing there are a free ultrafilter $u$ and a point $z$ with $\ell(z)=\ell(\sigma(z))=\bot$ such that $a$ converges to $z$ and $\sigma\circ a$ converges to $\sigma(z)$ in $X$ along $u$. Since $\bot$ is the least label, the convergence also holds in the layered topology. So every neighbourhood of the orbit of $z$ contains infinitely many of the given orbits. Hence every infinite set of orbits has an accumulation point. $\blacksquare$
