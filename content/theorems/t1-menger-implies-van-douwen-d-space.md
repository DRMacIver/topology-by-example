---
name: A space that is T₁ and Menger is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- t1
- menger
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.k6_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k6_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is T₁](../properties/t1.md) and [is Menger](../properties/menger.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Fix a neighbourhood assignment $N$ on $X$. For $D\subseteq X$ write
$A(D)=\bigcup_{d\in D}N(d)$. We construct a closed discrete $D$ with
$A(D)=X$ by choosing a branch through a tree of finite sets.

*The tree.* At each finite sequence $s$ of natural numbers we choose a
finite set $D_s$ of points. Start with the empty set at the empty
sequence. Given $D_s$, cover $X$ by $A(D_s)$ together with the sets
$N(x)$ for $x\notin A(D_s)$. Since
[Menger spaces are Lindelöf](menger-implies-lindelof.md), there is a
countable set $C_s\subseteq X\setminus A(D_s)$ with
$A(D_s)\cup A(C_s)=X$. Write $C_s$ as an increasing union of finite
sets $C_{s,k}$ for $k\in\mathbb N$, allowing empty sets.
Writing $s k$ for the sequence obtained by appending $k$ to $s$, put
$$
D_{s k}=D_s\cup C_{s,k},\qquad U(s,k)=A(D_{s k}).
$$
For each $s$ the sets $U(s,k)$ increase with $k$ and cover $X$.

*Choosing a branch.* For $m\in\mathbb N$ let $T_m$ consist of all
sequences of length at most $m$ whose entries are at most $m$. For
$x\in X$ let $f_x(m)$ be the least $k$ such that $x\in U(s,k)$ for
every $s\in T_m$. Such a $k$ exists since $T_m$ is finite and each
cover is increasing. The function $f_x$ is nondecreasing because
$T_m\subseteq T_{m+1}$, and
$$
\{x:f_x(m)\le k\}=\bigcap_{s\in T_m}U(s,k)
$$
is open. Put $g_x(0)=0$ and $g_x(n+1)=f_x(g_x(n))$. The sets
$\{x:g_x(n)\le k\}$ are open by induction on $n$. Indeed, monotonicity
of $f_x$ gives
$$
\{x:g_x(n+1)\le k\}
=\bigcup_{m\in\mathbb N}
\bigl(\{x:g_x(n)\le m\}\cap\{x:f_x(m)\le k\}\bigr).
$$

For each $n\ge 1$ the sets $\{x:g_x(n)\le k\}$, as $k$ varies, form an
increasing open cover of $X$. Apply the Menger property to these covers.
Choose one index $k$ for each selected member.
Set $h(0)=0$ and choose each $h(n)$ larger than $h(n-1)$ and at least
as large as every index $k$ selected from the $n$th cover. The selections
cover $X$, so each $x$ satisfies $g_x(n)\le h(n)$ for some $n\ge 1$.

Take the branch with successive entries $h(1),h(2),\dots$ and write
$s_j$ for its initial segment of length $j$. We have $s_j\in T_{h(j)}$
since $h(j)\ge j$. If $x$ lay outside every $A(D_{s_j})$, it would
miss $U(s_j,h(j+1))$ for each $j$. Thus $f_x(h(j))>h(j+1)$.
Starting at $g_x(0)=h(0)$, monotonicity of $f_x$ would give
$g_x(j+1)=f_x(g_x(j))>h(j+1)$ at every step, a contradiction.

*Closed discreteness.* The set $D=\bigcup_j D_{s_j}$ now satisfies
$A(D)=X$. Each point $x$ lies in some $A(D_{s_j})$. All later additions
to $D$ lie outside this open set, so it meets $D$ in only finitely many
points. Removing those points other than $x$ leaves an open neighbourhood
of $x$ by T₁. It misses $D$ if $x\notin D$ and isolates $x$ in $D$ if
$x\in D$. Thus $D$ is closed and discrete. $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Menger and is T₁.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is Menger and is not a D-space in the sense of van Douwen.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is T₁ and is not a D-space in the sense of van Douwen.
