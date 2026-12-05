---
value: true
status: lean
lean: TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.countablyCompactSpace
---
## Proof

Let $\mathcal{U}$ be a countable open cover of $Y$. If no $U \in \mathcal{U}$ equalled $Y$, then each $U \in \mathcal{U}$ would omit some $\iota_2(\gamma_U)$ and hence every $\iota_2(\alpha)$ with $\alpha \ge \gamma_U$. Since $\mathcal{U}$ is countable, the countable set $\{\gamma_U : U \in \mathcal{U}\} \subseteq \omega_1$ has an upper bound $\beta \in \omega_1$, and then $\iota_2(\beta)$ would lie in no member of $\mathcal{U}$, a contradiction. Thus $Y \in \mathcal{U}$, giving a one-element subcover. $\blacksquare$

Since [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), $Y$ is countably metacompact.
