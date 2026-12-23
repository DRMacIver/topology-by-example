---
value: false
status: lean
lean: TopologyByExample.SeparableCorkscrewSequences.not_baireSpace_example
---
For $k\in\mathbb N$ let $T_k$ be the set of all $x\in X$ with $x_i=a$ for all $i\ge k$. These sets cover $X$.

*The set $T_k$ is closed.* Let $x\in X\setminus T_k$. There is an index $j\ge k$ with $x_j\ne a$. If $j<s(x)$, then $x_{s(x)}=b\ne a$, and we replace $j$ by $s(x)$. So we may assume that $j\ge s(x)$. The set of all $y\in X$ with $y_j\ne a$ is a neighbourhood of $x$ that does not meet $T_k$.

*The set $T_k$ has empty interior.* Let $W$ be an open set and $x\in T_k\cap W$, and let $(O_i)$ be a uniform sequence of open sets as in the definition. Let $i\ge k$ and $i\ge s(x)$. Then $x_i=a\in O_i$. Every neighbourhood of the end $a$ contains whole copies of the level space, so $a$ is not isolated in $Z$, and there is a point $z\in O_i$ with $z\ne a$. Replacing $x_i$ by $z$ gives an element of $W\setminus T_k$.

So the nonempty space $X$ is a countable union of closed sets with empty interior. $\blacksquare$
