---
name: 'A closed cover formulation of countable traces'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Traces.closedCovers
concerns:
  properties: [second-countable]
---
## Statement

Assume the first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Given $(x_\xi)_{\xi<\omega_2}$ in a [second countable](../properties/second-countable.md)
space $X$, there is a sequence $(D_n)$ of cofinal subsets of
$\omega_2$ with the following property. Whenever closed sets
$C_j$ for $j\in\mathbb N$ cover the range of $(x_\xi)$, some
$C_j$ contains all $x_\xi$ with $\xi\in D_n$ for some $n$.

## Proof

Number the members of a countable base $(U_i)$ by distinct natural numbers.
Set $A_\xi=\{i:x_\xi\in U_i\}$. List the countably many traces
$E_n$ for this sequence, repeating as needed. The list is nonempty
since otherwise the empty test sets would have to meet some $A_\xi$.
Take
$$
 D_n=\{\xi:A_\xi\subseteq E_n\}.
$$
Each $D_n$ is cofinal by the first requirement on the traces.

Suppose a countable closed cover $(C_j)$ fails the conclusion.
For every $j,n$ some $\xi\in D_n$ has $x_\xi\notin C_j$. A basic
neighbourhood of $x_\xi$ inside the complement shows that
$$
 W_j=\{i:U_i\cap C_j=\varnothing\}
$$
meets $E_n$. By the second requirement some $A_\xi$ meets all $W_j$.
Then $x_\xi$ is in none of the $C_j$, a contradiction. $\blacksquare$
