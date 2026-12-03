---
value: true
status: lean
lean: instance
---
## Proof

Suppose for contradiction that $S = U \cup V$ where $U$ and $V$ are disjoint nonempty open subsets of $S$. Pick $u \in U$ and $v \in V$; exchanging the roles of $U$ and $V$ if necessary, assume $u < v$. The set $A = \{x \in U : x < v\}$ is nonempty (it contains $u$) and bounded above by $v$, so by conditional completeness it has a least upper bound $c \in S$ with $u \le c \le v$.

If $c \in U$, then $c < v$, and since $U$ is open and $S$ is densely ordered without endpoints, $U$ contains an open interval $(p, q)$ with $p < c < q \le v$; choosing $y$ with $c < y < q$ gives $y \in A$, contradicting that $c$ is an upper bound of $A$. If $c \in V$, then $u < c$, and $V$ contains an open interval $(p, q)$ with $u \le p < c < q$; then $p$ is an upper bound of $A$ strictly smaller than $c$, contradicting that $c = \sup A$. Hence $S$ is connected. $\blacksquare$
