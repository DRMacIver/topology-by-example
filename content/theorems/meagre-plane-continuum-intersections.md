---
name: A meagre plane set meeting every continuum
kind: general
status: lean
lean: TopologyByExample.BernsteinMeagreReservoir.reservoir_properties
---
## Statement

Let $C \subseteq I$ be the middle-thirds Cantor set. Define
$$
M = \bigcup_{p, q \in \mathbb{Q},\ p < q} \bigl(p + (q - p) C\bigr),
\qquad D = (M \times \mathbb{R}) \cup (\mathbb{R} \times M).
$$
Then $D$ is meagre in $\mathbb{R}^2$, and $|K \cap D| = \mathfrak{c}$ for every
nondegenerate closed connected subset $K \subseteq \mathbb{R}^2$.

## Proof

Each affine copy $p + (q - p) C$ of $C$ is compact and totally disconnected, so
it is closed and has empty interior in $\mathbb{R}$. Because there are
countably many such copies, $M$ is meagre in $\mathbb{R}$. The inverse image of
a closed nowhere dense subset of $\mathbb{R}$ under either coordinate
projection is closed and nowhere dense in $\mathbb{R}^2$, so both
$M \times \mathbb{R}$ and $\mathbb{R} \times M$ are meagre, and hence so is
their union $D$.

Every nonempty open interval in $\mathbb{R}$ contains a closed interval
$[p, q]$ with rational endpoints $p < q$. The corresponding copy
$p + (q - p) C$ lies in that interval and has cardinality $\mathfrak{c}$, so
every nonempty open interval contains $\mathfrak{c}$ points of $M$.

Because $K$ is nondegenerate, it contains two distinct points, which differ in
at least one coordinate. The image of $K$ under that coordinate projection is a
connected subset of $\mathbb{R}$ with at least two points, so it contains a
nonempty open interval. Each of the $\mathfrak{c}$ points of $M$ in that
interval has a preimage in $K \cap D$, giving $|K \cap D| \ge \mathfrak{c}$.
The reverse inequality holds because $|\mathbb{R}^2| = \mathfrak{c}$.
$\blacksquare$
