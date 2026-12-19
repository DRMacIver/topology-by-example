---
value: false
status: lean
lean: TopologyByExample.LiphamPort.PortCorkscrew.not_firstCountableTopology
---
## Proof

The base $B$, the Tychonoff corkscrew, is infinite. Let $k \in K$ and let $V_0, V_1, \dots$ be neighbourhoods of $k$.
Choose distinct points $b_n \in B$. No point of the connected metric space $Y$ is isolated, and $P$ is
closed and discrete, so $\iota_{b_n}^{-1}(V_n)$ contains a point $y_n \notin P$. The set
$F = \{\iota_{b_n}(y_n) : n \in \mathbb{N}\}$ is closed, since it misses $B$ and each
$\iota_b^{-1}(F)$ has at most one point. So $X \setminus F$ is a neighbourhood of $k$ that contains no
$V_n$. Hence $k$ has no countable neighbourhood base. $\blacksquare$
