---
name: 'Weakly first countable submaximal spaces are first countable'
kind: implication
hypotheses: [weakly-first-countable, submaximal]
conclusion: first-countable
status: lean
lean: TopologyByExample.SubmaximalSpace.firstCountable
lean_proof: >-
  @TopologyByExample.SubmaximalSpace.firstCountable X t h1 h2
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md)
[submaximal](../properties/submaximal.md) space is
[first countable](../properties/first-countable.md).

## Proof

Let $B_n(x)$ be a decreasing weak base. Fix $B=B_n(x)$ and put
$A=X\setminus B$. Since $A\cup\{x\}$ is
[locally closed](submaximal-iff-locally-closed.md), there is an
open neighbourhood $U$ of $x$ with
$U\cap\overline A\subseteq A\cup\{x\}$.

Put $V=(X\setminus\overline A)\cup\{x\}$. The set $U\cap B$
contains some $B_m(x)$ and is contained in $V$. At each other point
of $V$ the open set $X\setminus\overline A$ supplies a weak base set.
Hence $V$ is open. As $x\in V\subseteq B$, every $B_n(x)$ is a
neighbourhood, so these sets form a countable base at $x$.
$\blacksquare$
