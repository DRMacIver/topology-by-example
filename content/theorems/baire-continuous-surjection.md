---
name: A space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire
kind: general
status: lean
lean: TopologyByExample.baireSpace_of_continuous_of_surjective
concerns:
  properties: [baire]
---
## Statement

Let $f : X \to Y$ be a continuous surjection onto a
[Baire space](../properties/baire.md) $Y$ such that every nonempty open set
$U \subseteq X$ contains $f^{-1}(V)$ for some nonempty open set $V \subseteq Y$.
Then $X$ is a Baire space.

## Proof

A set is *nowhere dense* if its closure has empty interior. For a nowhere dense
set $N$ in a space $Z$, the open set $Z \setminus \overline{N}$ is dense: a
nonempty open set disjoint from it would lie in $\overline{N}$.

*Claim: if $N \subseteq X$ is nowhere dense, then $f(N)$ is nowhere dense in
$Y$.* Suppose that $W = \operatorname{int} \overline{f(N)}$ is nonempty. The set
$O = f^{-1}(W) \setminus \overline{N}$ is open, since $f$ is continuous. It is
nonempty: otherwise $f^{-1}(W) \subseteq \overline{N}$, and $f^{-1}(W)$ is open,
and nonempty since $f$ is surjective, contradicting
$\operatorname{int} \overline{N} = \emptyset$. By hypothesis there is a nonempty
open $V \subseteq Y$ with $f^{-1}(V) \subseteq O$. Choose $y \in V$ and, by
surjectivity, $x$ with $f(x) = y$. Then $x \in O$, so
$y \in W \subseteq \overline{f(N)}$, and the open set $V \ni y$ meets $f(N)$: there is $n \in N$
with $f(n) \in V$. Then $n \in f^{-1}(V) \subseteq O$, so
$n \notin \overline{N}$, which is absurd.

*$X$ is a Baire space.* Let $G_0, G_1, \dots$ be dense open subsets of $X$ and
let $U$ be a nonempty open subset of $X$; we show that $U$ meets
$\bigcap_n G_n$. Suppose not. Each set $N_n = X \setminus G_n$ is closed with
empty interior, since $G_n$ is dense, so it is nowhere dense, and
$U \subseteq \bigcup_n N_n$. Choose a nonempty open $V \subseteq Y$ with
$f^{-1}(V) \subseteq U$. Every $y \in V$ is $f(x)$ for some $x$, by
surjectivity, and $x \in f^{-1}(V) \subseteq U$ lies in some $N_n$; so
$V \subseteq \bigcup_n f(N_n)$. By the claim each $f(N_n)$ is nowhere dense, so
each $H_n = Y \setminus \overline{f(N_n)}$ is a dense open subset of $Y$. Since
$Y$ is a Baire space, $\bigcap_n H_n$ is dense and so meets the nonempty open
set $V$. But a point of $V$ lies in some $f(N_n)$, hence outside $H_n$, a
contradiction. $\blacksquare$
