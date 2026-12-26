# Descending circles with an interval factor

Work in `Wip/DescendingCirclesProduct.lean` and
`staging/theory/descending-circles-product/spaces/`. Give values and
check their original claims. The coordinator handles promotion. Use
`import all` on the construction for access to its private lemmas if
necessary.

Expected mathematics. On the descending circles the tails at $p$ and
the principal upper sets elsewhere give countable neighbourhood bases
of compact open sets. Every open cover of a tail $N_n$ has a subcover
consisting of sets at $p$ and $r_n$. Record first countability (or
second countability), the compact open basis (or local compactness)
and, if needed, path connectedness by specialization via the two tips.

The product with the right order unit interval $J$ fails weak local
simple connectedness. The only neighbourhood of $0$ in $J$ is $J$,
so any neighbourhood $W$ of $(p,0)$ contains $N_m\times J$ for some
$m$. Take $n$ least such that a pair $(r_n,t)$ belongs to $W$. Then
$W\subseteq N_n\times J$. The four-point circle of level $n$ embeds
in $W$ at height $t$ because $p$ and both tips lie in every tail.
Projection and the known collapse on $N_n$ retract $W$ onto this copy.
Give the negative value on a named
`product(descending-circles, right-order-unit-interval)` example
with id `descending-circles-times-right-interval`.

This brief was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
