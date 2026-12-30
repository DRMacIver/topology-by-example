---
name: 'Choosing distinct labels with a second label in reserve'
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
At each step the labels chosen or reserved earlier form the union
of two sets of cardinality less than $\mathfrak c$.
This union still has cardinality less than $\mathfrak c$, so
a choice outside it is possible. This works for singular
$\mathfrak c$ as well. $\blacksquare$
