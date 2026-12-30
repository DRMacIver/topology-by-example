---
name: A clopen base giving a Corson compactification
kind: general
concerns: {properties: [t0, zero-dimensional, point-countable-base, corson-compact]}
status: lean
lean: TopologyByExample.LabelledCylinders.compactification_of_basis
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md) space with a clopen base
$\mathcal B$. Suppose each [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $X$ contains at most countably many members of $\mathcal B$.
Then $X$ embeds as a dense subspace of a
[Corson compact space](../properties/corson-compact.md).

## Proof

Send $x$ to $e(x)=(\mathbf 1_B(x))_{B\in\mathcal B}$ in
$\mathbb R^{\mathcal B}$. Each coordinate is continuous by clopenness.
The map is injective because a basic set distinguishes any two distinct
points by $T_0$. It is an embedding since each basic set is the inverse
image of the open set where its coordinate is nonzero.

Let $K$ be the closure of $e(X)$. This is compact Hausdorff, being
closed in the compact cube $[0,1]^{\mathcal B}$. For $z\in K$ the
inverse images under $e$ of neighbourhoods of $z$ have the finite
intersection property. Extend them to an ultrafilter $\mathcal F$
on $X$. If $z_B\ne 0$, then $B\in\mathcal F$ since the set where
coordinate $B$ is nonzero is a neighbourhood of $z$. By assumption
$z$ has at most countably many nonzero coordinates. Thus $K$ is Corson
compact and $e$ gives the required dense embedding. $\blacksquare$
