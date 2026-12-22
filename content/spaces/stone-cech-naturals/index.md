---
name: Stone–Čech compactification of the natural numbers
aliases: [βℕ, beta N, space of ultrafilters on ℕ]
cross_ids:
  steen-seebach: [111]
  pi-base: S000108
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: Ultrafilter ℕ
  module: Mathlib.Topology.Compactification.StoneCech
references:
  - {source: steen-seebach-2e, locator: "Example 111", note: "as the Stone–Čech compactification of the positive integers"}
forms:
  subject: the Stone–Čech compactification of the natural numbers
---
## Definition

An *[ultrafilter](../../glossary/filter-and-ultrafilter.md)* on $\mathbb{N}$ is a family $u$ of subsets of $\mathbb{N}$ that
does not contain $\emptyset$, contains every superset of each of its members and
the intersection of any two of its members, and contains, for every
$A \subseteq \mathbb{N}$, either $A$ or $\mathbb{N} \setminus A$. Let
$\beta\mathbb{N}$ be the set of ultrafilters on $\mathbb{N}$. For
$A \subseteq \mathbb{N}$ let $\widehat{A} = \{u \in \beta\mathbb{N} : A \in u\}$.
The topology of $\beta\mathbb{N}$ has as a base the sets $\widehat{A}$,
$A \subseteq \mathbb{N}$. They form a base: they cover $\beta\mathbb{N}$, since
$\widehat{\mathbb{N}} = \beta\mathbb{N}$, and
$\widehat{A} \cap \widehat{B} = \widehat{A \cap B}$, since an ultrafilter
contains $A$ and $B$ exactly when it contains $A \cap B$.

Each $\widehat{A}$ is also closed, since an ultrafilter contains exactly one of
$A$ and $\mathbb{N} \setminus A$, so that
$\beta\mathbb{N} \setminus \widehat{A} = \widehat{\mathbb{N} \setminus A}$. For
$n \in \mathbb{N}$ write $\hat{n}$ for the principal ultrafilter
$\{A : n \in A\}$.

## Description

The space is [compact](compact.md), [Hausdorff](t2.md) and
[separable](separable.md), but [not sequentially compact](sequentially-compact.md):
the sequence $(\hat{n})$ has no convergent subsequence. Being compact, it is
countably compact, since
[compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md).
If it were first countable, it would be sequentially compact, since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md),
[Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md)
and
[sequential countably compact spaces are sequentially compact](../../theorems/sequential-countably-compact-implies-sequentially-compact.md).
So it is not first countable, and a compact Hausdorff space need not be
sequentially compact.

Being compact and Hausdorff, it is normal, since
[compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md),
but it is [not completely normal](completely-normal.md): it is separable and has
[a discrete subspace of cardinality $\mathfrak{c}$](results/discrete-subspace-continuum.md).
