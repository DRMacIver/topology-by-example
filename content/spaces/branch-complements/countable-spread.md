---
value: true
status: lean
lean: TopologyByExample.BranchComplements.countableSpread
---
For $x\in A\subseteq X$, let
$$
S(x,A)=\{\alpha<\kappa:D(x,\alpha)\cap A\ne\emptyset\}.
$$
We first show by induction on $n$ that $A$ is finite whenever
$|S(x,A)|\le n$ for every $x\in A$. For $n=0$ there can be at most
one branch in $A$, since two distinct branches have a first difference.

For $n>0$, suppose $A$ contains at least two branches. Let $\alpha$
be the least coordinate at which the branches in $A$ do not all agree.
Both bits occur at $\alpha$, and all earlier bits are common to $A$.
Hence $\alpha\in S(x,A)$ for every $x\in A$. Divide $A$ into two
parts according to the bit at $\alpha$. For either part $B$ and
each $x\in B$, we have $S(x,B)\subseteq S(x,A)\setminus\{\alpha\}$.
Thus both parts are finite by the induction hypothesis.

Now suppose $A$ is discrete. Each $x\in A$ has a basic neighbourhood
meeting $A$ only at $x$, so $S(x,A)$ is finite. The sets
$$
A_n=\{x\in A:|S(x,A)|\le n\}
$$
therefore cover $A$. Each $A_n$ is finite by the preceding argument,
since $S(x,A_n)\subseteq S(x,A)$ for $x\in A_n$. Hence $A$ is
countable. $\blacksquare$
