---
name: Large compact antichains below an unbounded sequence converging to every point
kind: general
concerns:
  properties: [locally-compact, scott, d-space, sober]
status: lean
lean: TopologyByExample.ScottSequences.eventually_large
references:
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1", note: "The subsequence lower bound."}
---
## Statement

Let $X$ be a [locally compact](../properties/locally-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md). Suppose $(p_i)$ converges
to every point and has no upper bound in the
[specialisation order](../glossary/specialisation-preorder.md).
For every nonempty open $V$ and every sufficiently large $i$,
there is a compact antichain of cardinality at least $\mathfrak c$
in $V\cap\downarrow p_i$.

## Proof

Any two nonempty opens contain a common tail of $(p_i)$, so $X$ is
irreducible. It has no greatest point. Fix $V$ and put
$$
D=\{s\in V: \text{every compact antichain in } V\cap\downarrow s
                  \text{ has size less than }\mathfrak c\}.
$$
If $s\in D$ and $y\in V$ lies below $s$, then $y\in D$.
We show that $D$ cannot be dense in $V$.

*Finite approximation in $D$.* Given $x\in D$ and an open
$U$ with $x\in U\subseteq V$, choose compact neighbourhoods
$J,L,K$ of $x$ with
$$
J\subseteq\operatorname{int}L,\qquad
L\subseteq\operatorname{int}K,\qquad K\subseteq U.
$$
There are finitely many $s\in J\cap D$ such that every $y\in J\cap D$
shares a lower bound in $\operatorname{int}L$ with one of them.
Otherwise we could successively choose a sequence in $J\cap D$ with no
two terms sharing such a lower bound. This contradicts the
[subsequence lower bound](second-countable-locally-compact-scott-d-space-implies-sober.md)
applied to $J\subseteq\operatorname{int}L$.

For each chosen $s$, work in the
[closed Scott subspace](closed-subspace-scott-d-space.md)
$\downarrow s=\overline{\{s\}}$. The minimal points $M$ of
$K\cap\downarrow s$ form a compact antichain. Indeed, every point
of $K\cap\downarrow s$ lies above a minimal one. Its closure in
this compact subspace contains a minimal nonempty closed set by
compactness and Zorn's lemma, and this is a singleton by $T_0$.
Since opens are upper, an open cover of $M$ covers $K\cap\downarrow s$
and has a finite subcover.

Now $|M|<\mathfrak c$ by the choice of $s$. The compact set
$L\cap\downarrow s$ is in the relative interior of $\uparrow M$.
By [finite approximation inside a small compact set](small-compact-scott-finite-approximation.md)
there is a finite $F_s\subseteq M$ with
$L\cap\downarrow s\subseteq\uparrow F_s$. Each member of $F_s$
belongs to $U\cap D$. Taking the union over the finitely many $s$
gives a finite $F\subseteq U\cap D$ with $J\cap D\subseteq\uparrow F$.
Indeed the common lower bound of $y$ and $s$ lies above a member
of $F_s$, so $y$ does too.

*A dense directed set.* Suppose $D$ is dense in $V$. Then $D$ is
dense in $X$ and irreducible. The preceding argument gives, in any
nonempty relatively open subset of $D$, a finite set whose upward
closure in $D$ has nonempty relative interior.

Consider upper sets $B$ in $D$ for which $D\setminus B$ is dense in
$D$. A chain of such sets has union of the same kind. Otherwise its
union would contain a nonempty relatively open set, hence a finite set
as above. One member of the chain would contain the finite set and
therefore its upward closure, contrary to density of the complement.
By Zorn's lemma take a maximal $B$ and write $E=D\setminus B$.

For each $a\in E$, adjoining its upper cone to $B$ destroys density
of the complement. Thus there is a nonempty relatively open set
$O_a$ in $D$ with every point of $O_a\cap E$ above $a$. For
$a,b\in E$, irreducibility and density give a point of
$O_a\cap O_b\cap E$. Hence $E$ is directed. Its supremum in $X$
lies above the dense set $E$, so its point closure is all of $X$.
This would be a greatest point.

Consequently some nonempty open $W\subseteq V$ misses $D$.
Every sufficiently late $p_i$ lies in $W$, as required. $\blacksquare$

[He's locally compact dcpo](../spaces/he-dcpo/results/universal-sequence.md)
has such a sequence. With [first countability](first-countable-locally-compact-scott-d-space-implies-sober.md)
every sequence converging to all points has an upper bound.
The [bounded case](scott-bounded-sequence-antichains.md) can still
have all these antichains. The finite approximation argument also
gives a [sobriety criterion](scott-small-bounded-antichains-imply-sobriety.md).
