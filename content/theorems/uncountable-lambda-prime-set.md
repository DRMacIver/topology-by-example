---
name: Cantor space contains an uncountable $\lambda'$-set
kind: general
status: lean
lean: TopologyByExample.LambdaPrimeFan.exists_uncountable
---
## Statement

There is an uncountable set $H$ in Cantor space $2^{\mathbb N}$ with the
following property. For each countable $C\subseteq 2^{\mathbb N}$, there
are countably many closed sets disjoint from $C$ whose union contains
$H\setminus C$. Such an $H$ is called a **$\lambda'$-set**.

## Proof

Identify a point of Cantor space with the set of coordinates at which it
equals $1$. Take a [Hausdorff gap](hausdorff-gap.md)
$(A_\alpha,B_\alpha)_{\alpha<\omega_1}$. The $A_\alpha$ increase strictly
modulo finite sets, so their collection $H$ is uncountable.

Let $C$ be countable. No $c\in C$ separates the gap. For some
$\alpha_c<\omega_1$ either $A_{\alpha_c}\setminus c$ or
$c\cap B_{\alpha_c}$ is infinite. Choose $\gamma<\omega_1$ above all
these $\alpha_c$. Both sides of the gap increase modulo finite sets,
so either $A_\gamma\setminus c$ or $c\cap B_\gamma$ is infinite for
each $c\in C$.

For each $n$ let $K_n$ consist of the sets containing every member of
$A_\gamma$ at least $n$ and omitting every member of $B_\gamma$ at
least $n$. These are closed conditions on the coordinates, and $K_n$
misses $C$. For $\alpha\ge\gamma$ the set $A_\alpha$ contains all but
finitely many members of $A_\gamma$ and meets $B_\gamma$ only finitely,
since it misses $B_\alpha$. Thus some $K_n$ contains $A_\alpha$. Add
the singletons of the $A_\alpha$ outside $C$ with $\alpha<\gamma$,
of which there are only countably many. $\blacksquare$

The [fan over a $\lambda'$-set](../spaces/lambda-prime-fan/index.md)
uses these closed sets to choose a convergent sequence from countably
many sets accumulating at one point.
