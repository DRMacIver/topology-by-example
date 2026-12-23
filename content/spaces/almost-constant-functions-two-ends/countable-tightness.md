---
value: false
status: lean
lean: TopologyByExample.HiddenValues.Cone.not_countablyTightSpace
---
There are $u,v\in C$ with $h(u)=h(v)=\frac12$, $\lambda(u)=\lambda(v)=\bot$, $u_1=0$ and $v_1=1$. Let $f$ be the constant function with value $u$. For a countable set $A\subseteq I$ let $f_A$ be the function with value $u$ on $A$ and value $v$ on $I\setminus A$. These are inner points with the same label. Every neighbourhood of $f$ contains some $f_A$ with a finite set $A$. So $f$ is in the closure of the set of all points $f_A$.

Let $\mathcal A$ be a countable set of countable subsets of $I$. There is some $i\in I$ that belongs to no $A\in\mathcal A$. So $g_{i,1}(f_A)=\frac14$ for all $A\in\mathcal A$, but $g_{i,1}(f)=0$. Hence $f$ is not in the closure of $\{f_A:A\in\mathcal A\}$. $\blacksquare$
