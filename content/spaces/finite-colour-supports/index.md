---
name: Countable supports with finite colour images
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteColour.Space true
  module: TopologyByExample.Spaces.FiniteColour
forms:
  subject: the space of countable supports with finite colour images
---
## Definition

Take distinct points $x_i$ for $i\in\mathbb R$, points $d_M$ for
all countably infinite sets $M\subseteq\mathbb R$, and one further
point $b$. Write $D=\{b\}\cup\{d_M:M\subseteq\mathbb R
\text{ is countably infinite}\}$.

Isolate the $d_M$ and give $b$ the smallest open neighbourhood $D$.
At $x_i$ take as a neighbourhood base the sets
$$
N(i,F)=\{x_i\}\cup
\{d_M:i\in M\text{ and }c[M]\text{ is finite for every }c\in F\},
$$
where $F$ ranges over finite sets of colourings $c:\mathbb R\to\mathbb N$.
These sets, the singletons $\{d_M\}$ and $D$ form a base. At $x_i$
an intersection of two basic neighbourhoods uses the union of
their two finite sets of colourings. All other intersections are
unions of isolated singletons unless both sets are $D$.

## Description

The space is [weakly locally compact](weakly-locally-compact.md),
hence [compactly coherent](../../theorems/weakly-locally-compact-implies-k1-space.md).
It is [meta-Lindelöf](meta-lindelof.md) and
[countably metacompact](countably-metacompact.md), yet
[not submetacompact](submetacompact.md). In particular it is
[not metacompact](../../theorems/metacompact-implies-submetacompact.md).
