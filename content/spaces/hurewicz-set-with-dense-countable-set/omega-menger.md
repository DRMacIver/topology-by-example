---
value: true
status: lean
lean: TopologyByExample.SpikedHurewiczSet.dense_omegaMenger
---
Hurewicz spaces are Menger, so every finite power of $A$ is Menger, and hence
[$A$ is ω-Menger](../../theorems/omega-selection-powers.md). Let $D$ be the set of added points with the discrete topology. It is countable, so it is
[Markov Rothberger](../../theorems/countable-implies-markov-rothberger.md) and in particular strategically Menger, and the
[disjoint sum $A\sqcup D$ is ω-Menger](../../theorems/sum-strategic-omega-selection.md).

The identity on points is a continuous surjection $f\colon A\sqcup D\to X$. For each $n$ the power $f^n$ maps the Menger
space $(A\sqcup D)^n$ onto $X^n$, which is therefore Menger. Thus
[$X$ is ω-Menger](../../theorems/omega-selection-powers.md). $\blacksquare$
