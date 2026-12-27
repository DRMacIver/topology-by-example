---
name: 'Well-filtered $C$-spaces have the Scott topology'
kind: implication
hypotheses: [c-space, well-filtered]
conclusion: scott
status: lean
lean: TopologyByExample.scottTopologySpace_of_cSpace_of_wellFilteredSpace
---
## Statement

Every [well-filtered](../properties/well-filtered.md)
[$C$-space](../properties/c-space.md) $X$ has the
[Scott topology](../properties/scott.md) of its
[specialisation preorder](../glossary/specialisation-preorder.md).

## Proof

*Every open set is Scott-open.* Let $U$ be open. It is an upper set.
Suppose a nonempty [directed](../glossary/dcpo.md) set $D$ has a least
upper bound $s \in U$.
The principal upper sets $\uparrow d$ for $d \in D$ form a filtered
family. Indeed, given $a,b \in D$, take an upper bound $c \in D$ of
both. Then $\uparrow c \subseteq \uparrow a \cap \uparrow b$.
Each $\uparrow d$ is saturated, being an upper set. It is compact since
any open set containing $d$ contains all of $\uparrow d$.

The intersection of the family consists of the upper bounds of $D$,
so it equals $\uparrow s \subseteq U$. By well-filteredness, $\uparrow d \subseteq U$
for some $d \in D$. Hence $d \in D \cap U$.

*Every Scott-open set is open.* Let $U$ be Scott-open and $x \in U$. Put
$$
D_x = \{y \in X : x \in \operatorname{int}(\uparrow y)\}.
$$
By the $C$-space condition, $D_x$ meets every open neighbourhood of $x$.
In particular $D_x$ is nonempty. For $y,z \in D_x$ it meets
$\operatorname{int}(\uparrow y) \cap \operatorname{int}(\uparrow z)$,
so it contains an upper bound of $y,z$.

Each member of $D_x$ lies below $x$. Every open neighbourhood of $x$
contains a member of $D_x$ and hence every upper bound of $D_x$.
Thus each upper bound lies above $x$, making $x$ a least
upper bound of $D_x$. Scott openness gives a point $y \in D_x \cap U$,
and $x \in \operatorname{int}(\uparrow y) \subseteq \uparrow y \subseteq U$.
This proves that $U$ is open. $\blacksquare$
