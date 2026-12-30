---
name: Uncountable open sets and countable tightness give disjoint dense sets
kind: general
concerns: {properties: [countable-tightness, omega-resolvable, locally-countable]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_uncountable_opens
references:
  - {source: bella-malykhin-1998-tightness-resolvability, locator: "Proposition 0.1, p. 177", note: "states Pytkeev's stronger theorem that such spaces are maximally resolvable"}
---
## Statement

Let $X$ be [countably tight](../properties/countable-tightness.md).
If every nonempty open set is uncountable, then $X$ is
[$\omega$-resolvable](../properties/omega-resolvable.md).

## Proof

Work inside any nonempty open set $U$. For a countable $S\subseteq U$,
every point of $S$ lies in the closure of $U\setminus S$, as each
of its open neighbourhoods meets $U$ in uncountably many points.
By countable tightness choose a countable $T\subseteq U\setminus S$
such that $S\subseteq\overline T$, taking a countable witness for
each point.

Start with a singleton $S_0\subseteq U$. Choose $T_n$ by this rule
for $S_n$ and put $S_{n+1}=S_n\cup T_n$. The $T_n$ are pairwise
disjoint, and each is contained in the closure of every later one.
Partition $\mathbb N$ into infinitely many infinite sets and take
the union of the $T_n$ over each part. The resulting nonempty sets
are disjoint and have the same closure. The
[local sequence criterion](omega-resolvable-local-sequences.md)
now applies. $\blacksquare$
