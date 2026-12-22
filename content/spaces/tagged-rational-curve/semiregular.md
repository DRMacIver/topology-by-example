---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.semiregular
---
## Proof

A set $S$ is *regular open* if $S$ is the interior of $\overline S$. We show that every point has a neighbourhood base of regular open sets. For $S\subseteq X$ let $S'$ be the interior of $\overline S$. If $S$ is open, then $S\subseteq S'$, so it suffices to show that $S'\subseteq S$.

*Observation.* An isolated point in $S'$ belongs to $S$. If $\ell_x\in S'$, then $c(x),d_x\in S'$, so $c(x),d_x\in S$. If $\omega\in S'$, then $S'=X$, so $S$ contains all isolated points. Finally, $S'\cap N$ is contained in the interior of the closure of $S\cap N$ in $N$, because $N$ is open.

As a subspace of a product of lines, $N$ is regular, so its regular open sets [form a base](../../theorems/regular-implies-semiregular.md).

* *A regular open set $V$ of $N$ is regular open in $X$.* It contains no isolated point of $X$. By the observation $V'$ contains neither an isolated point nor any $\ell_x$ nor $\omega$, and $V'\cap N\subseteq V$. This gives a neighbourhood base at each point of $N$.
* *A set $\{z\}$ with $z$ isolated is regular open.* The open set $N$ is disjoint from $\{z\}$, so $\{z\}'$ does not meet $N$. By the observation it contains no other isolated point. If it contained $\ell_x$ or $\omega$, it would contain a point of $N$.
* *If $V$ is a regular open set of $N$ containing $x\in N_1$, then $S=\{\ell_x,c(x),d_x\}\cup V$ is regular open.* By the observation the isolated points in $S'$ are $c(x)$ and $d_x$, and $S'\cap N\subseteq V$. If $\ell_y\in S'$, then $d_y\in S$, so $y=x$. Also $\omega\notin S'$, since $S$ does not contain all isolated points. These sets form a neighbourhood base at $\ell_x$.
* *The point $\omega$* has only the neighbourhood $X$, which is regular open. $\blacksquare$
