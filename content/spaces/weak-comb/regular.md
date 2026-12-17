---
value: true
status: lean
lean: instance
---
Let $U$ be an open neighbourhood of $x$. We construct a continuous
function to $[0,1]$ vanishing at $x$ and equal to $1$ outside $U$.
If $x$ is off the spine, choose such a function on its line that also
takes value $1$ at the attachment point and extend it by $1$ elsewhere.

For $x$ on the spine, choose a function $g$ on the spine with the required
values. On any line attached outside $U$, extend by $1$. On a line $L_n$
attached inside $U$, take the maximum of $g(a_n)$ and a continuous function
to $[0,1]$ which vanishes at the attachment point and equals $1$ on
$L_n\setminus U$. The definitions agree at the attachment points and are
continuous on every line. $\blacksquare$
