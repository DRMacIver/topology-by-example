---
name: The Katowice grid modulo finite sets
kind: general
concerns:
  operators: [discrete-remainder]
  spaces: [stone-cech-remainder, omega-one-remainder]
status: lean
lean: PaperOmegaStar.katowice_grid
references:
- source: rodrigues-katowice
  locator: Accompanying proof, the grid argument
---
## Statement

Let $P=\mathbb N\times\omega_1$, where $\omega_1$ is the first
uncountable ordinal. The orders of subsets modulo finite sets
$\mathcal P(P)/\mathrm{Fin}$ and $\mathcal P(\mathbb N)/\mathrm{Fin}$
are not isomorphic. In each order $[A]\le[B]$ means $A\subseteq^*B$,
that is, $A\setminus B$ is finite. Sets represent the same class
exactly when their symmetric difference is finite.

## Proof

Suppose an isomorphism exists from the first order to the second.
Call sets on opposite sides *corresponding* if it takes the class of
the first to the class of the second. We compare functions on the two
sides and then choose one of them diagonally. Finiteness and finiteness
of pairwise intersections pass both ways since finite sets represent
the least element and intersection gives the greatest lower bound.

*Rows and columns.* Write $L_n=\{n\}\times\omega_1$,
$C_\alpha=\mathbb N\times\{\alpha\}$ and $I_\alpha=\mathbb N\times\alpha$.
Choose corresponding sets $E_n,Y_\alpha,B_\alpha$ respectively.
The $E_n$ have pairwise finite intersections. Make them a partition by
assigning each covered point to the first set containing it and each
uncovered point $x$ to $E_x$. A set loses only points in finitely many
finite intersections and gains at most one point.

The sets $E_n\setminus B_\alpha$ are infinite since the rows are
infinite outside every initial strip. Each $Y_\alpha$ is infinite and
meets each $E_n$ in a finite set. Any set $D$ meeting every $E_n$
in a finite set satisfies $D\subseteq^* B_\alpha$ for all sufficiently
large $\alpha$. Indeed its corresponding set meets each row in a
finite set, so is countable and lies in some $I_\delta$ by countability
of the supremum of countably many countable ordinals.

*Transferring a function.* Choose $q:P\to\mathbb N$ with
$q(n,\alpha)\in E_n\setminus B_\alpha$. We construct a function
$p:\mathbb N\to\mathbb N$ preserving the sets $E_n$ whose fibres
correspond to those of $q$. For $t\in E_n$, the fibre of $q$ at $t$
is contained in $L_n$, so intersect its corresponding set with $E_n$,
changing it only finitely. The sets so obtained inside $E_n$ have
pairwise finite intersections. Partition $E_n$ by the same rule as
above with indices in $E_n$, assigning each uncovered $x$ to index
$x$. These assignments together give $p$.

*Testing a fixed set.* Given $S\subseteq\mathbb N$, let $W$
correspond to $p^{-1}(S)$. For each $t\in S$ the fibre of $q$ at
$t$ lies in $W$ up to finitely many exceptions. All exceptions
together form a countable set, hence lie in an initial strip.
On every later column the implication
$$
 q[C_\alpha]\subseteq^*S\ \Longrightarrow\ p[Y_\alpha]\subseteq^*S
$$
holds. Indeed $q$ is injective on each column, so the hypothesis
gives $C_\alpha\subseteq^*W$, hence $Y_\alpha\subseteq^*p^{-1}(S)$.

*Removing dependence on the test.* Take $U_\alpha,V_\alpha\subseteq P$
corresponding to $q[C_\alpha],p[Y_\alpha]$. These are countable since
the two ranges meet each $E_n$ in a finite set. For $\alpha\ge\delta$,
the first range misses $B_\alpha$ and $B_\delta\subseteq^*B_\alpha$.
Thus $U_\alpha\cap I_\delta$ is finite. Transferring the preceding
implication back to $P$ gives the other hypothesis of
[separation on a tail](katowice-grid-separation.md) with $A_\delta=I_\delta$.
Consequently $V_\alpha\subseteq^*U_\alpha$ for all sufficiently large
$\alpha$, giving $p[Y_\alpha]\subseteq^*q[C_\alpha]$.

*Diagonal choice.* Put $u_\alpha(j)=\min(E_j\setminus B_\alpha)$.
For every $g:\mathbb N\to\mathbb N$, all sufficiently large $\alpha$
satisfy $u_\alpha(j)>g(j)$ for all but finitely many $j$. Indeed
$\bigcup_j\{x\in E_j:x\le g(j)\}$ is almost contained in $B_\alpha$
by the bound on sets finite in each row. Each exceptional $j$ gives
a different point $u_\alpha(j)$ outside $B_\alpha$ in this union.

Choose $q(n,\alpha)$ larger than every $u_\alpha(x)$ for
$x\in Y_\alpha\cap E_n$, possible since this intersection is finite.
Obtain $p$ as above. Take $\alpha$ late enough for both the range
inclusion and the bound with $g=p$. If $x\in Y_\alpha$ and
$p(x)=q(n,\alpha)$ then $x\in E_n$ since $p$ preserves rows.
So $p(x)>u_\alpha(x)$, possible for only finitely many $x$.
The range $p[Y_\alpha]$ therefore meets $q[C_\alpha]$ in a finite
set and is almost contained in it, hence is finite. But $Y_\alpha$
meets infinitely many rows, and so must its image. $\blacksquare$
