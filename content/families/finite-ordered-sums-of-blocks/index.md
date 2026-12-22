---
name: Finite ordered sums of blocks
aliases: [finite sums of intervals of integers]
parameters: "a finite word $A$ in the four letters $\\mathbf{1}$, $\\omega$, $\\omega^*$ and $\\mathbb{Z}$"
conditions:
  - id: reduced
    statement: "no block with a greatest element is immediately followed by a block with a least element"
    lean: "(TopologyByExample.WordSum.Reduced A ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock))"
  - id: infinite
    statement: "some block is infinite"
    lean: "(TopologyByExample.WordSum.HasInfinite A ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock))"
    property: "~finite"
  - id: least
    statement: "there is a first block, and it has a least element"
    lean: "(TopologyByExample.WordSum.Least A ([] : List TopologyByExample.OrderBlock))"
  - id: no-least
    statement: "there is a first block, and it has no least element"
    lean: "(TopologyByExample.WordSum.NoLeast A ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock))"
  - id: greatest
    statement: "there is a last block, and it has a greatest element"
    lean: "(TopologyByExample.WordSum.Greatest A ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock))"
  - id: no-greatest
    statement: "there is no last block, or the last block has no greatest element"
    lean: "(TopologyByExample.WordSum.NoGreatest A ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock))"
  - id: no-later-least
    statement: "no block other than the first has a least element"
    lean: "∀ b ∈ A.tail ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock), b.hasMin = false"
  - id: later-least
    statement: "some block other than the first has a least element"
    lean: "∃ b ∈ A.tail ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock), b.hasMin = true"
  - id: later-reversed
    statement: "some block other than the first is $\\omega^*$"
    lean: "TopologyByExample.OrderBlock.down ∈ A.tail ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock)"
  - id: well-ordered
    statement: "every block has a least element"
    lean: "([] : List TopologyByExample.OrderBlock) = [] ∧ ∀ b ∈ A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock), b.hasMin = true"
  - id: not-well-ordered
    statement: "some block has no least element"
    lean: "([] : List TopologyByExample.OrderBlock) ≠ [] ∨ ∃ b ∈ A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock), b.hasMin = false"
  - id: reverse-well-ordered
    statement: "every block has a greatest element"
    lean: "([] : List TopologyByExample.OrderBlock) = [] ∧ ([] : List TopologyByExample.OrderBlock) = [] ∧ ∀ b ∈ A ++ ([] : List TopologyByExample.OrderBlock), b.hasMax = true"
  - id: no-translations
    statement: "no block is $\\mathbb{Z}$"
    lean: "([] : List TopologyByExample.OrderBlock) = [] ∧ TopologyByExample.OrderBlock.int ∉ A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock)"
  - id: translations
    statement: "some block is $\\mathbb{Z}$"
    lean: "([] : List TopologyByExample.OrderBlock) ≠ [] ∨ TopologyByExample.OrderBlock.int ∈ A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock)"
  - id: one-translation
    statement: "exactly one block is $\\mathbb{Z}$"
    lean: "TopologyByExample.OrderBlock.int ∉ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock) ∧ (A ++ ([] : List TopologyByExample.OrderBlock)).count TopologyByExample.OrderBlock.int + (if ([] : List TopologyByExample.OrderBlock) = [] then 0 else 1) = 1"
  - id: two-translations
    statement: "at least two blocks are $\\mathbb{Z}$"
    lean: "2 ≤ (A ++ ([] : List TopologyByExample.OrderBlock)).count TopologyByExample.OrderBlock.int + (if ([] : List TopologyByExample.OrderBlock) = [] then 0 else 1)"
  - id: points-and-integers
    statement: "every block is $\\mathbf{1}$ or $\\mathbb{Z}$"
    lean: "([] : List TopologyByExample.OrderBlock) = [] ∧ ∀ b ∈ A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock), b = TopologyByExample.OrderBlock.int ∨ b = TopologyByExample.OrderBlock.point"
  - id: rays
    statement: "some block is $\\omega$ or $\\omega^*$"
    lean: "∃ b ∈ A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock), b = TopologyByExample.OrderBlock.up ∨ b = TopologyByExample.OrderBlock.down"
  - id: fixed-block
    statement: "some block is not $\\mathbb{Z}$"
    lean: "∃ b ∈ A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock), b ≠ TopologyByExample.OrderBlock.int"
  - id: complete
    statement: "there is a first block, and it has a least element; the last block has a greatest element; and of any two consecutive blocks, the first has a greatest element or the second a least"
    lean: "(TopologyByExample.WordSum.Complete A ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock))"
  - id: gap
    statement: "there are two consecutive blocks of which the first has no greatest element and the second has no least element"
    lean: "¬((A ++ ([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock).take 1).IsChain (fun x y ↦ x.hasMax = true ∨ y.hasMin = true) ∧ (([] : List TopologyByExample.OrderBlock) ++ ([] : List TopologyByExample.OrderBlock).take 1).IsChain fun x y ↦ x.hasMax = true ∨ y.hasMin = true)"
lean:
  binders: "(A : List TopologyByExample.OrderBlock)"
  space: "TopologyByExample.WordSum A ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock) ([] : List TopologyByExample.OrderBlock)"
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: a finite ordered sum of blocks
---
## Definition

A *block* is one of four linear orders: the single point $\mathbf{1}$, the natural numbers
$\omega$, the natural numbers in reverse order $\omega^*$, and the integers $\mathbb{Z}$. Let
$A$ be a finite, possibly empty word whose letters are blocks. The **ordered sum** $X$ of $A$ is the
disjoint union of its letters. Each block keeps its order, and every element of a block is less
than every element of a later block. The open sets of $X$ are the upward closed sets. If $A=(I_1,\dots,I_n)$, we write
$X=I_1+\dots+I_n$.

## Description

These spaces are the [ordered sums of blocks](../ordered-sums-of-blocks/index.md) in which no word is
repeated in the order type of the integers, and none in that of the natural numbers. They are
[countable](values/countable.md), [T₀](values/t0.md), [Alexandrov](values/alexandrov.md) and
[hereditarily connected](values/hereditarily-connected.md). Their homeomorphisms are the
[automorphisms of the order](../../theorems/alexandrov-chain-linear-order.md).

Suppose that no block with a greatest element is immediately followed by a block with a least
element. Then every homeomorphism [maps each block to itself](../ordered-sums-of-blocks/results/homeomorphisms.md) and acts on each
copy of $\mathbb{Z}$ by a translation. The homeomorphism group is therefore
[abelian](values/abelian-homeomorphism-group.md) and [countable](values/countable-homeomorphism-group.md).
