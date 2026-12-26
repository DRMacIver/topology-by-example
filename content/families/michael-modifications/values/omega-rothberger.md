---
property: omega-rothberger
value: true
when: [countable-retained, dense-retained, generic]
status: lean
lean: TopologyByExample.MichaelModification.omegaRothberger
---
Fix a sequence of [$\omega$-covers](../../../properties/omega-rothberger.md)
of $M(D,L)$ and a sequence $(x_\alpha)_{\alpha<\omega_1}$ with range
$L$ satisfying the tail condition.

*Tuples from a tail.* Fix a finite $S\subseteq M(D,L)$ and a length
$m\ge 1$. Enumerate all finite subsets of $D$ as $(F_n)$ with
repetitions. This family contains $\varnothing$ even if $D$ is empty.
Choose a member $U_n$ of the $n$th cover containing $S\cup F_n$.
There is an open set $W_n$ in $X$ containing $F_n$ whose trace on
$D\cup L$ lies in $U_n$. Take the union of suitable neighbourhoods
of the points of $F_n$. Then
$$
\bigcup_n W_n^m
$$
is open in $X^m$ and contains the dense set $D^m$. By the tail
condition there is a countable ordinal $\beta$ such that every tuple
$(x_{\alpha_1},\ldots,x_{\alpha_m})$ with
$\beta\le\alpha_1<\cdots<\alpha_m$ lies in some $W_n^m$.
The corresponding $U_n$ contains all entries of the tuple together
with $S$.

*All tuples of a fixed length.* By induction on $m$ one can make
selections covering $S$ together with the entries of each increasing
$m$-tuple of indices, for any finite $S$. For $m=0$ choose sets
containing $S$. For $m>0$ divide the turns into countably many infinite
blocks. On the first block use the preceding argument. For each
$\alpha<\beta$ assign a separate further block and use induction with
length $m-1$ and finite set $S\cup\{x_\alpha\}$. These selections
handle every tuple whose first index is below $\beta$. Choose
arbitrarily on unused turns.

*All finite subsets.* Divide the original sequence into infinite
blocks indexed by pairs $(S,m)$ with $S$ a finite subset of $D$ and
$m\in\mathbb N$. Use the fixed-length conclusion on each block.
Every finite subset of $M(D,L)$ is the union of such an $S$ and
points of $L$ listed by increasing indices, so it lies in one
selected member. $\blacksquare$
