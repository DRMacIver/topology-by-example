---
name: Upper-right rectangles in closures
status: lean
lean: TopologyByExample.NyikosDowker.ladder_and_uncountable_closures
references:
- {source: nyikos-1999-dowker, locator: "Section 1.3, pp. 269–270"}
---
## Statement

For every ladder $L_\lambda$ and every $k\in\mathbb N$,
$$R(\lambda,k)\subseteq\overline{L_\lambda\times\{k\}}.$$
Consequently, the closure of any uncountable subset of $X$ contains an
upper-right rectangle.

## Proof

At a point $(\lambda+p,q)$ with $q\geq k$, every basic neighbourhood contains
centres $(\xi_\lambda(p,q,n),k)$ with arbitrarily large $n$. Thus the statement
holds throughout the block beginning at $\lambda$.
Proceed by induction over later blocks. In a basic neighbourhood of a point
of height $q\geq k$, choose a centre of height $k$ whose ordinal coordinate is
beyond $\lambda$. Such centres occur arbitrarily far along the relevant ladder
subsequence. By the induction hypothesis the centre is in
$\overline{L_\lambda\times\{k\}}$. The neighbourhood is open, so it meets the
ladder set itself. This proves the induction step.

An uncountable subset of $X$ has an uncountable intersection with some
horizontal line. The guessing property supplies a whole ladder within that
intersection, so its closure contains the corresponding rectangle. $\blacksquare$
