# Coding a subset of a $Q$-set

We give an ideal on a countable alphabet for use in the
[ultrafilter construction](guides.md). Its quantitative form is needed
when we also keep a small splitting family. Throughout, we have the
sequence $X$, growth rates $m_j$ and localization on $U$ from
[the initial construction](vertices.md), with the covering lists in
the original ground model.

## Finite tables

Let $I$ be the disjoint union of blocks $I_j$ of $m_j$ letters. At each
letter $s\in I_j$ there are $m_j$ signs $\sigma_p(s)$, $p<m_j$.
Write $\chi_A(s)=\prod_{p\in A}\sigma_p(s)$, including
$\chi_\varnothing=1$. Fix the tables in the ground model so that at
all sufficiently large $j$
$$
 \left|\mathbb E_{I_j}\chi_A\right|\le m_j^{-1/4}
 \qquad(0<|A|\le j).
$$
This is possible by choosing independent fair signs. The probability
of failure is at most
$2(j+1)m_j^j\exp(-\sqrt{m_j}/2)$, by the exponential bound for the
mean of independent signs and a union bound.

Fix $Y\subseteq\omega_1$ in the present universe. Write $B_\xi$
for the letters of any block $j$ on which the sign in column $x_\xi(j)$
equals $+1$ for $\xi\in Y$ and $-1$ otherwise. Write $B_F$ for the
intersection over a finite $F\subseteq\omega_1$.

If all fan ultrafilters contain all $B_\xi$, along the generic branch
each given sign prescription holds eventually. The blocks tend to
infinity since they are finite. For a word $x\in\prod_j m_j$, the test
that the signs read along this branch at its columns are eventually
positive is $F_\sigma$. Each individual test is clopen. The eventually
negative test is $F_\sigma$ as well. Thus on $X$ both the desired set
and its complement will be relatively $F_\sigma$. We can regard $X$
as a set of reals by the usual embedding of this product of finite
sets in Cantor space.

## Largeness

Call $V\subseteq I$ **large** if for some rational $0<d\le 1/4$ and
positive integer $c$ there are witnesses of arbitrarily high order
$n$. A witness is a block $j\ge n$, a probability $\mu$ on
$V\cap I_j$ and $E\subseteq m_j$ of size at most $c m_j^{1/4}$ such that
$$
 \tag{2}
 \left|\mu(\chi_A)\right|\le m_j^{-d}
 \qquad(\varnothing\ne A\subseteq m_j\setminus E,\quad |A|\le n).
$$
Here $\mu(g)$ denotes the integral. This is Borel in $V$ and the
witnesses can be selected Borelly. For fixed $j,n,d,c$ we have finite
input data and finitely many linear feasibility problems with algebraic
coefficients. Fix a canonical choice in each feasible case, for example
the first exceptional set and lexicographically least vector of weights.
One can select sequences of witnesses with increasing blocks and orders
for fixed $d,c$ by countable searches. These tests are absolute for
the transitive models used below.

Two estimates will be useful.

**Conditioning.** From order $2n$ one can condition on any event $W$
of measure $a\ge m_j^{-d/10}$, retaining order $n$ with exponent
$d/8$ and constant $c+1$ for large $j$. Indeed any $N$ distinct
characters of order at most $n$ off $E$, possibly including the
constant, have pairwise inner products of absolute value at most
$m_j^{-d}$, by taking symmetric differences. Thus
$$
 \tag{3}
 \sum_A|\mu(g\chi_A)|^2\le(1+Nm_j^{-d})\mu(|g|^2)
$$
by the row sum bound on the Gram matrix. Apply this to $g=1_W$ and
all $N$ nonconstant characters with
$|\mu(g\chi_A)|>a m_j^{-d/8}$. Then
$$
 N a^2 m_j^{-d/4}\le (1+Nm_j^{-d})a,\qquad
 N\le 2a^{-1}m_j^{d/4}
$$
for large $j$. Add all their coordinates to $E$. This costs at most
$nN\le m_j^{1/4}$, since $n\le j$ and $d\le 1/4$.
In particular a finite union of sets which are not large cannot
be large, by taking a part of maximal mass along a subsequence.
Even a partition of a block into $m_j^{o(1)}$ parts admits the same
conditioning on a largest part.

**Thinning.** For any fixed rational $\tau>0$, on a sufficiently late
witnessing block we can retain (2) with the same $n,E$, exponent
$\min(d/2,\tau/8)$, and support of size at most $m_j^\tau$. Draw
$\lfloor m_j^\tau\rfloor$ independent samples with law $\mu$. The
probability that the empirical mean of any one character differs by
more than $m_j^{-\tau/4}$ is at most
$2\exp(-\lfloor m_j^\tau\rfloor m_j^{-\tau/2}/2)$. The union bound
over at most $(j+1)m_j^j$ characters suffices. These choices too can
be made by fixed finite searches.

Call $V$ **positive** if $V\cap B_F$ is large for every finite $F$.
The sets failing this test form an ideal by taking a common finite
$F$ and using the finite union assertion. Adding any finite number
of prescriptions to a positive set preserves positivity. The full
alphabet is positive. In fact if the $|F|$ columns are distinct and
avoid $E$, with $n\ge |F|$, expansion of the product of the factors
$(1\pm\sigma_p)/2$ yields
$$
 \tag{4}
 \mu(B_F)\ge 2^{-|F|}-m_j^{-d}.
$$
Apply conditioning to the original uniform witnesses with $E$ empty,
using eventual distinctness. The ultrafilter on the quotient pulls
back to a free ultrafilter containing all $B_\xi$.

## Reducing to countably many prescriptions

For any Borel family $V(u)$ and fixed finite $F$, on the Borel set of
parameters where $V(u)\cap B_F$ is large take a canonical witnessing
sequence. Let $E_j(u)$ be its exceptional sets, using the empty set off
the selected blocks or for the other parameters. Truncate to empty also
if $|E_j(u)|>j m_j^{1/4}$, which affects at most finitely many terms
for each $u$. Localize these finite set codes on the entire parameter
power at width $\lfloor m_j^{1/8}\rfloor$. Their unions have size at
most $j m_j^{3/8}\le\sqrt{m_j}$ eventually. Thus, outside one countable
set of indices $\xi$, for **every** $u$ the column $x_\xi(j)$ eventually
avoids $E_j(u)$. There is no requirement of a common threshold in $u$.

Starting with the empty set, close a countable set of indices under
these exceptions for each finite subset of the indices so far, in
$\omega$ rounds. Call the result $D$. For a proposed finite set of
prescriptions use first just $F$, the part in $D$. If largeness holds
there, the other columns avoid the exceptional sets eventually and are
eventually pairwise distinct. By (4) and conditioning, largeness holds
for the whole set of prescriptions. Hence positivity is equivalent
to testing the countably many finite $F\subseteq D$. This proves
Borelness for the filter problem. The same argument applies to a
countable list of Borel choices of witnessing sequences for each $F$.

## The list request

It remains to justify [(1) in the ultrafilter construction](guides.md#a-list-that-works-for-every-parameter).
Use its notation, with $k$ the index of the answers and $j$ that of
a block of letters. After imposing previous requests and equalities
through $k<c_q$, intersect also with an arbitrary $B_F$. This set is
large for each parameter tuple and $q$. Its witnessing exponent $d$
need not be bounded away from zero as $q$ increases. We will use
infinitely many blocks for each $q$.

Fix a finite pattern of requests and a finite $F$. For every $q$
choose Borelly witnessing blocks $j\ge c_q$ of increasing orders at
fixed $d,c$, which may depend on the parameters, $F$ and $q$.
On block $j$ partition by the vector of all requested answers at
$k<j$. The number of alternatives is $m_j^{o(1)}$ by the growth
convention. Condition on a largest part and thin to support of size
at most $m_j^{\epsilon/8}$. The new witnesses still have increasing
orders after selection and a fixed positive exponent.

The common answers through $j-1$ give one vector per selected block.
Pad the vectors past their ends and choose a cluster point. This can
be done Borelly by successively selecting the first value with
infinitely many occurrences on the remaining indices. Thin to a
subsequence $j_l$ on which the answers agree with the cluster point
for every $k\le j_{l-1}$, for $l>0$. At any $k$, among $j_l>k$
only the first such block can contribute answers differing from the
cluster point. The blocks $j_l\le k$ together use at most
$(k+1)m_k^{\epsilon/8}$ letters.

For a given $k$ consider *all* these answers on the retained supports
for the $q$ with $c_q\le k$. The number of such $q$ is eventually
at most $m_k^{\epsilon/8}$. Thus the distinct answers fit into a
vector of length $\lfloor m_k^{\epsilon/3}\rfloor$ eventually for
the given pattern. Use the increasing list of values, padded or
truncated to fit. This is Borel with an alphabet within the growth
convention. Before making any final choice of lists, perform the
countable closure under exceptional indices of the preceding section
using the **retained** sequences for all $q$ and patterns.

For each pattern and each finite $F$ from this closure localize the
vector with width $\lfloor m_k^{\epsilon/4}\rfloor$, take all the
projections, and combine the countably many lists by a slowly growing
initial segment as in the proof of (1). Once again for each parameter
tuple all the recorded answers are covered at sufficiently large $k$.
Choose one $q$ with $c_q$ past that threshold. On every retained
support for this $q$ the entire request holds, by equality at all
earlier $k$. This gives largeness at this one fixed exponent. Any
additional finite prescriptions outside the closure can be imposed
along this sequence by (4) and conditioning. This proves positivity
of each finite meet. The construction of the guides therefore works
also on this alphabet.

The [extra constraints for a small splitting number](signs.md) use
the same ideal and estimates.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
