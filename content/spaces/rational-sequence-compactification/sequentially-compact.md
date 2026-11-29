---
value: true
status: lean
lean: TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
---
## Proof

Let $(v_k)$ be a sequence in $X^*$. We find a convergent subsequence. There are
three cases.

*Some point occurs infinitely often.* If $v_k = y$ for infinitely many $k$, for
some point $y$, those terms form a constant subsequence, which converges to $y$.

*Each point occurs only finitely often, and some $B(x, 0)$ contains infinitely
many terms.* Let $(u_j)$ be the subsequence of the terms that lie in $B(x, 0)$.
Each basic neighbourhood $B(x, n)$ omits only the finitely many points
$s_x(k)$, $k < n$, of $B(x, 0)$, and each of them occurs only finitely often in
$(u_j)$, so all but finitely many terms $u_j$ lie in $B(x, n)$. Hence
$u_j \to x$ in $X$, and so in $X^*$, since $X$ is open in $X^*$ with its own
topology.

*Each $B(x, 0)$ contains only finitely many terms.* Then $v_k \to \infty$. Let
$W$ be a neighbourhood of $\infty$; it contains a set $\{\infty\} \cup (X \setminus K)$
with $K \subseteq X$ closed and compact. By the theorem that
[compact sets lie in finitely many basic neighbourhoods](../rational-sequence-topology/results/compact-sets-covered-by-basic-neighbourhoods.md),
$K \subseteq \bigcup_{x \in A} B(x, 0)$ for a finite set $A$, so only finitely
many terms lie in $K$. Every other term lies in $W$. $\blacksquare$
