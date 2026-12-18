---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_sigmaConnected
---
Define $f\colon X\to\mathbb N$ by $f(\alpha,n)=n$ on $A=\omega_1\times\mathbb N$ and $f=0$ on $D$. The set
$\{f\ne n\}$ is open for every $n$: it consists of the points $(\beta,m)$ of $A$ with $m\ne n$, together with $D$
when $n\ne0$. Its trace on $D$ is $D$ or empty, hence open in $D$, and its trace on $A$ contains the tail
$\omega_1\times\{m:m>n\}$, so belongs to $\mathcal F$. Thus the fibres of $f$ are closed. They form a countable
partition of $X$ into closed sets, and $f(0,0)=0\ne1=f(0,1)$, so at least two of the fibres are nonempty. Hence
$X$ is not $\sigma$-connected. $\blacksquare$
