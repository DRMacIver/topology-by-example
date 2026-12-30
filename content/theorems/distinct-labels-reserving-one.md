---
name: 'Continuum many large relations admit choices with distinct labels, each reserving a second label'
kind: general
concerns:
  properties: [rigid, has-dispersion-point]
status: lean
lean: TopologyByExample.SequenceApex.distinct
---
## Statement

Let $p\colon E\to L$ and let $R_i\subseteq E\times L$ for
$i\in J$, where $|J|\leq\mathfrak c$. Suppose for each $i$
and every $B\subseteq L$ of cardinality less than $\mathfrak c$
there is $(a,b)\in R_i$ with $p(a),b\notin B$.
Then one can choose $(a_i,b_i)\in R_i$ with all $p(a_i)$ distinct
and with $p(a_i)\ne b_j$ whenever $i\ne j$.
Equality within a single choice is allowed.

## Proof

Well-order $J$ in its initial ordinal and proceed by recursion.
At each step fewer than $\mathfrak c$ choices have been made, so the
labels chosen or reserved earlier form the union
of two sets of cardinality less than $\mathfrak c$.
This union still has cardinality less than $\mathfrak c$, so
there is $(a_i,b_i)\in R_i$ with both $p(a_i)$ and $b_i$ outside it.
For $j$ earlier than $i$ the sets $\{p(a_i),b_i\}$ and $\{p(a_j),b_j\}$
are therefore disjoint, which gives both conclusions. This works for singular
$\mathfrak c$ as well. $\blacksquare$
