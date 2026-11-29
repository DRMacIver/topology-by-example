---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
---
The space is first countable if $\mathfrak{t} = \aleph_1$, and not first
countable if $\mathfrak{t} \ne \aleph_1$. Every natural number is isolated, so
only the indices matter.

## If $\mathfrak{t} = \aleph_1$

Then $\tau = \omega_1$, by the theorem that
[the least ordinal that indexes a tower is the initial ordinal of the tower number](../../theorems/tower-length-initial-ordinal.md),
so every index $\alpha$ has only countably many
predecessors. The sets $B(\gamma, \alpha, F)$, for $\gamma \in \{-1\} \cup \alpha$
and finite $F \subseteq \mathbb{N}$, are therefore countably many, and they form
a neighbourhood base at $\alpha$. So $X$ is first countable. $\blacksquare$

## If $\mathfrak{t} \ne \aleph_1$

Then $\tau > \omega_1$, by the same theorem and since
[the tower number is uncountable](../../theorems/tower-number-uncountable.md),
so $\omega_1$ is an index. We show that it has no
countable neighbourhood base. Suppose that $N_0, N_1, \dots$ is one. Each $N_n$
contains a basic set $B(\gamma_n, \omega_1, F_n)$ with $\gamma_n < \omega_1$. The
countable set $\{\gamma_n + 1 : n \in \mathbb{N},\ \gamma_n \ne -1\} \cup \{0\}$
of countable ordinals has an upper bound $\beta < \omega_1$, since
[every countable subset of $\omega_1$ is bounded above](../omega-one/results/countable-sets-bounded.md).
Then $\gamma_n < \beta < \omega_1$ for every $n$. The set
$B(\beta, \omega_1, \emptyset)$ is a neighbourhood of $\omega_1$, so it contains
some $N_n$. But $\beta \in B(\gamma_n, \omega_1, F_n) \subseteq N_n$, since
$\gamma_n < \beta \le \omega_1$, whereas $\beta \notin B(\beta, \omega_1, \emptyset)$.
This contradiction shows that $X$ is not first countable. $\blacksquare$
