---
name: Strict selection in Fréchet–Urysohn $\alpha_2$ spaces
kind: implication
hypotheses: [frechet-urysohn, alpha-2]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.of_alphaTwo
lean_proof: "@TopologyByExample.StrictlyFrechetUrysohn.of_alphaTwo X t h1 h2"
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
[property $\alpha_2$](../properties/alpha-2.md) is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Let $x\in\bigcap_n\overline{A_n}$. Whenever $A_n$ has a point in every
neighbourhood of $x$ simultaneously, choose such a point. These choices
already lie in every neighbourhood of $x$.

For each remaining $n$ take a sequence in $A_n$ converging to $x$.
Its range $S_n$ is infinite, since each finite subset of $A_n$ can be
avoided by a neighbourhood of $x$. If there are any such indices, apply
$\alpha_2$ to these sets, repeating one if necessary. Obtain a set $B$
converging to $x$ that meets each $S_n$ in infinitely many points.
Choose $a_n\in B\cap S_n$ successively, avoiding the earlier choices in
this step. Every neighbourhood misses only finitely many points of $B$,
and hence only finitely many of these distinct choices. Together with the
initial choices this gives a sequence converging to $x$. $\blacksquare$
