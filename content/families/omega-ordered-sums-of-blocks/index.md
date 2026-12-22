---
name: Ordered sums of blocks with a word repeated in the order type of the natural numbers
parameters: "finite words $A$, $N$ and $B$ in the four letters $\\mathbf{1}$, $\\omega$, $\\omega^*$ and $\\mathbb{Z}$"
conditions:
  - id: reduced
    statement: "no block with a greatest element is immediately followed by a block with a least element, and $B$ is empty if $N$ is"
    lean: "(TopologyByExample.WordSum.Reduced A N ([] : List TopologyByExample.OrderBlock) B)"
  - id: infinite
    statement: "$N$ is nonempty, or some block is infinite"
    lean: "(TopologyByExample.WordSum.HasInfinite A N ([] : List TopologyByExample.OrderBlock) B)"
    property: "~finite"
  - id: least
    statement: "$A$ or $N$ is nonempty, and the first block has a least element"
    lean: "(TopologyByExample.WordSum.Least A N)"
  - id: no-least
    statement: "$A$ or $N$ is nonempty, and the first block has no least element"
    lean: "(TopologyByExample.WordSum.NoLeast A N ([] : List TopologyByExample.OrderBlock))"
  - id: greatest
    statement: "there is a last block, and it has a greatest element"
    lean: "(TopologyByExample.WordSum.Greatest A N ([] : List TopologyByExample.OrderBlock) B)"
  - id: no-greatest
    statement: "there is no last block, or the last block has no greatest element"
    lean: "(TopologyByExample.WordSum.NoGreatest A N ([] : List TopologyByExample.OrderBlock) B)"
  - id: no-later-least
    statement: "no block other than the first letter of $A$ has a least element"
    lean: "∀ b ∈ A.tail ++ N ++ ([] : List TopologyByExample.OrderBlock) ++ B, b.hasMin = false"
  - id: later-least
    statement: "some block other than the first letter of $A$ has a least element"
    lean: "∃ b ∈ A.tail ++ N ++ ([] : List TopologyByExample.OrderBlock) ++ B, b.hasMin = true"
  - id: not-well-ordered
    statement: "some block has no least element"
    lean: "([] : List TopologyByExample.OrderBlock) ≠ [] ∨ ∃ b ∈ A ++ N ++ ([] : List TopologyByExample.OrderBlock) ++ B, b.hasMin = false"
  - id: not-reverse-well-ordered
    statement: "$N$ is nonempty, or some block has no greatest element"
    lean: "N ≠ [] ∨ ([] : List TopologyByExample.OrderBlock) ≠ [] ∨ ∃ b ∈ A ++ N ++ ([] : List TopologyByExample.OrderBlock) ++ B, b.hasMax = false"
  - id: no-translations
    statement: "no block is $\\mathbb{Z}$"
    lean: "([] : List TopologyByExample.OrderBlock) = [] ∧ TopologyByExample.OrderBlock.int ∉ A ++ N ++ B"
  - id: infinitely-many-integers
    statement: "$\\mathbb{Z}$ is a letter of $N$"
    lean: "TopologyByExample.OrderBlock.int ∈ N ++ ([] : List TopologyByExample.OrderBlock)"
  - id: fixed-block
    statement: "some block is not $\\mathbb{Z}$"
    lean: "∃ b ∈ A ++ N ++ B, b ≠ TopologyByExample.OrderBlock.int"
  - id: no-fixed-point
    statement: "every block is $\\mathbb{Z}$"
    lean: "∀ b ∈ A ++ N ++ B, b = TopologyByExample.OrderBlock.int"
  - id: complete
    statement: "$A$ or $N$ is nonempty, and the first block has a least element; there is a last block, and it has a greatest element; of any two consecutive blocks, the first has a greatest element or the second a least; the first letter of $B$, if any, has a least element; and $B$ is empty if $N$ is"
    lean: "(TopologyByExample.WordSum.Complete A N ([] : List TopologyByExample.OrderBlock) B)"
  - id: gap
    statement: "among the blocks given by $A$ and $N$ there are two consecutive ones of which the first has no greatest element and the second has no least element"
    lean: "¬((A ++ N ++ N.take 1).IsChain (fun x y ↦ x.hasMax = true ∨ y.hasMin = true) ∧ (([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock).take 1).IsChain fun x y ↦ x.hasMax = true ∨ y.hasMin = true)"
lean:
  binders: "(A N B : List TopologyByExample.OrderBlock)"
  space: "TopologyByExample.WordSum A N ([] : List TopologyByExample.OrderBlock) B"
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: an ordered sum of blocks with a repeated word
---
## Definition

A *block* is one of four linear orders: the single point $\mathbf{1}$, the natural numbers
$\omega$, the natural numbers in reverse order $\omega^*$, and the integers $\mathbb{Z}$. Let
$A$, $N$ and $B$ be finite, possibly empty words whose letters are blocks. They describe a sequence of
blocks: the letters of $A$, in order, then the letters of $N$, repeated in the order type of the
natural numbers, then the letters of $B$, in order.

The **ordered sum** $X=A+N\cdot\omega+B$ is the disjoint union of these blocks. Each block keeps its
order, and every element of a block is less than every element of a later block. The open sets of
$X$ are the upward closed sets. Empty words are left out of the notation.

## Description

These spaces are the [ordered sums of blocks](../ordered-sums-of-blocks/index.md) in which no word is
repeated in the order type of the integers. They are
[countable](values/countable.md), [T₀](values/t0.md), [Alexandrov](values/alexandrov.md) and
[hereditarily connected](values/hereditarily-connected.md). Their homeomorphisms are the
[automorphisms of the order](../../theorems/alexandrov-chain-linear-order.md).

Suppose that no block with a greatest element is immediately followed by a block with a least
element, and that $B$ is empty if $N$ is. Then every homeomorphism
[maps each block to itself](../ordered-sums-of-blocks/results/homeomorphisms.md) and acts on each copy
of $\mathbb{Z}$ by a translation. The homeomorphism group is therefore
[abelian](values/abelian-homeomorphism-group.md). It is
[uncountable](values/not-countable-homeomorphism-group.md) if $\mathbb{Z}$ is a letter of $N$.
