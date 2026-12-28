---
name: Superconnected space of finite records
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteRecords.Point
  module: TopologyByExample.Spaces.FiniteRecordTests
forms:
  subject: the space of finite records
---
## Definition

Put $I=\mathcal P(\mathcal P(\mathbb R))$. A point of $X$ is a finite
record $x=(r,i,L,T)$ where $r\in\mathbb N$ is its rank, $i\in I$
is its label and $L,T$ are finite lists of records. Start with the
records with both lists empty and iterate this construction finitely
many times, taking the union of all the stages. Write $r(x)$ for
the rank of $x$. Define its required and allowed sets by
$$
M(x)=\{x\}\cup\{y\in L:r(y)<r(x)\},\qquad
A(x)=M(x)\cup\{y\in T:r(y)<r(x)\}.
$$
Only the entries of strictly smaller rank contribute to these sets.
Given finite sets $R\subseteq S$ of points of rank less than $k$, we
can choose $x$ of rank $k$ with any label so that
$M(x)=\{x\}\cup R$ and $A(x)=\{x\}\cup S$. List $R$ and $S$ in the
two fields.

Give $x$ the basic neighbourhoods
$$
B(x,n)=\{y:M(x)\subseteq M(y),\
\{z\in A(y):r(z)\le n\}\subseteq A(x)\},\qquad n\in\mathbb N.
$$
They contain $x$ and decrease with $n$. If $y\in B(x,n)$ then
$B(y,n)\subseteq B(x,n)$ by transitivity of the two inclusions.
Thus they form local bases of open sets.

## Description

The space is [Hausdorff](t2.md) and [superconnected](superconnected.md).
It has a [σ-disjoint base](sigma-disjoint-base.md) whose layers are
[locally finite](sigma-locally-finite-base.md). Yet it
[fails star-Lindelöfness](star-lindelof.md) and
[no point has a Lindelöf neighbourhood](locally-lindelof.md).
