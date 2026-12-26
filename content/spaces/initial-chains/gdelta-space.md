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
Hence every subbasic open set is $F_\sigma$. A *basic set* is an
intersection of finitely many subbasic open sets, which we call its
*requirements*. Every basic set is $F_\sigma$.

*An open set containing some $H_\alpha$.* Let $U$ be open with $H_\alpha\subseteq U$.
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
space. Suppose the result holds for $n$. Since $U_{n+1}$ is open, the
previous case lets us assume that it contains no $H_\alpha$.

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
$U\cup K_t$, which need not be open. Dropping the requirement to
omit $t$ proves one inclusion, and restoring it proves the other.
The induction hypothesis applies to every subset of $X$, so each
$(U\cup K_t)_n$ is $F_\sigma$, as is $X\setminus K_t$. The chain $C$ is
countable, so $U_{n+1}$ is $F_\sigma$.

Finally, if $U$ is open, then $U=\bigcup_{n<\omega}U_n$. $\blacksquare$
