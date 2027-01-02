---
name: 'Countably many tests for the forcing on strings'
kind: general
status: lean
lean: TopologyByExample.Forcing.SummableLaver.hasLevelTests_of_copy
---
## Statement

Use the [weights and finite measure codes](alpha-hitting-measures.md)
$w$, $f=(L,d)$ and $N_f$. Use fixed arithmetical encodings of
pairs and finite lists by natural numbers in all models below.

A *level* $b=(c,k)$ consists of two natural numbers. Put
$A^c=A$ for $c=0$ and $A^c=\mathbb N\setminus A$ for $c>0$.
For $A\subseteq\mathbb N$ put
$$
 H(A)=\{(b,f)\mid b=(c,k),\ d>0,\ N_f(A^c)\ge-1/(k+1)\}.
$$
Regard each pair $(b,f)$ as an integer. A *good test* is a set
$T\subseteq\mathbb N$ for which some fixed $b$ works for every
$m$, in the sense that $T$ contains $(b,f)$ with $f$ valid at
$m$. Empty lists are allowed, so good tests may be finite.

The *forcing on strings* has conditions $(v,\varphi)$ where the
stem $v$ is a finite sequence of finite binary strings. The
assignment $\varphi$ gives each possible stem $u$ a forbidden
set of strings $\varphi(u)$ of finite weight. A stronger condition
enlarges the forbidden sets and extends the stem, each new string
avoiding the old forbidden set at the stem just before it is added.

Let $V$ be a transitive model of ZFC and [CH](../axioms/ch.md).
Let $Q$ be a copy in $V$ of this [forcing](../glossary/forcing.md)
as computed in $V$. A copy can use repeated labels, with a
relation in $V$ representing every label by a condition and every
condition by a label, identifying the weakest elements and preserving
and reflecting the order. Let $\mathcal F$ be any family of sets
$H(A)$ with $A$ in $V$.

Fix a level $b$ and a table $D$ in $V$, using its entries
$(q,i)$ with $q\in Q$ and $i\in\mathbb N$. Suppose for every
$p\in Q$ and $m$
there is an entry $(q,(b,f))\in D$ with $q\le p$ and $f$ valid
at $m$. Then there is a sequence $(T_n)$ in $V$ of subsets of
$\mathbb N$ with the following property.

For each $H\in\mathcal F$ meeting every good $T_n$, and every
$p\in Q$, there is an entry $(q,i)\in D$ with $i\in H$ and $q$
compatible with $p$.

## Proof

Work in $V$, making the sequence work for all $H(A)$ there.
Write $b=(c,k)$. We build the tests by working backwards from
the stems of entries of $D$.

### Propagating estimates to shorter stems

Consider tuples $(v,m,f,K)$ with $f$ valid at $m$ and $K$ a
positive integer. Mark tuples by the following rules.

* First mark the tuple if $(q,(b,f))\in D$ for some $q$ with
  stem $v$.
* Mark it also if for each $W$ there are a code $E$ valid at $W$
  and a finite list of pairs $(s,g_s)$ with $|s|\ge W$ and
  $(v^\frown s,m,g_s,4K)$ already marked, satisfying the estimate
  below. Here $v^\frown s$ appends the single string $s$ to $v$.

The estimate requires that for every $Y\subseteq\mathbb N$ and
every set $D'$ of strings with $w(D')\le1/(16K)$ there is a listed
pair with $s\notin D'$ and
$$
 N_{g_s}(Y)\ge N_f(Y)+N_E(Y)-1/(2K).
$$
Iterate the second rule through the ordinals, taking unions at
limits, until no tuple is added. This stabilises since the tuples
form a countable set. Retain, for each tuple first marked by this
rule, witnesses for every $W$ using tuples of strictly earlier rank.

*Existence at every stem.* Fix $v,m,K$. We claim some $f$ gives
a marked tuple. At any stem $u$ and precision $J>0$, consider the
strings $s$ for which some $(u^\frown s,m,g_s,4J)$ is marked. If
these strings have infinite weight, choose one such $g_s$ per
string. The [approximation by two finite measures](alpha-hitting-measures.md)
gives a code $f$ and, for every $W$, the witnesses in the second
rule. Hence some $(u,m,f,J)$ is marked.

Suppose now that no $f$ works at $v,m,K$. At stems $u$ extending
$v$ use $J=K4^{|u|-|v|}$, with stem lengths counting strings.
Whenever no $f$ works there at precision $J$, forbid all strings
leading to marked tuples at precision $4J$. Their weight is finite
by the preceding paragraph. Forbid nothing elsewhere. Along any
extension of this condition the failure persists, by induction
on the number of strings added. But by the hypothesis on $D$
some extension has an entry with code valid at $m$, so the first
rule marks a tuple at its stem. This contradiction proves the claim.

### Choosing and using the tests

Put $K_0=2(k+1)$. For each stem $v$ take the test
$$
 \{((c,K_0-1),f)\mid (v,m,f,K_0)
                 \text{ is marked for some }m\}.
$$
It is good by existence at every $m$. For each tuple first marked
by the second rule, let $E_W$ be its chosen correction at $W$.
For every $r$ include the good test
$$
 \{((c,4K-1),E_W)\mid W\ge r\}.
$$
It is good since $E_W$ is valid at $W$. These tests form a
countable sequence in $V$.

Take $H(A)$ passing all the tests and a condition $(v,\varphi)$.
The first test for $v$ supplies a marked tuple with
$N_f(A^c)\ge-1/K_0$. If it was marked by the second rule, choose
$r$ so large that the strings of length at least $r$ forbidden
at the current stem have weight at most $1/(16K)$. This uses
finiteness of the forbidden weight. The corresponding test gives
$W\ge r$ with $N_{E_W}(A^c)\ge-1/(4K)$. Apply the estimate with
$Y=A^c$ and that forbidden tail as $D'$. Append the resulting
allowed string and pass to the earlier marked tuple. The value
of $N$ has dropped by at most $3/(4K)$ and $K$ quadruples.

The ranks strictly decrease, so this process ends at an entry
of $D$. The total loss is at most
$\sum_{j\ge0}3/(4^{j+1}K_0)=1/K_0$. The last value is therefore
at least $-2/K_0=-1/(k+1)$, putting the index of the entry in
$H(A)$ at the original level $b$. Its stem extends $v$ by allowed
strings. Keeping that stem and taking pointwise unions of the two
forbidden assignments gives a common extension, as required.
$\blacksquare$
