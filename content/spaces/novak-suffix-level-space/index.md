---
name: Ultrafilters with finite sequences as levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakSuffixLevels.Space
  module: TopologyByExample.Spaces.NovakSuffixLevels
forms:
  subject: the space of ultrafilters with finite sequences as levels
---
## Definition

For $S\subseteq\mathbb N$ let $\widehat S$ be the set of all $u\in\beta\mathbb N$ with $S\in u$. For finite sequences $k,l$ of natural numbers write $k\preceq l$ if $k$ is an initial segment of $l$.

*Marks.* A *system of marks* consists of a closed set $K\subseteq\beta\mathbb N$, distinct free ultrafilters $m_i\in K$, for $i$ in a nonempty index set $I$ with $|I|\le\mathfrak c$, and finite sequences $l_i$ of natural numbers, such that

- (M) for each free ultrafilter $u\in K$, each $S\in u$ and each finite sequence $l$ there is an $i\in I$ with $S\in m_i$ and $l_i=l$.

The ultrafilters $m_i$ are the *marks*. The *level* $\lambda(u)$ of $u\in\beta\mathbb N$ is $l_i$ if $u=m_i$, and the empty sequence if $u$ is not a mark.

*Limits.* For each pair of sequences $x=(x_n)$ and $y=(y_n)$ in $\beta\mathbb N$ choose [common limits](results/common-limits.md): points $a,b\in\beta\mathbb N$ such that for all open sets $V\ni a$ and $V'\ni b$ there are infinitely many $n$ with

- $x_n\in V$ and $y_n\in V'$,
- $x_n=a$ if $a$ is a mark, and $y_n=b$ if $b$ is a mark.

Let $E\subseteq\beta\mathbb N$ be the smallest set that contains the marks and that contains, with all terms of $x$ and $y$, the chosen limits $a$ and $b$. It is obtained from the marks in $\omega_1$ steps, and $\mathfrak c^{\aleph_0}=\mathfrak c$. So $|E|\le\mathfrak c$. If all $x_n$ and $y_n$ lie in a closed set, then so do $a$ and $b$. In particular all points of $E$ are free ultrafilters in $K$.

*Topology.* For $S\subseteq\mathbb N$ and a finite sequence $l$ put
$$
N(S,l)=\{y\in E:S\in y,\ l\preceq\lambda(y)\}.
$$
Give $E$ the topology in which a set $U$ is open if for each $x\in U$ there is an $S\in x$ with $N(S,\lambda(x))\subseteq U$. This defines a topology, because $N(S\cap T,l)=N(S,l)\cap N(T,l)$. Since $\preceq$ is transitive, all sets $N(S,l)$ are open. The sets $N(S,\lambda(x))$ with $S\in x$ form a neighbourhood base at $x$. The topology is finer than the subspace topology of $E\subseteq\beta\mathbb N$.

*The example.* Let $K=\beta\mathbb N$. There are $\mathfrak c$ pairs $(S,l)$ of an infinite set $S\subseteq\mathbb N$ and a finite sequence $l$ of natural numbers. Let $I$ be the initial ordinal of cardinality $\mathfrak c$, and let $i\mapsto(S_i,l_i)$ be a map from $I$ onto the set of these pairs. For each infinite set $S$ the set $\widehat S$ [contains $2^{\mathfrak c}$ free ultrafilters](../novak-space/results/selection.md). So we can choose recursively distinct free ultrafilters $m_i\in\widehat{S_i}$. With the levels $l_i$ this is a system of marks. Indeed, let $S$ be a member of a free ultrafilter and let $l$ be a finite sequence. Then $S$ is infinite, so $(S,l)=(S_i,l_i)$ for some $i$, and $S\in m_i$. The space is the resulting space $E$.

## Description

[The square of the space is countably compact](results/square.md), so the space is [countably compact](countably-compact.md) itself. It is [Hausdorff](t2.md) and [semiregular](semiregular.md), and [every compact subset is finite](anticompact.md). For each $n$ the points with a level of length at least $n$ form a dense open set, and no point belongs to all these sets, so the space is [not a Baire space](baire.md). Since [countably compact regular spaces are Baire spaces](../../theorems/countably-compact-regular-implies-baire.md), it is not [regular](../../properties/regular.md).

The proofs of these properties use only the properties of a system of marks.
