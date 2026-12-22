---
value: true
status: lean
lean: TopologyByExample.Alpha.branch_three
---
Write $B_f$ for the branch of prefixes of the infinite binary string $f$.
An infinite set converges to $x$ exactly when it meets each branch missing
$x$ in a finite set. Indeed, every proper closed set missing $x$ is a
finite union of such branches and singletons.

Let $S_n$ be countably infinite sets converging to $x$. Extend each finite
word $w$ by zeros to an infinite string $e(w)$. Choose an infinite string
$b$ such that, for each $j$, there are infinitely many indices $n$ for which
infinitely many words $w$ in $S_n$ have $e(w)$ agreeing with $b$ in
the first $j$ positions. Start with the empty prefix. For each such
index at least one of the two next bits retains infinitely many words.
One bit therefore works for infinitely many indices.

For every $j$ choose $n_j>j$ and let $A_j$ be the infinite set of such
words in $S_{n_j}$, deleting the words on $B_b$ if $x\notin B_b$.
This deletion costs only finitely many words by convergence. Then
$A=\bigcup_j A_j$ is countably infinite and meets $S_{n_j}$ infinitely
for unboundedly many indices $n_j$.

Consider any branch $B_f$ missing $x$. If $f=b$, it is disjoint from $A$.
Otherwise choose a position $k$ where $f$ and $b$ differ, numbering from
zero. For $j>k$, every word in $A_j\cap B_f$ has length at most $k$,
so all these intersections together are finite. For $j\le k$ each
intersection is finite by convergence of $S_{n_j}$. Thus $A$ converges
to $x$. $\blacksquare$
