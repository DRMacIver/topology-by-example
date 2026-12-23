---
property: sequentially-compact
value: true
status: lean
lean: TopologyByExample.HiddenValues.Single.seqCompactSpace
---
The space $Y$ is [sequentially compact](../../../spaces/franklin-rajagopalan-space/sequentially-compact.md). So $Y^*$ is sequentially compact, since every sequence in $Y^*$ has a constant subsequence with value $\infty$ or a subsequence in $Y$. A sequence in $Y^*$ that converges to $\infty$ is equal to $\infty$ from some index on. Otherwise it would have a subsequence in $Y$ that converges in $Y$ and also converges to $\infty$.

Let $(x^n)$ be a sequence in $X$. [Countable powers of sequentially compact spaces are sequentially compact](../../../theorems/countable-power-sequentially-compact.md), so we may pass to a subsequence that converges to some $y$ in the countable power of $Y^*$. If $y_k=\infty$, then $x^n_k=\infty$ for almost all $n$. So $y_k=\infty$ holds for at most one index $k$, and $y\in X$. If there is such an index $k$, then $\ell(x^n)=e_{m_k}=\ell(y)$ for almost all $n$. Otherwise $\ell(y)=\bot$. So in both cases $\ell(y)\le\ell(x^n)$ for almost all $n$. By the theorem on [sequentially compact layered topologies](../../../theorems/layered-topology-sequentially-compact.md) the space is sequentially compact. $\blacksquare$
