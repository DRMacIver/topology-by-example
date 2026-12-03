---
value: true
status: lean
lean: instance
---
Let $S \subseteq X$ and $x \in \overline S$. If $x \in S$, the constant sequence suffices.
Suppose $x\notin S$, and put
$$\mathcal F=\{A\in\mathcal A: |A\cap S|=\aleph_0\}.$$
If $\mathcal F$ is infinite, the labelling property supplies
$A\in\mathcal F$ with $L(A)=x$.

If $\mathcal F$ is finite, maximality implies that
$E=S\setminus\bigcup\mathcal F$ is finite. Indeed, an infinite $E$ would
meet some member $A \in \mathcal A$ infinitely, putting $A$ in $\mathcal F$
while $E$ avoids $A$. Since $E$ is finite and $X$ is [T₁](t1.md), $E$ is
closed, and therefore the finite union
$$E \cup \bigcup_{A\in\mathcal F}\bigl((A\cap S)\cup\{L(A)\}\bigr)$$
is closed and contains $S$. Since $x\in\overline S$ and $x\notin S$, it
follows that $x=L(A)$ for some $A\in\mathcal F$.

In both cases enumerate an infinite subset of $A\cap S$ without repetitions.
This sequence converges to $x$, by the [convergence of the family
members](results/convergent-members.md). $\blacksquare$
