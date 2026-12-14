---
value: true
status: lean
lean: instance
---
Let $C$ be a countable closed set and $K$ a closed set disjoint from it. Let $U$ be the union of
$C$ and the complete words outside $K$ having a decoded word in $C$. We show that $U$ and its
complement are open; then they are disjoint open sets containing $C$ and $K$ respectively. Complete
words are isolated, so only incomplete points need a neighbourhood.

*$U$ is open.* An incomplete point $x$ of $U$ lies in $C$, so it has a basic neighbourhood missing
$K$. Every complete word in that neighbourhood has $x$ among its decoded words, so it lies in $U$.

*The complement of $U$ is open.* An incomplete point $x$ outside $U$ lies outside $C$, so it has a
basic neighbourhood, with excluded set $E$, missing $C$. Replacing $E$ by $E \cup C$, which is
countable and does not contain $x$, gives a smaller basic neighbourhood whose complete words have
no decoded word in $C$, so it misses $U$. $\blacksquare$
