---
name: Continuous-image characterisations of Hurewicz and Menger spaces
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.continuous_image_characterisations
references:
- source: tsaban-zdomskyy-2010-scales
  locator: Theorem 2.1
---
## Statement

Let $X$ be a zero-dimensional Lindelöf space.
Give $\mathbb N^{\mathbb N}$ the product topology of discrete copies of $\mathbb N$.
Then:

- $X$ is [Hurewicz](selection-principles.md) if and only if every continuous image of $X$ in $\mathbb N^{\mathbb N}$ is [eventually bounded](bounding-dominating-splitting-numbers.md).
- $X$ is [Menger](selection-principles.md) if and only if no such continuous image is dominating.

## Proof

*Bounded or nondominating images give selections.*
Refine each open cover to a clopen cover and use Lindelöfness to choose a countable refinement $(V_{n,m})_m$, with $V_{n,m}\subseteq U_{n,m}$ for an original cover member $U_{n,m}$.
The function $f(x)(n)=\min\{m:x\in V_{n,m}\}$ is continuous: each of its coordinate fibres is a clopen set minus finitely many clopen sets.

If its image has an eventual bound $g$, select $U_{n,0},\ldots,U_{n,g(n)}$.
Every point eventually belongs to their unions.
When the input covers have no finite subcover, these unions form a $\gamma$-cover, proving Hurewicz.
If the image is not dominating, choose $g$ which is not eventually below any $f(x)$.
For each $x$, some $n$ satisfies $f(x)(n)\leq g(n)$, so the same finite selections cover $X$ and prove Menger.

*Selections control continuous images.*
Let $f:X\to\mathbb N^{\mathbb N}$ be continuous.
If every coordinate of its image is bounded, choose coordinatewise bounds; these bound the whole image pointwise.
Otherwise choose an unbounded coordinate $j$.
For each $n$, the increasing clopen sets
$$
U_{n,m}=\{x:(\forall i\leq n+j)\ f(x)(i)\leq m\}
$$
form an open cover without a finite subcover.

Hurewicz selections give finite unions $V_n$ whose family is a $\gamma$-cover.
Choose $g(n)$ so that $V_n\subseteq U_{n,g(n)}$.
Since this family is infinite, choose an increasing sequence of indices $e(k)$ for which the $V_{e(k)}$ are distinct.
Each point belongs to $V_{e(k)}$ eventually.
As $e(k)\geq k$, this yields $f(x)(k)\leq g(e(k))$ eventually for every $x$.
Thus the image is bounded.

For Menger selections one can arrange that each point belongs to selected finite unions infinitely often.
Apply the Menger property to every tail of the given sequence, and at index $n$ combine the finitely many choices made there by the first $n+1$ tails.
For each tail, its choices cover $X$; hence every point is covered at arbitrarily large indices.
Bound the resulting finite unions by $U_{n,g(n)}$ as above.
If the image were dominating, some $f(x)$ would eventually dominate $g+1$.
At a sufficiently late index covering $x$, one would have both $g(n)+1\leq f(x)(n)$ and $f(x)(n)\leq g(n)$, a contradiction. $\blacksquare$
