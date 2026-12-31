---
name: 'Continuous choices of prescribed labels in dense subsets of countable powers'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, homogeneous]
  operators: [countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.lift_labels
---
## Statement

Take a [leading-index group](../families/leading-index-groups/index.md)
$G$ with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
Let $I$ be countable, $D\subseteq G^I$ dense, $a\in D$ and
$F\subseteq I$ finite.

Let $Z$ be a countable $T_1$ space in which all points other than
$o$ are isolated. Suppose $u_i:Z\to X$ are continuous and
$u_i^{-1}(\{r\})=\{o\}$ for every $i\in I$.
There is a continuous map $s:Z\to D$ with $s(o)=a$ such that
$$
\ell_{a_i}(s(z)_i)=u_i(z)\qquad(i\in F,\ z\in Z),
$$
where $\ell_{a_i}$ reads the label above $a_i$ and is $r$ elsewhere.

## Proof

Choose injections $b:Z\to\mathbb N$ and $c:I\to\mathbb N$.
For $z\ne o$ impose the following requirement on $s(z)$ in each
coordinate $i$ in the finite set
$$
L_z=F\cup\{i:c(i)\le b(z)\}.
$$
Move above $a_i$ with label $u_i(z)$. This specifies a nonempty
open set in coordinate $i$ by the
[finite prefix argument](../families/leading-index-groups/values/zero-dimensional.md).
Their finite intersection in the product therefore meets $D$.
Choose $s(z)$ there and put $s(o)=a$. This gives the required labels
on $F$.

For continuity at $o$, fix a coordinate $i$ and a basic neighbourhood
$N(a_i,U)$ of $a_i$. Only finitely many points $z$ have $b(z)<c(i)$.
Remove those other than $o$ from the neighbourhood $u_i^{-1}(U)$ of
$o$. The result is still a neighbourhood since $Z$ is $T_1$.
All its points map into $N(a_i,U)$ in coordinate $i$.
This proves coordinatewise continuity at $o$, hence continuity
there into the product. Continuity elsewhere follows by isolation.
$\blacksquare$
