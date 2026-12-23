---
property: has-countable-dispersion-set
when: [ends]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.hasCountableDispersionSet
lean_proof: "TopologyByExample.EndTree.Space.hasCountableDispersionSet h_ends"
---
Let $D$ be the set of all points of $K$ whose height is rational and less than $1$. We show that $D$ is countable. Let $[x,t]\in D$, and let $t\le t_k$. Then $[x,t]=[z,t]$ for the sequence $z$ with $z_n=x_n$ for $n<k$ and $z_n=0$ for $n\ge k$. There are only countably many such sequences.

Let $S$ be a connected subset of the complement of $D$ in the refined topology. It is also connected in the topology of $K$. The heights of the points of $S$ form an interval that contains no rational number less than $1$. So all points of $S$ have the same height $t$. For every $n$ the coordinate $x_n\max(0,t-t_n)$ of the points $[x,t]\in S$ has at most two values. As a continuous function on the connected set $S$, it is constant. So $S$ has at most one point. $\blacksquare$
