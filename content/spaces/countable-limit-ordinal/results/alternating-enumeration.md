---
name: A cluster point that is not a limit of the enumeration
status: lean
lean: TopologyByExample.BookIllustrations.alternating_sequence
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 3, p. 60'}
---
## Statement

Consider the real sequence $(a_k)_{k \in \mathbb{N}}$ defined by
$$a_{2n} = \frac{1}{n + 1}, \qquad a_{2n + 1} = 1 + \frac{1}{n + 1}.$$
Its range is $R = \{1/n : n \ge 1\} \cup \{1 + 1/n : n \ge 1\}$. In $\mathbb{R}$, the point $0$ is
an accumulation point of $R$, and every neighbourhood of $0$ meets $R$ in infinitely many points.
Moreover, $0$ is a cluster point of the sequence $(a_k)_{k \in \mathbb{N}}$ in $\mathbb{R}$, yet
the sequence does not converge to $0$.

## Proof

As $n$ ranges over $\mathbb{N}$, the even terms $a_{2n} = 1/(n + 1)$ sweep out
$\{1/n : n \ge 1\}$ and the odd terms $a_{2n + 1} = 1 + 1/(n + 1)$ sweep out
$\{1 + 1/n : n \ge 1\}$, giving the stated range $R$.

The even terms $a_{2n} = 1/(n + 1)$ are pairwise distinct positive numbers tending to $0$. Hence
every neighbourhood of $0$ in $\mathbb{R}$ contains $a_{2n}$ for all sufficiently large $n$, so it
meets $R \setminus \{0\}$ (and indeed $R$ itself) in infinitely many points, and $a_k$ lies in it
for infinitely many indices $k$. Thus $0$ is an accumulation point of $R$ and a cluster point of
$(a_k)_{k \in \mathbb{N}}$. On the other hand, the odd subsequence $(a_{2n + 1})$ converges to $1$.
If $(a_k)$ converged to $0$, its odd subsequence would also converge to $0$, contradicting
uniqueness of limits in $\mathbb{R}$. $\blacksquare$
