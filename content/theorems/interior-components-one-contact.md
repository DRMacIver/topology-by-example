---
name: 'Closures of distinct interior components meet at most once'
kind: general
concerns: {properties: [compact, locally-connected, connected]}
status: lean
lean: TopologyByExample.subsingleton_closure_inter_of_ne_component
---
## Statement

Suppose $K\subseteq\mathbb C$ is compact and locally connected and
$\mathbb C\setminus K$ is connected. If $U,V$ are distinct components
of the interior of $K$, their closures have at most one common point.

## Proof

Any point common to the closures lies on both boundaries since
the components are open and disjoint. Suppose there are two such points
$p,q$. The components are [Jordan domains](full-interior-jordan-domains.md).
In each closed domain join $p$ to $q$ by an arc with its interior in the
open domain. Such an arc is the image of a chord under a Schoenflies
homeomorphism.

The two arcs form a Jordan curve in $K$. Its bounded side $D$ lies in
$K$ since the complement of $K$ is connected and unbounded. Thus
$D\subseteq\operatorname{int}K$. Every interior point of either arc
lies on the boundary of $D$, so the open sets $U,V$ both meet $D$.
This connected subset of $\operatorname{int}K$ cannot meet two
different components. $\blacksquare$
