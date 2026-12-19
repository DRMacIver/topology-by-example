# Rigid witnesses for the ranked triples

These are informal witness arguments. A rigid space has a trivial
homeomorphism group, hence an abelian, torsion and countable one.

## Ranks 90, 328, 345, 413, 448, 449, 510, 661, 709, 721, 755 and 927

For a $T_1$ space $X$ assign distinct ordinals $\alpha_x$ to its points.
Above $x$ put the chain $[0,\alpha_x]$ with the upper set topology. On
the union of these chains take as open sets those which are upward closed
in every chain and have open trace on the set of least elements, identified
with $X$. Call the resulting space $Y$. The projection $r:Y\to X$ and
the section $s:X\to Y$ of least elements are continuous. Points in different
chains are incomparable by the $T_1$ hypothesis. The specialisation order
therefore recovers the chains, each a distinct well-order. This proves rigidity.

* **90, 413, 449, 709 and 755.** Use [Bing's Example G](../../content/spaces/bing-example-g/index.md).
  It is completely normal and fails collectionwise normality. The section
  is closed, so collectionwise normality still fails on $Y$. Strong
  collectionwise normality would descend along the retraction by pulling
  a diagonal neighbourhood back along $r\times r$ and restricting its
  square root to the section. In particular it fails as well.

  Here is why complete normality passes to $Y$. Take separated sets
  $A,B\subseteq Y$. No chain meets both, since any two points in a
  chain are comparable. Separate their traces on the section by disjoint
  opens $U,V$ of $X$. The open set $r^{-1}(U\setminus\overline{r(B)})$
  still contains the trace of $A$, since each neighbourhood of a least
  element contains the full chains over some base neighbourhood.
  Do the same on the other side. Adjoin to each open set all nonleast
  points of every chain meeting its corresponding separated set.
  These additions are open and the two resulting opens are disjoint.

* **328, 510 and 661.** Take [Arens space](../../content/spaces/arens-space/index.md).
  At the least elements use inverse images of the weak bases on $X$.
  At all other points take the least open neighbourhood. The latter
  tests enforce upward closure above each positive element, and the
  former enforce upward closure at the bottom and openness of the trace.
  Hence these are weak bases. The failures of the Fréchet–Urysohn and
  radial properties pass from the subspace $X$ to $Y$.

* **345, 448 and 721.** Use the [countable ordinals](../../content/spaces/omega-one/index.md).
  If an infinite subset of $Y$ has infinite projection, an accumulation
  point of that projection lifts to an accumulation point at the bottom
  of its chain. Otherwise some chain meets the set infinitely and its
  bottom is an accumulation point. This gives limit point compactness and
  countable extent. Weak Lindelöfness would pass to the continuous image
  $X$, where the cover by bounded initial segments has no countable
  subfamily with dense union.

* **927.** Use the [countable power of the circle](../../content/spaces/countable-power-circle/index.md).
  The maps $s r$ and the identity are homotopic. Use $s r$ at time zero
  and the identity at all positive times. This is continuous since
  $(s r)^{-1}(U)\subseteq U$ for every open $U$. Thus the fundamental
  group is the countable product of copies of $\mathbb Z$, abelian and
  uncountable.

## Ranks 451 and 798

Use the subspace of the product of the cofinite space on $\omega_1$
and the upper set space on $\omega_1$ consisting of the pairs
$(\alpha,\beta)$ with $\beta\le\alpha$. The same argument by chains
proves rigidity. A neighbourhood base at $(\alpha,\beta)$ consists of the
points of height at least $\beta$ outside finitely many columns other
than $\alpha$. In the $W$-game choose such a set omitting all previously
played columns other than $\alpha$. The responses converge since each
other column can occur only once. On the other hand, each nonempty open
set meets all but countably many columns. For any countable family of
nonempty open sets, a single column other than $\alpha$ meets all of them.
Omitting it gives a neighbourhood containing none of the proposed family.

## Ranks 474, 523, 641 and 966

Take the sum of the reverse ordinal chains $(\alpha+1)^{\rm op}$ for
$\alpha<\omega_1$ with the upper set topology. Every nonempty subset of a
chain has a greatest element in this order. Directed sets stay in one
chain, so this is the Scott topology. The chains are distinguishable
by their orders and have no nonidentity automorphisms. Each principal
upper set is compact open since every open containing its least point
contains the whole set. The summands are disjoint nonempty opens, and
their least points form an uncountable closed discrete set. A function
constant on each summand can take unbounded real values.

## Rank 425

Take countably many finite chains, one of each positive length, and
adjoin a common greatest element. Again the upper set topology is Scott
and the order is rigid. Partition the chains into $n$ nonempty classes.
The sets formed from each class by adjoining the common top are open,
and their cover requires all $n$ members. In every open shrinking that
still covers, all $n$ members must contain the top. This rules out every
finite dimension bound.

## Rank 816

Take a copy of the nonpositive integers with their usual order. Above
zero put two mutually incomparable branches, one a singleton and the
other a well-order of cardinality $2^{\mathfrak c}$. Use the upper set
topology. Zero is the greatest element comparable to all points. This
distinguishes the initial chain, and the two branches are distinguished
by size. Each piece is rigid. No point is closed because the order has
no minimal element.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
