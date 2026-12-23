---
value: true
status: lean
lean: instance
---
[The T₀ quotient of a strongly connected space is strongly connected](../../theorems/kolmogorov-quotient-strongly-connected.md), so let $f:S\to\mathbb R$ be continuous. Let $\mathbf a\in S$ be the constant sequence with value $a$. We show that $f(x)=f(\mathbf a)$ for each $x\in S$.

Choose $n$ with $x_i=a$ for all $i\ge n$. For $z\in Z$ let $x[z]$ and $\mathbf a[z]$ be the sequences that arise from $x$ and $\mathbf a$ by replacing the coordinate $n$ by $z$. The map $z\mapsto x[z]$ is continuous. Indeed, let $\operatorname{Box}_s(O)$ be a basic neighbourhood of $x[z]$ with $s=s(x[z])$. If $n\ge s$, it contains $x[z']$ for all $z'\in O_n$, and if $n<s$, it contains $x[z']$ for all $z'\in Z$. The same holds for $\mathbf a$.

Every continuous real function on $Z$ [takes the same value at $a$ and $b$](../seq-compact-tychonoff-corkscrew/functionally-hausdorff.md). Therefore
$$
f(x)=f(x[a])=f(x[b])\qquad\text{and}\qquad f(\mathbf a)=f(\mathbf a[b]).
$$
The sequences $x[b]$ and $\mathbf a[b]$ both have the start $n$ and agree from the index $n$ on. So they belong to the same open sets, and $f(x[b])=f(\mathbf a[b])$. $\blacksquare$
