---
value: true
status: lean
lean: TopologyByExample.LambdaPrimeFan.strict_space
---
Let $x$ belong to the closure of each $A_n$. An isolated $x$ belongs
to every $A_n$, so suppose $x=v$.

Each $A_n$ contains an admissible sequence. If it contains $v$, take the
constant sequence. Otherwise its complement contains $v$ and is not
open, so some admissible sequence visits $A_n$ infinitely often. Keep
just those terms. By compactness of Cantor space, pass in row $n$ to a
further subsequence whose centres converge to some $b_n$.

Put $C=\{b_n:n\in\mathbb N\}$. By the
[$\lambda'$ condition](../../theorems/uncountable-lambda-prime-set.md),
countably many closed sets $K_j$ disjoint from $C$ cover $H\setminus C$.
In row $n$, the balls eventually miss each fixed $K_j$, since the centres
tend to $b_n\notin K_j$ and the radii tend to zero. They also eventually
miss each fixed member of $H$ by admissibility.

Choose a term $p_n$ in row $n$ with radius less than $1/(n+1)$ whose ball
misses $K_0,\ldots,K_n$ and every point of $H\cap\{b_0,\ldots,b_n\}$.
Then $p_n\in A_n$ and every member of $H$ is eventually missed. The
sequence $(p_n)$ is admissible and hence converges to $v$. $\blacksquare$
