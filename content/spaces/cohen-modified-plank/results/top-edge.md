---
name: The closed ordinal top edge
status: lean
lean: TopologyByExample.CohenModifiedPlank.isClosedEmbedding_edge
---
## Statement

The map $\alpha \mapsto (\alpha, \omega_1)$ is a closed embedding of $\omega_1$ (with its order topology) into $X$, with image the top edge $E$.

## Proof

The map $\alpha \mapsto (\alpha, \omega_1)$ is injective with image $E$. Intersecting the defining neighbourhoods of $(\alpha, \omega_1)$ in $X$ with $E$ yields the sets $(\beta, \alpha] \times \{\omega_1\}$ for $\beta < \alpha$ (when $\alpha > 0$) and $\{(0, \omega_1)\}$ (when $\alpha = 0$), which correspond precisely to a neighbourhood base at $\alpha$ in the order topology on $\omega_1$. Hence the map is a topological embedding. Its image $E$ is closed because $X \setminus E$ consists of isolated points and is therefore open. $\blacksquare$
