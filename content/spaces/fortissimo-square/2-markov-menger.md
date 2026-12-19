---
value: false
status: lean
lean: TopologyByExample.FortissimoSquare.not_twoMarkov
---
Fix any [2-Markov rule](../../properties/2-markov-menger.md) for the
second player. We construct a play in which the rule misses a point
$(i,j)$ with $i,j<\omega_1$.

*The covers.* Write $F=\omega_1\cup\{p\}$ for the
[fortissimo space](../fortissimo-aleph-one/index.md) and put
$L_a=\{p\}\cup\{\xi<\omega_1:\xi\ge a\}$ for $a<\omega_1$.
Let $\mathcal U_a$ be the partition of $F^2$ into

* $L_a\times F$,
* the sets $T_{i,a}=\{i\}\times L_a$ for $i<a$,
* the singletons $\{(i,j)\}$ for $i,j<a$.

This is an open cover since $L_a$ has countable complement and
every ordinal in $F$ is isolated. We will alternate covers
$\mathcal U_{\beta_k},\mathcal U_{\alpha_k}$ with
$i<\alpha_k<j<\beta_k$. The only member covering $(i,j)$ will be
its singleton in inning $2k$ and $T_{i,\alpha_k}$ in inning $2k+1$.

*Eventual membership.* If $B\subseteq\omega_1$ is unbounded and
$E_b$ is finite for each $b\in B$, only finitely many ordinals
belong to $E_b$ for all sufficiently large $b\in B$. Otherwise take
countably many distinct such ordinals. Their thresholds have a common
upper bound below $\omega_1$, so some $E_b$ contains all of them.

*Choosing the first coordinate.* For each $k,a$ let $A_{k,a}$ consist
of the $i<a$ for which the rule selects $T_{i,a}$ in inning $2k+1$
on receiving $\mathcal U_a$ after $\mathcal U_b$ for all sufficiently
large $b$. The earlier covers do not affect this choice. By eventual
membership $A_{k,a}$ is finite. Applying the same observation as $a$
varies, only finitely many $i$ belong to $A_{k,a}$ for all sufficiently
large $a$, for each fixed $k$.

Choose $i$ outside these exceptional sets for every $k$. Choose
$\alpha_k>i$ with $i\notin A_{k,\alpha_k}$. Thus the set $B_k$ of
$b$ for which the rule misses $T_{i,\alpha_k}$ after $\mathcal U_b$
in inning $2k+1$ is unbounded.

*Choosing the second coordinate.* For $b\in B_k$ let $E_{k,b}$ consist
of the $j$ for which the rule selects $\{(i,j)\}$ in inning $2k$
on receiving $\mathcal U_b$ after $\mathcal U_{\alpha_{k-1}}$.
For $k=0$ use the opening response to $\mathcal U_b$. Each $E_{k,b}$
is finite. Hence for each $k$ only finitely many $j$ belong to all
sufficiently late $E_{k,b}$ with $b\in B_k$.

Choose $j$ above every $\alpha_k$ and outside those countably many
exceptions. For each $k$ choose $\beta_k\in B_k$ above $j$ with
$j\notin E_{k,\beta_k}$. In the resulting play the singleton is missed
in every even inning and the required row tail is missed in every odd
inning. Thus $(i,j)$ is never covered. $\blacksquare$
