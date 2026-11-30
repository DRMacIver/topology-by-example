---
property: first-countable
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.CofiniteTopology.not_firstCountableTopology
---
We show that no point $x$ has a countable neighbourhood base. Let
$U_0, U_1, \dots$ be neighbourhoods of $x$. Each $U_n$ contains an open set
containing $x$, so its complement $F_n$ is finite, and $\bigcup_n F_n$ is
countable. Since $X$ is uncountable, there is $y \ne x$ lying in no $F_n$. Then
$X \setminus \{y\}$ is a neighbourhood of $x$ that contains no $U_n$, since
$y \in U_n$ for every $n$. $\blacksquare$
