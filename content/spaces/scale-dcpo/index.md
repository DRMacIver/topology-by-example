---
name: The dominating scale dcpo
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScaleDcpo
  module: TopologyByExample.Spaces.DomainTheory.Bundle05
forms:
  subject: the dominating scale dcpo
references:
  - {source: chen-2026-non-sober-core-compact, locator: "Section 6, Proposition 6.2", note: "The strategy of controlling directed sets by the earliest stage they meet."}
---
## Definition

Order functions $\mathbb N\to\mathbb N$ by **reverse** pointwise order.
Write $g\le^*h$ when $g(k)\le h(k)$ for all sufficiently large $k$,
using the usual order on the values. Let $\mathfrak d$ be the least
size of a family dominating every function under $\le^*$, and fix such
a family $(g_j)_{j<\mathfrak d}$.

We select functions $p_{a,n}$ in stages $a<\mathfrak d$, with
$n\in\mathbb N$. A task is either a finite word of natural numbers
or a pair $(b,m)\in\mathfrak d\times\mathbb N$ referring to $p_{b,m}$.
Fix a bijection between the stages and pairs $(T,j)$ of a task and
a dominating family index.

At stage $a$, assigned $(T,j)$, first choose a strictly increasing
$f_a$ pointwise above $g_j$ with $f_a\not\le^* f_b$ for every $b<a$.
This is possible because the earlier functions do not form a dominating
family. Take a strictly increasing majorant of both a function they
fail to dominate and $g_j$.

* For a word of length $l$, let every $p_{a,n}$ agree with the word on
  $[0,l)$ and with $f_a$ elsewhere.
* For $(b,m)$ with $b<a$ and $p=p_{b,m}\le^* f_a$, put
  $$
  p_{a,n}(k)=
  \begin{cases}
    p(k) & k<n,\\
    \max\{p(k),f_a(k)\} & k\ge n.
  \end{cases}
  $$
  In all other cases let every $p_{a,n}=f_a$.

Take the set of all these functions, with basic open sets given by
finitely many conditions $x(k)\le c$.

## Description

Each stage contributes a singleton or a chain approximating an earlier
point. Every directed set has a cofinal part in its [earliest
stage](d-space.md). The approximating chains ensure that the
[second-countable](second-countable.md) topology is exactly the
[Scott topology](scott.md), yet this space is [not sober](sober.md)
and [not core-compact](core-compact.md).
