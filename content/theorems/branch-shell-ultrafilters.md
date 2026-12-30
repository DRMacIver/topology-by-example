---
name: 'Every free ultrafilter on the shells of Baire space extends to an ultrafilter converging to the centre'
kind: general
concerns:
  properties: [baire, zero-dimensional, countable-pi-weight]
status: lean
lean: TopologyByExample.RigidTraces.exists_shell_ultrafilter
references:
  - {source: van-douwen-1981-remote-points, locator: "pp. 1–45", note: "background on remote points in spaces of countable π-weight"}
---
## Statement

Let $P=\mathbb N^{\mathbb N}$ be [Baire space](../spaces/baire-space/index.md).
For $x\in P$ let $H_n(x)$ consist of branches first differing from
$x$ at coordinate $n$, starting at $0$. Given any free ultrafilter
$r$ on $\mathbb N$, there is an ultrafilter $p$ on $P$ satisfying
all three conditions below.

* It contains every residual set, meaning the complement of every
  meagre set.
* For $a\in r$ it contains $\bigcup_{n\in a}H_n(x)$.
* For every dense open $D$ it contains an open $V$ with
  $\overline V\subseteq\{x\}\cup D$.

The second condition forces $p$ to converge to $x$.

## Proof

The shells are nonempty clopen sets partitioning $P\setminus\{x\}$.
Inside the $n$th shell use the
[simultaneous clopen refinement lemma](clopen-dense-tests.md) with
that $n$, taking the family of *all* dense open sets. For each $D$
let $V_D$ be the union over $n$ of its chosen pieces. This is open.
Its closure can add only $x$ since its restriction to each shell
is closed there.

Take finitely many $V_D$ and intersect them with a shell union
indexed by $a\in r$. The intersection is open and nonempty, since
$a$ contains an index at least as large as the number of chosen
sets. By the Baire theorem the intersection still meets every
residual set. Finite intersections of residual sets are residual
and finite intersections of index sets in $r$ belong to $r$.
The finite intersection property now gives $p$.

Finally $r$ contains all tails. For any neighbourhood of $x$ the
corresponding tail of shells is contained in this neighbourhood. $\blacksquare$
