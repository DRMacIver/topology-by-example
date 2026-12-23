---
value: true
status: lean
lean: instance
---
We show that the basic open sets $N(S,l)$ are regular open. Let $W$ be the interior of the closure of $N(S,l)$ and let $x\in W$. Then $S\in x$, since otherwise $N(\mathbb N\setminus S,\lambda(x))$ is a neighbourhood of $x$ that does not meet $N(S,l)$.

Suppose that $l\not\preceq\lambda(x)$. Then there is a finite sequence $l'$ with $\lambda(x)\preceq l'$ such that neither of $l$ and $l'$ is an initial segment of the other. If $\lambda(x)\not\preceq l$, take $l'=\lambda(x)$. If $\lambda(x)\preceq l$, then $l$ is longer, and we let $l'$ be $\lambda(x)$ followed by a number different from the next term of $l$. The open set $W$ [contains a mark $y$ of level $l'$](results/marks-near-points.md). No sequence has both $l$ and $l'$ as initial segments, so the neighbourhood $N(\mathbb N,l')$ of $y$ does not meet $N(S,l)$. This contradicts $y\in\overline{N(S,l)}$.

Hence $l\preceq\lambda(x)$ and $x\in N(S,l)$. $\blacksquare$
