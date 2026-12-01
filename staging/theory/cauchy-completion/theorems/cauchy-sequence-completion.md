---
name: Cauchy sequences give a complete metric space with dense isometric embedding
kind: general
status: lean
lean: TopologyByExample.CauchySequenceCompletion.completion_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 137, p. 154'}
---
## Statement

Let $(X,d)$ be a metric space. On the set of Cauchy sequences in $X$, declare
$(x_n)$ and $(y_n)$ equivalent when $d(x_n,y_n)\to0$. The quotient $X^*$ has
the complete metric
$$d^*([(x_n)],[(y_n)])=\lim_{n\to\infty}d(x_n,y_n).$$
Sending $x\in X$ to the class of its constant sequence defines a dense
isometric embedding $X\to X^*$.

## Proof

Let $\widehat X$ be a metric completion of $X$, with canonical dense isometry
$j:X\to\widehat X$. Every Cauchy sequence $(x_n)$ in $X$ has a limit
$L(x_n)$ after applying $j$. Continuity of distance gives
$$d(x_n,y_n)\longrightarrow d(L(x_n),L(y_n)).$$
It follows that two sequences are equivalent exactly when their associated
limits agree. Thus the limit map descends to an injection $X^*\to\widehat X$,
and the displayed distance formula is independent of the representatives.

For every $z\in\widehat X$, density supplies a sequence $(j(x_n))$ converging
to $z$. This sequence is Cauchy, so the isometry of $j$ implies that $(x_n)$
is Cauchy in $X$. Its class maps to $z$. The quotient limit map is therefore
bijective, and the distance formula makes it an isometry. Completeness of
$\widehat X$ transfers to $X^*$. Finally, the constant sequence at $x$ maps
to $j(x)$, which proves both the isometry and density of the stated embedding.
This also covers the empty space, whose sequence quotient and completion are
both empty.
$\blacksquare$
