---
name: 'Reading an increment from its prefixes'
order: 17
status: lean
lean: TopologyByExample.GammaTowers.Chain.level_exact
---
## Statement

Code finite binary words by distinct even integers. Use the
[thresholds](thresholds.md) and let $B_i$ consist of the codes
of words $s$ of length $n$ with
$$
 \big|\{k<n:k\in C_i,\ s(k)=1\}\big|\ge f_i(n).
$$
Then $B$ is a chain. For $r_j=\chi_{E_j}$ and each pair $i,j$,
all sufficiently long prefixes satisfy
$$
 \operatorname{code}(r_j\upharpoonright n)\in B_i
 \quad\Longleftrightarrow\quad j<i.
$$

## Proof

The all-one words eventually pass the threshold at $i$, so
$B_i$ is infinite. For $j<i$ the number of ones counted at
$j$ exceeds that at $i$ by at most $d_{ji}$. The threshold
inequality gives $B_j\subseteq^* B_i$ because only finitely
many words have length below any given bound.

For $j<i$ the prefixes of $r_j$ pass the threshold at $i$
eventually by the bound using $E_j$. For $j\ge i$, the set
$E_j\cap C_i$ is finite since $C_i\subseteq^* C_j$.
Its cardinality bounds the count for every prefix, whereas
$f_i(n)$ tends to infinity. Thus the prefixes eventually
fail the test at $i$. For $j<i$ it follows that infinitely
many prefix codes lie in $B_i\setminus B_j$, proving
strict increase. $\blacksquare$
