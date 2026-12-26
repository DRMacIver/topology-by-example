---
name: Tychonoff first countable countably compact extensions
kind: general
status: lean
lean: TopologyByExample.Nyikos.tychonoff_tfae
concerns:
  properties: [tychonoff-space, first-countable, countably-compact]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Question 3.9", note: "The question asks whether the first condition implies the second."}
---
## Statement

The following are equivalent.

1. The [bounding number](../axioms/bounding-number-aleph-one.md)
   $\mathfrak b$ and the [splitting number](../axioms/splitting-number-aleph-one.md)
   $\mathfrak s$ both equal $\mathfrak c$.
2. Every [Tychonoff](../properties/tychonoff-space.md)
   [first countable](../properties/first-countable.md) space of
   [weight](nyikos-weight.md) less than $\mathfrak c$ embeds densely
   in a Tychonoff first countable
   [countably compact](../properties/countably-compact.md) space.
3. The same dense embedding exists for every Tychonoff first countable
   space of cardinality less than $\mathfrak c$.

## Proof

*From the cardinal equalities to the weight assertion.* If $X$ is
empty, take the empty extension. Otherwise [embed $X$](nyikos-embedding.md)
in the [first countable space of filters $P(X)$](nyikos-filters.md).
We shall retain functions on $X$ that extend continuously to all
the new points and separate each of them from closed sets.

*The functions.* Let $I=[0,1]$. Consider pairs $(Y,D)$ where
$Y\subseteq P(X)$ contains the [dense copy of $X$](nyikos-base-copy.md)
and $D$ is a family of functions $X\to I$. Require that

- each $g\in D$ has a limit along each $p\in Y$,
- for each $p\in Y$ and $U\in p$ there is $g\in D$ with
  $\{g=1\}\in p$ and $\{g\ne0\}\subseteq U$.

Here $g$ has limit $t$ along $p$ if $g^{-1}(V)\in p$ for every
neighbourhood $V$ of $t$. The limit is unique since $p$ is proper
and $I$ is Hausdorff. Write it as $\widehat g(p)$. The resulting
function on $Y$ is continuous. Given a neighbourhood of
$\widehat g(p)$, choose a smaller closed neighbourhood $C$ inside
it. Then $O(g^{-1}(C))$ contains $p$ and every filter of $Y$ in
this open set has limit in $C$, by closedness.

For $g$ as in the second condition, $\widehat g(p)=1$.
At any $q$ outside $O(U)$ the value is $0$, since a nonzero limit
would force $\{g\ne0\}\in q$ and hence $U\in q$. This proves
[complete regularity](../properties/completely-regular.md) by the
basis of sets $O(U)$. Moreover distinct filters differ on some $U$,
so the functions separate points and $Y$ is Hausdorff.

*Starting and taking unions.* Start with $Y=X$ and a base
$\mathcal B$ for $X$ of size less than $\mathfrak c$. Choose a
continuous $g:X\to I$ equal to $1$ on $U$ and to $0$ off $V$ for
each pair $U,V\in\mathcal B$ admitting one. Given $x\in V$, take
a continuous $f:X\to I$ equal to $1$ at $x$ and $0$ off $V$.
Then $\min(1,2f)$ works with any basic neighbourhood $U$ of
$x$ inside $\{f>1/2\}$. Thus the chosen functions satisfy both
conditions and there are fewer than $\mathfrak c$ of them.

The conditions persist at unions of chains, since any filter and
function appear together at some stage. The sets $\{g=1\}$ refine
the filters, giving [weight at most $|D|$](nyikos-filter-weight.md).
Hence $|Y|\le\mathfrak c$ if $|D|\le\mathfrak c$, by the
[cardinality bound](nyikos-size.md).

*Thinning and shrinking.* To apply the [iteration theorem](nyikos-iteration.md),
suppose $|D|<\mathfrak c$ and take a sequence in $Y$ with no cluster
point in $Y$. Fix a countable open base $\mathcal V$ of $I$.
For each $g\in D$ and $V\in\mathcal V$ consider the indices at
which the filter contains $g^{-1}(V)$. There are fewer than
$\mathfrak s$ such sets of indices, so there is an infinite set
split by none of them. Pass to the corresponding subsequence
$(q_n)$. Each of these membership conditions is now eventually
true or eventually false.

At each $q_n$ choose a decreasing open base $(B_{n,i})_{i\in\mathbb N}$
and functions $g_{n,i}\in D$ with
$$
B_{n,i+1}\subseteq\{g_{n,i}=1\},
\qquad \{g_{n,i}\ne0\}\subseteq B_{n,i}.
$$
Indeed, start with any decreasing open base. At each step use the
second condition to choose $g_{n,i}$ for the current neighbourhood.
Intersect the next member of the original base with the interior
of $\{g_{n,i}=1\}$ to get the next neighbourhood.

For each $(g,V)$ choose a function of $n$ giving the first index
$i$ with $B_{n,i}\subseteq g^{-1}(V)$ whenever $g^{-1}(V)\in q_n$,
and $0$ otherwise. There are fewer than $\mathfrak b$ such functions.
Choose a common eventual upper bound $f$ and shift both sequences
at $q_n$ by $f(n)$ places. With these new indices, whenever
$g^{-1}(V)\in q_n$ eventually, we have
$B_{n,0}\subseteq g^{-1}(V)$ eventually.

*Limits of the old functions.* For $g\in D$ take a subsequential
limit $t$ of $(\widehat g(q_n))$ in $I$. For any $V\in\mathcal V$
containing $t$, infinitely many $\widehat g(q_n)$ belong to $V$.
Thus $g^{-1}(V)\in q_n$ infinitely often and hence eventually.
It follows that for every neighbourhood $W$ of $t$,
$$
B_{n,0}\subseteq g^{-1}(W)\quad\text{for all sufficiently large }n.
$$
Let $p$ be the filter generated by the decreasing nonempty open sets
$R_i=\bigcup_{n\ge i}B_{n,i}$. Then $q_n\to p$ in $P(X)$ since
$R_i\in q_n$ for $n\ge i$. The displayed inclusion puts a whole
$R_i$ inside $g^{-1}(W)$, so $g$ has limit $t$ along $p$.

*Functions at the new point.* For each $i$ put
$$
h_i(x)=\sup_{n\ge i}g_{n,i}(x).
$$
This function vanishes outside $R_i$ and equals $1$ on $R_{i+1}$.
The $h_i$ therefore have limit $1$ at $p$ and give all required
refinements there.

It remains to check their limits along an old filter $r\in Y$.
Choose $U\in r$ with $U\notin q_n$ eventually, using the absence of
a cluster point at $r$. Choose $g\in D$ with $\{g=1\}\in r$ and
$\{g\ne0\}\subseteq U$. The limit $t$ just obtained for $g$ must be
zero. Otherwise taking $W=I\setminus\{0\}$ would give
$B_{n,0}\subseteq U$ eventually. Taking $W=I\setminus\{1\}$ now
shows that all sufficiently late $B_{n,0}$ miss $\{g=1\}$.
On this member of $r$, each $h_i$ agrees with a maximum of finitely
many old functions and the constant zero. The maximum has a limit
along $r$ by continuity of finite maxima.

Adjoining $p$ and the countably many $h_i$ therefore preserves both
conditions. The iteration theorem gives a countably compact $Y$,
which is Tychonoff and first countable and contains $X$ densely.

*From weight to cardinality.* The [weight bound](nyikos-weight.md)
gives $w(X)<\mathfrak c$ for first countable $X$ of size below
$\mathfrak c$.

*From the cardinality assertion to the cardinal equalities.*
Zero-dimensional Hausdorff spaces are
[completely regular](zero-dimensional-implies-completely-regular.md),
and Tychonoff spaces are [regular](completely-regular-implies-regular.md)
and Hausdorff. Thus the third assertion implies both equalities by
the [necessary bounds theorem](nyikos-necessary-bounds.md).
$\blacksquare$
