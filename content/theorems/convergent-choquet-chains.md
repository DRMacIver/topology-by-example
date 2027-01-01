---
name: 'A chain criterion for convergent play in $C$-spaces'
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.iff_chains
concerns:
  properties: [c-space, convergently-strongly-choquet]
---
## Statement

A [$C$-space](../properties/c-space.md) is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
if and only if every sequence $(y_n)$ satisfying
$$y_{n+1}\in\operatorname{int}(\uparrow y_n)\quad(n\in\mathbb{N})$$
has an upper bound in the closure of its range, where $\uparrow y$ is the
principal upper set of $y$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).

## Proof

*From chains to a strategy.* Given a mark $x_n$ in an open set $U_n$,
choose $y_n\in U_n$ with $x_n\in\operatorname{int}(\uparrow y_n)$.
Reply with this interior, which lies in $U_n$ since $U_n$ is an upper set.
Then $y_{n+1}$ belongs to the reply. Take an upper bound $p$ in the
closure of the range. Each $U_n$ contains $p$ because it contains $y_n$.
Every open neighbourhood of $p$ contains some $y_n$, so it contains
$\uparrow y_n$ and hence $U_{n+1}$.

*From a strategy to an upper bound.* Play the prescribed points $y_n$
as marks against a convergent strategy. Start with $U_0=X$. After the
reply $V_n$ take $U_{n+1}=V_n\cap\operatorname{int}(\uparrow y_n)$.
This contains $y_{n+1}$ since $V_n$ is an upper set containing $y_n$.
The resulting limit belongs to every $U_{n+1}$, so it bounds all $y_n$.
Every neighbourhood of the limit contains some $U_n$ and thus some
$y_n$. $\blacksquare$
