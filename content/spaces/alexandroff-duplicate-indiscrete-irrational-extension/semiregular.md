---
value: true
status: lean
lean: TopologyByExample.AlexandroffDuplicate.semiregularSpace_indiscreteIrrationalExtension
---
Write $\mathbb{P} = \mathbb{R} \setminus \mathbb{Q}$. Every outer singleton $\{o(x)\}$ is
clopen in $D(X)$ and hence regular open.

Let $i(x) \in W$ with $W$ open in $D(X)$, and choose an open neighbourhood $U$ of $x$ in
$X$ and a finite set $F \subseteq \mathbb{R}$ with $B(U, F) \subseteq W$. If
$x \in \mathbb{P}$, choose an open interval $(a, b) \ni x$ such that
$B = \mathbb{P} \cap (a, b) \subseteq U$; if $x \in \mathbb{Q}$, choose an open interval
$(a, b) \ni x$ such that $B = (a, b) \subseteq U$. In either case $B$ is open in $X$,
$x \in B \subseteq U$, and for every $y \notin B$ and every open neighbourhood $O$ of $y$
in $X$, the difference $O \setminus B$ is infinite (if $y \notin (a, b)$, then $O$
contains all irrationals in a Euclidean neighbourhood of $y$, infinitely many of which lie
outside $(a, b)$; if $y \in (a, b) \cap \mathbb{Q}$ and $B = \mathbb{P} \cap (a, b)$, then
$O$ contains a Euclidean neighbourhood of $y$ and hence infinitely many rationals).

We show that $B(B, F)$ is regular open in $D(X)$. If $q \in \operatorname{int}(\overline{B(B, F)})$
is an outer point $o(y)$, then $\{o(y)\}$ is open and meets $B(B, F)$, so $q \in B(B, F)$.
If $q = i(y)$ with $y \notin B$, choose an open neighbourhood $O$ of $y$ in $X$ and a
finite set $G \subseteq \mathbb{R}$ with
$B(O, G) \subseteq \overline{B(B, F)}$. Since $O \setminus B$ is infinite, there is
$z \in (O \setminus B) \setminus G$, so $o(z) \in B(O, G) \subseteq \overline{B(B, F)}$,
whence $o(z) \in B(B, F)$ and $z \in B$, a contradiction. Hence
$\operatorname{int}(\overline{B(B, F)}) = B(B, F)$, so the regular open sets form a base
for $D(X)$ and $D(X)$ is [semiregular](../../properties/semiregular.md). $\blacksquare$
