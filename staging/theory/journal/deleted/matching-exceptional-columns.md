---
name: Accumulation of matchings confines exceptions to countably many columns
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.DeletedSquare.MatchingsAccumulate.countable_cover
---
## Statement

Let $D$ be a set and $j:D\to X$ any map to a topological space.
Assume that for any uncountable collection of pairs $(x_i,y_i)$ in
$D^2$ with $x_i\ne y_i$, all $x_i$ distinct and all $y_i$ distinct,
there is a point $(a,b)$ with $a\ne b$ in $X^2$ such that every
neighbourhood of $(a,b)$ contains $(j(x_i),j(y_i))$ for infinitely
many indices $i$.

Let $Y$ have a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Suppose $F:X^2\to Y$ is continuous at every point off the diagonal
and $h:D\to Y$ satisfies
$$
\{y\in D:F(j(x),j(y))\ne h(x)\}\text{ is countable for each }x\in D.
$$
Then there is a countable $T\subseteq D$ such that
$F(j(x),j(y))=h(x)$ for all distinct $x,y\in D$ with $y\notin T$.

## Proof

Write the diagonal of $Y$ as the intersection of countably many open
sets. Fix one such set $G$ and write $f(x,y)=F(j(x),j(y))$. Call
$(x,y)$ bad if $x\ne y$ and $(f(x,y),h(x))\notin G$. Choose a maximal
collection of bad pairs with neither coordinate repeated in its own
position, requiring also that for any two distinct pairs
$$
f(x,w)=h(x)\quad\text{or}\quad f(z,y)=h(z)
\qquad\bigl((x,y),(z,w)\text{ in the collection}\bigr).
$$
Unions of chains work, so Zorn's lemma applies.

If the collection is uncountable, take $(a,b)$ as in the hypothesis.
Choose a neighbourhood $W$ of $F(a,b)$ with $W^2\subseteq G$.
Continuity gives a rectangle about $(a,b)$ mapped into $W$. Pick
two pairs whose images under $j$ in both coordinates belong to that
rectangle. Interchange them if necessary so that $f(x,w)=h(x)$.
Then $(f(x,y),h(x))\in W^2$, a contradiction.

List all columns in this countable collection and all exceptional
columns of its rows. A bad pair in an unlisted column has an unused
row. It could be added since its column has the prescribed value
in every chosen row. Thus the list covers all bad pairs. Take the
union of the lists over the countably many open sets. $\blacksquare$
