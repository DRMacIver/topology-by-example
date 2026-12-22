---
name: First-countable coherent core-compact dcpos in the Scott topology are sober
kind: implication
hypotheses: [first-countable, coherent, core-compact, scott, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.FirstScott.soberSpace_of_coreCompact
references:
  - {source: he-2026-locally-compact-dcpo, locator: "Problem 4.6, with the additional hypothesis of coherence"}
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1 and the countable ranks in the proof of Theorem 4.13"}
---
## Statement

Every [first-countable](../properties/first-countable.md)
[coherent](../properties/coherent.md) [core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is [sober](../properties/sober.md).

## Proof

Let $A$ be a nonempty irreducible closed set. We show that any two points
$x,y\in A$ have a common upper bound in $A$ for the specialisation order
$a\le b$ given by $a\in\overline{\{b\}}$.

*Nested compact sets.* Choose decreasing open neighbourhood bases $(U_i)$
at $x$ and $(V_i)$ at $y$. The space is
[locally compact](first-countable-coherent-core-compact-d-space-implies-locally-compact.md).
Choose compact sets $K_i\subseteq U_i\cap V_i$ with interiors meeting $A$
and $K_{i+1}\subseteq\operatorname{int} K_i$. Indeed, irreducibility
gives a point of $A$ in the required intersection of opens at each step,
and we take a compact neighbourhood of that point inside the intersection.
Write $M_i=K_i\cap A$.

*Countable ranks.* Put $D_0=X$. For $0<\alpha<\omega_1$, put $a\in D_\alpha$
if for every $\beta<\alpha$ there are arbitrarily large $j$ with
$a\le b$ for some $b\in M_j\cap D_\beta$. These sets decrease with $\alpha$.
Each $M_i$ meets each $D_\alpha$. To prove this by induction at
$\alpha>0$, take a nondecreasing cofinal sequence $(\beta_n)$ in
$\alpha$, allowing repetitions, and choose
$a_n\in M_{i+1+n}\cap D_{\beta_n}$. The sequence lies in the compact
set $K_{i+1}\subseteq\operatorname{int}K_i$. By the
[subsequence lower bound for Scott spaces](second-countable-locally-compact-scott-d-space-implies-sober.md),
some $d\in\operatorname{int}K_i$ lies below arbitrarily late $a_n$.
It belongs to $A$ by closedness and to $D_\alpha$ by construction.

*Choosing finite chains.* At stage $n$ keep a family of chains
$a_0\le\cdots\le a_n$ with $a_i\in M_i$, including a chain ending
in $D_\alpha$ for every countable $\alpha$. This is possible at stage
zero. Record one such chain as $f_{n,0},\dots,f_{n,n}$.

For each $i\le n$, cover $X$ by the upper cone of $f_{n,i}$ and the
complements of the members of a countable neighbourhood base at $f_{n,i}$.
Restrict the family by requiring $a_i$ to belong to one member of this cover.
Some choice preserves the condition on the last point. Otherwise each
choice would fail at a countable ordinal, and the supremum of these
ordinals would still be countable, contradicting the condition before
restriction. Make these restrictions for all $i\le n$ and retain them
thereafter. For every countable $\alpha$ we can now extend a chain
ending in $D_{\alpha+1}$ by a point of $M_{n+1}\cap D_\alpha$, since
every later $M_j$ lies in $M_{n+1}$. These extensions form the family
for the next stage.

*Greatest limits.* Fix a free [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. For each $i$ take its image $\mathcal F_i$ under
$n\mapsto f_{n,i}$, ignoring the finitely many undefined terms.
Its set $L_i$ of limits is closed, lies in $A$ and meets $M_i$ by compactness.

If $L_i\notin\mathcal F_i$, the
[simultaneous limit argument for coherent first-countable spaces](first-countable-coherent-core-compact-d-space-implies-locally-compact.md)
makes $L_i$ directed. Its supremum belongs to $L_i$ by the $d$-space
property. If $L_i\in\mathcal F_i$, consider the set $T_i$ of terms of
this column belonging to $L_i$. It belongs to $\mathcal F_i$. Each
term in $T_i$ lies below every later term, since the other possible
restriction would exclude a neighbourhood of a limit. Hence $T_i$
is directed. Its supremum lies in $L_i$ and dominates every point of
$L_i$, since $L_i\subseteq\overline{T_i}$. Thus in both cases $L_i$
has a greatest point $z_i$.

Every open neighbourhood of $z_i$ contains $f_{n,i}$ for a set of
indices in the ultrafilter. It therefore contains $f_{n,i+1}$ for a
set of indices in the same ultrafilter. Thus $z_i\in L_{i+1}$ and
$z_i\le z_{i+1}$. Since $z_i$ dominates a point of $M_i$, it belongs
to $U_i\cap V_i$. The supremum of the $z_i$ belongs to $A$ and lies
above both $x$ and $y$. This proves that $A$ is directed. Its supremum
belongs to $A$ and has closure $A$, giving the unique generic point.
$\blacksquare$
