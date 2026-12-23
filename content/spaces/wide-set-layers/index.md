---
name: Cantor cube with layers of points at wide sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.WideSetLayers.new (0, 0)⟩"}
lean:
  type: TopologyByExample.WideSetLayers.Space
  module: TopologyByExample.Spaces.WideSetLayers
forms:
  subject: the Cantor cube with layers of points at wide sets
---
## Definition

Let $\Phi$ be the set of all functions $f$ which assign to each $m\in\mathbb N$ a finite set $f(m)\subseteq\mathbb N$, and let $\Gamma$ be the disjoint
union of $\mathbb N$ and $\Phi$. Let $C=\{0,1\}^{\Gamma}$ with the product topology. For $x\in C$ and a finite set $F\subseteq\Gamma$ let
$[x|F]$ be the clopen set of all $w\in C$ with $w(c)=x(c)$ for all $c\in F$.

Let $D=\mathbb N\times\mathbb N$. For $d=(m,i)\in D$ let
$$
\Gamma_d=\{f\in\Phi:i\in f(m)\}\subseteq\Gamma.
$$
For a fixed $m$, each $c\in\Gamma$ is in $\Gamma_{(m,i)}$ for only finitely many $i$. We choose points $a_d\in C$ for $d\in D$ such that

- for every $m$, every nonempty open subset of $C$ contains $a_{(m,i)}$ for infinitely many $i$, and
- if $d\ne d'$, there is $j\in\mathbb N$ with $a_d(j)\ne a_{d'}(j)$.

Such points exist. Two different elements of $\Phi$ have different restrictions to $\{0,\dots,n-1\}$ for large $n$. So countably many points form a dense set
in $C$: a point of this set is given by a finite binary word, a number $n$ and a finite set $T$ of sequences of $n$ finite subsets of $\mathbb N$. The coordinates in $\mathbb N$
begin with the word, and the coordinate $f\in\Phi$ is $1$ exactly if $(f(0),\dots,f(n-1))\in T$. For every $m$ we let $a_{(m,i)}$ run
through these data, each infinitely often, and we use the coordinates in $\mathbb N$ after the word to make the points different: let the
coordinate $j$ be $1$ exactly if the first component of the pair with number $j$ is the number of $d$, for a numbering of $\mathbb N\times\mathbb N$ by
$\mathbb N$.

Let $P_d$ be the closed set of all $w\in C$ with $w(c)=a_d(c)$ for all $c\in\Gamma\setminus\Gamma_d$. The sets $P_d$ are pairwise disjoint, since
$\mathbb N\cap\Gamma_d=\varnothing$. For $n\in\mathbb N$ let $g_n\in\Phi$ be the constant function with value $\{0,\dots,n\}$, and let
$$
\rho\colon C\to\{0,1\}^{\mathbb N},\qquad \rho(w)(n)=w(g_n).
$$
Call a set $S\subseteq C$ *small* if $\rho(S)$ is countable. Since $g_n\in\Gamma_{(m,i)}$ for all $n\ge i$, no nonempty relatively open subset of a set
$P_d$ is small.

The underlying set of the space is $X=C\cup\{q_d:d\in D\}$, with different new points $q_d\notin C$. The points $q_{(m,i)}$ with a fixed $m$
form the *layer* $L_m$. A set $U\subseteq X$ is open if the following hold.

- If $x\in U\cap C$, then for every $m$ there is a finite set $F\subseteq\Gamma$ such that $[x|F]\subseteq U$ and $q_{(m,i)}\in U$ for all but finitely many
  $i$ with $P_{(m,i)}\cap[x|F]\ne\varnothing$.
- If $q_d\in U$, then $P_d\setminus U$ is small.

These sets are closed under finite intersections and arbitrary unions.

## Description

The following facts are used in the proofs. The first is a reformulation of the definition.

(1) *A set $A\subseteq X$ is closed if and only if $A\cap C$ is closed in $C$, for every $x\in C\setminus A$ and every $m$ there is a finite set $F\subseteq\Gamma$
such that $q_{(m,i)}\in A$ for only finitely many $i$ with $P_{(m,i)}\cap[x|F]\ne\varnothing$, and $A\cap P_d$ is small for all $d$ with
$q_d\notin A$.*

In particular, small closed subsets of $C$ are closed in $X$, and so is every set of new points with only finitely many points in each layer.
Moreover, if $A$ is closed and $q_d\notin A$, then $A$ contains no nonempty relatively open subset of $P_d$, and every open set which contains
$q_d$ meets every nonempty relatively open subset of $P_d$.

(2) *For an open set $G\subseteq C$ the set $G^{*}=G\cup\{q_d:P_d\subseteq G\}$ is open in $X$.* Let $x\in[x|F]\subseteq G$. If $P_{(m,i)}$ meets
$[x|F]$ and $\Gamma_{(m,i)}\cap F=\varnothing$, then $P_{(m,i)}\subseteq[x|F]\subseteq G$. For a fixed $m$, the set $\Gamma_{(m,i)}\cap F$ is nonempty for
only finitely many $i$. If $G$ and $H$ are disjoint, then so are $G^{*}$ and $H^{*}$.

(3) *Two different points of $X$ have disjoint neighbourhoods unless one of them is a new point $q_d$ and the other one is in $P_d$.* To see this,
let $K_x=\{x\}$ for $x\in C$ and $K_{q_d}=P_d$. If $K_p\cap K_q=\varnothing$, choose disjoint open sets $G\supseteq K_p$ and $H\supseteq K_q$ in $C$. Then
$G^{*}$ and $H^{*}$ are disjoint neighbourhoods of $p$ and $q$.

(4) *A set $T\subseteq C$ is closed in $C$ if $T\cap S$ is closed in $C$ for all small closed sets $S\subseteq C$.* Let $a\in\overline T$, and let $S$ be
the small closed set $\rho^{-1}(\rho(a))$. It suffices to show that $a\in\overline{T\cap S}$. Let $F\subseteq\Gamma$ be finite. Choose points
$t_k\in T\cap[a|F]$ such that $\rho(t_k)$ and $\rho(a)$ agree in the first $k$ letters. The set
$S'=\rho^{-1}(\{\rho(a),\rho(t_0),\rho(t_1),\dots\})$ is closed and small, so $T\cap S'$ is closed. A cluster point $t$ of the sequence $t_0,t_1,\dots$
in the compact space $C$ is in $T\cap S'\cap[a|F]$, and $\rho(t)=\rho(a)$. So $T\cap S$ meets $[a|F]$.

(5) *Let $x\in C$, $m\in\mathbb N$ and $A\subseteq X$ be such that for every finite set $F\subseteq\Gamma$ there are infinitely many $i$ with $q_{(m,i)}\in A$ and
$P_{(m,i)}\cap[x|F]\ne\varnothing$. Let $F\subseteq\Gamma$ be finite. Then there are different numbers $i_0,i_1,\dots$ with $q_{(m,i_n)}\in A$ and points
$w_n\in P_{(m,i_n)}\cap[x|F]$ such that the following hold.*

- *The sets $T_k=\{w\in[x|F]:\rho(w)=\rho(x)\}\cup\{q_{(m,i_n)}:n\ge k\}$ are closed in $X$.*
- *If $\mathcal F$ is a free ultrafilter on $\mathbb N$ and $w$ is the limit of the points $w_n$ along $\mathcal F$, then the points
  $q_{(m,i_n)}$ converge to $w$ along $\mathcal F$.*

We choose the numbers and points successively such that $\rho(w_n)$ and $\rho(x)$ agree in the first $n$ letters. The second statement holds by the definition of the open
sets. For the first one, let $y\in C\setminus T_k$. There is $c\in\Gamma$ with $y(c)\ne x(c)$, and $c\in F$ or $c=g_j$ for some $j$. In both cases $w_n(c)=x(c)$ for all large
$n$. If $P_{(m,i_n)}$ contains a point $v$ with $v(c)=y(c)$, then $v(c)\ne w_n(c)$ for large $n$, so $c\in\Gamma_{(m,i_n)}$, which holds for only finitely many
$n$. So the condition of (1) holds for the point $y$ with the finite set $\{c\}$.

(6) *A set $K\subseteq X$ is compact if and only if $K\cap C$ is closed in $C$, $K$ meets only finitely many layers, and for every $x\in C\setminus K$
and every $m$ there is a finite set $F\subseteq\Gamma$ such that $q_{(m,i)}\in K$ for only finitely many $i$ with $P_{(m,i)}\cap[x|F]\ne\varnothing$.*

Let $K$ be compact. By (1), a small closed set $S\subseteq C$ is closed in $X$, and it has the same topology as a subspace of $C$ and of $X$. So $K\cap S$ is compact and thus closed
in $C$, and $K\cap C$ is closed in $C$ by (4). For the other two conditions we use that a decreasing sequence of closed sets which all meet $K$ has
an intersection which meets $K$. If $K$ meets infinitely many layers, choose one point of $K$ in each of these layers. The sets of the chosen points in the layers $L_m$ with
$m\ge k$ are closed, meet $K$, and have empty intersection, a contradiction. If the last condition fails for $x$ and $m$, choose $F$ with $[x|F]\cap K=\varnothing$ and apply (5) with $A=K$. The
sets $T_k$ meet $K$, but their intersection is contained in $[x|F]$, a contradiction.

Conversely, let $K$ satisfy the three conditions, and let $\mathcal U$ be an open cover of $K$. Finitely many members of $\mathcal U$ cover the compact
set $K\cap C$. Let $W$ be their union. For each $m$ and $x\in C$ there is a finite set $F$ such that $q_{(m,i)}\in K\setminus W$ for only finitely many
$i$ with $P_{(m,i)}\cap[x|F]\ne\varnothing$. Finitely many of these sets $[x|F]$ cover $C$, so $K\setminus W$ contains only finitely many points of $L_m$.
Hence $K\setminus W$ is finite. This proves (6).

(7) *Let $W\subseteq X$ be open, and let $G\subseteq W\cap C$ be closed in $C$. For every $m$ there are only finitely many $i$ such that $P_{(m,i)}\cap G\ne\varnothing$ and
$q_{(m,i)}\notin W$.* This follows from the definition of the open sets, because $G$ is covered by finitely many sets $[x|F]$ as in the definition.

By (6) the sets $C\cup L_0\cup\dots\cup L_m$ are compact, and they show that the space is [hemicompact](hemicompact.md). The space is
[semiregular](semiregular.md), because the finite sets in (7) are values $f(m)$ of a function $f\in\Phi$, which is itself a coordinate of the cube. It is
[not KC](kc-space.md), because $C$ is a compact dense subset.
