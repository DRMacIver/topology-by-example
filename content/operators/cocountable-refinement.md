---
name: Cocountable refinement
arity: 1
lean: TopologyByExample.CocountableRefinement {arg1}
notation: 'R_\omega({arg1})'
phrase: the cocountable refinement of {arg1}
---
## Definition

The **cocountable refinement** $R_\omega(X)$ of a space $X$ has the
same points as $X$ and a basis of sets
$$
U\setminus C,\qquad U\text{ open in }X,\quad C\text{ countable}.
$$
These sets cover $X$. Intersecting two of them amounts to intersecting
the open sets and taking the union of the two exceptions. The topology
is the coarsest one containing the original topology in which
[countable sets are closed](../theorems/cocountable-refinement-countable-sets-closed.md).
In particular the identity $R_\omega(X)\to X$ is continuous.

## Notes

Countable deletions make the topology [discrete precisely when each
point has a countable neighbourhood](../theorems/cocountable-refinement-discrete.md).
They leave the [Lindelöf subspaces](../theorems/cocountable-refinement-lindelof-subsets.md)
unchanged.

For a Baire $T_1$ space without isolated points, two open sets of
$X$ which meet still meet after countable deletions. This keeps
[closures of open sets](../theorems/cocountable-refinement-open-supports.md)
under control. In particular the refinement preserves
[the Baire property](../theorems/cocountable-refinement-baire.md) and
[quasi-H-closedness](../theorems/cocountable-refinement-quasi-h-closed.md).
