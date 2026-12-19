---
name: Existence of a Hausdorff gap
kind: general
status: lean
lean: TopologyByExample.OrdinalGap.exists_gap
---
## Statement

Write $A\subseteq^* B$ when $A\setminus B$ is finite. There are
families $(A_\alpha)_{\alpha<\omega_1}$ and $(B_\alpha)_{\alpha<\omega_1}$
of subsets of $\mathbb N$ indexed by the [countable ordinals](../spaces/omega-one/index.md)
with the following properties.

* If $\beta<\alpha$ then $A_\beta\subseteq^* A_\alpha$ and
  $B_\beta\subseteq^* B_\alpha$, and $A_\alpha\setminus A_\beta$ is infinite.
* $A_\alpha\cap B_\alpha=\emptyset$ for each $\alpha$.
* No $L\subseteq\mathbb N$ satisfies both $A_\alpha\subseteq^* L$
  and $L\cap B_\alpha$ finite for every $\alpha$.

## Proof

We construct the two families by transfinite recursion. We keep both
sets infinite, make both increases strict modulo finite sets, and
leave an infinite complement of $A_\alpha\cup B_\alpha$. At each
stage $\alpha$ we require in addition that for every natural number
$n$ the following set be finite.
$$
\{\beta<\alpha:A_\alpha\cap B_\beta\subseteq [0,n)\}. \tag{1}
$$
Here $[0,n)$ denotes the natural numbers less than $n$.

*Why (1) suffices.* If such an $L$ exists, for each $\alpha$ choose
$n$ with $(A_\alpha\setminus L)\cup(L\cap B_\alpha)\subseteq[0,n)$.
Some $n$ works for uncountably many ordinals. Choose one of these
$\alpha$ above infinitely many others, using the [boundedness of
countable sets of countable ordinals](../spaces/omega-one/results/countable-sets-bounded.md).
Every such earlier $\beta$ belongs to (1), a contradiction.

*Preparing a stage.* At zero take two parts of a partition of
$\mathbb N$ into three infinite sets. At $\alpha>0$ take a
nondecreasing sequence $(\gamma_k)$ of predecessors such that every
$\beta<\alpha$ is at most some $\gamma_k$. At a successor stage this
may be a constant sequence. Any earlier $A_\beta$ and $B_\delta$
have finite intersection by comparison at the larger ordinal.

Choose an infinite set $S$ meeting each earlier $A_\beta$ and
$B_\beta$ only finitely. Indeed, for each $k$ choose a natural number
greater than $k$ outside all $A_{\gamma_j}\cup B_{\gamma_j}$ for
$j\le k$. The last pair has infinite complement and the preceding
pairs add only finitely many points. The chosen numbers form the
required $S$ by cofinality. Partition it into infinite sets
$S_1,S_2,S_3$. For each $k$ choose $m_k\ge k$ so that
$T_k=A_{\gamma_k}\setminus[0,m_k)$ misses $S$ and every
$B_{\gamma_j}$ with $j<k$. This is possible by finiteness of the
intersections.

*The exceptional predecessors.* Call $\beta<\alpha$ exceptional if
$T_k\cap B_\beta=\emptyset$ whenever $\beta<\gamma_k$.
For each $j$ only finitely many exceptional $\beta$ are at most
$\gamma_j$, by (1) at $\gamma_j$ with $n=m_j$, allowing also
$\gamma_j$ itself. For an exceptional $\beta$ let $k(\beta)$ be the
least $k$ with $\beta\le\gamma_k$. Choose
$$
x_\beta\in B_\beta\setminus
\left(S\cup\bigcup_{j<k(\beta)} B_{\gamma_j}\right),
\qquad x_\beta>k(\beta).
$$
For $k(\beta)=0$ only $S$ is excluded. Otherwise $B_\beta$ has
infinitely many points outside $B_{\gamma_{k(\beta)-1}}$ and
the earlier sets and $S$ exclude only finitely many of these.

*Defining the pair.* Let $T$ be the union of all $T_k$ and all chosen
singletons $\{x_\beta\}$. Its intersection with each $B_{\gamma_j}$
is finite. Only $T_k$ with $k\le j$ can contribute, each finitely,
and only $x_\beta$ with $k(\beta)\le j$ can contribute, of which
there are finitely many. Now put
$$
A_\alpha=T\cup S_1,\qquad
B_\alpha=\left(\left(\bigcup_k B_{\gamma_k}\right)\setminus
(T\cup S)\right)\cup S_2.
$$
The two sets are disjoint, leave $S_3$ unused and almost contain
the earlier sets on their respective sides. The increases are
strict by the choice of $S_1,S_2$.

*Checking (1).* For an exceptional $\beta$ in (1) we have
$k(\beta)<x_\beta<n$, leaving only finitely many possibilities.
For any other $\beta$ in (1), some $k$ satisfies $\beta<\gamma_k$
and $T_k\cap B_\beta\ne\emptyset$. Then $k\le m_k<n$ and
$A_{\gamma_k}\cap B_\beta\subseteq[0,n)$. Condition (1) at each of
the finitely many possible $\gamma_k$ leaves only finitely many
such $\beta$. This completes the recursion. $\blacksquare$
