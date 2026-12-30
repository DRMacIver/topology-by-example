---
name: Finite supports cannot be a $G_\delta$ in a proper ideal agreement topology
kind: general
concerns:
  properties: [perfectly-normal]
status: lean
lean: TopologyByExample.LuzinBoolean.Ideal.finiteSupports_not_isGδ
---
## Statement

Let $\mathcal I$ be a proper ideal of subsets of $J$ containing all
finite subsets. Give $\mathcal P(J)$ the
[topology of agreement on $\mathcal I$](ideal-agreement-baire.md).
The set of all finite supports
$\mathrm{Fin}(J)=\{x\subseteq J:x\text{ is finite}\}$ is not a $G_\delta$.

## Proof

Take any sequence of open sets $U_n$ containing $\mathrm{Fin}(J)$.
Start with $x_0=A_0=\varnothing$. Given a finite $x_n$ and
$A_n\in\mathcal I$, choose $B_n\in\mathcal I$ with
$N(x_n,B_n)\subseteq U_n$. Set
$$
A_{n+1}=A_n\cup x_n\cup B_n.
$$
This belongs to the ideal, so there exists $i_n\notin A_{n+1}$.
Put $x_{n+1}=x_n\cup\{i_n\}$.

The supports grow strictly, so $x=\bigcup_n x_n$ is infinite.
Every point added after $x_n$ was chosen lies outside $A_{n+1}$.
Thus $x$ agrees with $x_n$ on $B_n$ and belongs to $U_n$ for each
$n$. No such intersection equals $\mathrm{Fin}(J)$. $\blacksquare$
