---
value: false
status: lean
lean: TopologyByExample.LiphamUltrafilter.UltrafilterCopies.not_firstCountableTopology
---
## Proof

Let $z = (r, 0)$ with $r \in \mathbb{R}$, and suppose that $z$ has a countable
base of neighbourhoods, which we may take to be decreasing:
$U_0 \supseteq U_1 \supseteq \dots$. Each $U_n$ contains a nonempty open set, so
$U_n \in F$. Since $q$ is free, there is a point $(m_n, x_n) \in U_n$ with
$n \le m_n \in \mathbb{N}$.

Let $Z = \{(m_n, x_n) : n \in \mathbb{N}\}$. It meets every copy in a finite
set, so $X \setminus Z$ is translation-open and belongs to $F$. Thus
$X \setminus Z$ is an open neighbourhood of $z$, and it contains no $U_n$.
$\blacksquare$
