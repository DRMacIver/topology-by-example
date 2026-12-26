---
name: Strictly Fréchet–Urysohn spaces have $\alpha_2$
kind: implication
hypotheses: [strictly-frechet-urysohn]
conclusion: alpha-2
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.alphaTwo
---
## Statement

Every [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) space
has [property $\alpha_2$](../properties/alpha-2.md).

## Proof

Suppose $(S_n)$ are countably infinite sets converging to $x$.
Exhaust their union by increasing finite sets $E_i$, and choose a sequence
$k(i)$ taking each natural number infinitely often. Each set
$S_{k(i)}\setminus E_i$ has $x$ in its closure, since every neighbourhood
of $x$ contains all but finitely many points of $S_{k(i)}$.

Choose $a_i\in S_{k(i)}\setminus E_i$ converging to $x$. The range $A$ of
this sequence converges to $x$ as a set. For each $n$, the intersection
$A\cap S_n$ is infinite. Otherwise $E_i$ contains that intersection for
every sufficiently large $i$, which is impossible at a late index with
$k(i)=n$. Thus $A$ is the required countably infinite set. $\blacksquare$
