---
value: false
status: lean
lean: TopologyByExample.NovakSpace.not_normalSpace
---
Use the notation $X=D\cup P$ and $f$ from the definition; closures are taken in
$\beta\mathbb N$. Write
$\widehat E=\{u\in\beta\mathbb N:E\in u\}$ for $E\subseteq\mathbb N$; these sets
are open and closed in $\beta\mathbb N$, and those with $E\in u$ form a
neighbourhood base at $u$. For a map $\pi:\mathbb N\to\mathbb N$ and
$u\in\beta\mathbb N$, the family
$\pi(u)=\{B\subseteq\mathbb N:\pi^{-1}(B)\in u\}$ is again an ultrafilter.

Three facts from the construction are used.

- *Every countably infinite set $B\subseteq\beta\mathbb N$ has a point of $P$ in
  $\overline B\setminus B$*: $B$ is some $B_\alpha$, and
  $p_\alpha\in\overline{B_\alpha}\setminus B_\alpha$.
- *No point of $P$ is principal*, since each $p_\alpha$ is chosen outside $D$.
- *$P$ and $f(P)$ are disjoint.* For $\beta<\alpha$ the choice of $p_\alpha$ gives
  $p_\alpha\ne f(p_\beta)$ and, since $f$ is an involution,
  $f(p_\alpha)\ne p_\beta$; and $f(p_\alpha)\ne p_\alpha$, since $f$ has no fixed
  points.

Also, $f$ maps $D$ onto $D$, since it extends a permutation of $\mathbb N$.

We show that $X$ is not normal.

*Step 1: a countable set $C\subseteq P$.* Fix a map $\pi:\mathbb N\to\mathbb N$
whose fibres $N_n=\pi^{-1}(n)$ are all infinite. For each $n$ the set of principal
ultrafilters $\hat k$, $k\in N_n$, is countably infinite, so its closure contains a
point $c_n\in P$. That closure lies in the closed set $\widehat{N_n}$, so
$N_n\in c_n$. The fibres are disjoint, so the points $c_n$ are distinct. Let
$C=\{c_n:n\in\mathbb N\}$.

*Step 2: a limit point of $C$ outside $X$.* The set $f(C)$ is countably infinite,
so some $p\in P$ lies in $\overline{f(C)}\setminus f(C)$. Let $q=f(p)$. Since $f$
is a homeomorphism and an involution, $q\in\overline C\setminus C$. Since
$p\notin D$ (no point of $P$ is principal) and $f(D)=D$, we have $q\notin D$.
Also $q\notin P$, since $q\in f(P)$ and $P\cap f(P)$ is empty. So $q\notin X$.

*Step 3: a point of $\overline C$ is determined by its image under $\pi$.* For
$E\subseteq\mathbb N$ let $M_E=\{n:E\in c_n\}$ and
$$W_E=\big(E\cap\pi^{-1}(M_E)\big)\cup\big(\pi^{-1}(\mathbb N\setminus M_E)\setminus E\big).$$
Every $c_n$ contains $W_E$: if $n\in M_E$, then $E\cap N_n\in c_n$ and
$E\cap N_n\subseteq W_E$; otherwise $N_n\setminus E\in c_n$ and
$N_n\setminus E\subseteq W_E$. So $C\subseteq\widehat{W_E}$, and since this set is
closed, $W_E\in y$ for every $y\in\overline C$. Now
$E\cap W_E\subseteq\pi^{-1}(M_E)$ and $W_E\cap\pi^{-1}(M_E)\subseteq E$, so for
$y\in\overline C$,
$$E\in y\iff\pi^{-1}(M_E)\in y\iff M_E\in\pi(y).$$
Hence two points of $\overline C$ with the same image under $\pi$ are equal.

Let $\mathcal U=\pi(q)$ and $F=\{y\in\beta\mathbb N:\pi(y)=\mathcal U\}$. An
ultrafilter containing another is equal to it, so
$F=\bigcap_{B\in\mathcal U}\widehat{\pi^{-1}(B)}$, and $F$ is closed. By Step 3,
$\overline C\cap F=\{q\}$, and $M_E\in\mathcal U$ for every $E\in q$.

*Step 4: $q$ lies in the closure of $P\cap F$.* Let $E\in q$; we find a point of
$P\cap F\cap\widehat E$. For $n\in M_E$ the set $E\cap N_n$ belongs to $c_n$, which
is not principal, so $E\cap N_n$ is infinite. Split it into pairwise disjoint
infinite sets $E_n^k$, $k\in\mathbb N$, and let
$Y_k=\bigcup_{n\in M_E}E_n^k\subseteq E$. For each $k$ the family consisting of
$Y_k$, the sets $\pi^{-1}(B)$ for $B\in\mathcal U$, and the cofinite subsets of
$\mathbb N$ has the finite intersection property. Finitely many sets
$\pi^{-1}(B)$ with $B\in\mathcal U$ intersect in another such set, and finitely
many cofinite sets in a cofinite set, so it suffices that $Y_k\cap\pi^{-1}(B)$ is
infinite for each $B\in\mathcal U$. This holds because $B\cap M_E$ belongs to
$\mathcal U$, so it contains some $n$, and then $Y_k\cap\pi^{-1}(B)$ contains the
infinite set $E_n^k$. Let $y_k$ be an
ultrafilter containing this family. Then $y_k$ is not principal, and
$\pi(y_k)\supseteq\mathcal U$, so $\pi(y_k)=\mathcal U$ and $y_k\in F$; also
$y_k\in\widehat E$. The sets $Y_k$ are pairwise disjoint, so the points $y_k$ are
distinct. Some point of $P$ lies in the closure of $\{y_k:k\in\mathbb N\}$, which
is contained in the closed set $F\cap\widehat E$. Since the sets $\widehat E$ with
$E\in q$ form a neighbourhood base at $q$, this shows that $q\in\overline{P\cap F}$.

*Step 5: the contradiction.* Let $A_0=X\cap\overline C$ and $A_1=X\cap F$. Both are
closed in $X$, and they are disjoint, since $\overline C\cap F=\{q\}$ and
$q\notin X$. Suppose that $X$ is normal. By
[Urysohn's lemma](../../theorems/urysohns-lemma.md) there is a continuous
$h:X\to[0,1]$ with $h=0$ on $A_0$ and $h=1$ on $A_1$. Since
[every map from $\mathbb N$ to a compact Hausdorff space extends continuously over $\beta\mathbb N$](../stone-cech-naturals/results/universal-property.md),
there is a continuous $H:\beta\mathbb N\to[0,1]$ with $H(\hat n)=h(\hat n)$ for
every $n$. The maps $H$ and $h$ agree on $D$, which is dense in $X$ (every nonempty
$\widehat E$ contains $\hat n$ for each $n\in E$), so $H=h$ on $X$. Now $H=0$ on
$C\subseteq A_0$ and $q\in\overline C$, so $H(q)=0$; and $H=1$ on $P\cap F\subseteq A_1$
and $q\in\overline{P\cap F}$, so $H(q)=1$. This is a contradiction.
$\blacksquare$
