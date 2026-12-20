---
value: true
status: lean
lean: TopologyByExample.OrdinalThreshold.omega
---
Partition the given sequence of [ω-covers](../../properties/omega-rothberger.md)
into infinite subsequences indexed by finite strings of natural numbers.
Assign each string a finite set $D$ to be included in all its selections.
Start with $D=\varnothing$ at the empty string.

*Selections for one string.* In its $n$th cover choose a member $U_n$
containing $D\cup\{p_n\}$. Take $\alpha_n$ with
$A(\alpha_n,n)\subseteq U_n$. Choose a
[countable upper bound](../omega-one/results/countable-sets-bounded.md)
$b$ for all the $\alpha_n$. Set
$$
E=\{p_n:n\in\mathbb N\}\cup\{x_\beta:\beta\le b\}.
$$
If $\beta>b$, then $x_\beta\in U_n$ for every $n\ge e_\beta(b)$,
by taking $\gamma=b$ in the definition of $A(\alpha_n,n)$.
Thus every finite subset of the complement of $E$ lies in some $U_n$.

*Passing to longer strings.* Enumerate the countably infinite set $E$,
giving the $i$th immediate successor the requirement $D\cup\{y_i\}$,
where $y_i$ is the $i$th point of $E$. This determines selections for
all strings by recursion.

For a finite target $F$, start at the empty string. At the current
string choose $n$ with $F\setminus E\subseteq U_n$. If $U_n$ misses
a point of $F$, this point belongs to $E$ and lies outside $D$.
Pass to the successor requiring that point. Each such step increases
$|D\cap F|$, so eventually a selection contains $F$.
$\blacksquare$
