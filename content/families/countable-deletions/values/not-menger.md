---
property: menger
value: false
when: [nonempty, completely-metrizable, nowhere-locally-compact]
status: lean
lean: TopologyByExample.CountableDeletion.not_menger
---
If $X'$ were Menger, then [so would $X$ be](../results/selections.md).
Complete metrizability makes $X$ paracompact and
[Čech-complete](../../../theorems/completely-metrizable-implies-cech-complete.md),
hence [strongly Choquet](../../../theorems/cech-complete-implies-strongly-choquet.md).
Such a Menger space is
[$C$-scattered](../../../theorems/choquet-menger-c-scattered.md). Applying this
to the nonempty closed set $X$ gives a point with a compact neighbourhood. $\blacksquare$
