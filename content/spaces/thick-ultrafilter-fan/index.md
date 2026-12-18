---
name: Thick ultrafilter fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThickFan (Filter.hyperfilter ℕ)
  module: TopologyByExample.Spaces.ThickLimits
forms:
  subject: the thick ultrafilter fan
---
## Definition

Fix a free ultrafilter $\mathcal U$ on $\mathbb N$. Take disjoint rows
$R_n=\{x_n\}\cup\{d_{n,m}:m\in\mathbb N\}$ for $n\in\mathbb N$ and
an additional point $p$, the apex. A set $V$ is open if it satisfies
both of the following conditions.

- Whenever $x_n\in V$, the set $V$ contains $d_{n,m}$ for all sufficiently
  large $m$.
- If $p\in V$, then $V$ contains every $d_{n,m}$ for all sufficiently
  large $n$, with the same bound on $n$ for every $m$, and
  $\{n:x_n\in V\}\in\mathcal U$.

These conditions are preserved by arbitrary unions and finite intersections.
Each $d_{n,m}$ is isolated, and the sequence $(d_{n,m})_{m\in\mathbb N}$
converges to $x_n$.

## Description

The apex lies in the closure of the row limits $x_n$, yet
[no sequence of those limits converges to it](sequential.md).
A neighbourhood of $p$ can omit infinitely many row limits, but
[its closure contains all but finitely many](semiregular.md).
The same distinction between the isolated points and the row limits
keeps [continuous real functions bounded](pseudocompact.md).
