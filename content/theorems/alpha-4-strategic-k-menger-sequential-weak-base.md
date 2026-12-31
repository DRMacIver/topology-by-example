---
name: 'Countable weak bases from $\alpha_4$ and the $k$-Menger game'
kind: implication
hypotheses: [alpha-4, sequential, strategically-k-menger, countable-closed-pseudocharacter]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.CoverGames.weak_of_alphaFour
lean_proof: "@TopologyByExample.CoverGames.weak_of_alphaFour X t h1 h2 h3 h4"
---
## Statement

Every [sequential](../properties/sequential.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
[$\alpha_4$](../properties/alpha-4.md) space with
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [weakly first countable](../properties/weakly-first-countable.md).

## Proof

Use the decreasing sets $B_n(x)$ from the
[proof of $\alpha_1$](alpha-4-strategic-k-menger-implies-alpha-1.md).
Each open set contains one of these sets at each of its points.

Conversely, suppose $U$ satisfies this last condition. If a sequence
in $X\setminus U$ converged to $x\in U$, choose $B_n(x)\subseteq U$.
Every neighbourhood of $x$ misses only finitely many points of the
range. Hence only finitely many of its points lie outside $B_n(x)$. Thus the whole range is
finite. Countable closed pseudocharacter
[implies Hausdorffness](countable-closed-pseudocharacter-implies-t2.md),
so this finite range is closed and cannot have $x$ as a limit.
Hence $X\setminus U$ is sequentially closed and therefore closed.
This proves that the sets $B_n(x)$ form weak bases. $\blacksquare$
