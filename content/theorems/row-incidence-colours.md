---
name: Countable metacompactness from columns indexed by colourings
kind: general
concerns:
  properties: [countably-metacompact]
status: lean
lean: TopologyByExample.RowIncidence.Family.countablyMetacompact
---
## Statement

In the [row incidence construction](row-incidence-spaces.md) take
$D=\mathbb N^I$, the set of all colourings $c\colon I\to\mathbb N$.
For a test $t$ let
$$
V_c(t)=\{c(i):(i,c)\in t\}.
$$
If $V_c(t)$ is finite for every $c$ and every $t$, the incidence
space is [countably metacompact](../properties/countably-metacompact.md).

## Proof

The space contains the empty test, so a countable open cover can be
listed as $(U_n)_{n\in\mathbb N}$, with repetitions if necessary.
A member containing the empty test contains every test. For each $i$
choose an index $c(i)$ with $d_i\in U_{c(i)}$ and a finite set $A_i$
with $B(i,A_i)\subseteq U_{c(i)}$.

Use the resulting colouring $c$ as an extra requirement in each row.
The open sets
$$
W_n=\bigcup_{c(i)=n}B(i,A_i\cup\{c\})\subseteq U_n
$$
together with the open set of all tests form a refinement covering
the space. Each foot lies in just one $W_n$. A test $t$ can belong
to $W_n$ only if $n\in V_c(t)$. Thus the refinement is point-finite.
$\blacksquare$
