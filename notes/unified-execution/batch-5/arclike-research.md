# Arc-like inverse sequences and planarity: T10 completion

Status: the actual onto inverse-limit characterization and actual planar
closed embedding are proved in eleven handwritten modules. Eight reader pages
are written. Root's independent mathematical review of all modules and reader
pages passes; focused finishing checks supply the final handback evidence.
Ownership remains Wip/A3ArcLike*.lean, Wip/A3InverseApproximation*.lean and this
staged directory. The earlier full standard dendrite theorem is canonical.

## Checked primary requirements

Directly read Nadler 12.17–12.20, pp. 241–248, and 2.34–2.36, pp. 32–33. The
required 12.19 statement has onto interval bonding maps, not merely a supplied
system. The required 12.20 statement is an actual planar embedding, not a planarity
hypothesis or an appeal to the representation alone. Both are now constructed.
Definitions 2.11–2.12, p. 24, require epsilon maps onto members of the class;
2.23, p. 27, specializes this to onto maps to [0,1]. Thus the source's arc-like
continua are nondegenerate. Onto interval maps force
nontriviality; the resulting inverse-limit homeomorphism also forces
connectedness. The strict diameter and pairwise-distance formulations are
proved equivalent by halving scales.

## Actual approximation and representation

Compact small-fiber maps have uniform small inverse images of close pairs:
minimize target distance on the compact set of domain pairs separated by at
least the fiber scale. Approximate factorization is implemented using a finite
partition of unity on the target interval. For each target point choose one
preimage; closed images of the points whose original coordinate is too far
away give open neighborhoods on which variation is small. Their finite
subcover admits a partition of unity; the convex average of chosen interval
values is the actual approximating interval map. This proves a variant of 12.17
that does not need the original map to be onto. It does not assume a
factorization oracle or reproduce the source's piecewise-linear construction.

Recursively chosen stages retain all earlier coordinate compositions and
separation radii. Finite uniform-continuity constraints control each newly
chosen bond at every earlier coordinate. The coordinate rows are uniformly
Cauchy with explicit geometric errors. Their continuous limits satisfy the
bonding equations. Compact coordinate determination proves surjectivity;
retained quantitative separation proves injectivity. Thus an actual
homeomorphism is produced from the constructed system.

Every radius is chosen at most 1/8. Original coordinate maps are onto [0,1],
so the exact limiting coordinate images contain distinct points near 0 and 1.
Each is a compact connected subset of the line, hence an actual arc by the
canonical ContinuumArcs theorem. Restricting to these actual images gives onto
bonding maps; coordinate conjugacies give unit intervals and an actual
homeomorphism of limits. This stronger radius control avoids the finite-prefix
removal in the source while proving the same required onto representation.
The reverse direction uses compactness of pairs whose domain distance is at
leastε: if every projection had a large fiber, nested compact pair sets would
give distinct points equal in every coordinate.

## Actual plane embedding

The Isbell flat-graph mechanism is specialized to interval domains. It reuses
the canonical traversalChart from PlaneChainCharts, rather than duplicating a
graph/shear homeomorphism. For any continuous interval bond f and small α > 0,
this ambient plane chart maps (t,0) to (f(t),α(t−f(t))). The vertical error is
at most α. Composing with a previous ambient chart preserves arbitrary uniform
closeness by uniform continuity on a compact rectangle containing all these
points. No differentiability, Lipschitz assumption, Tietze extension or
unproved ambient extension is needed for the interval specialization.

The representation construction also retains exact interval coordinates with
fibers smaller than 1/(n+1). Successive plane charts follow these coordinates.
Each new perturbation is less than a finite minimum of geometric tolerances
based on all preceding separation radii. The plane-valued maps converge
uniformly. Tail estimates retain the separation at every stage, so the limit
is injective. Compactness makes the actual continuous map a closed topological
embedding in R². This is the source's controlled-limit embedding mechanism
proved for the required arc case, not an invocation of the full R^(2n) theorem.

## Remaining construction scope

Once independently reviewed and integrated, this completes T10 together with
the canonical monotone dendrite inverse-limit package. S23 still requires the
actual arcless hereditarily decomposable sine-insertion continuum. S24 still
requires Ważewski's universal dendrite, branching and universality. Miller still
requires the genuine plane Cantor strip, composant cardinal/selection package,
CH recursion and no-dispersion proof recorded in the previous source audit.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
