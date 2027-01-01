---
name: Subsets of the real line ordered by end extension
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealEndExtension.Space
  module: TopologyByExample.Theorems.DomainQuasiTree
forms:
  subject: the space of subsets of the real line ordered by end extension
---
## Definition

Take all subsets of $\mathbb R$. Say that $B$ *end extends* $A$,
written $A\preceq B$, if $A\subseteq B$ and every element of
$B\setminus A$ is strictly above every element of $A$.

For $a\in A$ set
$$
U(A,a)=\{B:B\cap(-\infty,a]=A\cap(-\infty,a]\}.
$$
Use these sets together with the whole space as a base. Indeed,
if $B\in U(A,a)$ then $a\in B$ and $U(A,a)=U(B,a)$. Of two basic
neighbourhoods of $B$ given by cuts, the one with the larger cut
is contained in the other.

## Description

End extension is the [specialisation order](results/order.md).
Every nonempty directed family has [union as its supremum](d-space.md).
The empty set and the sets with a greatest element are compact
elements of this order. In fact each of their
[principal upper sets is open](b-space.md), and every set is the
directed union of its initial segments of these forms. This gives
an algebraic dcpo with its [Scott topology](scott.md).

The space is [compact](compact.md), [coherent](coherent.md) and
[first countable](first-countable.md). Despite the countable local
bases, [no compatible quasi-metric exists](quasi-metrizable.md).
