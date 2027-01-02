---
name: 'Fixing one upward closed condition after a finite addition'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.fix_witness
---
## Statement

Let $L\subseteq\mathbb N$ be infinite. Suppose a countable
collection of upward closed families of subsets of $\mathbb N$
covers all infinite subsets of $L$. Then one family $\mathcal A$
in the collection admits a finite $E\subseteq L$ and an infinite
$M\subseteq L$ such that
$$
E\cup J\in\mathcal A\qquad\text{for every infinite }J\subseteq M.
$$

## Proof

Suppose otherwise. The collection is nonempty since it covers $L$.
List its members as $\mathcal A_0,\mathcal A_1,\ldots$, allowing
repetitions. Start with $E_0=\varnothing$ and $M_0=L$. At step
$n$ choose an infinite $M_{n+1}\subseteq M_n$ with
$E_n\cup M_{n+1}\notin\mathcal A_n$. Choose $a_n\in M_{n+1}$
with $a_n>n$ and put $E_{n+1}=E_n\cup\{a_n\}$.

The set of all the $a_n$ is infinite. For every $n$ it is contained
in $E_n\cup M_{n+1}$, so by upward closure it does not belong to
$\mathcal A_n$. This contradicts the covering assumption.
$\blacksquare$
