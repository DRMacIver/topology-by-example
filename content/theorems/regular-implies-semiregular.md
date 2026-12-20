---
name: Regular spaces are semiregular
kind: implication
hypotheses: [regular]
conclusion: semiregular
status: lean
lean: TopologyByExample.semiregularSpace_of_regularSpace
cross_ids:
  pi-base: [T000155]
---
## Statement

Every [regular](../properties/regular.md) space is
[semiregular](../properties/semiregular.md): the regular open sets, the open sets
$V$ with $V = \operatorname{int} \overline{V}$, form a base.

## Proof

We first show that for an open set $O$ the set $R = \operatorname{int} \overline{O}$
is regular open. Since $R \subseteq \overline{O}$, we have
$\overline{R} \subseteq \overline{O}$ and so
$\operatorname{int} \overline{R} \subseteq \operatorname{int} \overline{O} = R$.
Conversely, $R$ is open and contained in $\overline{R}$, so
$R \subseteq \operatorname{int} \overline{R}$.

Now let $X$ be regular, let $W$ be open and $x \in W$. By the
[equivalent form of regularity](../properties/regular.md), $W$ contains a closed
neighbourhood $C$ of $x$. Let $V = \operatorname{int} \overline{\operatorname{int} C}$,
a regular open set by the first paragraph. The open set $\operatorname{int} C$
contains $x$ and is contained in $\overline{\operatorname{int} C}$, so
$x \in \operatorname{int} C \subseteq V$. And
$V \subseteq \overline{\operatorname{int} C} \subseteq C \subseteq W$, since $C$ is
closed. So every open set is a union of regular open sets. $\blacksquare$
