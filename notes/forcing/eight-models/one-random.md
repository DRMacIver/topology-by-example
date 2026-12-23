# A shorter route to cell 6 with a Souslin tree

Starting with [2 $Q$ T](README.md), add **one** random real.
This gives 6 $Q$ T without the polynomial argument.
The proof uses the fact that a single random algebra has a
countable family of clopen events dense in measure. We make no
assertion here about preserving Souslin's hypothesis. For 6 $Q$ S
use the [splitting family preserved through the iteration](transfer.md).

The terms *old* and *ground* in this note refer to the model just
before adding the random real. Fix $X=\{x_\xi:\xi<\omega_1\}$, the
$Q$-set of words in $\prod_n m_n$ from the construction.

## A supply of columns

For any sequence of lists $L_n\subseteq m_n$ of size at most
$4(n+1)^4$, all but countably many $\xi$ satisfy
$$
 x_\xi(n)\notin L_n \qquad\text{eventually}.
$$
Indeed apply [the list theorem](supports.md#lists-along-the-iteration)
to the codes of the lists, using alphabet size $2^{m_n}$ and width
$\lfloor m_n^{1/4}\rfloor$. Intersect the resulting lists of codes
with the codes obeying the size bound and take the unions of the
sets they code at each $n$. These unions belong to the original $V$,
contain $L_n$ eventually and have size at most $\sqrt{m_n}$ eventually.
Use [the initial choice of the words](vertices.md#a-second-sequence-of-points).

Take the random real as the independent fair bits $r(n,i)$ for
$n\ge1$ and $i<m_n$. For a name for a word $w\in\prod_n m_n$,
list at each $n\ge1$ the letters having probability at least $1/n^2$
of being $w(n)$. There are at most $n^2$ such letters.
Choose $\xi$ eventually avoiding these lists. Then
$\sum_n\Pr(w(n)=x_\xi(n))<\infty$, so almost surely the two words
are eventually different. Thus the meagre sets of words eventually
different from $x_\xi$, for $\xi<\omega_1$, still cover the product.
It is a Cantor space, so $\operatorname{cov}(\mathcal M)=\aleph_1$.

## A splitting family

Put $F_\xi=\{n\ge1:r(n,x_\xi(n))=1\}$. Fix a name $G$ forced to be
an infinite subset of the positive integers. We show that for all
but countably many $\xi$ the probability that $F_\xi$ splits $G$ is one.

Otherwise there is an uncountable set of indices, a bit $b$ and a
threshold $N_0$ such that for each of those indices the event
$$
 D_\xi=\{\text{for every }n\in G\text{ above }N_0,\quad r(n,x_\xi(n))=b\}
$$
has positive probability. By clopen approximation each such event
has relative measure greater than $15/16$ in some nonempty clopen
set. Thin to one common such set $E$, so
$\Pr(E\setminus D_\xi)<\Pr(E)/16$ throughout.

For $1\le N\le n$ put
$$
 A_{N,n}=E\cap\{n=\min(G\cap[N,\infty))\},\qquad
 p_{N,n}=\Pr(A_{N,n}).
$$
List a column $i<m_n$ if for some $1\le N\le n$, writing $p=p_{N,n}$,
$$
 p\ge 1/n^2 \quad\text{and}\quad
 \left|\Pr(A_{N,n}\cap\{r(n,i)=b\})-p/2\right|\ge p/4.
$$
For fixed $N,n$ the signs $2\mathbf 1_{\{r(n,i)=b\}}-1$ are
orthonormal as $i$ varies. Each listed for this pair has absolute
inner product at least $p/2$ with $\mathbf 1_{A_{N,n}}$. By Bessel's
inequality there are at most $4/p\le4n^2$ such columns.
The union over $N$ has size at most $4n^3$.

Choose a retained $\xi$ eventually avoiding the lists. Take $N>N_0$
past the exceptions, large enough that $\sum_{n\ge N}1/n^2<\Pr(E)/2$.
The events $A_{N,n}$ for $n\ge N$ partition $E$ modulo null sets.
Those with $p_{N,n}\ge1/n^2$ have total measure more than $\Pr(E)/2$.
On each of them the conditional probability of the bit opposite to
$b$ at column $x_\xi(n)$ is greater than $1/4$. Hence
$\Pr(E\setminus D_\xi)>\Pr(E)/8$, a contradiction.

This proves $\mathfrak s=\aleph_1$. It gives $\mathfrak t=\aleph_1$
directly as well. At step $\xi$ take an infinite pseudointersection
of the countably many earlier tower terms and restrict it to an
infinite subset on one side of $F_\xi$. We may thin further to make
the descent strict modulo finite. No $F_\xi$ could split a
pseudointersection of the whole tower.

## The $Q$-set

Fix a name for a subset of $X$. For each $x\in X$ approximate its
membership event by clopen sets $E_{x,n}$ with errors in measure
at most $2^{-n}$. For each $n$ the function on $X$ giving the
integer code of $E_{x,n}$ is a pointwise limit of continuous
integer-valued functions on the ambient product. Indeed each fibre
is relatively $F_\sigma$. List all the closed pieces for all the
fibres with their integer labels. At length $k$ use the label of
the earliest of the first $k$ pieces meeting the prefix cylinder,
with a default if necessary. At $x$ these labels stabilize, since
the finitely many pieces before the first one containing $x$
eventually miss that cylinder.

For each $x$ we have a function of $n$ giving the lengths needed
for stabilization. Take a single eventual upper bound, using
$|X|=\aleph_1<\mathfrak b$ in the ground model. The resulting
continuous functions $f_n$ read the codes correctly at each $x$
for all sufficiently large $n$ depending on $x$. Write $E(k)$ for
the clopen set with code $k$. Then membership of $x$ in the new
subset is equivalent to
$$
 r\in E(f_n(x))\qquad\text{eventually}.
$$
For each old $x$ this equivalence has Boolean value one by summability
of the errors. Thus the universal assertion over the old set $X$
has Boolean value one. This uses a meet of units in the measure
algebra. For fixed $r$ the eventual test is $F_\sigma$ in $x$.
Applying this also to the complement proves that $X$ is still a
$Q$-set.

## Remaining values

The random algebra is bounding, since one may bound the $n$th
integer of a name outside a set of measure at most $2^{-n}$.
Thus $\mathfrak b$ stays above $\aleph_1$, by bounding each of
$\aleph_1$ names and then taking a common ground bound. Ground
strong measure zero sets remain so by taking an old eventual bound
on each new speed and using infinitely many hits. The algebra is ccc
of size at most $\mathfrak c$, so counting names leaves the continuum
at $\aleph_2$. The $Q$-set gives $2^{\aleph_1}=\mathfrak c$.

Finally the algebra is Knaster. Among uncountably many positive events,
uncountably many have relative measure greater than $1/2$ on a common
nonempty clopen set, by the same approximation argument. They are
pairwise compatible. The product with the old Souslin tree therefore
remains ccc, so that tree is preserved. The other deductions in
[the computation of the thirteen values](README.md#the-other-entries-of-the-thirteen-property-assignment)
give exactly 6 $Q$ T.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
