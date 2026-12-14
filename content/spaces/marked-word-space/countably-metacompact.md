---
value: false
status: lean
lean: TopologyByExample.MarkedWordSpace.not_countablyMetacompactSpace
---
We use the [characterisation](../../theorems/countably-metacompact-decreasing-closed-sets.md) of
countable metacompactness by decreasing sequences: in a countably metacompact space, every
decreasing sequence $F_0 \supseteq F_1 \supseteq \cdots$ of closed sets with empty intersection
has open sets $U_n \supseteq F_n$ with empty intersection. We find such a sequence for which no
choice of open $U_n \supseteq F_n$ has empty intersection.

*The closed sets.* Let $F_n$ be the set of incomplete words containing markers of every tag
below $n$. Each $F_n$ is closed: a point outside it is either complete, hence isolated, or has the
basic neighbourhood with $k = 0$ and $E = \emptyset$, whose other points are complete. The sets
decrease, and their intersection is empty, since an incomplete word missing the tag $n$ is not in
$F_{n+1}$.

*The neighbourhoods.* Suppose $U_n \supseteq F_n$ are open. An incomplete word $x$ lies in $F_n$
for the first tag $n$ missing from $x$, so it has a basic neighbourhood inside that $U_n$; let
$L(x)$ and $E(x)$ be its prefix length and its countable excluded set, with $x \notin E(x)$.

*Room to choose.* The cardinal $\kappa = \aleph_\omega$ has countable cofinality, so
$\kappa < \kappa^{\aleph_0}$ by König's theorem. Call a letter *plain* if it is not a marker; the
letters $(0, \alpha)$ are plain. For a finite word $q$, the words that begin with $q$ and are
plain after $q$ number $\kappa^{\aleph_0} > \kappa$, while there are only $\kappa$ finite words.
Call words $x$ and $y$ *compatible* if $x \notin E(y)$ and $y \notin E(x)$. For a set $R$ of more
than $\kappa$ words, call $z$ *bad for $R$* if $z \notin E(y)$ for at most $\kappa$ members $y$ of
$R$. Only countably many words are bad for $R$: given $\aleph_1$ of them, at most
$\kappa \cdot \aleph_1 = \kappa$ members $y$ of $R$ fail to have all of them in $E(y)$, so some
$y \in R$ has $\aleph_1$ words in the countable set $E(y)$.

*The construction.* We choose words $x_0, x_1, \ldots$ and finite words $q_0, q_1, \ldots$, each
extending the last, with $q_0$ empty. For a finite word $q$, let $R_n(q)$ be the set of words that
begin with $q$, are plain after $q$, and are compatible with each of $x_0, \ldots, x_{n-1}$. We
keep the invariant that $R_n(q)$ has more than $\kappa$ members for every $q$; for $n = 0$ this was
shown above. At stage $n$, the words bad for some $R_n(q)$ form a union of at most $\kappa$
countable sets, so some $x_n \in R_n(q_n)$ is bad for none of them. Then for each $q$ more than
$\kappa$ members $y$ of $R_n(q)$ satisfy $x_n \notin E(y)$, and removing those in the countable set
$E(x_n)$ leaves more than $\kappa$ members of $R_{n+1}(q)$. Write $n = \langle i, j \rangle$; then
$i \le n$, so $x_i$ is already chosen. Let $k_n$ be the larger of $L(x_n)$ and the length of
$q_n$, and let $q_{n+1}$ be the first $k_n$ letters of $x_n$ followed by the marker with tag $n$
whose payload is the $j$-th letter of $x_i$. By induction, the markers in $q_n$ have exactly the
tags below $n$, each once.

*The complete word.* The lengths $k_n$ increase strictly, so the $q_n$ define an infinite word
$d$. Each $x_n$ begins with $q_n$ and is plain after $q_n$, so the tags of its markers are exactly
those below $n$: $x_n$ is incomplete and its first missing
tag is $n$. The first marker in $d$ with tag $n$ is the one at position $k_n$, since $d$ agrees
with $x_n$ before it. So $d$ is complete and its $i$-th decoded word is $x_i$. Moreover $d$ agrees
with $x_n$ on its first $L(x_n)$ letters, has $x_n$ among its decoded words, and has no decoded
word in $E(x_n)$, because the $x_i$ are pairwise compatible (each $x_n$ lies in $R_n(q_n)$) and $x_n \notin E(x_n)$. So $d$ lies in
the chosen basic neighbourhood of $x_n$, hence in $U_n$, for every $n$, and the $U_n$ do not have
empty intersection. $\blacksquare$
