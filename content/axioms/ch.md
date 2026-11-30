---
name: Continuum hypothesis
abbreviation: CH
negation: CH fails
consistency: "CH is consistent with ZFC (Gödel, 1938, via the constructible universe); so is its negation (Cohen, 1963, by forcing). Both relative to the consistency of ZFC."
lean: "Cardinal.continuum.{0} = Cardinal.aleph 1"
references:
  - {source: godel-1940, locator: "the whole monograph", note: "consistency of CH with ZFC, relative to the consistency of ZF"}
  - {source: cohen-1963, locator: "parts I and II", note: "consistency of the negation of CH with ZFC, by forcing"}
---
## Statement

The **continuum hypothesis** states that every infinite subset of $\mathbb{R}$
is either countable or has the cardinality of $\mathbb{R}$.

Equivalently, $2^{\aleph_0} = \aleph_1$. Indeed, $|\mathbb{R}| = 2^{\aleph_0}$ is
uncountable, so $\mathbb{R}$ has a subset of cardinality $\aleph_1$, and every
uncountable subset of $\mathbb{R}$ has cardinality between $\aleph_1$ and
$2^{\aleph_0}$. So every uncountable subset has cardinality $2^{\aleph_0}$
exactly when $\aleph_1 = 2^{\aleph_0}$.
