---
name: Open refinements in row incidence spaces
kind: general
concerns:
  properties: [weakly-lindelof, meta-lindelof, metacompact, submetacompact]
status: lean
lean: TopologyByExample.RowIncidence.Family.coverings
---
## Statement

Every [row incidence space](row-incidence-spaces.md) $X$ is
[weakly Lindelöf](../properties/weakly-lindelof.md). For each choice
$f$ of a finite set $f(i)\subseteq D$ for each $i\in I$, put
$$
S_f(t)=\{i\in I:\{i\}\times f(i)\subseteq t\}
\qquad(t\in\mathcal P).
$$

* $X$ is [meta-Lindelöf](../properties/meta-lindelof.md) if and only if
  some $f$ makes $S_f(t)$ countable for every test $t$.
* $X$ is [metacompact](../properties/metacompact.md) if and only if
  some $f$ makes $S_f(t)$ finite for every test $t$.
* $X$ is [submetacompact](../properties/submetacompact.md) if and only if
  there is a sequence $(f_n)_{n\in\mathbb N}$ of such choices for which
  each test $t$ has some $n$ with $S_{f_n}(t)$ finite.

## Proof

*Weak Lindelöfness.* Any open cover has a member containing the empty
test and hence all tests. This member is dense, since every neighbourhood
of $d_i$ contains $R_i$.

*From finite requirements to refinements.* Put
$$
\mathcal V_f=\{\mathcal P\}\cup\{B(i,f(i)):i\in I\}.
$$
This is an open cover. Each foot belongs to exactly one member, and
each test $t$ belongs to $\mathcal P$ and the members indexed by
$S_f(t)$. Given an open cover $\mathcal U$, choose $g(i)$ finite so
that $B(i,g(i))$ lies in a member of $\mathcal U$. Replacing each
$f(i)$ by $f(i)\cup g(i)$ gives a cover refining $\mathcal U$, since
$\mathcal P$ already lies in one member. This replacement can only
shrink $S_f(t)$, so the first two conditions yield point-countable and
point-finite refinements, respectively. Making the same replacement
for each $f_n$ in the third condition gives a sequence of refinements
with finite order at each point in at least one refinement.

*From refinements to finite requirements.* Take the cover $\mathcal V_g$
where every $g(i)$ is empty. Given an open refinement, choose for each
$i$ a member $W_i$ containing $d_i$. These members are distinct, since
no member of $\mathcal V_g$ contains two feet. Choose $f(i)$ finite
with $B(i,f(i))\subseteq W_i$. For each $i\in S_f(t)$ we have $t\in W_i$,
so a point-countable or point-finite refinement gives the corresponding
bound on every $S_f(t)$. For a sequence of refinements witnessing
submetacompactness apply this construction at each stage. Whenever a
test $t$ lies in only finitely many members at stage $n$, the set
$S_{f_n}(t)$ is finite. $\blacksquare$
