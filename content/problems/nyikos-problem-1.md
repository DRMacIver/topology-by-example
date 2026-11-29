---
name: "Nyikos's Problem 1: a separable, first countable, countably compact, noncompact Hausdorff space in ZFC"
origin: literature
status: open
axioms: [ch]
studies: [s1, compactness]
properties: [first-countable, separable, countably-compact, compact, t2]
combinations:
  - [first-countable, separable, countably-compact, t2, ~compact]
references:
  - {source: nyikos-2007, locator: "Problem 1", note: "statement of the problem"}
  - {source: nyikos-2007, locator: "§0", note: "first countable countably compact Hausdorff spaces are regular"}
  - {source: nyikos-2007, locator: "§4", note: "examples exist whenever the continuum is at most ℵ₂; a model without them would need 𝔱 > ω₁ and 𝔟 < 𝔠"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 12 (Vaughan), Example 2.11, pp. 574–575", note: "the Franklin–Rajagopalan space, and the example under 𝔱 = ω₁; the problem listed as open"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §13, Example 13.1, pp. 159–161", note: "the example under 𝔟 = 𝔠"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "spaces built from towers"}
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Introduction", note: "the problem still open"}
---
## Statement

Is there, provably in ZFC, a separable, first countable,
[countably compact](../properties/countably-compact.md) Hausdorff space that
is not compact?

## What is known

Such a space is regular: a first countable, countably compact Hausdorff space
is always regular. So asking for regularity, or for a regular T₁ space, gives
the same problem.

Examples exist under additional axioms. Write $\mathfrak{b}$ for the least
cardinality of a family of functions $\mathbb{N} \to \mathbb{N}$ that is not
bounded by a single function modulo finitely many values, and $\mathfrak{t}$ for
the least length of a *tower*: a sequence of infinite subsets of $\mathbb{N}$,
decreasing modulo finite sets, with no infinite set almost contained in all of
them. Always $\omega_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$.

- If $\mathfrak{t} = \omega_1$, the space of Franklin and Rajagopalan, built on
  $\mathbb{N}$ from a tower of length $\omega_1$, is an example. It is
  moreover locally compact, sequentially compact and normal.
- If $\mathfrak{b} = \mathfrak{c}$, a construction of van Douwen gives an
  example.

Under the [continuum hypothesis](../axioms/ch.md) both conditions hold, since
then $\mathfrak{t} = \mathfrak{b} = \mathfrak{c} = \omega_1$; so the
continuum hypothesis gives an example. Examples also exist whenever
$\mathfrak{c} \le \aleph_2$. No model of ZFC without an example is known: such
a model would need $\mathfrak{t} > \omega_1$ and $\mathfrak{b} < \mathfrak{c}$,
and so $\mathfrak{c} \ge \aleph_3$.

## Why it matters here

First countability, separability and the Hausdorff property belong to one
collection of properties studied here, and the compactness properties to
another. When the two are considered together, two combinations of their
properties are affected: being separable, first countable, countably compact
and Hausdorff but not compact, with or without weak local compactness. A space
with either combination is an example for this problem, and conversely, so
whether ZFC realises at least one of the two combinations is exactly this
problem. Under the continuum hypothesis the example above, which is weakly
locally compact, realises one of them.
