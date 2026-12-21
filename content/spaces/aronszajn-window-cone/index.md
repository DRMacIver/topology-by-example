---
name: Cone with open windows over an Aronszajn continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.WindowCone.Space TopologyByExample.WindowCone.W
  module: TopologyByExample.Spaces.AronszajnWindowCone
forms:
  subject: the cone with open windows over an Aronszajn continuum
---
## Definition

Take the [uniform-height cone](../../operators/uniform-cone.md) over the
ordered continuum $L$ constructed below. Keep the apex $v$ and all points
strictly below height $1$. At height $1$ keep just the points over a family
of disjoint open intervals $W_\alpha$ in $L$, one for each
[countable ordinal](../../glossary/ordinal-and-cofinality.md) $\alpha$.
Writing $W=\bigcup_{\alpha<\omega_1}W_\alpha$, the resulting space is
$$
X=\{v\}\cup\bigl(L\times(0,1)\bigr)\cup\bigl(W\times\{1\}\bigr).
$$
The part of positive height has the subspace topology from $L\times(0,1]$.
A neighbourhood base at $v$ consists of the sets
$\{v\}\cup(L\times(0,\varepsilon))$ for $0<\varepsilon<1$.
Write $h(v)=0$ and $h(x,t)=t$. The space $X$ is open in the full cone
$C_u(L)$, since its complement is $(L\setminus W)\times\{1\}$.

*The order of the labels.* Write $\omega_1$ for the first uncountable
ordinal. For each $\alpha<\omega_1$ take a finite-to-one function
$e_\alpha:\alpha\to\mathbb N$. Require that for $\mu<\alpha$ the functions
$e_\alpha$ and $e_\mu$ agree below $\mu$ except at finitely many places.

Such functions can be constructed by recursion. Start with the empty
function. For each nonzero $\alpha$ list all smaller ordinals as
$s_0,s_1,\ldots$, allowing repetitions. For $\xi<\alpha$ let $j$ be the
first index with $\xi\le s_j$. Put
$$
e_\alpha(\xi)=
\begin{cases}
j & \text{if }\xi=s_j,\\
\max\{j,e_{s_j}(\xi)\}&\text{if }\xi<s_j.
\end{cases}
$$
For $e_\alpha(\xi)\le n$ there are only the indices $j\le n$ to consider.
For each such $j$ the possibilities are $s_j$ itself and the finitely many
$\xi<s_j$ with $e_{s_j}(\xi)\le n$. To check agreement below $\mu<\alpha$,
choose $n$ with $s_n=\mu$. Again $j\le n$. Omit $s_0,\ldots,s_n$ and the
finitely many places where $e_\mu$ takes values at most $n$. For each
$j\le n$, the functions $e_{s_j}$ and $e_\mu$ agree on their common domain
up to finitely many exceptions by induction. Outside all these exceptions
the maximum in the formula equals $e_\mu(\xi)$.

Give label $\alpha$ the code $c_\alpha:\omega_1\to\mathbb N$ with
$c_\alpha(\xi)=1+e_\alpha(\xi)$ for $\xi<\alpha$ and $c_\alpha(\xi)=0$
otherwise. The first zero determines $\alpha$. Order the labels by
comparing their codes at the first coordinate where they differ.

*The continuum and its windows.* Replace each label by a copy of
$\mathbb Q$. Order the resulting pairs by label first and rational
coordinate second. Call this ordered set $P$. Let $L$ be its Dedekind
completion including both endpoints, with the
[order topology](../../glossary/order-topology.md). Explicitly, take all
sets of lower bounds of subsets of $P$, ordered by inclusion. These are
initial segments and are closed under arbitrary intersections, so all
infima and suprema exist. The principal point $p_{\alpha,q}$ is the
initial segment up to and including $(\alpha,q)$.

Between any two distinct cuts $A\subsetneq C$ there is a principal point.
Indeed, choose $b\in C\setminus A$. Since $A$ is a set of lower bounds,
some upper bound $a$ of $A$ in $P$ satisfies $a<b$. Choose a point of
$P$ strictly between $a$ and $b$, using density within a rational copy or
moving upwards in the copy of $a$. Its principal point lies strictly
between $A$ and $C$. Thus $L$ is densely ordered and complete. It is
[compact](../../theorems/complete-linearly-orderable-implies-compact.md)
and [Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
It is connected as well. If a separation put $x<y$ on opposite sides,
take the supremum of the points of $[x,y]$ on the side containing $x$.
This supremum belongs to the same side by closedness and is therefore
less than $y$. Openness and density of the order then give a larger
point on that side still below $y$, a contradiction.

Set
$$
W_\alpha=\bigcup_{q<r}(p_{\alpha,q},p_{\alpha,r}).
$$
These convex open sets contain their rational copies and are disjoint,
since every point of an earlier copy precedes every point of a later one.
The principal points in $W_\alpha$ are precisely those of its copy.
Intervals with endpoints in this copy therefore form a countable base
for $W_\alpha$.

*First countability of the line.* For each countable $\mu$, only
countably many restrictions $c_\alpha|_\mu$ occur. There are countably
many labels with $\alpha\le\mu$. For larger labels the restrictions differ
from $c_\mu|_\mu$ in only finitely many places, and there are only
countably many finite changes. Labels with the same restriction form a
convex set.

Suppose $L$ contains a strictly increasing or strictly decreasing sequence
of length $\omega_1$. Between each term and its successor choose a
principal point. Their labels are monotone, and a given label occurs only
countably often since its rational copy is countable. For fixed $\mu$,
one restriction to $\mu$ occurs unboundedly often, since a countable
union of bounded subsets of $\omega_1$ is bounded. Convexity then makes
that restriction constant from some stage on. For each $\xi<\omega_1$
the eventual value of the code at $\xi$ is positive, since only countably
many labels have ordinal index at most $\xi$. Some value must occur as
the eventual value at infinitely many coordinates. Choose countably many
of them and take one stage beyond all their stabilisation stages. This
one code takes the same positive value infinitely often, contrary to the
finite-to-one condition.

Consequently every strict lower ray has a countable cofinal subset.
Otherwise at each countable stage one could choose a point of the ray
strictly above all earlier choices. Reversing the order gives a countable
coinitial subset of every strict upper ray. These sets supply countable
neighbourhood bases, using one-sided intervals at the endpoints.

*Complementary intervals.* For every countable $B\subseteq L$, the open
set $L\setminus\overline B$ is a countable union of convex open sets.
To see this, choose for each $b\in B$ a countable set of principal points
strictly above $b$ with one in every interval $(b,y)$ for $y>b$. This is
possible by first countability and density, taking the empty set at the
greatest point. Choose a countable ordinal $\mu$ strictly above the
ordinal indices of all the labels chosen.

The restriction $c_\alpha|_\mu$ and $q$ determine the comparisons of
$p_{\alpha,q}$ with all the chosen principal points. Indeed, a chosen
label is determined uniquely by its restriction since its first zero
occurs below $\mu$. Distinct restrictions decide the order at their first
difference. Thus the data also determine which $b\in B$ lie strictly
below $p_{\alpha,q}$, by testing whether one of the points chosen for
$b$ lies strictly below it. There are only countably many possible sets
$S$ of such $b$. For each $S$ take the interior of
$$
\{x\in L : b<x\text{ for all }b\in S,\quad
            x<b\text{ for all }b\in B\setminus S\}.
$$
These interiors are convex and miss $\overline B$. Every point outside
$\overline B$ has a convex open neighbourhood missing $B$. A principal
point in it gives the same comparisons with $B$ as every point of the
neighbourhood, proving the cover assertion.

Each nonempty convex subset of $L$ is a countable union of compact
intervals. Choose sequences in the subset tending to its infimum and its
supremum, taking constant sequences at any included endpoints. The closed
intervals between terms of these sequences cover the subset. In particular,
$L\setminus\overline B$ is σ-compact.

## Description

The space is [locally compact](locally-compact.md),
[contractible](contractible.md) and
[collectionwise Hausdorff](collectionwise-hausdorff.md).
The part below height $1$ makes it [weakly Lindelöf](weakly-lindelof.md),
while the windows at height $1$ provide an
[uncountable closed discrete subset](countable-extent.md).
