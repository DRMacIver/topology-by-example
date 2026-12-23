---
value: false
status: lean
lean: TopologyByExample.LuzinLadders.not_omegaChooseGroupable
---
Let $L=\rho[X]=\mathbb Q\cup\{r_x:x\in I\}$, with [$\rho$](index.md) the continuous injection into the line. By
condition 3 of the definition a meagre set contains $r_x$ for only countably many $x$. Since $L$ is uncountable, it is
a [Luzin set](../../glossary/special-sets-of-reals.md).

The space $X$ is [$\omega$-Rothberger](omega-rothberger.md), so it is
[$\omega$-Menger](../../theorems/omega-rothberger-implies-omega-menger.md). Let $(\mathcal V_n)$ be a sequence of
$\omega$-covers of $L$. Since $\rho:X\to L$ is a continuous surjection, the preimages of the members of $\mathcal V_n$
form an $\omega$-cover of $X$. Choose finite $\mathcal W_n\subseteq\mathcal V_n$ such that the preimages of the
members of $\bigcup_n\mathcal W_n$ form an $\omega$-cover of $X$. Every finite subset of $L$ is the image of a finite
subset of $X$, so $\bigcup_n\mathcal W_n$ is an $\omega$-cover of $L$. Hence $L$ is $\omega$-Menger. An
$\omega$-Menger Luzin set of reals [does not have groupable
$\omega$-subcovers](../../theorems/luzin-omega-menger-not-groupable.md). Since [continuous images inherit the property
of having them](../../theorems/omega-choose-groupable-continuous-images.md) and $L=\rho[X]$, the space $X$ does not
have them either. $\blacksquare$
