---
name: 'A model with a large sparse family of countable sets'
kind: general
status: lean
lean: TopologyByExample.Forcing.ThinBranch.has_model
references:
  - source: spadaro-noetherian-2012
    locator: '§3, Definition 3.1 and Lemma 3.2, p. 5'
    note: 'For sparseness and the related problem with cofinality required. Here the family need only have size greater than the alphabet.'
  - source: wu-kurepa-2025
    locator: '§3, Theorem 3.1, pp. 6–7'
    note: 'The proof for n = 0 constructs a family with countable traces on countable sets from a good scale. The forcing argument here treats the weaker containment condition directly.'
---
## Statement

There is a countable transitive model of ZFC in which some infinite
set $I$ admits a family $\mathcal B$ of nonempty countable subsets
of cardinality $|\mathcal B|>|I|$ such that every countable
$S\subseteq I$ contains only countably many members of $\mathcal B$.

## Proof

Choose a cardinal $\kappa\ge\mathfrak c$ of countable cofinality,
for example the supremum of the first countably many successor
cardinals above $\mathfrak c$. For $|I|=\kappa$, the set
$\mathcal D$ of nonempty countable subsets has size at least
$\kappa^{\aleph_0}>\kappa$. For the first inequality code each
sequence by its graph using an injection $\mathbb N\times I\to I$.
For the second write $I$ as a union of countably many sets of
size below $\kappa$. In any $I$-indexed list of sequences choose
the $n$th letter of a new sequence to differ from every $n$th
letter at indices in the $n$th set.

Use the [forcing for sparse families](sparse-family-compatibility.md).
It is countably closed by taking unions along descending sequences.
Indeed, a mark entering after stage $n$ cannot be contained in
$S_{p_n}$. For each countable $S\subseteq I$ it is dense to
require $S\subseteq S_p$, simply by enlarging $S_p$. Below such
a condition all marks contained in $S$ belong to $A_p$.

Pass to a countable transitive ground model by elementary
substructure and collapse. The features needed are first-order
statements about the alphabet, candidate sets, forcing order and
mark relation. They include countable closure, the dense bound
on marks in any countable $S$ and the
[dense alternative](sparse-family-dense-alternative.md) for every
relation on conditions, candidates and letters. In a generic
extension take $\mathcal B$ to be the union of the mark sets
over the generic filter. Countable closure adds no countable
sequences of ground-model letters, so every countable $S$ in
the extension is ground-model countable. By the dense bound and
directedness, all members of $\mathcal B$ contained in $S$ lie
in a single ground-model countable set of marks.

Suppose a name $\tau$ gives an injection from $\mathcal B$ to
$I$ in the extension. In the ground model take $Z(q,b,i)$ to
mean that $q$ forces the pair of canonical names for $b,i$ to
belong to $\tau$. Meet the dense alternative for this relation.
The first case contradicts totality, since the truth lemma gives
a condition in the filter assigning the actual value, and it
has a common strengthening there with the condition witnessing
that case. The second case puts two distinct pairs with the
same second entry into the function by upward closure of the
filter and the forcing theorem. This contradicts injectivity. $\blacksquare$
