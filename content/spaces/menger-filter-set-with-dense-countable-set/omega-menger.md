---
value: true
status: lean
lean: TopologyByExample.SpikedFilter.dense_omegaMenger
---
Every [finite power of $A$ is Menger](../../theorems/menger-filter-powers.md), and hence
[$A$ is ω-Menger](../../theorems/omega-selection-powers.md). Let $D$ be the set of added points with the discrete topology. It is countable, so it is
[Markov Rothberger](../../theorems/countable-implies-markov-rothberger.md), hence
[strategically Rothberger](../../theorems/markov-rothberger-implies-strategically-rothberger.md) and
[strategically Menger](../../theorems/strategically-rothberger-implies-strategically-menger.md). So the
[disjoint sum $A\sqcup D$ is ω-Menger](../../theorems/sum-strategic-omega-selection.md).

The identity on points is a continuous surjection $f\colon A\sqcup D\to X$. For each $n$ the power $f^n$ maps the Menger
space $(A\sqcup D)^n$ onto $X^n$, which is therefore Menger. Thus
[$X$ is ω-Menger](../../theorems/omega-selection-powers.md). $\blacksquare$
