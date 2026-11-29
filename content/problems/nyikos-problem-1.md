---
name: "Nyikos's Problem 1: a separable, first countable, countably compact, noncompact Hausdorff space in ZFC"
origin: literature
status: open
axioms: [ch]
studies: [s1, compactness]
properties: [first-countable, separable, countably-compact, compact, weakly-locally-compact, t2]
combinations:
  - [first-countable, separable, countably-compact, t2, ~compact, weakly-locally-compact]
  - [first-countable, separable, countably-compact, t2, ~compact, ~weakly-locally-compact]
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

Is there, provably in ZFC, a [separable](../properties/separable.md),
[first countable](../properties/first-countable.md),
[countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md) space that is not compact?

## What is known

Such a space is regular, since a first countable, countably compact Hausdorff
space is always regular. Asking for a regular space, or for a regular T₁ space,
therefore gives the same problem.

Examples exist under additional axioms. Write $\mathfrak{b}$ for the least
cardinality of a family $F$ of functions $\mathbb{N} \to \mathbb{N}$ such that
no single $g : \mathbb{N} \to \mathbb{N}$ satisfies, for every $f \in F$,
$f(n) \le g(n)$ for all but finitely many $n$. A *tower* is a sequence
$(T_\alpha)_{\alpha < \kappa}$, indexed by an ordinal $\kappa$, of infinite subsets
of $\mathbb{N}$ such that $T_\beta \setminus T_\alpha$ is finite whenever
$\alpha < \beta$, and such that no infinite $A \subseteq \mathbb{N}$ has
$A \setminus T_\alpha$ finite for every $\alpha$; write $\mathfrak{t}$ for the least
length $\kappa$ of a tower. Always $\omega_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$.

- If $\mathfrak{t} = \omega_1$, the space of Franklin and Rajagopalan, built on
  $\mathbb{N}$ from a tower of length $\omega_1$, is an example. It is
  moreover [weakly locally compact](../properties/weakly-locally-compact.md),
  [sequentially compact](../properties/sequentially-compact.md) and normal.
- If $\mathfrak{b} = \mathfrak{c}$, a construction of van Douwen gives an
  example.

Under the [continuum hypothesis](../axioms/ch.md) both conditions hold, since
then $\mathfrak{t} = \mathfrak{b} = \mathfrak{c} = \omega_1$; so the
continuum hypothesis gives an example. Examples also exist whenever
$\mathfrak{c} \le \aleph_2$, since then
$\omega_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$ forces
$\mathfrak{t} = \omega_1$ or $\mathfrak{b} = \mathfrak{c}$. No model of ZFC
without an example is known: such a model would need $\mathfrak{t} > \omega_1$ and $\mathfrak{b} < \mathfrak{c}$,
and so $\mathfrak{c} \ge \aleph_3$.

## Why it matters here

The problem concerns the combinations of the properties first countable,
separable, Hausdorff, countably compact, compact and weakly locally compact.
Two combinations are affected: first countable, separable, Hausdorff and
countably compact but not compact, either with or without weak local
compactness. A space with either combination is an example for the problem,
and every example has one of them. So whether ZFC alone realises at least one of
the two combinations is exactly this problem. Under the continuum hypothesis
the space of Franklin and Rajagopalan, which is weakly locally compact,
realises the combination with weak local compactness.
