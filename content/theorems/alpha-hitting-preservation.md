---
name: 'Preserving simultaneous splitting through a finite support iteration'
kind: general
status: lean
lean: TopologyByExample.Forcing.Nonmeagre.omegaSplittingIn_of_early
---
## Statement

In a countable transitive model $M$ of ZFC take a finite support
iteration of [forcings with the countable chain condition](../glossary/forcing.md)
on $\omega_1^M$ of length $\lambda=\omega_2^M$. For a generic filter
$G$ put $G_\beta=G\restriction\beta$ and $V_\beta=M[G_\beta]$.

Suppose at each $\beta<\lambda$ the conclusion of the
[countable tests theorem](alpha-hitting-tests.md) holds for
the iterand in $V_\beta$ and the family of all $H(A)$ with
$A\subseteq\mathbb N$ in $V_\beta$. Thus a sequence of tests
exists for every level and every table satisfying the density
requirement there.

Let $\alpha\le\lambda$ with [CH](../axioms/ch.md) in $V_\alpha$.
Let $\mathcal K$ consist of subsets of $\mathbb N$ from $V_\alpha$.
Suppose for each sequence $(T_n)$ of subsets of $\mathbb N$ in
$V_\alpha$ there is one $A\in\mathcal K$ for which $H(A)$ meets
every good $T_n$. The sequence is required to belong to $V_\alpha$,
and $\mathcal K$ may be external to that model.

Then for each sequence $(X_n)\in V_\lambda$ of infinite subsets
of $\mathbb N$, one member of $\mathcal K$
[splits every term](alpha-hitting-splitting.md).

## Proof

We reduce each good test in a later model to a countable initial
segment of a fixed early list. Point measures will then give
splitting.

### Bounding the tests

In $V_\alpha$ enumerate all subsets of $\mathbb N$ as
$(F_\xi)_{\xi<\omega_1}$ and form
$\mathcal R=\{H(A)\mid A\in\mathcal P(\mathbb N)^{V_\alpha}\}$.
All stages have the same $\omega_1$ by the countable chain
condition. Say $B\in\mathcal R$ *passes* $\eta<\omega_1$ if it
meets all the good $F_\xi$ with $\xi<\eta$.

By induction on $\beta$ from $\alpha$ to $\lambda$ we show that
for every good $W\in V_\beta$ some $\eta<\omega_1$ satisfies
$$
 B\in\mathcal R,\quad B\text{ passes }\eta
 \quad\Longrightarrow\quad B\cap W\ne\varnothing.
$$
Call such an $\eta$ a bound for $W$. The assertion about a fixed
bound uses only the specified sets and natural numbers, so has
the same truth value in later stages. For a countable list of
such $W$ in a stage we may take a common bound there, by taking
the supremum of the least bounds inside that model. At $\beta=\alpha$
one more than an index of $W$ suffices.

*Successor stage.* Let $W\in V_{\beta+1}$ be good at level $b$.
In $V_\beta$ take a table $D$ of pairs $(p,i)$ where the condition
$p$ of the iterand forces $i$ into a fixed name for $W$. Entries
persist under strengthening, and those on the generic filter
give exactly $W$.

At a condition $p$ add every entry if for some $m$ no extension
of $p$ has an entry at level $b$ valid at $m$. This modification
persists under strengthening. It leaves the generic values
unchanged, since for each $m$ some condition in the filter gives
the required entry and has a common extension there with each
other condition in the filter. The modified table satisfies the
density requirement for $b$, using the empty list at a filled
condition.

Obtain the sequence of tests in $V_\beta$ from the assumption on
the iterand. By induction take a common bound for its good tests.
Every $B\in\mathcal R$ passing that bound meets them and still
has the form $H(A)$ in $V_\beta$. Thus every condition is
compatible with one having an entry from $B$. Persistence under
strengthening makes the conditions with such an entry dense.
This dense set belongs to $V_\beta$, so the generic filter meets
it and $B$ meets $W$.

*Limit stage.* Let $\beta>\alpha$ be a limit and $W\in V_\beta$
good. In $V_\alpha$ take a similar table for the forcing from
$\alpha$ to $\beta$, using conditions $q$ of the iteration to
$\beta$ with $q\restriction\alpha\in G_\alpha$. For
$\alpha<\delta<\beta$ let
$$
 W_\delta=\{i\mid (q,i)\text{ is an entry for some }q
                      \text{ with }q\restriction\delta\in G_\delta\}.
$$
Each $W_\delta$ belongs to $V_\delta$ and contains $W$, so is
good. The sequence belongs to $V_\beta$ and decreases under
inclusion.

In $V_\beta$ choose a countable subfamily such that every
$W_\delta$ contains one of its members. Take the least member
if it exists. Otherwise choose one member omitting $j$ for each
integer $j$ omitted somewhere. Given a member $Y$, take a
strictly smaller member $Z$ and $j\in Y\setminus Z$. The chosen
member omitting $j$ is contained in $Y$ by comparability.
Induction supplies bounds for these chosen sets which remain
valid in $V_\beta$. Thus there is one bound for the whole chain.

If $B$ passes this bound and misses $W$, a condition $p$ in the
generic filter forces that $B$ misses the named set, since
$B\in V_\alpha$. Choose $\delta$ strictly between $\alpha$ and
$\beta$ beyond the finite support of $p$. A hit of $W_\delta$
by $B$ gives an entry $(q,i)$ with $i\in B$ and
$q\restriction\delta\in G_\delta$. Take a common extension of
$p$ and $q\restriction\delta$ in $G_\delta$ and append the
remaining coordinates of $q$. This extends both conditions in
the forcing from $\alpha$, contradicting their decisions.

### From tests to splitting

For any countable list of good tests in $V_\lambda$ take a common
bound $\eta$ there. In $V_\alpha$ the segment of the list
$(F_\xi)$ before $\eta$ is countable. Put it into a sequence,
padding by empty sets if necessary. The assumption on $\mathcal K$
supplies $A\in\mathcal K$ with $H(A)$ passing $\eta$, so $H(A)$
meets every test on the final list.

Given infinite sets $X_n$ in a sequence in $V_\lambda$, use the
tests
$$
 \{((c,2),([j],1))\mid j\in X_n,\ j>m\}
 \qquad(n,m\in\mathbb N,\ c=0,1).
$$
Each is good since the point $j$ can be arbitrarily large.
The net value on the chosen side of $A$ is $1/2$ or $-1/2$.
The threshold $-1/3$ admits exactly the points on that side.
Thus for a single $A\in\mathcal K$, both $X_n\cap A$ and
$X_n\setminus A$ are unbounded for every $n$. $\blacksquare$
