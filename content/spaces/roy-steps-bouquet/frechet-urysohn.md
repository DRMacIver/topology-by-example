---
value: true
status: lean
lean: instance
---
The space $X$ is [first countable](../../theorems/dyadic-step-functions-first-countable.md), since [Roy's lattice without its lowest line](../roy-lattice-upper/first-countable.md) is first countable. Let $A\subseteq Y$ and $z\in\overline A$. We find a sequence in $A$ that converges to $z$.

Suppose first that there are $n$ and $x$ with $z=c_n(x)$ and $x\in\overline{c_n^{-1}(A)}$. Then some sequence in $c_n^{-1}(A)$ converges to $x$, and its image under $c_n$ is a sequence in $A$ that converges to $z$.

If $z=c_n(x)$ with $x\ne b$, this case applies. Indeed, for each open neighbourhood $V$ of $x$ with $b\notin V$ the set $c_n(V)$ is an open neighbourhood of $z$, so it meets $A$.

Let $z=p$, and suppose that $b\notin\overline{c_n^{-1}(A)}$ for every $n$. Then $W=\bigcup_nc_n\bigl(X\setminus\overline{c_n^{-1}(A)}\bigr)$ is an open neighbourhood of $p$ that is disjoint from $A$, a contradiction. $\blacksquare$
