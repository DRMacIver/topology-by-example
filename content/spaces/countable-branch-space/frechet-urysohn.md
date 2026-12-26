---
value: true
status: lean
lean: instance
---
## Proof

Let $x\in\overline A$. If $x\in A$ use the constant sequence. Otherwise
put $r=h(x)$. Write $L_K,U_K$ for the lower and upper ranges of $B_K$,
and $l_K(m),u_K(m)$ for their terms. A sequence in $A$ converges to $x$
if its heights eventually lie below every $a>r$ and it eventually avoids
each finite set and each branch missing $x$. This follows from the
[definition of the basis](index.md).

*Choosing tails on distinct branches.* Given a sequence of distinct
indices $K_i$, pass to a subsequence on which membership of each
point of $X$ eventually stabilises. Indeed, enumerate the countable
set $X$, successively pass to an infinite subsequence with constant
membership of each next point, and take a diagonal subsequence.
Let $S$ consist of the points eventually present. Omit the possible
single index equal to $S$ and relabel the subsequence. Choose $p_i\ge i$
large enough that some point of $K_i\mathbin{\triangle} S$ has code
less than $p_i$.

For each fixed index $K$, eventually no code $c_{K_i}(m)$ with $m\ge p_i$
equals any $c_K(n)$. Equality would force $m=n$ and agreement on every
point of code less than $m$. For $K=S$ this contradicts the choice of
$p_i$. For $K\ne S$ fix a point on which $K$ and $S$ differ. Eventually
its membership in $K_i$ agrees with $S$ and its code is below $p_i$.
Thus any choices $l_{K_i}(m_i)$ with $m_i\ge p_i$ eventually avoid
each fixed lower range, by the second coordinate. Choices of upper
points eventually avoid each fixed upper range, by the last coordinate.
Either sequence eventually avoids every finite set, since each point
it takes lies on one of the corresponding ranges.

Let $\mathcal U$ consist of the indices $K$ such that $x\notin B_K$
and $A\cap U_K$ is infinite. Define $\mathcal L$ similarly using $L_K$.

*Many upper ranges.* Suppose that for each $b>r$ there are uncountably
many $K\in\mathcal U$ with $t_K<b$. There is a $t\le r$ such that every
$[t,b)$ with $b>t$ contains cuts of infinitely many members of $\mathcal U$.
Otherwise, for each $s\le r$ choose $b_s>s$ so that $[s,b_s)$ contains
cuts of only finitely many members. By the
[hereditary Lindelöf property of the Sorgenfrey line](../sorgenfrey-line/hereditarily-lindelof.md),
countably many of these intervals cover $(-\infty,r]$. Adding $[r,b_r)$
gives a countable cover of $(-\infty,b_r)$, a contradiction.

Choose distinct $K_i\in\mathcal U$ with $t\le t_{K_i}<t+1/(i+1)$ and use
the tail selection above. The bounds still hold after taking a
subsequence. Choose $u_{K_i}(m_i)\in A$ with $m_i\ge p_i$ and height
below $t_{K_i}+1/(i+1)$. These heights approach $t$ from at or above
$t$. For $t_K\le t$ every lower point of $B_K$ has height below $t$.
For $t_K>t$ only finitely many lower points have height below
$(t+t_K)/2$. Thus the sequence eventually avoids every lower range
as well, giving convergence to $x$.

*Many lower ranges.* Suppose that for some $b>r$ the family
$\mathcal U_b=\{K\in\mathcal U:t_K<b\}$ is countable, but for each
$a>r$ uncountably many $K\in\mathcal L$ have $t_K<a$. Choose distinct
$K_i\in\mathcal L\setminus\mathcal U_b$ with
$t_{K_i}<\min(b,r+1/(i+1))$ and use the tail selection again. Number
$\mathcal U_b$ injectively by natural numbers. Choose
$l_{K_i}(m_i)\in A$ with $m_i\ge p_i$ outside all branches numbered at
most $i$. This is possible since different branches meet only finitely.
The heights are below $b$, so the sequence misses every upper range
of cut at least $b$. For any branch missing $x$ of smaller cut, its
upper range is either on the list or meets $A$ only finitely. Thus the
sequence converges to $x$.

*Countably many relevant ranges.* In the remaining case some $b>r$
has only countably many $K\in\mathcal U\cup\mathcal L$ with $t_K<b$.
Number these branches and the points of $X\setminus\{x\}$ injectively
by natural numbers. By closure choose $x_i\in A$ of height below
$\min(b,r+1/(i+1))$ avoiding all branches and points numbered at most
$i$. Every other branch missing $x$ either meets $A$ only finitely or
has cut at least $b$. Such a high branch has only finitely many points
below $(r+b)/2$, a bound that the sequence eventually satisfies.
Again $x_i\to x$. $\blacksquare$
