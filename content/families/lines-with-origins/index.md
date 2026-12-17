---
name: Lines with several origins
aliases: [line with many origins, 'real line with the origin multiplied']
parameters: 'a set $I$ of origins'
conditions:
  - {id: nonempty, statement: "$I$ is nonempty", lean: Nonempty I, property: nonempty}
  - id: nontrivial
    statement: "$I$ has at least two elements"
    lean: Nontrivial I
    implies: [nonempty]
  - id: finite
    statement: "$I$ is finite"
    lean: Finite I
    implies: [countable]
  - {id: countable, statement: "$I$ is countable", lean: Countable I}
  - id: infinite
    statement: "$I$ is infinite"
    lean: Infinite I
    implies: [nontrivial]
  - id: uncountable
    statement: "$I$ is uncountable"
    lean: Uncountable I
    implies: [infinite]
lean:
  binders: "(I : Type u)"
  space: TopologyByExample.LineWithOrigins I
  module: TopologyByExample.Theorems.LinesWithOrigins
references: []
forms:
  subject: a line with several origins
---
## Definition

Let $I$ be a set. Take one copy $\mathbb{R} \times \{i\}$ of the real line for each $i \in I$, give
their union $\mathbb{R} \times I$ the topology of the disjoint sum, and identify $(x, i)$ with
$(x, j)$ whenever $x \ne 0$. The **line with origins indexed by $I$** is the quotient space. Write
$[x, i]$ for the class of $(x, i)$. If $I$ is empty, the space is empty. Otherwise a point $x \ne 0$
of the line gives a single point $x = [x, i]$, whatever $i$, and the point $0$ gives one point
$0_i = [0, i]$ for each $i \in I$, the *origins*. So the space is the real line with $0$ replaced by
the origins $0_i$, $i \in I$.

For $i \in I$ write $\varphi_i(x) = [x, i]$ for the copy of the line through the origin $0_i$. A
set $U$ is open exactly when $\varphi_i^{-1}(U)$ is open in $\mathbb{R}$ for every $i$, since the
preimage of $U$ in $\mathbb{R} \times I$ is the union of the sets $\varphi_i^{-1}(U) \times \{i\}$.

Equivalently, a set $U$ is open when $U \setminus \{0_i : i \in I\}$ is open in the real line and,
for each origin $0_i \in U$, there is $\varepsilon > 0$ with $0 < |x| < \varepsilon$ implying
$x \in U$: these are exactly the conditions for every $\varphi_i^{-1}(U)$ to be open. So the sets
$$\{0_i\} \cup \{x : 0 < |x| < \varepsilon\}, \qquad \varepsilon > 0,$$
form a neighbourhood base at the origin $0_i$, and a point $x \ne 0$ has its usual Euclidean
neighbourhoods.

## Description

[Removing every origin but one leaves an open subspace homeomorphic to the real line](results/removing-all-but-one-origin.md).
With a single origin the space is therefore the real line itself, and with no origin it is empty.
In general it inherits the local properties of the line: it is [T₁](values/t1.md),
[first countable](values/first-countable.md), [locally compact](values/locally-compact.md) and
[locally injectively path connected](values/locally-injectively-path-connected.md) (and hence
[locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)),
and also [path connected](values/path-connected.md), [separable](values/separable.md) and a
[Baire space](values/baire.md). With at least one origin it is
[not pseudocompact](values/not-pseudocompact.md).

The origins cannot be told apart by their neighbourhoods:
[any neighbourhood of one origin meets any neighbourhood of another](results/neighbourhoods-of-origins-meet.md),
and [the closure of a neighbourhood of one origin contains every origin](results/closure-contains-all-origins.md).
So with two origins or more the space is T₁, not Hausdorff and [not injectively path connected](values/not-injectively-path-connected.md), although
[every point has a neighbourhood homeomorphic to the real line](results/locally-homeomorphic-to-the-line.md).
[A regular open set containing one origin contains all of them](results/regular-open-sets-contain-every-origin.md),
so the space is [not semiregular](values/not-semiregular.md).

The number of origins decides the remaining properties. With countably many origins the space is
[second countable](values/second-countable.md). With finitely many it is moreover
[locally relatively compact](values/locally-relatively-compact.md) and
[paracompact](values/paracompact.md).

With infinitely many origins it is not locally relatively compact: the closure of every neighbourhood
of an origin contains all the origins, while
[a compact set contains only finitely many origins](results/compact-sets-contain-finitely-many-origins.md),
so [no such closure is compact](values/not-locally-relatively-compact.md). It is not even
[countably paracompact](values/not-countably-paracompact.md), and so not paracompact, since
[paracompact spaces are countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md).

[The origins form a closed set without accumulation points](results/origins-closed-discrete.md).
With uncountably many of them this set is an uncountable closed set with no accumulation point, so the
space has [uncountable extent](values/not-countable-extent.md). Since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md) and
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md), it is
neither Lindelöf nor second countable.
