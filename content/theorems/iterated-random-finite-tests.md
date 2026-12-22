---
name: Escape from finite observations when both category invariants are large
kind: general
status: lean
lean: TopologyByExample.Forcing.RandomEscape.exists_model
---
## Statement

There is a countable transitive model of ZFC satisfying the
[escape condition for finite observations](cohen-finite-tests.md)
and all the conclusions of the
[finite-support iterated random forcing theorem](fs-iterated-random-model.md).
In particular,
$$
\mathfrak b=\aleph_1
<\operatorname{cov}(\mathcal M)=\operatorname{non}(\mathcal M)
=\mathfrak d=\mathfrak c=\aleph_2
$$
and there is [no Luzin set](../axioms/exists-luzin-set.md).

## Proof

Use the very same extension as in the
[iterated random forcing theorem](fs-iterated-random-model.md).
Write $P_\delta$ for the iteration up to $\delta\leq\omega_2$ and
$x_\xi$ for the random real at stage $\xi$. We show how to choose
the escaping functions from the first bits $x_\xi(0)$.

*Changes of coordinates.* At one stage $\xi$ complement all bits of
the random real. On trees this replaces every string by its bitwise
complement, preserving inclusion, pruning and all level counts. At
later stages translate the names of trees by the change already
defined on earlier conditions. More explicitly, a name gives for
each string a countable set of conditions witnessing its membership.
Translate each of these conditions, and at $\xi$ also reindex the rows
by complementation. Keep the domains of conditions unchanged.

Different labels may represent the same tree. Label zero always denotes
the full tree and matches only itself. For nonzero labels require
each witness in either row to have a corresponding
witness in the other. Inductively every condition has an image, since
we can select one image per witness in the ground model and the
enumeration includes every resulting name. Order is preserved for
all choices of images. Indeed, assuming this at earlier stages, the
image of a generic filter there is a generic filter. Directedness
follows by translating common extensions, and upward closure follows
by translating back and using symmetry. The inverse image of a dense
set is dense by the same argument. Thus corresponding names evaluate
to corresponding trees. This also respects the convention that an
invalid tree name denotes the full tree. Inclusions forced by earlier
conditions are therefore preserved, which proves the induction step.

Close the support of a condition under the supports of all the
witnesses in its tree names, repeating countably many times. This
*hereditary support* is countable. A change outside it allows the
condition itself as an image, by induction on the stages.

*Reserving the bits.* Fix a name for the rule. For each possible
record take an antichain witnessing its membership. The countable
chain condition makes each antichain countable, so the union of
their hereditary supports has size at most $\aleph_1$. Outside this
union reserve distinct stages $d(\alpha,n,i)$ for $\alpha<\omega_1$
and $n,i\in\mathbb N$. Set
$$
g_\alpha(n)=\min\{i:x_{d(\alpha,n,i)}(0)=1\}.
$$
This minimum exists by density. A finite condition leaves some stage
of the column unused, and we may insert the constant tree prescribing
a one there.

Now take a name for $X\subseteq\omega_1$. For each $\eta<\omega_1$
choose $b(\eta)<\omega_1$ strictly above all $\alpha$ whose reserved
stages occur in the hereditary supports of the antichain reading
$\eta\in X$. Fix $\alpha$ with $b[\alpha]\subseteq\alpha$, and abbreviate
$d(\alpha,n,i)$ to $d(n,i)$. Changes at these stages preserve the
witnesses for the rule and for $X\cap\alpha$.

*The relation of answers.* At input $n$, a condition answers $k$ if
it extends a witness for a record $(\alpha,n,k,s)$ with $s\subseteq\alpha$
and a witness for each $\eta\in s$ belonging to $X$. Also allow the
dummy answer zero when no extension can make such an offer. The
resulting ground-model relation is invariant under each of our changes.
A set of conditions is *predense* if every condition is compatible
with one of its members. At each input the answering conditions are
predense.

*The density assertion.* At each $\delta$ consider any ground-model
relation of answers on $P_\delta$ predense at every input and invariant
under each change at a $d(n,i)<\delta$. Below any condition and for
arbitrarily large $n$ we can extend to a condition lying below an
answering condition for some $k$ at $n$ and forcing
$$
x_{d(n,i)}(0)=0\quad\text{for every }i\leq k\text{ with }d(n,i)<\delta.
$$
We prove this by induction. At zero it is just predensity.

At a limit $\delta$ choose $\gamma<\delta$ containing the support of the
given condition. Let $v\in P_\gamma$ answer $k$ at $n$ if $v$ extends
the restriction of some answering condition $r\in P_\delta$.
Restricting common extensions proves predensity. Since changes commute
with restriction and preserve order, the projected relation is invariant
under the required earlier changes. Apply induction and append to the
resulting condition the tail of $r$ from $\gamma$ onwards. For each
remaining required bit strengthen to decide it. If it is one, change
its stage, carrying the answering condition along with the extension.
The result still extends the condition obtained at $\gamma$ and retains
the answer and all previously prescribed zeros.

At $\delta=\beta+1$, take a binary cylinder $C$ on which the final
tree of the given condition has relative measure greater than $3/4$,
strengthening the earlier part to decide the cylinder. Use the full
tree for an absent coordinate. The choice is possible by the density
theorem since the tree has positive measure.

Let $w\in P_\beta$ answer $K$ at $n$ if there are finitely many
answering conditions with answers $k<K$ at $n$ whose restrictions
are extended by $w$ and whose last trees are forced by $w$ to cover
at least $3/4$ of $C$ together. For predensity, first thin the given
relation at $n$ to a countable predense family by taking a maximal
antichain of extensions and retaining one witness for each member.
In the intermediate extension the last trees of the retained witnesses
whose restrictions belong to the filter cover almost every real.
Otherwise a positive closed set in the complement would give a last
condition incompatible with them all. To see the contradiction, append
a name for this last condition to any earlier condition forcing its
existence. Take a common extension with a retained witness and restrict
back to $\beta$. The restriction forces compatibility with that active
witness, as witnessed by the last tree of the common extension.
A finite subfamily covers the required proportion, and we can strengthen in
$P_\beta$ to decide that family and extend all its restrictions.
Take all finite witnesses to define the projected relation. It is
invariant because changes below $\beta$ transport the last trees
without changing their interpretations in corresponding filters.

Raise the threshold for $n$ past the one possible input using stage
$\beta$. Apply induction to this projection. The union of the finite
family meets the given last tree in positive measure inside $C$.
Strengthen the earlier part to choose one member meeting it in
positive measure and use the pruned intersection at $\beta$.
The corresponding answer $k<K$ needs only zeros already secured by
induction. This completes the proof of density.

*Conclusion.* Apply density in the full iteration to the relation
of answers for the given rule and branch. If an offer exists at every
input, then at each input the filter contains a common extension of the
finitely many witnesses for an offer. No member of the filter can then
give a dummy answer. Thus at arbitrarily large inputs $n$ there is an
actual offer $k$ with $k<g_\alpha(n)$, as required. $\blacksquare$
