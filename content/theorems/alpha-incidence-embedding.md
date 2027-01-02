---
name: 'Embedding hereditary families at a persistent rank'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.Lower.embeds
---
## Statement

A family of finite subsets of $\mathbb N$ is *hereditary* if it
is closed under subsets. Its *restriction* to $M\subseteq\mathbb N$
consists of its members contained in $M$. Use the
[rank under proper extension](alpha-incidence-nerve.md).
Say that $\mathcal R$ has *lower bound $\kappa$ on $M$* if for
every infinite $N\subseteq M$ the restriction of $\mathcal R$ to
$N$ has no ranking with root value below $\kappa$. In particular,
if no infinite $N\subseteq M$ gives a restriction admitting an
ordinal ranking, then $\mathcal R$ has every lower bound on $M$.

Let $\mathcal R,\mathcal S$ be hereditary, with
$\varnothing\in\mathcal R$. Suppose $\mathcal R$ has lower bound
$\kappa$ on an infinite $M$ and $\mathcal S$ has rank at most
$\kappa$. There is a strictly increasing $b:\mathbb N\to M$ such
that $b[F]\in\mathcal R$ for every $F\in\mathcal S$.

## Proof

For a finite set $F$, let $\mathcal T_F$ consist of the finite
$G$ with $F\cup G\in\mathcal T$.

*Bounding a rank by the first label.* Suppose that for each
$n\in L$ with $\{n\}\in\mathcal T$, the family $\mathcal T_{\{n\}}$
restricted to the part of $L$ above $n$ admits a ranking $\rho_n$
with root value below $\beta$. Then the hereditary family
$\mathcal T$ has rank at most $\beta$ on $L$.

Indeed, take the finite members $G$ of the restriction as points.
Let row $i$ consist of those $G$ containing $i$. For each nonempty
$G$ put $n=\min G$. Assign to its occurrence in row $i$ the value
$\rho_n(G\cap(n,i])$. These values decrease strictly, starting
with $\rho_n(\varnothing)<\beta$. At fixed $i$ only finitely many
choices of $n$ and $G\cap(n,i]$ occur. The nerve contains the
restriction of $\mathcal T$ to $L$, since each member $G$ witnesses
its own face. The [nerve theorem](alpha-incidence-nerve.md) gives
the bound.

*Simultaneous extension.* Suppose that each of finitely many
hereditary families $\mathcal T_i$ has lower bound $\alpha_i$
on $M$. Prescribe $\beta_i<\alpha_i$ for each. There exist $n\in M$
and an infinite $K\subseteq M$ above $n$ such that for every $i$,
$$
\{n\}\in\mathcal T_i
\quad\text{and}\quad
(\mathcal T_i)_{\{n\}}\text{ has lower bound }\beta_i\text{ on }K.
$$

If this fails, choose a label in $M$ and restrict to an infinite
tail above it. For some $i$ either the singleton fails to belong
to $\mathcal T_i$ or a further infinite restriction makes the
corresponding family of extensions have rank strictly below
$\beta_i$. Keep that restriction, or the whole tail in the first
case. Repeat inside the retained infinite set. The labels strictly
increase, and later labels lie in every earlier retained set.
Pass to an infinite subsequence with the same $i$ throughout.
By the first-label bound, the restriction of $\mathcal T_i$ to
this subsequence has rank at most $\beta_i$, a contradiction.

*Building the map.* Fix a ranking $\rho$ of $\mathcal S$ with
root value at most $\kappa$. If $\mathcal S$ is empty any
increasing enumeration of $M$ works. Otherwise begin with $M$ as
the set of future choices. After assigning the first $k$ labels
maintain that each $\mathcal S$-face $F$ on them has image in
$\mathcal R$, and that $\mathcal R_{b[F]}$ has lower bound
$\rho(F)$ on the current infinite set of future choices. Initially
this holds for $\varnothing$.

For each $F\subseteq\{0,\ldots,k-1\}$ with
$F\cup\{k\}\in\mathcal S$, the new value
$\rho(F\cup\{k\})$ is strictly below $\rho(F)$. Apply simultaneous
extension to these finitely many requirements. Use its label for
$b(k)$ and keep its infinite set above that label. Previously
secured lower bounds persist under restriction. Thus the construction
continues, and every finite face is handled at a finite stage.
$\blacksquare$
