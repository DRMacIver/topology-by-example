---
name: Coloured supports with simultaneous choices
order: 1
status: lean
lean: TopologyByExample.Coloured.exists_system
---
## Statement

Under [diamond](../../../axioms/diamond.md) there are supports and
colours satisfying the [conditions defining the fan](../index.md).

## Proof

Choose $A_\alpha\subseteq\alpha$ and $t_\alpha$ by recursion on
$\alpha<\omega_1$. At some stages we also record sequences of finite
families $(\mathcal S_m)_{m\in\mathbb N}$. Call such a sequence good
for the supports chosen so far if it satisfies the conclusion of the
simultaneous choice property for finite sets $F$ of their indices.
Goodness persists at limit stages because each such $F$ already
appears before the limit.

Use a diamond sequence to make one of two guesses at each stage.

* Guess a colour $n$ and a subset $C$ of $\alpha$.
* Guess families $\mathcal V_m$ of countable subsets of $I$.

For the first kind of guess use distinct markers for the colours,
and a separate copy of $\omega_1$ to code membership in a set.
Read only membership below $\alpha$. For a guess without a marker,
read codes for pairs $(m,s)$ with $s$ a countable subset of $I$,
putting $s$ in $\mathcal V_m$ when its code occurs. These codes
can be chosen injectively outside the markers. Indeed each countable
subset occurs as a diamond guess above its bound. Resolve ambiguous
marker choices arbitrarily.

For any $f:I\to I$ we may ask that a correct guess occur at a nonzero
limit $\alpha$ with $f[\alpha]\subseteq\alpha$. Such ordinals form a
closed unbounded set, as is seen by iterating countable bounds and
taking suprema. For a colour and a set $B\subseteq I$ we may thus
obtain $C=B\cap\alpha$ by requiring closure also under the membership
coding map and taking $\alpha$ above the colour marker. For prescribed
families $\mathcal E_m$ we may obtain exactly those members of
$\mathcal E_m$ whose pair codes lie below $\alpha$.

At a guess of families, take $A_\alpha=\varnothing$ with colour zero.
If possible record a good sequence of finite subfamilies of the
$\mathcal V_m$. At a guess $(n,C)$ set $t_\alpha=n$. If some finite
union of earlier supports covers $C$ up to finitely many points,
take $A_\alpha=\varnothing$. Otherwise choose an infinite subset
of $C$ almost disjoint from every earlier support. To do so, exhaust
the earlier indices by increasing finite sets and choose a fresh
point outside the corresponding union at each step.

Thin this infinite set to preserve all recorded sequences. Enumerate
the countably many requirements consisting of a recorded sequence,
a finite set $F$ of earlier indices and numbers $k,N$. Build the
support one point at a time, keeping an infinite reserve. At a
requirement let $D$ be the finite set already chosen. Use goodness to
find $m\ge N$ for $F$ and the bound $k+|D|+1$. Thin the reserve to an
infinite set on which membership in every member of $\mathcal S_m$
is constant. Choose one point $x$ from it and keep the rest for later
steps. For any $B$ of size at most $k$ some member of $\mathcal S_m$
misses $A(F)\cup B\cup D\cup\{x\}$. It misses the entire thinned
reserve, hence also the completed support. If there are no requirements,
retain the original infinite set.

For uncountable $B$, choose $f(\beta)\in B$ above $\beta$. At a correct
guess of $n,B$ closed under $f$, the trace $B\cap\alpha$ is cofinal
in $\alpha$. Each earlier support is bounded there, so we obtain
an infinite support of colour $n$ inside $B$. For countable $B$ meeting
each support of colour greater than $n$ in a finite set, guess $n+1,B$
above a bound for $B$. Unless finitely many earlier supports already
cover $B$ up to finitely many points, this gives an infinite support
of colour $n+1$ inside $B$, a contradiction.

Finally, for families as in the simultaneous choice property, fix a
finite witnessing family for each $m,F$. For each $\beta$ bound the
pair codes of all their members for $m\in\mathbb N$ and finite
$F\subseteq\beta+1$. There are only countably many. At a correct
guess closed under this bounding function, $\mathcal V_m$ includes
every such witnessing family for finite $F\subseteq\alpha$. Exhaust
$\alpha$ by increasing finite sets $F_m$. The witnesses for $m,F_m$
form a good sequence, so some good sequence was recorded. Its families
lie in the prescribed $\mathcal E_m$, and goodness persists throughout
the construction. $\blacksquare$
