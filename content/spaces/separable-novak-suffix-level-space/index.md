---
name: Ultrafilters with countably many marks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakSuffixLevels.SeparableExample
  module: TopologyByExample.Spaces.NovakSuffixLevels
forms:
  subject: the space of ultrafilters with countably many marks
---
## Definition

A [system of marks](../novak-suffix-level-space/index.md) consists of distinct free ultrafilters in a closed set $K\subseteq\beta\mathbb N$, each with a finite sequence of natural numbers as its level, and it determines a topological space $E$. We construct a system with countably many marks.

*An irreducible map.* Let $(q_n)$ be an enumeration of the rational numbers in $[0,1]$. The map $n\mapsto q_n$ extends to a continuous map $\varphi:\beta\mathbb N\to[0,1]$. For each $t\in[0,1]$ there is an infinite set $A\subseteq\mathbb N$ along which $q_n$ converges to $t$, and $\varphi(u)=t$ for each free ultrafilter $u$ that contains $A$. So $\varphi$ maps the compact set $\mathbb N^*$ of free ultrafilters onto $[0,1]$. The intersection of a chain of closed subsets of $\mathbb N^*$ that $\varphi$ maps onto $[0,1]$ is again such a set, by compactness of the fibres. By Zorn's lemma there is a minimal closed set $K\subseteq\mathbb N^*$ with $\varphi(K)=[0,1]$.

*The marks.* Let $\mathcal B$ be a countable base of nonempty open sets for $[0,1]$, and let $I$ be the countable set of all pairs $(B,l)$ of a set $B\in\mathcal B$ and a finite sequence $l$ of natural numbers. Since each $B\in\mathcal B$ is infinite, we can choose distinct points $t_{(B,l)}\in B$. Choose $m_{(B,l)}\in K$ with $\varphi(m_{(B,l)})=t_{(B,l)}$, and give it the level $l$.

*The condition (M).* Let $u\in K$, let $S\in u$ and let $l$ be a finite sequence. The set $K\setminus\widehat S$ of all $v\in K$ with $S\notin v$ is closed and different from $K$. By minimality $O=[0,1]\setminus\varphi(K\setminus\widehat S)$ is not empty, and it is open. Choose $B\in\mathcal B$ with $B\subseteq O$. Then $\varphi(m_{(B,l)})\in O$, so $S\in m_{(B,l)}$.

The space is the space $E$ of a system of marks with a countable nonempty index set, such as this one. The statements on this page hold for every such system.

## Description

The countably many marks are dense, so the space is [separable](separable.md). It shares the properties of the [space with marks in every infinite set](../novak-suffix-level-space/index.md): it is [countably compact](countably-compact.md), [Hausdorff](t2.md) and [semiregular](semiregular.md), [its compact subsets are finite](anticompact.md), and it is [not a Baire space](baire.md).
