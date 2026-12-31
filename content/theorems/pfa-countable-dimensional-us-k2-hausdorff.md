---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, countably tight countable-dimensional pseudoradial spaces with unique sequential limits are $k_2$-Hausdorff'
kind: implication
hypotheses: [countable-tightness, unique-sequential-limits, pseudoradial, countable-dimensional]
conclusion: k2-hausdorff
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.OrdinalCopies.kTwo_countable
lean_proof: "TopologyByExample.OrdinalCopies.kTwo_countable (TopologyByExample.SetTheory.PFAFor.base a1) a2"
references:
- source: bella-dow-hernandez-gutierrez-2019
  locator: 'Section “Forcing copies of $\omega_1$”'
  note: The ordinal selection argument adapts this forcing to distinguish continuous images.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [countable-dimensional](../properties/countable-dimensional.md)
[pseudoradial](../properties/pseudoradial.md) space of
[countable tightness](../properties/countable-tightness.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

Let $g,h:K\to X$ be continuous, with $K$ compact Hausdorff and $X$
as in the statement. Suppose $z$ lies in the closure of the coincidence
set but $g(z)\ne h(z)$. Since $X$ is $T_1$, take a closed neighbourhood
$D$ of $z$ missing $h^{-1}(\{g(z)\})$. Put
$$
H=D\cap\{y:g(y)=h(y)\}.
$$
Then $z\in\overline H$ and $g(z)\notin g[H]$. For each $y\in H$ choose
a closed neighbourhood $V_y$ of $z$ missing $g^{-1}(\{g(y)\})$.

We use the [ordinal selection argument](pfa-countable-dimensional-us-k2-sequential.md)
for $g$ on $H$. We must show that its neighbourhood tests can be based
at points of $H$. Let $T$ be an intersection of closures of a nonempty
countable family of nonempty countable subsets of $H$ directed downwards
by inclusion. It is nonempty, compact and contained in $D$.

As in that argument, choose a nonempty closed subset $P$ of $T$ cut
out in $T$ by at most $\aleph_1$ open sets, with $g$ constant on $P$.
Repeat the construction for $h$ on $P$, obtaining a nonempty closed
$Q\subseteq P$ cut out in $T$ by at most $\aleph_1$ open sets. Thus
both maps are constant on $Q$. At any $y\in Q$ shrink these open sets to
neighbourhoods of $y$ with closures inside them.

If $y\notin H$, the pseudointersection argument there gives a sequence
in $H$ with all its cluster points in $Q$. By compactness its images
under $g$ and $h$ converge to $g(y)$ and $h(y)$, respectively. These
two image sequences agree term by term, so $g(y)=h(y)$ by uniqueness
of sequential limits. Thus $y\in H$ and the tests are available.

The selection now gives $y_\alpha\in H$ for $\alpha<\omega_1$ with
$y_\beta\in V_{y_\alpha}$ whenever $\beta>\alpha$ and
$\alpha\mapsto g(y_\alpha)$ continuous. Each countable closed initial
segment has compact countable image, hence closed by pseudoradiality
and uniqueness of sequential limits as in the linked proof. Countable
tightness makes the whole image closed. A cluster point in $K$ of
the tails must therefore map under $g$ to some $g(y_\alpha)$, but
it belongs to $V_{y_\alpha}$. This contradiction proves closedness
of the coincidence set. $\blacksquare$
