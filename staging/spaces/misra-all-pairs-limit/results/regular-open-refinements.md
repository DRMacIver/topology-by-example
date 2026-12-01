---
name: Regular open refinements with prescribed finite-stage trace
status: lean
lean: TopologyByExample.MisraAllPairs.exists_regularOpen_refinement
---
## Statement

For any open subset $O$ of the all-pairs Misra limit and any $n\in\mathbb N$, there is a regular open set $V\subseteq O$ whose trace on $X_n$ equals the trace of $O$ on $X_n$.

## Proof

Write $O_k$ for the preimage of $O$ in $X_k$. Set $V_k=O_k$ for $k\leq n$. For $k\geq n$, extend $V_k$ to $X_{k+1}$ by including, in each attached copy, the single-sheet apex tails corresponding to endpoints in $V_k$. Intersect this extension with $O_{k+1}$. The resulting open set $V_{k+1}$ has trace exactly $V_k$ on $X_k$. Indeed, clipping removes no old point because $V_k\subseteq O_k$. The compatible sets $V_k$ define an open limit subset $V\subseteq O$ with the required trace.

It remains to show that $V$ is regular open. Suppose $x\notin V$ lies in the interior of its closure. Represent $x$ at a stage $X_k$ with $k\geq n$. The next-stage copy attached along $(x,x)$ is entirely excluded from the tail extension of $V_k$. The preimage of the interior of the closure of $V$ is an open neighbourhood of its identified apices, and therefore contains a fresh cell in this copy. That cell has a clopen neighbourhood $W$ in $X_{k+1}$ disjoint from the tail extension of $V_k$, hence disjoint from $V_{k+1}$.

Extend $W$ through all subsequent stages by apex tails, without clipping. Tail extension preserves disjointness, and each later $V_j$ is contained in the tail extension of $V_{j-1}$. Thus the open limit extension of $W$ is disjoint from $V$. It contains the chosen cell, placing that cell outside the closure of $V$, a contradiction. Hence the interior of the closure of $V$ is contained in $V$; the reverse inclusion holds because $V$ is open. $\blacksquare$
