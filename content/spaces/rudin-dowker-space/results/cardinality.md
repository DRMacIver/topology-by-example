---
name: Cardinality $\aleph_\omega^{\aleph_0}$
status: lean
lean: TopologyByExample.RudinDowker.cardinality
---
## Statement

Rudin’s space has cardinality $\aleph_\omega^{\aleph_0}$.

## Proof

Let $P=\prod_{n\geq1}[0,\omega_n]$. Its cardinality is at least every $\aleph_n$, by projection, so $|P|\geq\aleph_\omega$. Also $X\subseteq P$, and each coordinate has cardinality at most $\aleph_\omega$, giving $|X|\leq\aleph_\omega^{\aleph_0}$.

To obtain the reverse inequality, encode any sequence of points of $P$ as one point of $X$. Replace an ordinal $a$ by $\omega_1(a+1)$, which determines $a$ uniquely and has cofinality $\aleph_1$. Enumerate the countable array of coordinates so that each encoded entry is placed in a coordinate with a strictly larger initial-ordinal bound. Fill the first coordinate with $\omega_1$. All resulting coordinates have cofinality $\aleph_1$, so the encoded function belongs to $X$. This gives an injection $P^{\mathbb N}\to X$, and hence
$\aleph_\omega^{\aleph_0}\leq |P|^{\aleph_0}\leq|X|$. $\blacksquare$
