---
name: Real functions are almost constant on thick families
kind: general
status: lean
lean: TopologyByExample.IsThick.exists_const
---
## Statement

Let $(x_i)_{i\in I}$ be a [thick family](../glossary/thick-family.md) in a space $X$, and let $f\colon X\to\mathbb R$ be continuous. Then there is $c\in\mathbb R$ with $f(x_i)=c$ for all but countably many $i\in I$.

## Proof

For $q\in\mathbb R$ let $L_q=\{i:f(x_i)<q\}$ and $R_q=\{i:f(x_i)>q\}$. We show that $L_q$ or $R_q$ is countable. If $L_q$ is uncountable, then the open set $\{f<q\}$ contains uncountably many of the points. So all but countably many of them lie in its closure, which is contained in $\{f\le q\}$. Hence $R_q$ is countable.

Let $A$ be the set of all $q$ for which $L_q$ is countable. If $q\in A$ and $r\le q$, then $r\in A$. The set $A$ is nonempty: otherwise all sets $R_{-n}$ with $n\in\mathbb N$ are countable, and so is their union $I$. It is bounded above: otherwise all sets $L_n$ with $n\in\mathbb N$ are countable, and so is their union $I$.

Let $c=\sup A$. For $n\ge1$ the set $L_{c-1/n}$ is countable, since $c-1/n\in A$. The set $R_{c+1/n}$ is countable, since $c+1/n\notin A$. The union of these sets is $\{i:f(x_i)\ne c\}$. $\blacksquare$
