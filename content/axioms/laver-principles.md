---
name: Small ω-hitting subfamilies and a large bounding number
lean: TopologyByExample.Alpha.LaverPrinciples
consistency: Both assertions hold after the countable support iteration of Laver forcing of length $\omega_2$ over a model of CH.
references:
  - source: miller-tsaban-laver
    locator: '§3 before Theorem 3.2, Lemma 3.5 and Proposition 3.7'
    note: 'consistency of the two assertions in the Laver model, using the value of the bounding number and the equivalence of the two small subfamily properties.'
---
## Statement

A family $\mathcal H$ of infinite subsets of $\mathbb N$ is
*$\omega$-hitting* if for every sequence $(A_i)_{i\in\mathbb N}$ of
infinite subsets of $\mathbb N$ there is one $B\in\mathcal H$ such that
$A_i\cap B$ is infinite for every $i$.

The **Laver principles** are the conjunction of the following assertions.

* Every $\omega$-hitting family has an $\omega$-hitting subfamily of
  size at most $\aleph_1$.
* The [bounding number](bounding-number-aleph-one.md) $\mathfrak b$
  exceeds $\aleph_1$. Equivalently, for any family of at most $\aleph_1$
  functions from $\mathbb N$ to $\mathbb N$, one function eventually
  dominates every member of the family.

Both assertions hold in the [Laver model](../theorems/laver-model.md).
Under [CH](ch.md) the first assertion holds simply by taking the entire
family, and the second fails. Together the two assertions give
[the implication from $\alpha_2$ to $\alpha_1$](../theorems/laver-alpha-2-implies-alpha-1.md).
