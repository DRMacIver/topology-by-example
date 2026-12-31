---
name: Trees over escaping sequences in the binary branch space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.EscapingBranches.Space
  module: TopologyByExample.Spaces.EscapingBranches
forms:
  subject: the extension of the binary branch space by trees
---
## Definition

Start with the [Ψ-space of all binary branches](../psi-full-tree/index.md),
denoted by $X$. Code finite binary strings by distinct natural numbers.
For $b\in\{0,1\}^{\mathbb N}$ let $A_b$ consist of the codes of the
finite initial segments of $b$. The natural numbers are isolated in $X$.
Its other points are the tips $q_b$, with basic neighbourhoods
$$
N(b,F)=\{q_b\}\cup(A_b\setminus F),\qquad
F\subseteq\mathbb N\text{ finite}.
$$

Call a sequence $E=(E_n)_{n\in\mathbb N}$ of compact open subsets of $X$
*escaping* if each compact subset of $X$ misses all but finitely many
$E_n$. The terms may be empty.

Keep $X$ as an open subspace and adjoin an isolated point $p$.
For every escaping sequence $E$ adjoin the vertices $(E,w)$ of a tree,
where $w$ runs over all finite words of real numbers, including the
empty word. The parent of a nonempty word is obtained by deleting the
first letter. At $(E,w)$ take the basic neighbourhoods
$$
B(E,w,m)=\{p\}\cup\{(E,v):v\text{ is a suffix of }w\}
             \cup\bigcup_{n\ge m}E_n,\qquad m\in\mathbb N.
$$
In particular $w$ is a suffix of itself. The trace of each such set
on $X$ is open. At a vertex $(E,v)$ in this set, $B(E,v,m)$ lies
inside it. At a fixed vertex the basic neighbourhoods decrease with
$m$, so these prescriptions define a topology.

## Description

The star of $p$ in any open cover leaves only a compact set uncovered.
This makes the space [strongly star-compact](strongly-star-compact.md).
It is [limit point compact](limit-point-compact.md), and the word
lengths show that it is [not countably compact](countably-compact.md).

The extension is [first countable](first-countable.md),
[σ-discrete](sigma-discrete.md) and [pseudonormal](pseudonormal.md).
It has a [base of compact open sets](compact-open-basis.md).
Each branch still gives a distinct
[clopen set](countably-many-clopen-sets.md).
