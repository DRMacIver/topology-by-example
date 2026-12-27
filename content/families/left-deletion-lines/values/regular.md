---
property: regular
value: true
when: [enlargement]
status: lean
lean: TopologyByExample.LeftDeletion.regular
lean_proof: 'TopologyByExample.LeftDeletion.regular h_enlargement'
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.1, pp. 867–868'
    note: 'The argument for the dyadic example.'
---
Assume each allowed deletion has a small open enlargement.
Given $U\setminus F$ basic at $x$, take an ordinary open $V$
containing $x$ with ordinary closure in $U$. Take a small ordinary
open $O\subseteq(-\infty,x)$ containing $F$.

In the ordinary metric space $(-\infty,x)$ the set $F$ is closed.
By normality take a relatively closed $G$ inside $O$ with $F$ in
the relative interior of $G$. Then $G$ is small at $x$, and
$G\cup\{x\}$ is closed in the ordinary line, so $V\setminus G$ is
a basic neighbourhood at $x$. Its closure in the refinement lies in
the ordinary closure of $V$ and misses $F$, since every point of $F$
has an ordinary open neighbourhood inside $G$. This gives the
required shrinkage. $\blacksquare$
