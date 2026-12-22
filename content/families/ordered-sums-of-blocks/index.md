---
name: Ordered sums of blocks
aliases: [lexicographic sums of intervals of integers]
parameters: "finite words $A$, $N$, $Z$ and $B$ in the four letters $\\mathbf{1}$, $\\omega$, $\\omega^*$ and $\\mathbb{Z}$"
conditions:
  - id: reduced
    statement: "no block with a greatest element is immediately followed by a block with a least element, and $B$ is empty if $N$ and $Z$ are"
    lean: "(TopologyByExample.WordSum.Reduced A N Z B)"
  - id: infinite
    statement: "$N$ or $Z$ is nonempty, or some block is infinite"
    lean: "(TopologyByExample.WordSum.HasInfinite A N Z B)"
    property: "~finite"
  - id: least
    statement: "$A$ or $N$ is nonempty, and the first block has a least element"
    lean: "(TopologyByExample.WordSum.Least A N)"
  - id: no-least
    statement: "$A$, $N$ and $Z$ are not all empty, and no first block with a least element exists"
    lean: "(TopologyByExample.WordSum.NoLeast A N Z)"
  - id: greatest
    statement: "there is a last block, and it has a greatest element"
    lean: "(TopologyByExample.WordSum.Greatest A N Z B)"
  - id: no-greatest
    statement: "there is no last block, or the last block has no greatest element"
    lean: "(TopologyByExample.WordSum.NoGreatest A N Z B)"
  - id: no-later-least
    statement: "no block other than the first letter of $A$ has a least element"
    lean: "∀ b ∈ A.tail ++ N ++ Z ++ B, b.hasMin = false"
  - id: later-least
    statement: "some block other than the first letter of $A$ has a least element"
    lean: "∃ b ∈ A.tail ++ N ++ Z ++ B, b.hasMin = true"
  - id: later-reversed
    statement: "some block other than the first letter of $A$ is $\\omega^*$"
    lean: "TopologyByExample.OrderBlock.down ∈ A.tail ++ N ++ Z ++ B"
  - id: well-ordered
    statement: "$Z$ is empty, and every block has a least element"
    lean: "Z = [] ∧ ∀ b ∈ A ++ N ++ B, b.hasMin = true"
  - id: not-well-ordered
    statement: "$Z$ is nonempty, or some block has no least element"
    lean: "Z ≠ [] ∨ ∃ b ∈ A ++ N ++ Z ++ B, b.hasMin = false"
  - id: reverse-well-ordered
    statement: "$N$ and $Z$ are empty, and every block has a greatest element"
    lean: "N = [] ∧ Z = [] ∧ ∀ b ∈ A ++ B, b.hasMax = true"
  - id: not-reverse-well-ordered
    statement: "$N$ or $Z$ is nonempty, or some block has no greatest element"
    lean: "N ≠ [] ∨ Z ≠ [] ∨ ∃ b ∈ A ++ N ++ Z ++ B, b.hasMax = false"
  - id: no-translations
    statement: "$Z$ is empty, and no block is $\\mathbb{Z}$"
    lean: "Z = [] ∧ TopologyByExample.OrderBlock.int ∉ A ++ N ++ B"
  - id: translations
    statement: "$Z$ is nonempty, or some block is $\\mathbb{Z}$"
    lean: "Z ≠ [] ∨ TopologyByExample.OrderBlock.int ∈ A ++ N ++ Z ++ B"
  - id: no-repeated-integers-both-ways
    statement: "$\\mathbb{Z}$ is not a letter of $Z$"
    lean: "TopologyByExample.OrderBlock.int ∉ Z"
  - id: integers-repeated-both-ways
    statement: "$\\mathbb{Z}$ is a letter of $Z$"
    lean: "TopologyByExample.OrderBlock.int ∈ Z"
  - id: finitely-many-integers
    statement: "$\\mathbb{Z}$ is not a letter of $N$ or of $Z$"
    lean: "TopologyByExample.OrderBlock.int ∉ N ++ Z"
  - id: infinitely-many-integers
    statement: "$\\mathbb{Z}$ is a letter of $N$ or of $Z$"
    lean: "TopologyByExample.OrderBlock.int ∈ N ++ Z"
  - id: one-translation
    statement: "$\\mathbb{Z}$ is not a letter of $N$ or of $Z$, and either $Z$ is empty and $\\mathbb{Z}$ occurs exactly once in $A$ and $B$ together, or $Z$ is nonempty and $\\mathbb{Z}$ does not occur in $A$ or $B$"
    lean: "TopologyByExample.OrderBlock.int ∉ N ++ Z ∧ (A ++ B).count TopologyByExample.OrderBlock.int + (if Z = [] then 0 else 1) = 1"
  - id: two-translations
    statement: "$\\mathbb{Z}$ occurs at least twice in $A$ and $B$ together, or $Z$ is nonempty and $\\mathbb{Z}$ occurs in $A$ or $B$"
    lean: "2 ≤ (A ++ B).count TopologyByExample.OrderBlock.int + (if Z = [] then 0 else 1)"
  - id: points-and-integers
    statement: "$N$ is empty, and every block is $\\mathbf{1}$ or $\\mathbb{Z}$"
    lean: "N = [] ∧ ∀ b ∈ A ++ Z ++ B, b = TopologyByExample.OrderBlock.int ∨ b = TopologyByExample.OrderBlock.point"
  - id: rays
    statement: "some block is $\\omega$ or $\\omega^*$"
    lean: "∃ b ∈ A ++ N ++ Z ++ B, b = TopologyByExample.OrderBlock.up ∨ b = TopologyByExample.OrderBlock.down"
  - id: fixed-block
    statement: "some letter of $A$, $N$ or $B$ is not $\\mathbb{Z}$"
    lean: "∃ b ∈ A ++ N ++ B, b ≠ TopologyByExample.OrderBlock.int"
  - id: no-fixed-point
    statement: "every letter of $A$, $N$ and $B$ is $\\mathbb{Z}$"
    lean: "∀ b ∈ A ++ N ++ B, b = TopologyByExample.OrderBlock.int"
  - id: only-integers
    statement: "$A$, $N$ and $B$ are empty, and every letter of $Z$ is $\\mathbb{Z}$"
    lean: "A ++ N ++ B = [] ∧ ∀ b ∈ Z, b = TopologyByExample.OrderBlock.int"
  - id: different-blocks
    statement: "$Z$ is nonempty, and either $A$, $N$ and $B$ are not all empty or $Z$ contains $\\mathbb{Z}$ and another letter"
    lean: "Z ≠ [] ∧ (A ++ N ++ B ≠ [] ∨ TopologyByExample.OrderBlock.int ∈ Z ∧ ∃ b ∈ Z, b ≠ TopologyByExample.OrderBlock.int)"
  - id: complete
    statement: "the first block has a least element and the last block a greatest; of any two consecutive blocks, the first has a greatest element or the second a least; the first letter of $B$, if any, has a least element; if $Z$ is nonempty, then $N$ is empty and the last letter of $A$ has a greatest element; and $B$ is empty if $N$ and $Z$ are"
    lean: "(TopologyByExample.WordSum.Complete A N Z B)"
  - id: gap
    statement: "among the blocks given by $A$ and $N$, or among those given by $Z$, there are two consecutive ones of which the first has no greatest element and the second has no least element"
    lean: "¬((A ++ N ++ N.take 1).IsChain (fun x y ↦ x.hasMax = true ∨ y.hasMin = true) ∧ (Z ++ Z.take 1).IsChain fun x y ↦ x.hasMax = true ∨ y.hasMin = true)"
lean:
  binders: "(A N Z B : List TopologyByExample.OrderBlock)"
  space: TopologyByExample.WordSum A N Z B
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: an ordered sum of blocks
---
## Definition

A *block* is one of four linear orders: the single point $\mathbf{1}$, the natural numbers
$\omega$, the natural numbers in reverse order $\omega^*$, and the integers $\mathbb{Z}$. Let
$A$, $N$, $Z$ and $B$ be finite, possibly empty words whose letters are blocks. They describe a
sequence of blocks, consisting of

* the letters of $A$, in order,
* then the letters of $N$, repeated in the order type of the natural numbers,
* then the letters of $Z$, repeated in the order type of the integers,
* then the letters of $B$, in order.

The **ordered sum** $X=A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ is the disjoint union of these blocks. Each
block keeps its order, and every element of a block is less than every element of a later block.
The open sets of $X$ are the upward closed sets. Empty words are left out of the notation.

## Description

These spaces are [countable](values/countable.md), [T₀](values/t0.md),
[Alexandrov](values/alexandrov.md) and
[hereditarily connected](values/hereditarily-connected.md). Spaces with the last three properties are
[linear orders whose open sets are the upper sets](../../theorems/alexandrov-chain-linear-order.md).
Their homeomorphisms are the automorphisms of the order. The sums in which $Z$ is empty have pages of
their own: the [finite ordered sums](../finite-ordered-sums-of-blocks/index.md), and those
[with a word repeated in the order type of the natural numbers](../omega-ordered-sums-of-blocks/index.md).

Suppose that no block with a greatest element is immediately followed by a block with a least
element, and that $B$ is empty if $N$ and $Z$ are. The words are then called *reduced*. Every
homeomorphism [permutes the blocks](results/homeomorphisms.md), and it fixes each block that does not
come from $Z$. This makes it possible to read off the properties of the space, and of its group
of homeomorphisms, from the four words. For example, if the words are reduced, the group is
[abelian](values/abelian-homeomorphism-group.md) when $\mathbb{Z}$ is not a letter of $Z$, and
[otherwise not](values/not-abelian-homeomorphism-group.md).
