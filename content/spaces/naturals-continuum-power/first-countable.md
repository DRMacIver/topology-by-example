---
value: false
status: lean
lean: TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
---
Suppose the zero function has a countable neighbourhood base $\{U_n : n \in \mathbb{N}\}$. Inside each $U_n$, choose a basic cylinder $C_n$ containing the zero function. Each $C_n$ restricts only finitely many coordinates, so the union of the restricted coordinate sets over all $n \in \mathbb{N}$ is countable. Since $I$ is uncountable, choose $a \in I$ outside that union. None of the cylinders $C_n$ (and hence none of the $U_n$) is contained in the open neighbourhood $\{f \in \mathbb{N}^I : f(a) = 0\}$, because the $a$-coordinate is unrestricted in every $C_n$. This contradicts that $\{U_n : n \in \mathbb{N}\}$ is a neighbourhood base. $\blacksquare$
