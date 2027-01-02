---
name: All homeomorphisms belong to the group
status: lean
lean: TopologyByExample.DihedralIntegers.exists_eq
order: 2
---
## Statement

For every homeomorphism $h$ of $X$ there is $k\in\mathbb Z$ such that $h(x)=x+k$ for all $x$ or $h(x)=-x+k$ for all $x$.

## Proof

Suppose that $h\notin G$. By the [third property of $\varphi$](../index.md) there are $m\in\Gamma$, $e\in\mathbb Z_2$ and an infinite set
$D$ of integers such that $n\to m$ and $h(n)\to e$ as $n$ runs through $D$, and such that
$h(\varphi(m))\ne\varphi(e)$ if $e\in\Gamma$.

Let $q=h^{-1}(\varphi(e))$ and $C=(D\setminus\{q\})\cup\{\varphi(m)\}$. This set [is closed](../index.md), and $L(C)=\{m\}$. As
$\mathbb Z$ is dense in $\mathbb Z_2$, which has no isolated points, $L(\mathbb Z)=\mathbb Z_2$. So $C\ne\mathbb Z$. Hence $h(C)$ is a closed set other than
$\mathbb Z$. The integers $h(n)$ with $n\in D\setminus\{q\}$ are distinct elements of $h(C)$ and converge to $e$, so $e\in L(h(C))$. By the
definition of the topology $e\in\Gamma$ and $\varphi(e)\in h(C)$. So $q\in C$, which means that $q=\varphi(m)$. Then
$h(\varphi(m))=\varphi(e)$, a contradiction. $\blacksquare$
