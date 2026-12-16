---
name: Chen's core-compact dcpo
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ChenDcpo
  module: TopologyByExample.Spaces.DomainTheory.Bundle06
forms:
  subject: Chen's core-compact dcpo
references:
  - {source: chen-2026-non-sober-core-compact, locator: "Sections 4–6 and Appendix A", note: "A variant with faster growing finite alphabets and fixed-length blocks in the localization argument."}
---
## Definition

We use a variant of Chen's construction. A point consists of a real
height $0\le t<1$ and a sequence $A=(A_j)_{j\ge0}$ of sets of omitted
letters. The alphabet $Y_j$ has size $d_j$, where
$$
d_0=2,\qquad d_{j+1}=2^{d_j}+2^{(j+2)^2}.
$$
For $0\le u\le1$ put $c_j(u)=2^{\lfloor(1-u)j\rfloor}$. Say $A$
*fits* $u$ if $A_j\subseteq Y_j$ and $|A_j|<c_j(u)$ for every $j$.
At height zero take all sequences of subsets, without a size restriction.
At positive heights use only selected points $(t,A)$ with $A$ fitting $t$.
The order is
$$
(t,A)\le(u,B)\quad\Longleftrightarrow\quad
t\le u\ \text{ and }\ B_j\subseteq A_j\text{ for all }j.
$$
A basic neighbourhood of $(t,A)$ consists of the points $(u,B)$ with
$u>r$ and $B_j\subseteq A_j$ for $j<n$, where $r<t$ and $n\in\mathbb N$.

### Reference sequences

A *slalom* here is a sequence of sets $S_j\subseteq Y_j$ with
$|S_j|\le 2^j$. It captures a sequence of letters if $x_j\in S_j$
for all sufficiently large $j$. Let $\kappa$ be the least size of a
family capturing every sequence of letters. It is uncountable. Given a
countable list of slaloms, choose $x_j$ outside the first $j$ sets
at coordinate $j$, possible since $j2^j<d_j$.

We need a family $\mathcal R$ of at most $\kappa$ reference sequences
with the following property. For $0<s<t\le1$ and any $A$ fitting $t$,
some $R\in\mathcal R$ fits $s$ and contains $A_j$ in $R_j$ for all
large $j$. Include the empty sequence of sets in $\mathcal R$.

To construct the family, first fix $m\ge1$. We can capture sequences
of **subsets** of $Y_j$ with at most $\kappa$ families of lists of
candidates, each list at coordinate $j$ having size at most
$2^{\lfloor j/m\rfloor}$. Indeed, encode each subset of $Y_j$ by a
letter of $Y_{j+1}$. A first slalom from a fixed capturing family of
size $\kappa$ reduces the possibilities to at most $2^{j+1}$ at each
sufficiently late $j$. Group the lists into blocks $mi\le j<m(i+1)$.
The number of tuples in block $i$ is at most
$2^{m^2(i+1)}\le d_i$ for $i\ge m^2$. Encode the tuples as letters
of $Y_i$ and apply a second slalom. Project the surviving tuples back
to each coordinate of the block. This gives the required lists, since
$\kappa^2=\kappa$. Finitely many initial blocks may be ignored.

For each rational pair $0<u<v\le1$, take $m$ so large that $1/m<v-u$.
Then
$$
2^{\lfloor j/m\rfloor}c_j(v)\le c_j(u).
$$
For each sequence of lists just constructed, at coordinate $j$ take the
union of the candidates of size less than $c_j(v)$. The resulting
reference fits $u$. Taking these for all rational pairs suffices, by
choosing $s<u<v<t$.

### Selecting the points

Fix a sequence of $\kappa$ stages, each listing points $p_n$ for
$n\in\mathbb N$, with repetitions allowed. Take as the positive points
of the space exactly the points of positive height on these lists.
The lists must satisfy four conditions.

* If $p$ has positive height and $q$ occurs at a later stage than $p$,
  then $p\not\le q$.
* Each list is constant or is a nondecreasing chain approaching a point
  $p$ on one of the lists. This means that $p_n\le p$ for all $n$,
  the heights tend to the height of $p$, and the omission sets at each
  coordinate eventually agree with those of $p$.
* Given a rational $0<t<1$, a finite word of omission sets fitting
  $t$ and $R\in\mathcal R$ with $|R_j|+1<c_j(t)$ beyond the word,
  some list starts with a point of height $t$ copying that word and
  omitting at least $R_j$ at each remaining coordinate.
* For every listed $p=(t,A)$ with $t>0$ and every $R\in\mathcal R$
  fitting $t$, some list is a nondecreasing chain approaching $p$ with
  every height strictly below $t$. Its $n$th term has a cutoff
  $k_n\ge n$ below which it copies $A_j$ and from which onwards it
  omits at least $R_j$.

### Existence of the lists

One way to obtain such lists is to schedule the requests below cofinally often.
There are at most $\kappa$ requests, so this can be done by indexing the
stages by pairs of a request and an ordinal below $\kappa$. At each stage
choose letters $f_j$ escaping the omission sets of every earlier
positive point infinitely often. This is possible since the earlier
points give fewer than $\kappa$ slaloms. Ensure that every new positive
point omits $f_j$ for all sufficiently large $j$.

* A singleton request specifies a rational height $0<t<1$, a finite
  initial word of omission sets and $R\in\mathcal R$. Make a constant
  list at height $t$ using that word
  followed by $R_j\cup\{f_j\}$, provided the initial sets fit $t$
  and $|R_j|+1<c_j(t)$ at every remaining coordinate.
* A chain request specifies a point $p=(t,A)$ by stage and position,
  together with $R\in\mathcal R$. If the point has already been
  selected, $t>0$ and $R$ fits $t$, insert a chain $p_n$ with heights
  $0<t_n\uparrow t$ strictly below $t$. Choose nondecreasing cutoffs
  $k_n\ge n$ with $2c_j(t)\le c_j(t_n)$ whenever $j\ge k_n$.
  Use $A_j$ below $k_n$ and $A_j\cup R_j\cup\{f_j\}$ thereafter.
  The positive height gap guarantees the cutoffs exist, and the size
  of this union is strictly less than $2c_j(t)$.

If a request's conditions fail, use a constant list at height zero.
The escape letters ensure that no earlier positive point lies below
a later one. The nondecreasing cutoffs make each inserted chain
increasing, and $k_n\ge n$ gives eventual agreement at every coordinate.
Each chain request occurs again after its target is listed.

## Description

This [compact](compact.md), [second-countable](second-countable.md)
[$d$-space](d-space.md) carries its [Scott topology](scott.md).
It is [core-compact](core-compact.md) and [not sober](sober.md).
Consequently it cannot be
[locally compact](../../theorems/second-countable-locally-compact-scott-d-space-implies-sober.md)
or [well-filtered](../../theorems/first-countable-well-filtered-t0-implies-sober.md).
