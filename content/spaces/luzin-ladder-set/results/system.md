---
name: Reals and ladders with simultaneous choices
order: 1
status: lean
lean: TopologyByExample.LuzinLadders.exists_system
---
## Statement

Under [diamond](../../../axioms/diamond.md) there are $r_x$, $A_i$ and $c_i$ satisfying the [conditions in the
definition](../index.md).

## Proof

Diamond implies the [continuum hypothesis](../../../theorems/diamond-implies-ch.md). Let $(N_x)_{x\in I}$ enumerate
the closed nowhere dense subsets of $\mathbb R$. We choose $A_a$, $c_a$ and $r_a$, in this order, by recursion on
$a\in I$. For each $a$ fix an increasing sequence of finite sets $F^a_n$ with union $\{x:x<a\}$.

*Guesses.* A stage $a$ is *closed under* $f:I\to I$ if $f(j)<a$ for all $j<a$. A diamond sequence provides at each
stage one of two kinds of guess.

* A number $n$ and a set $C\subseteq\{x:x<a\}$. For every $n$, every $B\subseteq I$ and every $f:I\to I$ there is a
  limit stage $a>0$ closed under $f$ at which $n$ and $\{x\in B:x<a\}$ are guessed.
* A choice between the two meanings of $P_i$ in condition 5, and numbers $k_n$ for $n\in\mathbb N$. For every choice
  of meaning, all numbers $k(n,F)$ and every $f:I\to I$ there is a limit stage $a>0$ closed under $f$ at which this
  meaning and the numbers $k_n=k(n,F^a_n)$ are guessed.

For the second kind, code the meaning and the triples $(n,F,k(n,F))$ by elements of $I$. The set of codes is guessed
below $a$, and a closure condition on $a$ ensures that the code of the meaning
and the codes of $(n,F,k(n,F))$ for finite $F\subseteq\{x:x<a\}$ lie below $a$. If the guessed set codes no value for $(n,F^a_n)$, put $k_n=0$. If it codes several, choose one of them. Distinct markers for the numbers $n$ separate the
first kind from the second, as in the [coloured ladder fan](../../coloured-ladder-fan/results/system.md).

*Preserved choices.* At a stage $a$ of the second kind put
$$
S^a_n=\bigcup_{i\in F^a_n}P_i\cup\{x\in I:x\ge a,\ r_x\in G(n,k_n)\}.
$$
Here $P_i$ has the meaning guessed at $a$, and $k_n$ are the numbers guessed at $a$. The same convention applies below
whenever a stage $a$ of the second kind is considered. Which $x\ge a$ belong to $S^a_n$ is decided when $r_x$ is
chosen. Say that $a$ is *good up to* $b$ if for all finite $E\subseteq\{x:x<b\}$ and all $N\in\mathbb N$ there is an
$n\ge N$ with $\bigcup_{i\in E}P_i\subseteq S^a_n$. We arrange that $a$ is good up to every $b\in I$. For $b\le a$
this holds because $E\subseteq F^a_n$ for all large $n$. Let $b>a$, and suppose that $a$ is good up to every smaller
stage. If $E$ is nonempty, let $d$ be its largest element. If $d<a$, the case already treated applies. Otherwise we
need the condition for $E\setminus\{d\}$ and $P_d$, which is ensured at stage $d$ by the following two steps.

*The set $A_b$.* Suppose that a number $n$ and a set $C$ are guessed at the limit stage $b>0$, and that for all $j<b$
and $\varepsilon>0$ some $x\in C$ satisfies $x>j$ and $|r_x-q_n|<\varepsilon$. Put $c_b=n$. We choose a strictly
increasing sequence $(x_m)$ in $C$, cofinal in $b$, with $r_{x_m}\to q_n$, and put $A_b=\{x_m:m\in\mathbb N\}$, so
that the following holds.

* For every stage $a<b$ of the second kind, every finite $E\subseteq\{x:x<b\}$ and every $N$ there is an $l\ge N$ with
  $\bigcup_{i\in E}P_i\cup A_b\subseteq S^a_l$.

There are countably many such requirements $(a,E,N)$, and we treat one of them at each step. Let $D$ be the finite set
of points chosen before. As $a$ is good up to $b$, there is an $l\ge\max(N,n)$ with $\bigcup_{i\in E\cup
D}P_i\subseteq S^a_l$. In particular $D\subseteq S^a_l$. From now on choose only points $x\ge a$ with
$|r_x-q_n|<1/(k_l+1)$. All of them belong to $S^a_l$, because $n\le l$. In all other cases put $A_b=\varnothing$ and
$c_b=0$. The same requirements then hold because every earlier stage of the second kind is good up to $b$. At a stage $b$ of the second
kind they also hold for $a=b$.

*The number $r_b$.* Let $a\le b$ be a stage of the second kind, let $E\subseteq\{x:x<b\}$ be finite and let
$N\in\mathbb N$. Let $V$ be the union of the sets $G(l,k_l)$ over all $l\ge N$ with $\bigcup_{i\in E}P_i\cup
A_b\subseteq S^a_l$. There are arbitrarily large such $l$, so $V$ contains every rational. Thus $V$ is a dense open
set. By the Baire category theorem there is an irrational $r_b$ that lies in these countably many dense open sets,
differs from every $r_x$ with $x<b$, and lies outside every $N_x$ with $x\le b$. For every requirement $(a,E,N)$ some
$l\ge N$ now satisfies $\bigcup_{i\in E}P_i\cup A_b\cup\{b\}\subseteq S^a_l$. So $a$ is good up to every stage.

*Verification.* Conditions 1 and 2 hold by the choice of $A_b$. For condition 3, a meagre set is covered by countably
many closed nowhere dense sets $N_x$, and $r_b\in N_x$ implies $b<x$.

For condition 4, let $B$ and $n$ be as stated. For each $j\in I$ and $m\in\mathbb N$ choose $x(j,m)\in B$ above $j$
with $|r_{x(j,m)}-q_n|<1/(m+1)$. Let $f(j)$ be a bound for $\{x(j,m):m\in\mathbb N\}$. At a limit stage $a>0$ closed
under $f$ at which $n$ and $C=\{x\in B:x<a\}$ are guessed, the set $C$ satisfies the requirement for the choice of
$A_a$. So $c_a=n$ and $A_a$ is an infinite subset of $B$.

For condition 5, consider a stage $a$ of the second kind for the given meaning of $P_i$ and the given $k(n,F)$. Take
$a$ also closed under a function $f$ such that $f(j)$ bounds all $b(n,F)$ with $n\in\mathbb N$ and $F\subseteq\{x:x\le
j\}$. Put $F_n=F^a_n$. Then $b(n,F_n)<a$ for all $n$, so $S^a_n$ is contained in the right side of condition 5. The
condition holds because $a$ is good up to every stage. $\blacksquare$
