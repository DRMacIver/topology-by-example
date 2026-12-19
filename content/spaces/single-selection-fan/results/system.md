---
name: Coloured supports with single selections
order: 1
status: lean
lean: TopologyByExample.Coloured.Single.exists_system
---
## Statement

Under [diamond](../../../axioms/diamond.md) there are supports as in
the [definition of the fan](../index.md).

## Proof

Use the [two kinds of guesses](../../coloured-ladder-fan/results/system.md)
from the construction of the coloured ladder fan. Again take
$A_\alpha\subseteq\alpha$. At each stage interpret smallness using
only the supports constructed so far.

When families $\mathcal V_m$ are guessed, take an empty support of
colour zero. If possible, record a sequence $S_m\in\mathcal V_m$ of
small sets such that each point belongs to only finitely many $S_m$
and every finite union of earlier supports misses arbitrarily late
$S_m$. Smallness and point-finiteness persist as supports are added.
The avoidance of finite unions persists at limits since each finite
family has already appeared.

For a guess of colour $n$ and set $C\subseteq\alpha$ keep the earlier
rule, changing only the thinning of the infinite set $R\subseteq C$
almost disjoint from the earlier supports. Enumerate the countably
many triples consisting of a recorded sequence, a finite set $F$ of
earlier indices and a threshold $N$. At each step let $D$ be the
points chosen so far. By point-finiteness take $m\ge N$ such that
$S_m$ misses $A(F)$ and $D$. Since $S_m$ is small it meets $R$ in only
finitely many points. Discard those points from the remaining reserve
and choose one fresh point from it. The completed support misses this
$S_m$ for each step, preserving avoidance. If there are no triples
take $R$ itself.

Each uncountable set has a cofinal trace at a correct guess for each
colour, as in the [earlier construction](../../coloured-ladder-fan/results/system.md).
For a countable set $C$ meeting each support of colour $n$ in a finite
set, guess $n,C$ above a bound for $C$. Unless $C$ is already small
we obtain an infinite support of colour $n$ inside $C$, a contradiction.

Finally let the families $\mathcal E_m$ satisfy the hypothesis of
the single selection property. For every $m$ and finite $F$ take
$s(m,F)\in\mathcal E_m$ missing $A(F)\cup F$, and fix a finite
family of supports witnessing its smallness. For each $\beta<\omega_1$
bound the pair codes of $(m,s(m,F))$, the points of $s(m,F)$ and the
indices of its witnessing supports for all $m$ and finite
$F\subseteq\beta+1$. There are only countably many ordinals to bound.

Take a correct guess at a nonzero limit $\alpha$ closed under this
bounding function. Exhaust $\alpha$ by increasing finite sets $F_m$.
Each $s(m,F_m)$ occurs in the guess, is a subset of $\alpha$ and is
small over earlier supports. These choices omit each point eventually
and eventually miss every finite union of earlier supports. Thus a
sequence was recorded. Its avoidance of finite unions persists to the
end, and by point-finiteness we may also require it to miss any given
finite set of points. $\blacksquare$
