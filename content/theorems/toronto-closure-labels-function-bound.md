---
name: A bound on closure labels from the number of functions
kind: general
concerns: {properties: [toronto, finite]}
status: lean
lean: TopologyByExample.TorontoBeta.few_of_function_bound
---
## Statement

Let $X$ be an infinite [Toronto space](../properties/toronto.md)
of cardinality $\kappa$ and let $A\subseteq X$ have cardinality
$\mu<\kappa$. At each $x\in X$ define the *closure label*
$$
L_A(x)=\{B\subseteq A:x\in\overline B\}.
$$
If $\kappa^\mu<2^\kappa$, fewer than $\kappa$ distinct labels occur.

## Proof

Given $A\subseteq Y\subseteq X$ with $|Y|=\kappa$, choose a
homeomorphism $f:Y\to X$. Its restriction to $A$ determines the set
of labels occurring on $Y$. Indeed, these labels are exactly
$$
\{B\subseteq A:z\in\overline{f[B]}\},\qquad z\in X,
$$
since for $y\in Y$ and $B\subseteq A$, membership of $y$ in
$\overline B$ is the same in $Y$ and in $X$. Thus at most
$\kappa^\mu$ different sets of labels can occur.

If $\kappa$ labels occur on $X$, discard those occurring on $A$.
There remain $\kappa$ labels. Split them into two families of size
$\kappa$. Keep $A$ and the points carrying labels in the first family,
together with all the points carrying any chosen subset of the second
family. The resulting $Y$ has cardinality $\kappa$. The labels on $Y$
determine the chosen subset, giving $2^\kappa$ possibilities.
This contradicts the bound. $\blacksquare$
