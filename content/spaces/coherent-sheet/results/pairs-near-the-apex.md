---
name: Pairs of isolated points close to the apex
status: lean
lean: TopologyByExample.CoherentSheet.exists_pairs
order: 6
---
## Statement

Let $T\subseteq P\times P$. Suppose that for every set $Z\subseteq P$ that meets every $B_\alpha$ in a finite set there is a pair $(x,y)\in T$ with $x,y\notin Z$. Then there is a countable ordinal $\gamma$ such that for every finite set $F\subseteq P$ there is a pair $(x,y)\in T$ with $x,y\in B_\gamma\setminus F$.

## Proof

Suppose that this is false. Then for every countable ordinal $\gamma$ there is a finite set $F_\gamma\subseteq P$ such that no pair in $T$ has both terms in $B_\gamma\setminus F_\gamma$. We write $|x|$ for the first coordinate of $x\in P$. We use the [properties of the sets $A_\alpha$ and $B_\alpha$](sets-in-the-sheet.md).

*Step 1. There is a countable ordinal $\beta$ such that no pair $(x,y)\in T$ satisfies $|x|\ge\beta$ and $|y|\ge\beta$.* Suppose that there is no such $\beta$. There are only countably many pairs $(m,k)$ of natural numbers. So there is one such pair with the property that for every $\beta<\omega_1$ there is a pair $(x,y)\in T$ with $|x|,|y|\ge\beta$ whose terms have the second coordinates $m$ and $k$. Hence we can choose pairs $(x_0,y_0),(x_1,y_1),\dots$ of this kind such that $|x_{j+1}|$ and $|y_{j+1}|$ are larger than $|x_j|$ and $|y_j|$ for every $j$. Let $\gamma$ be a countable ordinal larger than all these first coordinates. We have $h_\gamma(|x_j|)>m$ and $h_\gamma(|y_j|)>k$ for all but finitely many $j$, and then $x_j,y_j\in B_\gamma$. The points $x_j$ are different, and so are the points $y_j$. So there is $j$ with $x_j,y_j\in B_\gamma\setminus F_\gamma$, a contradiction.

For $y\in P$ let $T_y=\{x:(y,x)\in T\}$ and $T^y=\{x:(x,y)\in T\}$. Let $Y$ be the set of all $y\in P$ for which $T_y$ has infinite intersection with some $B_\alpha$, and let $Y'$ be the corresponding set for $T^y$.

*Step 2. The sets $Y$ and $Y'$ meet every $B_\delta$ in a finite set.* Suppose that $Y\cap B_\delta$ is infinite. For $y\in Y\cap B_\delta$ choose $\alpha_y$ such that $T_y\cap B_{\alpha_y}$ is infinite. As $B_\delta$ is countable, there is a countable ordinal $\gamma\ge\delta$ with $\gamma\ge\alpha_y$ for all these $y$. The set $B_\delta\setminus B_\gamma$ is finite, so there is $y\in Y\cap B_\gamma\cap B_\delta$ with $y\notin F_\gamma$. The set $B_{\alpha_y}\setminus B_\gamma$ is also finite, so $T_y\cap B_\gamma$ is infinite, and there is $x\in T_y\cap B_\gamma$ with $x\notin F_\gamma$. Then $(y,x)\in T$ has both terms in $B_\gamma\setminus F_\gamma$, a contradiction. The proof for $Y'$ is the same.

*Step 3.* If $y\notin Y$, then $T_y$ meets every $B_\alpha$ in a finite set, and so the first coordinates of the points in $T_y$ are bounded by a countable ordinal. There are only countably many $y\in P$ with $|y|<\beta$. The same holds for $Y'$ and $T^y$. So there is a countable ordinal $\delta\ge\beta$ such that $|x|<\delta$ whenever $|y|<\beta$ and either $y\notin Y$ and $x\in T_y$, or $y\notin Y'$ and $x\in T^y$.

Let $Z=Y\cup Y'\cup A_\delta\cup F_\delta$. This set meets every $B_\alpha$ in a finite set. So there is a pair $(x,y)\in T$ with $x,y\notin Z$. By step 1 we have $|x|<\beta$ or $|y|<\beta$. In the first case $x\notin Y$ and $y\in T_x$, and so $|y|<\delta$. In the second case $y\notin Y'$ and $x\in T^y$, and so $|x|<\delta$. In both cases $|x|,|y|<\delta$. As $x,y\notin A_\delta$, both points belong to $B_\delta$, and they are not in $F_\delta$. This contradicts the choice of $F_\delta$. $\blacksquare$
