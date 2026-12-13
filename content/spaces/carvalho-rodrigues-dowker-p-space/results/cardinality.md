---
name: Cardinality $\aleph_2$
status: lean
lean: TopologyByExample.Spaces.CarvalhoRodriguesDowker.card_eq_aleph_two
order: 10
references:
- {source: carvalho-rodrigues-2026-dowker-aleph2, locator: "Theorem D"}
---
## Statement

The space $X$ has cardinality $\aleph_2$.

## Proof

Because $X \subseteq \omega_2 \times \mathbb{Z}$ and $|\omega_2 \times \mathbb{Z}| = \aleph_2 \cdot \aleph_0 = \aleph_2$, we have $|X| \le \aleph_2$. Conversely, $X$ is big, so the image of $X$ under projection to $\omega_2$ is cofinal in $\omega_2$. Since $\omega_2$ is regular, every cofinal subset has cardinality at least $\aleph_2$, giving $\aleph_2 \le |X|$. $\blacksquare$
