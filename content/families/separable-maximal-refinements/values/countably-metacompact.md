---
property: countably-metacompact
value: true
status: lean
lean: TopologyByExample.SeparableRefinement.countablyMetacompactSpace
lean_proof: "TopologyByExample.SeparableRefinement.countablyMetacompactSpace X"
---
Let $D=\{d_0,d_1,\dots\}$, and let $E_n=(X\setminus D)\cup\{d_0,\dots,d_n\}$. Finite sets are in $\mathcal M$, so $E_n\in\mathcal M$. We have $E_0\subseteq E_1\subseteq\cdots$ and $\bigcup_nE_n=X$.

Let $F_0\supseteq F_1\supseteq\cdots$ be closed subsets of $X_{\mathcal M}$ with $\bigcap_nF_n=\emptyset$. Put $G_n=F_n\cup(X\setminus E_n)$. If $x\in G_n$, then $X\setminus E_n\subseteq G_n$ shows that $G_n$ is a neighbourhood of $x$. So $G_n$ is open. Let $x\in X$. There are $k$ with $x\in E_k$ and $m$ with $x\notin F_m$. For $n=\max\{k,m\}$ we have $x\in E_n$ and $x\notin F_n$, so $x\notin G_n$. Hence $\bigcap_nG_n=\emptyset$. By the theorem on [open envelopes](../../../theorems/countably-metacompact-open-envelopes-converse.md), the space is countably metacompact. $\blacksquare$
