# Selection at a point and memory in covering games

## The questions

The starting set at cf6413959 has the following order, in four groups.

* A–F are Pytkeev, Reznichenko, pseudoradial, radial, countable
  strong fan tightness and $\alpha_1$.
* G–J are size at most $\mathfrak c$, size at most $2^{\mathfrak c}$,
  connected quasicomponents and punctiformity.
* K–O are Baire, strong Choquet, ultranormal, strongly zero-dimensional
  and zero-dimensional.
* P–T are strategic Menger, strategic Rothberger, Markov Menger,
  2-Markov Menger and $\sigma$-relatively compact.

Of 13,491 possible combinations, 419 have unconditional examples and
34 others have conditional examples. Another 558 have conditional
refutations and 12,480 have neither kind of evidence. Among the
minimal admissible sets of failures containing an individual letter
there are 24 distinct sets. Eighteen have unconditional examples,
enough for 2,943 combinations by taking finite sums. These are the
six further targets, stated by their failures.

| Failures | Investigation |
| --- | --- |
| CD | Determine the isolated points of the space from a maximal almost disjoint family. |
| ACD | Look for a prime space whose positive sets allow both singleton selections and finite blocks, yet have no countable Pytkeev family. |
| ABCD | A free ultrafilter with a selection property should suffice. Check the Miller obstruction in the other direction. |
| MNOQ | Refine the topology of the line on the irrationals while retaining connectedness and compactness relative to the line. |
| RT | Use countable complements at one nonisolated point, with no countable exhaustion by compact sets. Seek coherent choices from successive pairs of covers. |
| RST | Test the square of such a space against strategies that see only the current and preceding covers. |

## An ultrafilter with singleton selections

Suppose $\mathfrak t=\mathfrak c$. For each sequence $(S_n)$ of
subsets of $\mathbb N$, consider the family consisting of the sets
disjoint from at least one $S_n$ and the ranges of selections
$x_n\in S_n$. This family is dense among infinite sets ordered by
inclusion. Given an infinite $A$, remove $S_n$ from $A$ if their
intersection is finite. Otherwise choose $x_n$ in $A\cap S_n$ above
$n$ for each $n$. The range is unbounded.

There are only $\mathfrak c$ sequences. By the dense-family theorem
for the tower number a free ultrafilter $U$ meets all the families.
If every $S_n$ belongs to $U$ the first alternative is impossible,
so some selection has range in $U$. In the single ultrafilter space
this gives countable strong fan tightness at the extra point. Indeed,
if the point itself is available, select it once. Otherwise take
the traces of the given sets on the isolated points and apply the
selection property. Reznichenko fails for every such space since the
even and odd unions of any purported disjoint finite blocks would
both belong to $U$.

In the other direction, punctiformity implies the $T_1$ axiom. A
pair related by specialisation would be connected and compact. The
[Miller implication](../../content/theorems/miller-strong-fan-tightness-implies-reznichenko.md)
therefore excludes all patterns with $J,E$ true and $B$ false.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
