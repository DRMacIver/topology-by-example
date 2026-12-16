---
name: 'Pseudometrization from local pseudometrics'
kind: implication
hypotheses: [locally-pseudometrizable, r1, paracompact]
conclusion: pseudometrizable
status: lean
lean: TopologyByExample.Smirnov.pseudo
cross_ids:
  pi-base: [T000202]
---
## Statement

A paracompact $R_1$ space that is locally pseudometrizable is pseudometrizable.

## Proof

The space is regular, so each point $x$ has a closed pseudometrizable
neighbourhood $K_x$. Take a locally finite open cover $(V_x)$ with
$V_x\subseteq\operatorname{int}K_x$. For each $K_x$ write a base as a
countable union of locally finite families. Intersect each base member
with $V_x$ to obtain an open subset of the whole space.

These sets form a base. At any fixed level they form a locally finite
family, since near a given point only finitely many $V_x$ occur. For each
of those indices we can avoid $K_x$ if the point is outside it, and
otherwise use local finiteness in $K_x$. The pseudometric form of the
Nagata–Smirnov theorem now applies.
$\blacksquare$
