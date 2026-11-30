---
name: 'The countably infinite Fort space is the ordinal space $\omega + 1$'
status: lean
lean: TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one
when: [countable, infinite]
order: 2
---
## Statement

Let $X$ be countably infinite. Then the Fort space on $X \cup \{\infty\}$ is
homeomorphic to the set $\{\alpha : \alpha < \omega + 1\}$ of ordinals at most
$\omega$, with its order topology, by a homeomorphism sending $\infty$ to $\omega$.

## Proof

Write $T = \{\alpha : \alpha \le \omega\} = \mathbb{N} \cup \{\omega\}$, ordered as the
natural numbers followed by $\omega$. Every natural number $n$ is isolated in $T$: the
set $\{n\}$ is the ray $\{s : s < 1\}$ for $n = 0$ and the interval
$\{s : n - 1 < s < n + 1\}$ otherwise. An open set $V \ni \omega$ contains a basic
neighbourhood $\{s : m < s\}$ of $\omega$, so its complement lies in
$\{0, \dots, m\}$ and is finite. Conversely a set containing $\omega$ with finite
complement $F \subseteq \mathbb{N}$ contains the ray $\{s : s > m\}$ for any $m$
above every element of $F$, and is the union of that ray with isolated points, so it
is open. So the open sets of $T$ are the subsets of $\mathbb{N}$ and the sets
containing $\omega$ with finite complement: $T$ is the Fort space on $\mathbb{N}$ with
$\omega$ as its point at infinity.

Choose a bijection $f : X \to \mathbb{N}$ and extend it by $f(\infty) = \omega$. It
carries finite sets to finite sets and subsets of $X$ to subsets of $\mathbb{N}$, so it
carries the open sets of the Fort space on $X \cup \{\infty\}$ exactly onto the open sets
of $T$, and it is a homeomorphism. $\blacksquare$
