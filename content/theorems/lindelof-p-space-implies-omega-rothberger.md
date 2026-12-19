---
name: Lindelöf P-spaces are ω-Rothberger
kind: implication
hypotheses: [lindelof, p-space]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.PSpace.omegaRothberger
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md)
is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Let $X$ be such a space. Its [finite powers are Lindelöf](p-space-lindelof-finite-products.md),
so it is [ω-Lindelöf](omega-lindelof-finite-powers.md).

Given a sequence $(\mathcal U_n)$ of open $\omega$-covers, choose for
each finite $F\subseteq X$ a member $U_n(F)\in\mathcal U_n$ containing
$F$ at every $n$. Then $B(F)=\bigcap_n U_n(F)$ is open by the P-space
property. The $B(F)$ form an $\omega$-cover, since each contains $F$
and is contained in a proper open subset of $X$.

Choose a countable $\omega$-subcover and enumerate it as $(B(F_n))$,
allowing repetitions. Taking $U_n(F_n)$ on turn $n$ gives the required
$\omega$-cover because $B(F_n)\subseteq U_n(F_n)$. $\blacksquare$
