---
value: true
status: lean
lean: instance
---
We prove that every open set is $F_\sigma$. Each $H_\alpha$ is the
union of the countably many closed sets $K_t$ at level $\alpha$.
For $t$ at that level,
$$
X\setminus K_t=(X\setminus H_\alpha)\cup
  \bigcup_{s\in T_\alpha\setminus\{t\}} K_s.
$$
Hence every finite intersection of subbasic open sets is $F_\sigma$.

*An open set containing a tail.* Suppose $H_\alpha\subseteq U$.
Below this height only countably many requirements matter. Indeed, if
a basic open set meets $X\setminus H_\alpha$, every level it requires
a chain to reach is below $\alpha$. Discarding any requirements to
omit nodes above $\alpha$ adds only chains already in $H_\alpha$.
Consequently $U$ is the union of $H_\alpha$ and countably many basic
open sets, and is $F_\sigma$.

*Unions with a bound on the number of requirements.* For a set
$U$, let $U_n$ be the union of all basic sets contained in $U$ that
use at most $n$ requirements. We show by induction on $n$ that $U_n$
is $F_\sigma$ for every $U$. For $n=0$ it is empty or the whole
space. At the next step we can assume that $U_{n+1}$ contains no
$H_\alpha$.

The sets $H_\alpha\setminus U_{n+1}$ are nested and nonempty. Take an
[ultrafilter](../../glossary/filter-and-ultrafilter.md) containing all
of them and form the chain $C$ as in the
[compactness proof](compact.md). Each basic set used in $U_{n+1}$
must require the omission of some $t\in C$. Otherwise all its
requirements would belong to the ultrafilter, which contains the
complement of $U_{n+1}$. Thus
$$
U_{n+1}=\bigcup_{t\in C}\bigl[(X\setminus K_t)\cap (U\cup K_t)_n\bigr].
$$
Here the subscript on the right has the same meaning for the set
$U\cup K_t$, which need not be open. We may use the induction hypothesis for arbitrary
subsets $U$, since each $U_n$ is open. Dropping the requirement to
omit $t$ proves one inclusion, and restoring it proves the other.
The union is countable, so the induction gives the result.

Finally, if $U$ is open, then $U=\bigcup_{n<\omega}U_n$. $\blacksquare$
