---
name: Cantor space with layers of points at perfect sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.PerfectSetLayers.new (0, [])⟩"}
lean:
  type: TopologyByExample.PerfectSetLayers.Space
  module: TopologyByExample.Spaces.PerfectSetLayers
forms:
  subject: the Cantor space with layers of points at perfect sets
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor space of infinite binary words. For a finite word $s$ of length $|s|$ let $[s]\subseteq C$ be the
clopen set of all infinite words that begin with $s$, and for $x\in C$ let $x|n$ be the word of the first $n$ letters of $x$.

Let $D=\mathbb N\times\{\text{finite binary words}\}$. Fix an injection $c\colon D\to\mathbb N$ and a bijection
$k\mapsto(k_0,k_1)$ from $\mathbb N$ onto $\mathbb N\times\mathbb N$. For $d=(m,s)\in D$ let $P_d$ be the set of all $z\in[s]$ such
that, for all $k$ with $2k\ge|s|$,
$$
z(2k)=1\iff k_0=c(d).
$$
Each $P_d$ is a nonempty closed subset of $C$. The letters in the odd places from $|s|$ on are arbitrary, so every nonempty relatively
open subset of $P_d$ is uncountable. The sets $P_d$ are pairwise disjoint: if $d\ne d'$, then the words in $P_d$ and in $P_{d'}$ have different
letters in the place $2k$ for every large $k$ with $k_0=c(d)$.

The underlying set of the space is $X=C\cup\{q_d:d\in D\}$, with different new points $q_d\notin C$. The points $q_{(m,s)}$ with a
fixed $m$ form the *layer* $L_m$. A set $U\subseteq X$ is open if the following hold.

- If $x\in U\cap C$, then for every $m$ there is $n$ such that $[x|n]\subseteq U$ and $q_{(m,s)}\in U$ for all finite words $s$ that begin with $x|n$.
- If $q_d\in U$, then $P_d\setminus U$ is countable.

These sets are closed under finite intersections and arbitrary unions.

## Description

The following facts are used in the proofs. The first is a reformulation of the definition.

(1) *A set $F\subseteq X$ is closed if and only if $F\cap C$ is closed in $C$, for every $x\in C\setminus F$ and every $m$ there is $n$ such that
$q_{(m,s)}\notin F$ for all $s$ that begin with $x|n$, and $F\cap P_d$ is countable for all $d$ with $q_d\notin F$.*

In particular, countable closed subsets of $C$ are closed in $X$, and so is every set of new points with only finitely many points in each layer.
If $x\in C$ and $s_n$ begins with $x|n$ for every $n$, then the points $q_{(m,s_n)}$ converge to $x$, and each set
$\{x\}\cup\{q_{(m,s_n)}:n\ge k\}$ is closed.

(2) *For an open set $G\subseteq C$ the set $G^{*}=G\cup\{q_{(m,s)}:[s]\subseteq G\}$ is open. If $P_d\subseteq G$, then
$G^{*}\cup\{q_d\}$ is open as well.* If $G$ and $H$ are disjoint, then so are $G^{*}$ and $H^{*}$.

(3) *Two different points of $X$ have disjoint neighbourhoods unless one of them is a new point $q_d$ and the other one is in $P_d$.* To see this,
let $K_x=\{x\}$ for $x\in C$ and $K_{q_d}=P_d$. If $K_p\cap K_q=\varnothing$, choose disjoint open sets $G\supseteq K_p$ and $H\supseteq K_q$ in $C$. By
(2) the sets $G^{*}\cup\{p\}$ and $H^{*}\cup\{q\}$ are open, and they are disjoint.

(4) *A set $K\subseteq X$ is compact if and only if $K\cap C$ is closed in $C$, $K$ meets only finitely many layers, and for every $x\in C\setminus K$
and every $m$ there is $n$ such that $q_{(m,s)}\notin K$ for all $s$ that begin with $x|n$.*

Let $K$ be compact. If a decreasing sequence $F_0\supseteq F_1\supseteq\dots$ of closed sets satisfies $K\cap\bigcap_kF_k=\varnothing$, then
$K\cap F_k=\varnothing$ for some $k$. We apply this three times. If $K\cap C$ is not closed, there is a sequence $z_0,z_1,\dots$ in $K\cap C$
with a limit $x\in C\setminus K$, and we let $F_k=\{x\}\cup\{z_n:n\ge k\}$. If $K$ meets infinitely many layers, choose one point of $K$ in each of
these layers, and let $F_k$ be the set of the chosen points in the layers $L_m$ with $m\ge k$. If the last condition fails for $x$ and $m$, there are
points $q_{(m,s_n)}\in K$ such that $s_n$ begins with $x|n$, and we let $F_k=\{x\}\cup\{q_{(m,s_n)}:n\ge k\}$. By (1) these sets are closed, and each
$F_k$ meets $K$, a contradiction.

Conversely, let $K$ satisfy the three conditions, and let $\mathcal U$ be an open cover of $K$. Finitely many members of $\mathcal U$ cover the compact
set $K\cap C$. Let $W$ be their union. For each $m$ and $x\in C$ there is $n$ such that $q_{(m,s)}\notin K\setminus W$ for all $s$ that begin with
$x|n$. By compactness of $C$ this holds with a single $n$ for all $x$, so $K\setminus W$ contains only finitely many points of $L_m$. Hence
$K\setminus W$ is finite. This proves (4).

By (4) the sets $C\cup L_0\cup\dots\cup L_m$ are compact, and they show that the space is [hemicompact](hemicompact.md). The space is also
[strongly Choquet](strongly-choquet.md) and [nowhere locally compact](nowhere-locally-compact.md). It is [not KC](kc-space.md),
because $C$ is a compact dense subset.
