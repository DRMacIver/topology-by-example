---
value: true
status: lean
lean: instance
---
By [the description of $X$ as a wedge](results/wedge.md), $X$ is homeomorphic to the space
obtained from $\mathbb{R} \times D$ ($D$ discrete) by collapsing $\{0\} \times D$ to a point. The
space $\mathbb{R} \times D$ is metrizable, hence
[regular](../../theorems/metrizable-implies-regular.md), and weakly locally compact (each point
$(t, \ell)$ has the compact neighbourhood $[t - 1, t + 1] \times \{\ell\}$), so it is a Baire space
by the theorem that
[weakly locally compact regular spaces are Baire spaces](../../theorems/regular-weakly-locally-compact-implies-baire.md).
The set $\{0\} \times D$ is closed with empty interior (every neighbourhood of $(0, \ell)$
contains points $(t, \ell)$ with $t \ne 0$). So the quotient is a Baire space, by the theorem that
[collapsing a closed set with empty interior in a Baire space gives a Baire space](../../theorems/collapse-baire.md).
$\blacksquare$
