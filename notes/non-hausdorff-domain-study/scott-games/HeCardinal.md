# A bound from the example of He

## What the rank already tells us

The project uses a cardinal $\kappa$ in its
[version of He's example](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Spaces/HeOrder.lean).
It gives a useful necessary condition for the universal W-space assertion.

**Theorem.** In ZFC,
$$
 \aleph_1\le\kappa\le
 \min\{\operatorname{non}(\mathcal M),\operatorname{non}(\mathcal N)\}.
       \qquad \mathsf S\ \Longrightarrow\ \kappa>\aleph_1.
$$
In particular, either a nonmeagre family or a set of positive outer measure of size $\aleph_1$
refutes $\mathsf S$.

**Proof.** Call a subset of $\prod_k\{0,\ldots,2^{k+1}-1\}$ small if for each $n\in\mathbb N$ it is
caught by countably many slaloms $M_j$ of widths
$$
                         |M_j(k)|\le 2^{\lfloor k/(n+1)\rfloor}.
$$
For each word $x$ some $j$ must have $x(k)\in M_j(k)$ eventually. The cardinal $\kappa$ is the
additivity of this ideal. It is uncountable by countable additivity of smallness under unions. Every
nonsmall set bounds it above, by decomposing into singletons.

Pull back small sets to Baire space by reducing each digit modulo $2^{k+1}$. For $n=0$ every
permitted coordinate set omits a letter. From any cutoff onwards a fixed slalom catches a closed
nowhere dense set, so the pullback is meagre. For measure take the uniform product and use $n=1$. At
coordinate $2j$ a slalom hits with probability at most $2^{-j-1}$. Almost surely there are only
finitely many hits on these coordinates, so the small sets are null. These give the upper bounds.

If $\kappa=\aleph_1$, take a nonempty open set way below the whole space in He's locally compact
Scott dcpo. It contains points of every rank by choosing heights above the finite exclusions. Choose
one per rank. No countable list covers them from below, since ranks are antitone and every countable
list of ranks is bounded strictly below a later rank. By the
[conversion from failed covers](Equivalence.md) this refutes $\mathsf S$. It leaves open whether
this particular space of He is W.

See [HeRank](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/HeRank.lean) and
[HeNull](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/HeNull.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
