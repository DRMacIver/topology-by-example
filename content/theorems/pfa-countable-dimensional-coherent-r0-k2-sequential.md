---
name: 'Sequentiality of coherent countable-dimensional $R_0$ $k_2$-spaces under PFA'
kind: implication
hypotheses: [k2-space, countable-tightness, r0, coherent, countable-dimensional]
conclusion: sequential
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.OrdinalCopies.sequential_coherent
lean_proof: "TopologyByExample.OrdinalCopies.sequential_coherent (TopologyByExample.SetTheory.PFAFor.base a1) a2"
references:
- source: bella-dow-hernandez-gutierrez-2019
  locator: 'Section “Forcing copies of $\omega_1$”'
  note: The ordinal selection argument adapts this forcing to distinguish images in an $R_0$ space.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [coherent](../properties/coherent.md),
[countable-dimensional](../properties/countable-dimensional.md)
[$R_0$](../properties/r0.md) [$k_2$-space](../properties/k2-space.md)
of [countable tightness](../properties/countable-tightness.md)
is [sequential](../properties/sequential.md).

## Proof

Let $X$ satisfy the hypotheses. Write $[x]=\overline{\{x\}}$. By $R_0$ these
sets are the classes of topological indistinguishability. Write $[B]$ for
the saturation of a set $B$, the union of the classes meeting it.

Suppose $A$ is sequentially closed but not closed. Choose a continuous
$g:K\to X$ from a compact Hausdorff space and
$z\in\overline H\setminus H$, where $H=g^{-1}(A)$. For each $y\in H$
choose a closed neighbourhood $V_y$ of $z$ missing $g^{-1}([g(y)])$.
This is possible since constant sequences give $[A]=A$.

By the [ordinal selection argument](pfa-countable-dimensional-us-k2-sequential.md)
there are $y_\alpha\in H$ for $\alpha<\omega_1$ such that
$y_\beta\in V_{y_\alpha}$ for $\alpha<\beta$ and
$\alpha\mapsto x_\alpha=g(y_\alpha)$ is continuous in the order topology.
Here the neighbourhood tests identify an image class in place of an
individual image point. The countable-dimensional argument applies since
each class is closed, and a clopen set in a zero-dimensional piece
separates any two distinguishable points of that piece. Indistinguishable
images belong to exactly the same open sets, which suffices for both
convergence arguments in the selection.

*Thinning the family.* Call $\alpha$ exceptional if every neighbourhood
of $x_\alpha$ contains a tail of the family. There are only countably
many exceptional indices. Indeed, otherwise some zero-dimensional piece
$D$ of the countable cover contains the images of unboundedly many
exceptional indices. Take two of them. Their images are distinguishable
by the choice of the $V_y$, so they have open neighbourhoods disjoint
on $D$. Both neighbourhoods contain tails, a contradiction.

Past all exceptional indices choose an open neighbourhood $U_\alpha$
of each $x_\alpha$ such that $C_\alpha=\{\beta:x_\beta\notin U_\alpha\}$
is unbounded. These sets are closed by continuity. Put
$C_\alpha=\omega_1$ for the remaining indices. The diagonal intersection
$$
\{\beta:\beta\in C_\alpha\text{ for every }\alpha<\beta\}
$$
is closed and unbounded. For unboundedness, start arbitrarily high and
choose strictly increasing $\beta_n$ with $\beta_{n+1}$ in all $C_\alpha$
for $\alpha<\beta_n$. A countable family of closed unbounded sets has
unbounded intersection, by taking the supremum of an increasing sequence
visiting each member infinitely often. The supremum of the $\beta_n$
lies in the diagonal intersection. Closedness follows by taking limits
for each fixed $\alpha$.

Restrict to this closed unbounded set past the exceptional indices and
reindex in increasing order. Continuity is preserved. The family is now
*right-separated*, meaning each term has an open neighbourhood missing
every later term.

*Closed saturations.* Let $B$ be any compact subset of the family. We
show $[B]$ is closed. Take a continuous $h:L\to X$ from a compact Hausdorff
space and $q\in\overline{h^{-1}([B])}$. For every closed neighbourhood
$N$ of $q$, the set
$$
W_N=[B]\cap[h[N]]
$$
is nonempty and compact. Indeed saturation preserves compactness since
it preserves open covers, and $X$ is coherent. There is a largest index
$m_N$ with $x_{m_N}\in W_N$. To see this, cover $W_N$ by the
right-separating neighbourhoods of its represented terms. The largest
index in a finite subcover works.

Choose $N$ minimising $m_N$. Intersecting $N$ with any other closed
neighbourhood $P$ of $q$ shows that $x_{m_N}\in W_P$.
Thus every such $P$ meets $h^{-1}([x_{m_N}])$. This set is closed,
so $h(q)\in[x_{m_N}]\subseteq[B]$. The $k_2$ condition gives the claim.

The image of each closed initial interval is compact, so its saturation
is closed. Every countable subset of the saturation of the whole family
lies in one such closed set. By countable tightness the saturation of
the whole family is therefore closed. A cluster point of the tails of
$(y_\alpha)$ in $K$ must map into some $[x_\alpha]$, yet it belongs to
$V_{y_\alpha}$. This contradiction proves sequentiality. $\blacksquare$
