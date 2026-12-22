---
value: true
status: lean
lean: instance
---
[The T₀ quotient of a metacompact space is metacompact](../../theorems/kolmogorov-quotient-metacompact.md), so we show that $S$ is metacompact.

*Step 1: neighbourhoods in $Z$.* There are open sets $A_z\ni z$ for $z\in Z$ such that each point of $Z$ belongs to $A_z$ for only finitely many $z$. Indeed, the space of unglued planks with two further points [has such neighbourhoods](../thomas-corkscrew/metacompact.md). The Thomas corkscrew is a closed image of this space, and [the proof of the theorem on closed images](../../theorems/closed-image-point-finite-neighbourhoods-metacompact.md) carries such neighbourhoods over to closed images. We may assume that $a\notin A_z$ for $z\ne a$ and $b\notin A_z$ for $z\ne b$, since points are closed.

*Step 2: the refinement.* Let $\mathcal W$ be an open cover of $S$. Let $R$ be the set of all $x\in S$ with $x_i=a$ for all $i<s(x)$. For each $x\in R$ choose $W_x\in\mathcal W$ with $x\in W_x$ and open sets $O_i\ni x_i$ with $\operatorname{Box}_{s(x)}(O)\subseteq W_x$, and put
$$
P_x=\{y\in S:y_i\in O_i\cap A_{x_i}\text{ for all }i\ge s(x)\}.
$$
For $i>s(x)$ we have $x_i\ne b$ and so $b\notin A_{x_i}$. So [$P_x$ is an open box](../corkscrew-sequences/results/open-boxes.md). It is contained in $W_x$.

*The sets $P_x$ cover $S$.* Let $y\in S$, and let $x$ be the sequence that arises from $y$ by replacing $y_i$ by $a$ for all $i<s(y)$. Then $s(x)=s(y)$ and $x\in R$. The sequences $x$ and $y$ agree from their common start on, so they belong to the same open sets. Hence $y\in P_x$.

*The cover is point finite.* Let $y\in S$ with $y_i=a$ for all $i\ge n$, and let $x\in R$ with $y\in P_x$. If $i\ge n$ and $i\ge s(x)$, then $a=y_i\in A_{x_i}$, so $x_i=a$. In particular $s(x)<n$ or $s(x)=0$, because otherwise $i=s(x)$ gives $b=x_i=a$. So $x_i=a$ for all $i\ge n$. For $i<s(x)$ also $x_i=a$, as $x\in R$. For $s(x)\le i<n$ we have $y_i\in A_{x_i}$, which leaves only finitely many possible values for $x_i$. So there are only finitely many such $x$. $\blacksquare$
