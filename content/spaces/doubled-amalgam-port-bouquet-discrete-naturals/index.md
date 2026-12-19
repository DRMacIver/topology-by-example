---
name: "Doubled amalgam port bouquet over the discrete natural numbers"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamMultiplied.DoubledPortNaturals.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamMultiplied.DoubledPortNaturals.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamMultiplied.DoubledPortNaturals.nontrivial}
lean:
  type: TopologyByExample.LiphamMultiplied.DoubledPortNaturals
  module: TopologyByExample.Spaces.LiphamMultipliedWitnesses
forms:
  subject: "the doubled amalgam port bouquet over the discrete natural numbers"
---
## Definition

Let $A$ be the
[Cantor tree metric amalgam](../cantor-tree-metric-amalgam/index.md) with its
countable core $D$, fix a point $a \in A \setminus D$, and call the points of
$P = D \cup \{a\}$ *ports*; the set $P$ is closed and discrete in $A$. Let
$B = \mathbb{N}$ with the discrete topology. Let $X$ be the [amalgam port bouquet over the discrete naturals](../amalgam-port-bouquet-discrete-naturals/index.md)
over $B$: take $B \sqcup D$, with $D$ discrete, and for each $b \in B$ a copy
$A_b$ of $A$, identify the port $a$ of $A_b$ with $b$ and each port $e \in D$ of
$A_b$ with the point $e$ of $B \sqcup D$, and give the result the quotient
topology. Each set $A_b \setminus P$ is open in $X$ and homeomorphic to
$A \setminus P$, and $B \sqcup D$ is closed in $X$ with its own topology. Fix a
point $r \in A_{b_0} \setminus P$ for some $b_0 \in B$.

The space $Y$ has underlying set $X \cup \{r'\}$, where $r'$ is a new point. A
set $U \subseteq Y$ is open if $U \cap X$ is open in $X$ and, in case
$r' \in U$, there is an open neighbourhood $V$ of $r$ in $X$ with
$V \setminus \{r\} \subseteq U$. These sets form a topology.

The point $r$ is not isolated. The two *sheets* $X$ and
$X' = (X \setminus \{r\}) \cup \{r'\}$ are open in $Y$, and each is homeomorphic
to $X$. The map $\pi \colon Y \to X$ that sends $r'$ to $r$ and fixes the other
points is continuous and open, and each of its fibres has at most two points.
The sheet $X$ is dense in $Y$.

## Description

One point lying off the ports is doubled. The space remains
[paracompact](paracompact.md), [Baire](baire.md) and
[biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md)
and a [countable dispersion set](has-countable-dispersion-set.md). It is
[not Hausdorff](t2.md), [not first countable](first-countable.md) and
[not separable](separable.md).
