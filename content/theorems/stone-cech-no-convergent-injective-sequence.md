---
name: No injective sequence converges in βℕ
kind: general
status: lean
lean: TopologyByExample.StoneCechNaturals.not_injective_of_tendsto
concerns:
  spaces: [stone-cech-naturals, stone-cech-remainder]
---
## Statement

No injective sequence in $\beta\mathbb N$ converges to a point of $\beta\mathbb N$.

## Proof

The space $\beta\mathbb N$ is extremally disconnected and Hausdorff, hence [sequentially discrete](extremally-disconnected-t2-implies-sequentially-discrete.md). Every convergent sequence is therefore eventually equal to its limit. An injective sequence cannot be eventually constant. $\blacksquare$
