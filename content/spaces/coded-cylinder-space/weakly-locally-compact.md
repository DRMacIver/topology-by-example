---
value: false
status: lean
lean: TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
---
Suppose $K$ is a compact neighbourhood of the empty word $e$.
Choose a path $p$ with $K=K_p$. The set $A=\{s:p\in S_s\}$ is closed.
Indeed, if $p\notin S_s$, some cylinder around $p$ misses the closed
support $S_s$. Its complement is clopen, so restricting supports to
that complement gives a neighbourhood of $s$ missing $A$.

Now $K\cap A$ is compact and contains $e$. Heights must attain a maximum
there, since strict lower height rays are open. Otherwise the rays with
bounds equal to heights attained on $K\cap A$ would cover it with no
finite subcover. Let $s$ attain the maximum $a=h(s)$.

There are $b>a$ and $N$ such that $(a,b)$ is full for $p$ from $N$.
For $s\ne e$ this follows from $p\in S_s$ and $s\in K_p$, using the
second support condition. If $s=e$, take $B(U,b,F)\subseteq K$
containing $e$. Then $U=P$ since $S_e=P$. Take $N$ greater than all
lengths in $F$.

Choose rational $q$ strictly between $a$ and $b$ and a positive
$n\ge N$ labelled $(q,b,N)$. Fullness of $(a,b)$ puts $p|n$ in $K_p$.
Fullness of $(q,b)$ puts $p$ in $S_{p|n}$. Thus $p|n\in K\cap A$
has height $q>a$, a contradiction. $\blacksquare$
