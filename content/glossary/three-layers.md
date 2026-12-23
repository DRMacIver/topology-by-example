---
name: Two open layers over a closed layer
aliases: [space with three layers]
topics: [basics, separation]
summary: A space made of copies of three subsets of a given space, in which two of the copies are open and the third one is closed.
---
## Definition

Let $Z$ be a space, and let $L$, $A$ and $B$ be subsets of $Z$. The **space with three layers** $\Lambda_Z(L;A,B)$ is the disjoint union of a copy of each of the three sets. Its points are the pairs $(z,\ell)$ with $z\in L$, the pairs $(z,0)$ with $z\in A$ and the pairs $(z,1)$ with $z\in B$. The copies of $A$ and $B$ are the *upper layers*, and the copy of $L$ is the *lower layer*.

For $U\subseteq Z$ let $U_0$, $U_1$ and $U_\ell$ be the sets of all points $(z,0)$, $(z,1)$ and $(z,\ell)$ with $z\in U$. The topology has the following basic open sets, for all open sets $U\subseteq Z$.

- The sets $U_0$ and the sets $U_1$.
- The sets $U_0\cup U_1\cup U_\ell$.

The intersection of two of these sets is a set of the same kind or empty. So they form a base of a topology. A point $(z,0)$ has the neighbourhood base of all sets $U_0$ with $U\ni z$ open, a point $(z,1)$ has the neighbourhood base of all sets $U_1$, and a point $(z,\ell)$ has the neighbourhood base of all sets $U_0\cup U_1\cup U_\ell$.

## Basic properties

- The projection $\pi\colon\Lambda_Z(L;A,B)\to Z$, which maps a pair to its first component, is continuous.
- The upper layers are open, and the lower layer is closed.
- Each layer is homeomorphic to the subspace $A$, $B$ or $L$ of $Z$ by the restriction of $\pi$.
- If $L$ is disjoint from $A\cup B$, then two different points with the same image under $\pi$ are the points $(z,0)$ and $(z,1)$ for some $z\in A\cap B$.
