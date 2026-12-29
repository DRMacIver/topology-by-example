---
name: Words of finite sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteSetWords.Space
  module: TopologyByExample.Spaces.FiniteSetWordsCharacter
forms:
  subject: the space of words of finite sets
---
## Definition

Let $X$ be the set of all finite words, including the empty word,
whose letters are finite subsets of $\mathbb R$. Order the words
lexicographically by inclusion, with each proper prefix **above**
the words that extend it. Thus $y<x$ if $x$ is a proper prefix of
$y$, or if at the first differing position the letter of $y$ is a
proper subset of the letter of $x$. Incomparable letters at the first
difference give incomparable words.

Use the strict upper rays
$$
R(y)=\{x\in X:y<x\}
$$
as a base. Write $x\star A$ for the child of $x$ obtained by appending
the letter $A$. At $x$ it suffices to use the rays $R(x\star A)$.
Indeed, given $y<x$, there is a letter $A$ with
$$
y<x\star A<x.
$$
If $x$ is a proper prefix of $y$, enlarge the first extra letter of
$y$ by one real to obtain $A$. Otherwise any $A$ works. The ray at
$x\star(A\cup B)$ lies in the intersection of the rays at $x\star A$
and $x\star B$, so these rays do form a neighbourhood base.

## Description

The order gives [compact neighbourhoods inside every neighbourhood](locally-compact.md).
Grouping words by the sizes of their letters makes the space
[σ-discrete](sigma-discrete.md). It is [$T_0$](t0.md) and
[ultraconnected](ultraconnected.md). Yet [no nonempty compact set has
countable character](has-compact-set-of-countable-character.md).
The obstruction comes from the freedom to append a letter containing
a real missed by any prescribed countable family of letters.
