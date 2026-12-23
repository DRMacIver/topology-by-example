---
value: true
status: lean
lean: TopologyByExample.TailCleanup2MainClosures.thomasCorkscrew_frechetUrysohnSpace
---
We show that the auxiliary space $Z$ is Fréchet–Urysohn. The quotient map $q:Z\to X$ is a continuous surjection, and it is [closed](regular.md). So $X$ is Fréchet–Urysohn as well, because [closed continuous images of Fréchet–Urysohn spaces are Fréchet–Urysohn](../../theorems/closed-image-frechet-urysohn.md).

Let $A\subseteq Z$ and $z\in\overline A$.

*Case $z\in P_n$ for some $n\in\mathbb Z$.* The set $P_n$ is open in $Z$, so $z$ lies in the closure of $A\cap P_n$ in $P_n$. The space $P_n$ is a copy of the Thomas plank, which is [Fréchet–Urysohn](../thomas-plank/frechet-urysohn.md). So some sequence in $A\cap P_n$ converges to $z$.

*Case $z=a^+$ or $z=a^-$.* For $N\in\mathbb N$ let $T_N=\{a^+\}\cup\bigcup_{n\ge N}P_n$ if $z=a^+$, and $T_N=\{a^-\}\cup\bigcup_{n\le -N}P_n$ if $z=a^-$. The sets $T_N$ are open, they decrease as $N$ increases, and every neighbourhood of $z$ contains one of them. Choose $z_N\in A\cap T_N$ for each $N$. The sequence $(z_N)$ converges to $z$. $\blacksquare$
