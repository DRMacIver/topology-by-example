---
name: Scott space of trees with nested supports
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SupportScott.Point
  module: TopologyByExample.Spaces.SupportScott
forms:
  subject: the Scott space of trees with nested supports
---
## Definition

Start with well-founded trees of two forms. An atom $a_n$ is a leaf,
where $n\in\mathbb N$ and $0\in\mathbb N$. A tree $g_n(p,z)$ has a
distinguished child $p$, a sequence of further children $z=(z_j)_{j\ge0}$
and an index $n\in\mathbb N$. Well-foundedness means that no infinite
path of children is allowed. Write $o=a_0$.

The *support* $S(x)$ of a tree includes the tree itself and $o$. Define
$$
S(a_n)=\{o,a_n\},\qquad
S(g_n(p,z))=S(p)\cup\bigcup_{j\ge n}S(z_j)\cup\{g_j(p,z):j\ge n\}.
$$
Thus a single pair $(p,z)$ gives a decreasing sequence of supports.

*Distinguishing trees.* Fix an injective binary coding $x\mapsto b_x$
of the trees by infinite sequences. For definiteness, record at each
finite address the integer $2n$ for $a_n$ or $2n+1$ for $g_n(p,z)$.
Child $0$ leads to $p$ and child $j+1$ to $z_j$. Further steps at a
leaf leave it unchanged. Take the characteristic sequence of the graph
of this record under a fixed enumeration of address and integer pairs.

Give each tree a sequence $t_x$ of pairs of bits. For $a_n$ the first
bit is always zero and the second bit at $i$ is one exactly when
$n=i+1$. For $x=g_n(p,z)$ copy $t_p$ up to but excluding position $n$.
At position $n+k$ put $(1,b_x(k))$ for $k=0$ and $(0,b_x(k))$ for
$k>0$. The last first-bit marker recovers $n$ and the remaining
second bits, including the marked one, recover $x$.

*Finite observations.* Set $c_0(x)=0$ for every tree, and put
$$
A_m(x)=\{c_m(y):y\in S(x)\},\qquad
c_{m+1}(x)=(c_m(x),t_x(m),A_m(x)).
$$
Each observation determines all earlier observations. Together they
distinguish trees.

*Points and topology.* All atoms are admissible. A tree $g_n(p,z)$ is
admissible if $p$ and every $z_j$ are admissible and different from $o$,
and for each $m$ one has $A_m(z_j)\subseteq A_m(p)$ for all sufficiently
large $j$. The points of $X$ are the admissible trees other than $o$.
Give $x\in X$ the basic neighbourhoods
$$
B_m(x)=\{y\in X:A_m(y)\subseteq A_m(x)\}.
$$
These decrease with $m$, and $y\in B_m(x)$ implies
$B_m(y)\subseteq B_m(x)$, so they form a base.

## Description

This [second-countable](second-countable.md) [dcpo](d-space.md) has
its [Scott topology](scott.md). It is [coherent](coherent.md), yet
the tails of the sequence of positive atoms witness
[failure of well-filteredness](well-filtered.md). The sequence converges
to every point, and the space [fails the Baire property](baire.md).
