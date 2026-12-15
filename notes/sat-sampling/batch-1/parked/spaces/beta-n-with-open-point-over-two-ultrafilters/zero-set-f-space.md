---
value: false
status: lean
lean: TopologyByExample.BetaNWithOpenPoint.not_zeroSetFSpace
---
Let $E$ be the set of even numbers and $O$ its complement. For $A \subseteq \mathbb{N}$ let $f_A$ be the continuous extension to $\beta\mathbb{N}$ of the function that is $1/(n+1)$ on $A$ and $0$ off $A$, put $f_A(r) = 0$, and note that $f_A$ vanishes at every non-principal ultrafilter, so that $f_A$ is continuous on the space. The cozero sets of $f_E$ and $f_O$ are disjoint, since $f_A(u) \ne 0$ forces $A \in u$. Suppose disjoint zero sets $Z(a) \supseteq \operatorname{coz} f_E$ and $Z(b) \supseteq \operatorname{coz} f_O$ existed. Then $h = |a|/(|a| + |b|)$ is continuous, equal to $0$ at the principal ultrafilter of every even number and to $1$ at that of every odd number. By continuity on $\beta\mathbb{N}$, $h(p) = 0$ and $h(q) = 1$, as $E \in p$ and $O \in q$. But $h(p) = h(r) = h(q)$, a contradiction. $\blacksquare$
