---
value: true
status: lean
lean: instance
---
We show that every basic open set $\widehat F$ is closed. It suffices to
find, at each point outside it, a basic neighbourhood with trace disjoint
from $F$. Enlarging disjoint traces preserves disjointness since any two
tails of the same row meet.

*At a word $d\notin F$.* If $F$ is a cylinder, use the cylinder about
$d$ of the same length. If $F=V_{r,j}$ and $r$ splits at $k$, then
$[d]_{k+1}$ meets at most one cell $C_{r,n}$ with $n\ge j$.
Such a cell is a cylinder missing $d$, so increasing the length about
$d$ if necessary avoids that cell as well.

*At an added point $p_s\notin\widehat F$.* Let $s$ split at $k$.
First suppose $F$ is a cylinder. If its length is at most $k$, it contains
either all cells of $s$ or none, by the common prefix. The first alternative
would put $p_s$ in $\widehat F$. If its length exceeds $k$, it meets at most
one cell of $s$. In either case a tail of $s$ misses $F$.

Now suppose $F=V_{r,j}$. Necessarily $r\ne s$, so there are disjoint tails
$V_{s,a}$ and $V_{r,b}$. The part of $F$ outside $V_{r,b}$ is covered by
the finitely many cylinders $C_{r,n}$ with $j\le n<b$. None of their
enlargements contains $p_s$. By the cylinder case a sufficiently late tail
of $s$ avoids them all and lies in $V_{s,a}$, as required. $\blacksquare$
