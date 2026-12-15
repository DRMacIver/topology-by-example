---
name: A space that is pseudometrizable and k-Menger is hemicompact
kind: implication
hypotheses:
- pseudometrizable
- k-menger
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.k11_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k11_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md) and [is k-Menger](../properties/k-menger.md), then $X$ [is hemicompact](../properties/hemicompact.md).

## Proof

Fix a pseudometric $d$ inducing the topology of $X$. We show that
every point has a compact neighbourhood.

*Compact neighbourhoods.* Suppose that some $x\in X$ has none. For
each $n\in\mathbb N$ the closed ball
$$
F_n=\{y\in X:d(x,y)\le 1/(n+1)\}
$$
is then noncompact. Take a cover of $F_n$ by open sets of $X$ with no
finite subcover and adjoin $X\setminus F_n$. This gives an open cover
of $X$ no finite part of which covers $F_n$. Its finite unions form a
$k$-cover $\mathcal U_n$, since they are proper and each compact set
lies in one of them.

Apply the $k$-Menger property to the sequence $(\mathcal U_n)$. The
finitely many sets selected from $\mathcal U_n$ together miss some
$x_n\in F_n$, since they use only finitely many sets of the original
cover. Now $x_n\to x$, so $\{x\}\cup\{x_n:n\in\mathbb N\}$ is compact.
No selected set contains this compact set, since each set selected at
turn $n$ misses $x_n$. This contradicts the choice of the selections.

*Hemicompactness.* We have proved that $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md).
Also, [$k$-Menger spaces are $k$-Lindelöf](k-menger-implies-k-lindelof.md)
and [$k$-Lindelöf spaces are Lindelöf](k-lindelof-implies-lindelof.md).
Thus $X$ is σ-compact since
[weakly locally compact Lindelöf spaces are σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md).
It follows that $X$ is hemicompact by the theorem that
[weakly locally compact σ-compact spaces are hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md). $\blacksquare$
