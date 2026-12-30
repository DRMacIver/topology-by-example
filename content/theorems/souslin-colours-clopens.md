---
name: Every nonempty clopen set contains every colour
kind: general
concerns: {properties: [zero-dimensional, strongly-zero-dimensional, connected]}
status: lean
lean: TopologyByExample.ProjectiveTree.Presentation.clopen_projects
---
## Statement

Under the hypotheses and notation of the [Souslin tree covering
theorem](souslin-colours-hereditarily-lindelof.md), suppose also
that $Y$ is [connected](../properties/connected.md). Then $q(A)=Y$ for every nonempty clopen
$A\subseteq X$.

## Proof

Apply [factorization on cones](souslin-colours-factor.md) to the
indicator of $A$ with values in a two-point discrete space. By
connectedness this indicator is constant on $p(\uparrow s)$ for
every node $s$ of sufficiently large height.

Choose $x$ with $p(x)\in A$. By the neighbourhood hypothesis
there is a cone above $x$ on which the colour of $x$ forces
membership in $A$. Move up that cone beyond the factorization
bound. The colour of $x$ still occurs, so the image of the whole
higher cone lies in $A$, and all colours occur on it. $\blacksquare$
