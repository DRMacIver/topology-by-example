---
name: Pointwise bounds on Menger spaces from reaping and grouping
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.Miller.exists_pointwise_bounds
concerns: {properties: [menger]}
references:
  - source: zdomskyy-2018-menger
    locator: 'arXiv version, Lemma 2.3, p. 4'
    note: 'Related bound in the Miller model for continuous maps on Menger subspaces of the Cantor space.'
---
## Statement

Assume the following two statements about subsets of $\mathbb N$.

* *Reaping.* There is a family $\mathcal B$ of at most $\aleph_1$
  infinite subsets of $\mathbb N$ such that for each $E\subseteq\mathbb N$
  some $B\in\mathcal B$ is contained in $E$ or disjoint from $E$.
* *Grouping.* Let $\mathcal D$ consist of at most $\aleph_1$ families of
  subsets of $\mathbb N$. Suppose that for each $\mathcal A\in\mathcal D$
  and each $f\in\mathbb N^{\mathbb N}$ there is an $A\in\mathcal A$
  containing $[n,f(n)]$ for arbitrarily large $n$. Then there is an
  infinite $C\subseteq\mathbb N$ such that for each $\mathcal A\in\mathcal D$
  some $A\in\mathcal A$ has $C\setminus A$ finite.

Let $X$ be [Menger](../properties/menger.md). Suppose that
$h\colon X\to\mathbb N^{\mathbb N}$ has open sublevel sets in each
coordinate, meaning that $\{x:h(x)(n)\le m\}$ is open for all $n,m$.
Then there is a family $F\subseteq\mathbb N^{\mathbb N}$ of cardinality
at most $\aleph_1$ such that for each $x\in X$ some $f\in F$ satisfies
$h(x)(n)\le f(n)$ for every $n$.

## Proof

Write $h_x(n)=h(x)(n)$. Replace $h_x(n)$ by the maximum of $n$ and
$h_x(0),\ldots,h_x(n)$. This preserves open sublevel sets by finite
intersection. It suffices to bound these larger functions, so assume
$h_x$ is nondecreasing and $h_x(n)\ge n$.

*Exceeding a sequence infinitely often.* For any sequence $v_x(n)$
with open sublevel sets in $x$, there is a nondecreasing
$s\colon\mathbb N\to\mathbb N$ with $s(n)\ge n$ such that each $x$
satisfies $v_x(n)<s(n)$ infinitely often. Partition $\mathbb N$ into
infinitely many infinite sets. On each part apply the Menger property
to the covers $\{\{x:v_x(n)\le m\}:m\in\mathbb N\}$ indexed by $n$
in that part. For each selected set choose one index $m$ representing
it. Take $s(n)$ larger than each of the finitely many chosen indices
at $n$, and increase it by running maxima as above.
Each point satisfies the inequality somewhere in each part.

*Constructing the families for grouping.* For infinite $B$ put
$t_B(n)=\min(B\cap[n,\infty))$. Fix $B\in\mathcal B$ and put
$H_x(n)=h_x(t_B(n))$. Let $\mathcal A_B$ consist of those
$A\subseteq\mathbb N$ for which, for each $x$, arbitrarily late
intervals $[j,H_x(j)]$ miss $A$.

Given $f$, choose a nondecreasing $g$ majorising both $f$ and the
identity. Set $T_x(j)=g(H_x(j))+1$. For fixed $j$ the function
$x\mapsto T_x(j)$ has open sublevel sets, as does every iterate
starting at $j$. Indeed, for a nondecreasing $w_x$,
$$
 \{x:w_x(u_x)\le m\}
 =\bigcup_i\bigl(\{x:u_x\le i\}\cap\{x:w_x(i)\le m\}\bigr).
$$
Apply this first with $w_x(i)=g(i)+1$ and then with $w_x=T_x$.

Choose $s$ as above for $v_x(n)=T_x^{n+1}(n)$, where the exponent
denotes iteration. The set
$$
 A=\bigcup_i [s(i),g(s(i))]
$$
contains $[n,f(n)]$ for arbitrarily large $n$, by taking $n=s(i)$.
To see that $A\in\mathcal A_B$, suppose for some $x$ every sufficiently
late $[j,H_x(j)]$ meets $A$. Choose $n$ that late with
$T_x^{n+1}(n)<s(n)$. Starting at $j_0=n$, put $j_{i+1}=T_x(j_i)$.
Each step takes us past the end of at least the next interval in
the displayed union. More precisely, $j_{i+1}>g(s(i))$ by induction.
At step $i$ all intervals with index less than $i$ end before $j_i$.
The interval meeting $[j_i,H_x(j_i)]$ therefore has some index
$l\ge i$, so $s(i)\le s(l)\le H_x(j_i)$. This proves the induction
step, including $i=0$. Now $j_{n+1}>g(s(n))\ge s(n)$, a contradiction.

*Obtaining pointwise bounds.* Apply grouping to the families
$\mathcal A_B$ and let $C$ be the resulting infinite set. For each
$x$ the set
$$
 E_x=\{m:h_x(m)<t_C(m)\}
$$
meets every $B\in\mathcal B$. Indeed, choose $A\in\mathcal A_B$
containing all sufficiently large members of $C$. Take an interval
$[j,H_x(j)]$ missing $A$ beyond these exceptions. With $m=t_B(j)$
we have $j\le m\le h_x(m)=H_x(j)$, so $t_C(m)>h_x(m)$.

Reaping now gives $B\in\mathcal B$ contained in $E_x$. Thus for every $n$,
$$
 h_x(n)\le h_x(t_B(n))<t_C(t_B(n)).
$$
The functions $t_C\circ t_B$ for $B\in\mathcal B$ form the required
family. $\blacksquare$
