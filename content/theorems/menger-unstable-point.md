---
name: Instantaneous avoidance of a point with a Menger neighbourhood
kind: general
concerns:
  properties: [menger, sigma-compact, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.smallPushes_iff_instantPush_of_menger
---
## Statement

Suppose that a point $a$ of a metric space $X$ has a
[Menger](../properties/menger.md) neighbourhood $K$. Then $a$ is
[homotopically unstable](unstable-point-localization.md) if and only
if there is a homotopy $G$ starting at the identity such that
$G(x,t)\ne a$ for every $x\in X$ and every $t>0$.

## Proof

First suppose such a $G$ exists. Given $\varepsilon>0$, choose an
open neighbourhood $U$ of $a$ and $b>0$ so that $G$ moves each
$x\in U$ less than $\varepsilon$ up to time $b$. Take a continuous
function $u:X\to[0,1]$ with $u(a)=1$ and $u=0$ off $U$. Then
$G(x,btu(x))$ gives the required small deformation. At the last
time, points with $u(x)=0$ stay where they are, and the others
have moved for a positive time.

Conversely put $r_n=1/(n+1)$. Construct homotopies $F_n$ starting at
the identity, fixing the complement of $K$, and missing $a$ at every
time $t\ge r_n$. Take $F_0$ to be a small deformation
[localized](unstable-point-localization.md) inside $K$.

At stage $n$ the sets
$$
A(n,j)=\{x\in K:d(F_n(x,t),a)>r_j\text{ for all }t\in[r_n,1]\}
$$
form an increasing open cover of $K$, by compactness of $[r_n,1]$.
After selecting a member $j_n$, choose a positive radius $b_n$ at
most $\min(r_n,r_{j_n})$, small enough that the corresponding ball
about $a$ is contained in $K$, and no larger than any earlier radius.
Choose a deformation $H_n$ of displacement less than $b_n$ supported
in this ball and missing $a$ at time one. Set
$$
F_{n+1}(x,t)=H_n\bigl(F_n(x,t),\min(1,t/r_{n+1})\bigr).
$$
This has the stated properties. For $x\in A(n,j_n)$ and $t\ge r_n$,
the value $F_n(x,t)$ will never change again.

The covers depend on earlier choices. Fix a choice of each permitted
deformation in advance and use
[selection from such covers](adaptive-open-cover-selection.md) on
$\mathbb N\times K$, a countable sum of Menger spaces, with
$\{0,\ldots,j\}\times A(n,j)$ in place of $A(n,j)$. The sum is
Menger by assigning disjoint infinite sets of turns to its summands.
Each $x\in K$ must then belong to $A(n,j_n)$ for arbitrarily large
$n$, since finitely many choices cover only finitely many copies of $x$.
Thus $F_n(x,t)$ eventually stabilizes at a value different from $a$
for each $t>0$.

The convergence to the eventual values is uniform. Every change
after stage $n$ starts and ends within distance $2r_n$ of $a$.
Hence any two values from that stage on agree or are within
$4r_n$ of one another. The limit is a continuous homotopy as
required. $\blacksquare$
