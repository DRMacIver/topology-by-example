---
value: false
status: lean
lean: TopologyByExample.Gustin.not_semiregular
---
Suppose a regular open set $V$ contains the empty word $e$ and is contained in the open set of word points. Choose $k$ with $U_k(e)\subseteq V$, take $a\geq k$, and put $t=(a,a)$. Choose $z=(n,\{e,t\})$ with label $q=p(\{e,t\})^n\geq k$. The point $z$ belongs to $\overline{U_k(e)}$, since every basic neighbourhood of $z$ contains a word $qb$ with $b$ arbitrarily large.

Every word in the basic neighbourhood of $z$ of threshold $k$ has all its letters at least $k$. It belongs to $U_k(e)$, and $z$ itself belongs to the closure. This whole neighbourhood therefore lies in $\overline V$, giving $z\in\operatorname{int}\overline V=V$. This contradicts the choice of $V$ inside the word points. The regular open sets cannot form a base. $\blacksquare$
