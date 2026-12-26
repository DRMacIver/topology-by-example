---
name: Countably metacompact meta-Lindelöf spaces from colourings of binary sequences
kind: general
concerns:
  properties: [countably-metacompact, meta-lindelof, submetacompact]
status: lean
lean: TopologyByExample.RowColour.coverings
---
## Statement

Let $I=\{0,1\}^{\mathbb N}$, with its lexicographic order $<$ and a
fixed well-order $\prec$. Let $D=\mathbb N^I$ be the set of colourings.
For $t\subseteq I\times D$ write
$$
L(t)=\{i:\exists c,\ (i,c)\in t\},\qquad
V_c(t)=\{c(i):(i,c)\in t\}.
$$
Consider two families of tests.

* A *matching test* has at most one value in each $V_c(t)$. On $L(t)$
  the order $\prec$ agrees either with $<$ or with its reverse.
* A *bounded test* has countable $L(t)$ and finite $V_c(t)$ for
  every $c$.

Let $\mathcal P$ be a family closed under taking subsets that contains
all matching tests and consists of bounded tests. Then the
[row incidence space](row-incidence-spaces.md) of $\mathcal P$ is
[countably metacompact](../properties/countably-metacompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md), and fails
[submetacompactness](../properties/submetacompact.md).

## Proof

*The two families.* Both are closed under taking subsets and contain
every row and the empty test. Every matching test is bounded. Indeed, a
set on which the two orders agree is
[countable](../spaces/clique-incidence/meta-lindelof.md). The same holds
if their orders are opposite, since every uncountable set contains an
[infinite subset on which the orders agree](../spaces/clique-incidence/metacompact.md).

*The positive assertions.* The finiteness of $V_c(t)$ gives
[countable metacompactness](row-incidence-colours.md). Require one
fixed colouring, say the constant zero colouring, in each row. Then
each test meets the requirement only in rows indexed by $L(t)$.
The [point-countable refinement criterion](row-incidence-covers.md)
gives the meta-Lindelöf property.

*The obstruction.* Consider any sequence of choices of finite sets
$E_n(i)\subseteq D$. By the
[criterion for submetacompactness](row-incidence-covers.md) it suffices
to find a matching test $t$ such that for each $n$ there are infinitely
many $i$ with $\{i\}\times E_n(i)\subseteq t$. Replacing $E_n(i)$ by
$\bigcup_{k\le n} E_k(i)$ makes this condition stronger, so assume
that $E_n(i)$ increases with $n$.

Choose nested uncountable sets $A_n\subseteq I$ and finite sets
$R_n\subseteq D$ so that

* each $c\in R_n$ is constant on $A_n$,
* if $c\notin R_n$, only countably many $i\in A_n$ have $c\in E_n(i)$.

At stage $n$ start with $I$ if $n=0$, and otherwise with $A_{n-1}$.
Pass to an uncountable subset on which $|E_n(i)|$ is constant, say $k$.
Start $R_n$ empty. If a colouring outside $R_n$ occurs among the
$E_n(i)$ for uncountably many remaining labels, restrict to those
labels and then to an uncountable subset on which this colouring
is constant. Add the colouring to $R_n$ and repeat. After at most
$k$ additions the process stops, since all the chosen colourings
occur at every remaining label. This gives $A_n$ and $R_n$.

Put $R=\bigcup_n R_n$. Choose distinct $i_n\in A_n$ successively,
requiring $E_n(i_n)$ to avoid both $R\setminus R_n$ and every earlier
$E_m(i_m)\setminus R$. These restrictions exclude only countably many
labels by the second condition. If $m<n$ and $c$ occurs in both chosen
sets, then $c\in R$ and hence $c\in R_m$. Since $i_n\in A_m$,
$$
c(i_m)=c(i_n).
$$

Pass to an infinite subsequence increasing in $\prec$, then to a
subsequence monotone in $<$. This uses the elementary fact that any
sequence of distinct elements of a linear order has a monotone
subsequence. If infinitely many terms exceed all later terms, they
form a decreasing subsequence. Otherwise some tail has no
such terms, and there one can repeatedly choose a larger term. In a well-order the decreasing
case is impossible.

For the infinite set $J$ of retained indices take
$$
t=\bigcup_{m\in J}\{i_m\}\times E_m(i_m).
$$
This is a matching test. For each $n$, every $m\in J$ with $m\ge n$
gives $\{i_m\}\times E_n(i_m)\subseteq t$, as required.
$\blacksquare$
