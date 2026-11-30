---
name: Normal pseudocompact spaces are limit point compact
kind: implication
hypotheses: [normal, pseudocompact]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace
cross_ids:
  pi-base: [T000110]
---
## Statement

Every [normal](../properties/normal.md)
[pseudocompact](../properties/pseudocompact.md) space is
[limit point compact](../properties/limit-point-compact.md): every infinite
subset has an accumulation point.

## Proof

Let $X$ be normal and pseudocompact, and suppose that some infinite set
$A \subseteq X$ has no accumulation point. We construct an unbounded continuous
function $f : X \to \mathbb{R}$, contradicting pseudocompactness.

*Step 1: a countable set all of whose subsets are closed.* Choose distinct
points $a_0, a_1, a_2, \dots$ of $A$ and let $D = \{a_n : n \in \mathbb{N}\}$. No
point of $X$ is an accumulation point of $D$, since it would be one of $A$. Let
$E \subseteq D$. A point $x \in \overline{E} \setminus E$ would have every
neighbourhood meeting $E$, necessarily in a point other than $x$, and so would be
an accumulation point of $D$. Hence $\overline{E} = E$: every subset of $D$ is
closed in $X$.

*Step 2: every function $g : D \to [-1, 1]$ extends to a continuous function
$G : X \to [-1, 1]$.* First, let $c > 0$ and let $h : D \to [-c, c]$ be any
function. The sets $P = \{a \in D : h(a) \le -c/3\}$ and
$Q = \{a \in D : h(a) \ge c/3\}$ are disjoint, and closed by Step 1. By
[Urysohn's lemma](urysohns-lemma.md) there is a continuous $u : X \to [0, 1]$
with $u = 0$ on $P$ and $u = 1$ on $Q$. Let $k = \tfrac{c}{3}(2u - 1)$, a
continuous function with values in $[-c/3, c/3]$. Then $|h(a) - k(a)| \le 2c/3$
for every $a \in D$: on $P$ both $h(a)$ and $k(a) = -c/3$ lie in $[-c, -c/3]$; on
$Q$ both lie in $[c/3, c]$; elsewhere $|h(a)| < c/3$ and $|k(a)| \le c/3$.

Now let $h_0 = g$ and $c_n = (2/3)^n$. Given $h_n : D \to [-c_n, c_n]$, choose
$k_n$ as above for $h_n$ and $c = c_n$, and let $h_{n+1} = h_n - k_n$ on $D$, a
function with values in $[-c_{n+1}, c_{n+1}]$. By induction,
$g - (k_0 + \dots + k_{n-1}) = h_n$ on $D$. Since
$|k_n| \le \tfrac{1}{3}(2/3)^n$ and $\sum_n \tfrac13 (2/3)^n = 1$, the series
$G = \sum_n k_n$ converges uniformly on $X$, so $G$ is continuous, with values in
$[-1, 1]$. On $D$, $|g - (k_0 + \dots + k_{n-1})| \le (2/3)^n$ for every $n$, so
$G = g$ on $D$.

*Step 3: an unbounded function.* Let $g(a_n) = 1 - \tfrac{1}{n+1}$, and let $G$ be
as in Step 2. The set $Z = \{x \in X : |G(x)| = 1\}$ is closed and disjoint from
$D$, and $D$ is closed. By Urysohn's lemma there is a continuous
$v : X \to [0, 1]$ with $v = 0$ on $Z$ and $v = 1$ on $D$. Let $H = G v$, a
continuous function with $|H| \le 1$. If $|H(x)| = 1$, then $|G(x)| = 1$ and
$v(x) = 1$; but $|G(x)| = 1$ means $x \in Z$, where $v(x) = 0$. So $|H| < 1$
everywhere, and $f = 1/(1 - H)$ is a continuous real function on $X$. It takes
the value $f(a_n) = n + 1$ for every $n$, so it is unbounded. $\blacksquare$

Step 2 is the argument of the Tietze extension theorem. The conclusion cannot
be strengthened to countable compactness. On $\mathbb{N}$, let the open sets be
$\emptyset$, $\mathbb{N}$ and the initial segments $\{0, 1, \dots, n\}$. Any two
nonempty closed sets meet, since they are final segments or $\mathbb{N}$, so of two
disjoint closed sets one is empty, and $\emptyset$ and $\mathbb{N}$ separate
them: the space is normal. Every open set containing a point $n$ contains $0$, so for a
continuous $f : \mathbb{N} \to \mathbb{R}$ every neighbourhood of $f(n)$ contains
$f(0)$, whence $f(n) = f(0)$: the space is pseudocompact. It is limit point compact, as
the theorem says: if $A$ is infinite and $n$ is greater than some $a \in A$, every
open set containing $n$ contains $a$, so $n$ is an accumulation point of $A$. But the
open cover by the initial segments has no finite subcover, so it is not countably
compact.
