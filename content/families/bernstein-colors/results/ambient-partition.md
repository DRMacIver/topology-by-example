---
name: 'Two colours with ambient matches'
order: 17
axioms: [ch]
status: lean
lean: TopologyByExample.CDHBernstein.partition
references:
  - source: medini-2014-products-cdh
    locator: '§2, p. 5 and §3, pp. 5–6'
    note: 'The correction for overlapping dense sets and an orbit construction in Cantor space.'
  - source: agostini-medini-zdomskyy-2025-cdh-groups
    locator: '§4, p. 5'
    note: 'Attribution of the Cantor space example under Martin’s axiom for σ-centred partial orders.'
---
## Statement

Assume [CH](../../../axioms/ch.md).
Every nontrivial separable real Banach space $V$ admits a partition
into two dense Bernstein sets, both [admitting ambient matches](../index.md).

## Proof

We construct two disjoint increasing sets $X,Y$ and a growing family $G$
of homeomorphisms of $V$, each preserving both sets. All three will
be countable at each stage below $\omega_1$.

*Extending one colour.* Start with $G$ empty and $X,Y$ countable dense.
To obtain $Y$ disjoint from $X$, use the fact that countable sets
have dense complement in the [Baire space](../../../theorems/completely-metrizable-implies-baire.md)
$V$ without isolated points, then take a countable dense subset of that
complement by second countability. A point outside $Y$ can be added
to $X$ together with its images under all finite compositions of maps
in $G$ and their inverses. These countably many points avoid $Y$.
The same operation adds any point outside $X$ to $Y$.

*Meeting the requests.* By CH, list in $\omega_1$ steps the points
of $V$, the uncountable closed subsets of $V$ and the ordered pairs
of countable dense subsets of $V$. Indeed a countable base determines
each point and each open set by a subset of $\mathbb N$, and
$\mathfrak c^{\aleph_0}=\mathfrak c$.
At each step assign the listed point to $X$ if it is outside $Y$.
Meet the listed closed set first in $X$ and then in $Y$, choosing each
point outside the opposite colour, which is still countable.

*Matching dense sets.* For the listed pair $D,E$, if some point of
$D\cup E$ is outside $X$, put it in $Y$. Otherwise both sets miss $Y$.
Use [two-colour matching](../../../theorems/banach-dense-pair-matching.md)
to obtain a homeomorphism $h$ of $V$ with $h[D]=E$ and $h[Y]=Y$.
Add $h$ to $G$ and close $X$ under all maps of the enlarged family
and their inverses. Again this keeps $X$ countable and disjoint from $Y$.
Now exchange the roles of $X$ and $Y$ and process $D,E$ for $Y$.

*Unions.* At limit stages take unions. Each map still preserves each
colour since any point and map occur together at some earlier stage.
The same holds for inverses. Unions at countable limits are countable.
The final unions partition $V$ by the point requests and are Bernstein
by the closed set requests. For countable dense $D,E$ in $V$ contained
in the final $X$, exclusion at the step for $D,E$ was impossible.
The homeomorphism added at that step preserves the final $X$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
