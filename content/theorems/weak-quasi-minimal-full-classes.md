---
name: How many classes a full subspace must meet
kind: general
concerns:
  properties: [toronto, t0]
status: lean
lean: TopologyByExample.WeaklyQuasiMinimal.mk_classes_le
references:
  - {source: matthews-mcmaster-1994, locator: "pp. 8–9", note: "Weak and strong quasi-minimality"}
---
## Statement

Suppose $X$ embeds into every subspace of size $|X|$. Let
$p:X\to I$ be a surjection whose fibres are precisely the classes
of points belonging to the same open sets. If $D\subseteq I$ and
$|p^{-1}(D)|=|X|$, then $|I|\le |D|$.

## Proof

Take an embedding $f:X\to p^{-1}(D)$. Choose $x_i$ in the fibre
over $i$ for each $i\in I$. The map $i\mapsto p(f(x_i))$ takes
values in $D$. It is injective, since an open set distinguishing
$x_i$ from $x_j$ gives a relatively open set distinguishing their
images. $\blacksquare$
