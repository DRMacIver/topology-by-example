---
value: true
status: lean
lean: TopologyByExample.DescendingTree.rigid
---
## Proof

Let $h$ be a self-homeomorphism. Since $x\le y$ holds exactly when every open set containing $x$ contains $y$, the map $h$ is an automorphism of the partial order. The vertices are the minimal points, so there is a permutation $\varphi$ of the finite subsets of $\lambda$ with $h(v_s)=v_{\varphi(s)}$.

*The empty set is fixed.* For nonempty $s$ the point $p_s$ is not minimal, and $v_s$ is the only vertex below it. There is no such point for the empty set, because two vertices lie below every edge point. So $\varphi(\varnothing)=\varnothing$.

*Parents go to parents.* Two different vertices have a common point above them exactly when one of the two sets is the parent of the other. So for nonempty $s$ either $\varphi(s')=\varphi(s)'$ or $\varphi(s)=\varphi(s')'$. We show by induction on $|s|$ that the first case holds. In the second case the set $\varphi(s')$ is nonempty, as it has a parent. Hence $s'$ is nonempty, and the induction hypothesis gives $\varphi(s)=\varphi(s')'=\varphi(s'')$. Then $s=s''$, which is impossible as $|s''|=|s|-2$.

*Least elements are preserved.* We show by transfinite induction on $\beta$ that $\min\varphi(s)=\beta$ whenever $\min s=\beta$. Assume this for all smaller ordinals, let $\min s=\beta$ and let $\gamma=\min\varphi(s)$.

Suppose first that $\gamma<\beta$. The set $t=s\cup\{\gamma\}$ has parent $s$ and least element $\gamma$, so $\min\varphi(t)=\gamma$ by the induction hypothesis. The parent of $\varphi(t)$ is $\varphi(s)$, so $\min\varphi(t)<\min\varphi(s)=\gamma$, a contradiction.

Now suppose that $\beta<\gamma$. The set $u=\varphi(s)\cup\{\beta\}$ has parent $\varphi(s)$ and least element $\beta$. Let $u=\varphi(t)$. Then $\varphi(t')=u'=\varphi(s)$, so $t'=s$ and $\min t<\min s=\beta$. By the induction hypothesis $\min u=\min t<\beta$, a contradiction.

*Conclusion.* We have $\varphi(s)=\varphi(s)'\cup\{\min\varphi(s)\}=\varphi(s')\cup\{\min s\}$ for nonempty $s$. By induction on $|s|$ it follows that $\varphi(s)=s$. So $h$ fixes every vertex. A point that is not a vertex is determined by the set of vertices below it, which is $\{v_s\}$ for $p_s$ and $\{v_s,v_{s'}\}$ for $e_s$; the larger of the two sets $s,s'$ is $s$. So $h$ is the identity. $\blacksquare$
