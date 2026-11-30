---
name: The isolated points are the primes
status: lean
lean: TopologyByExample.DivisorTopology.isOpen_singleton_iff
order: 2
---
## Statement

For $n \in X$, the set $\{n\}$ is open if and only if $n$ is prime.

## Proof

Since $U_n$ is the smallest open set containing $n$, the set $\{n\}$ is open if and only if
$U_n = \{n\}$, that is, if and only if the only divisor of $n$ that is at least $2$ is $n$ itself.
This says exactly that $n$ is prime. $\blacksquare$
