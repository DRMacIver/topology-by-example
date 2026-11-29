---
name: "Nyikos's Problem 1: a separable, first countable, countably compact, noncompact Hausdorff space in ZFC"
origin: literature
status: open
axioms: [ch, tower-number-aleph-one]
studies: [s1, compactness, countability-and-compactness]
properties: [first-countable, separable, countably-compact, compact, weakly-locally-compact, t2]
combinations:
  - [first-countable, separable, countably-compact, t2, ~compact, weakly-locally-compact]
  - [first-countable, separable, countably-compact, t2, ~compact, ~weakly-locally-compact]
notes: [notes/merged-study/plan.md]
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
$f(n) \le g(n)$ for all but finitely many $n$. A *tower* is a family
$(T_\alpha)_{\alpha < \kappa}$, indexed by an ordinal $\kappa$, of infinite
subsets of $\mathbb{N}$ such that $T_\beta \setminus T_\alpha$ is finite and
$T_\alpha \setminus T_\beta$ is infinite whenever $\alpha < \beta$, and such
that no infinite $A \subseteq \mathbb{N}$ has $A \setminus T_\alpha$ finite for
every $\alpha$. The [tower number](../axioms/tower-number-aleph-one.md)
$\mathfrak{t}$ is the cardinality of the least ordinal that indexes a tower.
Always $\omega_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$.

- The [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md),
  built from a tower indexed by the least possible ordinal, is separable,
  Hausdorff, sequentially compact (so countably compact) and weakly locally
  compact, but not compact, and it is first countable exactly when
  $\mathfrak{t} = \aleph_1$. So if $\mathfrak{t} = \aleph_1$ it is an example.
  Its [countable power](../spaces/franklin-rajagopalan-power/index.md) is then an
  example that is not weakly locally compact.
- If $\mathfrak{b} = \mathfrak{c}$, a construction of van Douwen gives an
  example.

Under the [continuum hypothesis](../axioms/ch.md) both conditions hold, since
then $\mathfrak{t} = \mathfrak{b} = \mathfrak{c} = \omega_1$; in particular
[the continuum hypothesis implies 𝔱 = ℵ₁](../theorems/ch-implies-tower-number-aleph-one.md),
so the continuum hypothesis gives examples. Examples also exist whenever
$\mathfrak{c} \le \aleph_2$, since then
$\omega_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$ forces
$\mathfrak{t} = \omega_1$ or $\mathfrak{b} = \mathfrak{c}$. No model of ZFC
without an example is known: such a model would need $\mathfrak{t} > \omega_1$ and $\mathfrak{b} < \mathfrak{c}$,
and so $\mathfrak{c} \ge \aleph_3$.

Every example gives one that is not weakly locally compact: by the theorem that
[the countable power of a separable, first countable, countably compact, noncompact Hausdorff space is again one, and is not weakly locally compact](../theorems/countable-power-nyikos-example.md),
the countable power of an example is an example that is not weakly locally compact.

## Why it matters here

The problem concerns the combinations of the properties first countable,
separable, Hausdorff, countably compact, compact and weakly locally compact.
Two combinations are affected: first countable, separable, Hausdorff and
countably compact but not compact, either with or without weak local
compactness. A space with either combination is an example for the problem,
and every example has one of them. So whether ZFC alone realises at least one of
the two combinations is exactly this problem, and by the countable power
argument above it is enough to ask about the combination without weak local
compactness. If $\mathfrak{t} = \aleph_1$, and in particular under the
continuum hypothesis, both combinations occur: the Franklin–Rajagopalan space
realises the one with weak local compactness, and its countable power the one
without.
