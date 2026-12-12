---
name: The Fréchet–Urysohn property and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.AlexandroffDuplicate.frechetUrysohnSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if $X$ is
Fréchet–Urysohn.

## Proof

The property passes to the inner subspace. Conversely, suppose $X$ is Fréchet–Urysohn
and $S\subseteq D(X)$. Every outer point in $\overline S$ already belongs to $S$.

Fix $i(x)\in\overline S$ and put
$E=\{y:o(y)\in S\text{ and every neighbourhood of }x\text{ contains }y\}$. If $E$ is
infinite, take a sequence of distinct points in $E$. Their outer copies converge to
$i(x)$ because any basic neighbourhood excludes only finitely many of them.

If $E$ is finite, put $T=S\setminus o[E]$. Then $x\in\overline{p[T]}$ since $B(U,E)$
meets $S$ for every open neighbourhood $U$ of $x$. Choose $t_n\in T$ with
$p(t_n)\to x$. No outer point $o(y)$ occurs infinitely often, since that would put $y$
in every neighbourhood of $x$ and hence in $E$. Thus $(t_n)$ eventually avoids each
finite set of outer points, giving $t_n\to i(x)$. $\blacksquare$
