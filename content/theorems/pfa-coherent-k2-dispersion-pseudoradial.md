---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, countably tight coherent $k_2$-spaces with countable dispersion are pseudoradial'
kind: implication
hypotheses: [k2-space, countable-tightness, coherent, has-countable-dispersion-set]
conclusion: pseudoradial
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.PfaPseudoradial.coherent_dispersion
lean_proof: "TopologyByExample.PfaPseudoradial.coherent_dispersion (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [coherent](../properties/coherent.md)
[$k_2$-space](../properties/k2-space.md) of
[countable tightness](../properties/countable-tightness.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [pseudoradial](../properties/pseudoradial.md).

## Proof

Suppose a space $X$ as in the statement has a radially closed set
that is not closed. Take a compact Hausdorff test $g\colon K\to X$
and the [associated conditions](pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md).
Write $Y_p=g[p^\circ]$. Each $Y_p$ has at least two points, since
we can refine $p$ to avoid a neighbourhood of any one image point.
We shall find $p$ with $Y_p$ Hausdorff. This contradicts the
[relative separation argument](pfa-pseudoradial-many-limits.md),
which gives $q\le p$ such that no two points of $Y_q$ have disjoint
neighbourhoods in $Y_p$.

Fix a countable dispersion set $D$. For $d\in D$ write
$\downarrow d=\overline{\{d\}}$ and let $\uparrow d$ consist of all
[generalisations](../glossary/specialisation-preorder.md) of $d$.
Starting with any condition, perform the following refinements
for each $d$ in turn.

1. If the image contains $d$, refine to avoid a neighbourhood of $d$.
2. If the image meets the open complement of $\downarrow d$, refine
   into that complement using its open preimage under $g$.
3. If some stronger condition has image disjoint from $\uparrow d$,
   take such a condition.

Take a common lower bound $p$ of the resulting decreasing sequence
and put $Y=Y_p$. Thus $Y\subseteq X\setminus D$, so it is totally
disconnected. Each $\downarrow d$ meeting $Y$ contains $Y$. Also
each $\uparrow d$ meeting $Y$ meets every $Y_q$ with $q\le p$,
so $\uparrow d\cap Y$ is dense in $Y$. Indeed, $p$ can be refined
into any nonempty relatively open subset of $Y$.

Choose open sets $U,V$ of $X$ whose traces partition $Y$ into two
nonempty sets. A point $d\in D$ lying above a point of $Y$ lies
above all of $Y$. Thus $d\in U\cap V$, so $d\notin\overline Y$.
Now let $E$ be the set of points of $D$ lying below some point of $Y$.
If $d\in E$ belonged to $U$, then $U$ would contain $\uparrow d$
and meet $V\cap Y$. The same applies to $V$, so the closed set
$L=\overline E$ misses $Y$.

The [total disconnectedness of $X\setminus D$ implies it is $T_1$](totally-disconnected-implies-t1.md).
Hence any strict generalisation of a point of $Y$ belongs to $D$
and lies outside $\overline Y$, while every strict specialisation
lies in $L$. For each compact $A\subseteq Y$ the
[closedness criterion](coherent-disconnected-compact-traces.md)
makes $A\cup L$ closed in $X$. Thus $A$ is closed in $Y$.

The map $p^\circ\to Y$ induced by $g$ is therefore a closed
surjection, since every closed subset of $p^\circ$ is compact.
Two distinct points of $Y$ have disjoint closed fibres. Enclose
the fibres in disjoint open sets of $p^\circ$ by normality and
take the complements of the images of their complements. These
are disjoint open neighbourhoods in $Y$, as required. $\blacksquare$
