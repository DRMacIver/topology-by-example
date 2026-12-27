---
name: 'Countable character from $G_\delta$ points and pseudocompactness'
kind: implication
hypotheses: [completely-regular, pseudocompact, gdelta-points]
conclusion: first-countable
status: lean
lean: TopologyByExample.OpenClusters.first_countable
---
## Statement

A completely regular pseudocompact space in which each point is
a $G_\delta$ is first countable.

## Proof

Fix $x$ and choose open neighbourhoods $U_n$ whose intersection
is $\{x\}$. By regularity choose open neighbourhoods $V_n$ of $x$
with $\overline{V_n}\subseteq U_n$. Every ultrafilter containing
all $V_n$ [converges](pseudocompact-ultrafilter-test.md), and its
limit lies in all $\overline{V_n}$, hence equals $x$.

The finite intersections of the $V_n$ form a neighbourhood base.
Otherwise some neighbourhood of $x$ would contain none of them,
so its complement and the $V_n$ would extend together to an
ultrafilter contradicting convergence. $\blacksquare$
