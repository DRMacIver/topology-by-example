---
property: omega-lindelof
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.MarkedScottSum.not_omegaLindelof
---
Take all open sets containing both copies of $\{a\}$ at only finitely
many marks $a$. They are proper since $A$ is uncountable. By the
[compact target result](../results/finite-diagonal.md), every finite
set lies in one of them. But a countable subfamily accounts for both
copies at only countably many marks. At any other mark the two copies
form a finite set contained in no member of that subfamily.
$\blacksquare$
