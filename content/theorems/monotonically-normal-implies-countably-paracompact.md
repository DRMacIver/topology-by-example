---
name: 'Monotone normality gives countable paracompactness'
kind: implication
hypotheses: [monotonically-normal]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.MonotoneCover.countablyParacompact
references:
  - {source: mathse-5012078, locator: "David Gao’s answer", note: "Well-ordering argument"}
cross_ids:
  pi-base: [T000664]
---
## Statement

Every monotonically normal space is countably paracompact.

## Proof

Let closed $F_n$ decrease to the empty set. Write $r(x)=\min\{n:x\notin F_n\}$.
Choose open $V_0(x)$ about $x$ with closure missing $F_{r(x)}$.
Iterate the monotone normality operator $H$, taking
$V_{i+1}(x)=H(x,V_i(x))\cap V_i(x)$.

Well-order the sequences $b$ satisfying $r(b_n)\ge n$. Associate $x$ with
the first satisfying $x\in V_{n-r(x)}(b_n)$ whenever $n>r(x)$, if any.
From $V_{r(x)}(x)$ delete $\overline{V_0(b_m)}$ for $m<r(x)$ with
$r(b_m)<r(x)$, leaving an open neighbourhood $P(x)$. If there is no such sequence, delete nothing.

Suppose some point belongs to every $\bigcup_{x\in F_n}H(x,P(x))$.
Choose witnesses $a_n\in F_n$. For $r(a_i)<r(a_j)$, cross membership
forces $a_i\in P(a_j)$. Thus $a$ qualifies for every $a_i$.

Take the earliest sequence $b$ associated with any $a_i$, say with $x=a_i$.
It also qualifies for every $y=a_j$ of higher rank. Indeed for $n>r(y)$,
$x$ lies in both $H(y,V_0(y))$ and $H(b_n,V_{n-r(y)}(b_n))$,
forcing $y\in V_{n-r(y)}(b_n)$. Hence $y$ also selects $b$.
Choosing $m>r(x)$ and $j>r(b_m)$ now contradicts $x\in P(a_j)$,
since $x\in V_0(b_m)$.

The open expansions therefore have empty intersection. Normality shrinks
them around $F_n$, giving Ishikawa’s criterion.
$\blacksquare$
