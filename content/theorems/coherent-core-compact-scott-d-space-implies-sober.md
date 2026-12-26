---
name: Coherent core-compact Scott dcpos are sober
kind: implication
hypotheses: [coherent, core-compact, scott, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.CoherentScott.soberSpace
references:
  - {source: he-zhang-2026-scott, locator: "Lemmas 4.1–4.3 and the proof of Theorem 3.2, Claims 1–4"}
---
## Statement

Every [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is [sober](../properties/sober.md).

## Proof

Let $A$ be an irreducible closed set in $X$. We shall find a directed
subset $D$ dense in $A$. The difficulty is to find a common upper bound
in $A$ for two points without having countable neighbourhood bases at
those points. We choose $D$ so that countably many upper sets suffice
to specify an upper bound for each of its points.

Use the specialisation order and write $V\ll U$ if $V\subseteq U$ and
every open cover of $U$ has a finite subfamily covering $V$.

**Upper sets that can be avoided.** By Zorn's lemma choose a maximal
family $\mathcal I$ of upper sets containing the empty set, closed
under finite unions, such that $A\setminus B$ is dense in $A$ for
every $B\in\mathcal I$. The family consisting of the empty set alone
works to start with, and a union along a nonempty chain works too.

Call an upper set $C$ *essential* if $C\notin\mathcal I$. For each
such $C$ there are $B\in\mathcal I$ and an open set $W$ meeting $A$
with $A\cap W\subseteq B\cup C$. Otherwise we could adjoin $C$ and
all the unions $B\cup C$.

For any sequence $B_n\in\mathcal I$, the set $A\setminus\bigcup_n B_n$
is still dense in $A$. Given an open set $U$ meeting $A$, take an open
$V\ll U$ meeting $A$. Choose $x_n\in A\cap V$ outside
$B_0\cup\cdots\cup B_n$. By the [subsequence lower bound](coherent-scott-chains.md)
there is a point of $U$ below infinitely many $x_n$. It belongs to
$A$, since $A$ is lower, and to none of the $B_n$, since they are upper.

**Choosing the points.** Let $D$ consist of those $d\in A$ for which
some sequence of essential upper sets $C_n$ satisfies
$$
\bigcap_n C_n\subseteq \uparrow d.
$$
The set $D$ is lower. It contains the supremum of each increasing
sequence of its points. Indeed, the supremum is in $A$ by closedness,
and we can combine the countably many witnessing sequences into one.

We claim that $D\setminus\bigcup_n B_n$ is dense in $A$ for any
sequence $B_n\in\mathcal I$. Given an open $U$ meeting $A$, take
$U_0=U$ and opens $V\ll U_{i+1}\ll U_i$ with $V$ meeting $A$.
The intersection $K=\bigcap_i U_i$ is
[compact](coherent-core-compact-scott-d-space-implies-locally-compact.md).

For $x\in A\cap U_{i+1}$ put
$$
C_i(x)=\uparrow(U_i\cap\downarrow x).
$$
The points for which $C_i(x)\in\mathcal I$ are covered by a single
member $E_i$ of $\mathcal I$. Indeed, apply the
[finite choice argument](coherent-scott-chains.md) to this set of
points, with $U_{i+1}\ll U_i$. Each shares a lower bound in $U_i$
with one of finitely many representatives $r$ in the set, so take
$E_i$ to be the union of their $C_i(r)$.

Choose $y\in A\cap V$ avoiding every $B_n$ and every $E_i$.
Take a minimal element $m$ of $K$ below $y$. Such an element exists
by compactness and Zorn's lemma, since the closed principal lower sets
of any chain in $K\cap\downarrow y$ have a common point in this compact
set. Then $m\in A$ and it still avoids all $B_n$ and $E_i$. Thus each
$C_i(m)$ is essential. If $z$ belongs to every $C_i(m)$, the closed
set $\downarrow m\cap\downarrow z$ meets every $U_i$. It therefore
[meets $K$](coherent-scott-chains.md), and minimality forces $m\le z$.
Hence $m\in D$, proving the claim.

**Common upper bounds.** For any sequence of essential upper sets
$C_i$, choose $B_i\in\mathcal I$ and open $W_i$ meeting $A$ with
$A\cap W_i\subseteq B_i\cup C_i$. The lower set
$L=D\setminus\bigcup_i B_i$ is dense in $A$ by the claim. By
irreducibility and core-compactness choose opens $U_i\subseteq W_i$
meeting $A$ with $U_{i+1}\ll U_i$. At step $i+1$ take a point of $A$
in $U_i\cap W_{i+1}$ and shrink about that point.

Each $U_i$ meets $L$. The [increasing sequence theorem](coherent-scott-chains.md)
gives $d_i\in L\cap U_i$ with $d_i\le d_{i+1}$. Their supremum belongs
to $D$ and to every $C_i$, since $d_i\in C_i$.

In particular, combining the witnessing sequences for any two points
of $D$ gives a common upper bound in $D$. Also $D$ is dense in $A$
by taking all $B_i$ empty. Its supremum $p$ therefore exists and lies
in $A$. As $D\subseteq\downarrow p$, we get
$A=\overline D=\downarrow p=\overline{\{p\}}$, as required. $\blacksquare$
