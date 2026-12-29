# One narrow bound for measured splitting tasks

For a family of ground functions $x_\xi$ indexed by $\omega_1$,
avoidance at width $w$ means that for every slalom $S$ with
$|S(i)|\le w(i)$ there is a countable ordinal beyond which every
$x_\xi$ eventually misses $S$. The starting place can depend on $\xi$.

[Budget](../../../lean/TopologyByExample/Forcing/CreatureQSet/Budget.lean)
defines `D.Valid V w` to mean that $V$ has the ground model's first
uncountable ordinal and the family in $D$ has avoidance at width $w$ in
$V$. The default `D.guardWidth` suffices for the splitting posets.
For measured creatures it is narrow. This is the conclusion of
`Params.narrow_guardWidth`, and `Params.Valid.of_narrow` gives validity
from avoidance at every narrow width.

## Counting earlier heavy strings

The choice of a point in the fusion argument depends on a sequence of
finite lists of heavy strings. For a fixed parameter $c$ the corresponding
read width $w$ is narrow. There is no single rate in the definition of
narrowness that we assume works for all $c$.

At a node of length $i\ge L(0)$ where the final fusion makes a cut, the
current string is light.
Every active entry of the list therefore has index $j<i$.
[Prior](../../../lean/TopologyByExample/Forcing/PointKept/Prior.lean)
replaces the test sets with empty sets at $j\ge i$ **when counting lists**.
The actual rule for choosing labels still uses all the original test
sets. The counting lemma allows any rule for choosing labels, so this
distinction is harmless.

For all sufficiently large $i$,
$$
  \prod_{j<i}(w(j)+1)\le C(i)\le\operatorname{patt}(i)
    \le\operatorname{nodes}(i).
$$
The first inequality uses `Num.prod_le_of_tower`. In particular every
$w(j)$ with $j<i$ is at most the maximum of `nodes` through $i$.
[The bound for fixed points](../../../lean/TopologyByExample/Forcing/PointKept/Widths.lean)
can now be applied with this constant width. It gives
`fixedWidth nodes D.sys.fix i` independently of $c$. Only the place
from which the estimate holds depends on $c$.
[Threshold](../../../lean/TopologyByExample/Forcing/PointKept/Threshold.lean)
discards oversized slices before diagonalising. Only finitely many
slices of any given sequence are discarded.
[The fusion](../../../lean/TopologyByExample/Forcing/PointKept/Fusion.lean)
uses `heavyList_prior_actives` to apply the count to the actual choices.

## Choosing the width in the ground model

Write $W$ for the tree bound, $f$ for the bound just obtained for the
fixed points, and $s'$ for the original width. Set
$$
  b(i)=(i+1)(W(i)+f(i)).
$$
Choose a primitive recursive $g$ with
$\min(b(i),s'(i))\le g(i)\le s'(i)$, narrow whenever $b$ is narrow.
Indeed, if $b$ is narrow, some `maxWidth e` eventually dominates it.
Take the minimum of that width and $s'$ on this tail and use $s'$ on
the finite initial segment. Otherwise use $s'$ everywhere. Primitive
recursiveness gives a code for the graph in the ground model.

This $g$ is `D.guardWidth`. At every place $(i+1)W(i)\le g(i)$ because
the same bound holds with $s'$ on the right. Whenever the fixed-point
bound of the system is narrow, $(i+1)f(i)\le s'(i)$ eventually, so
$f(i)\le g(i)/(i+1)$ eventually. This allows the first $i+1$ slaloms
to be combined at place $i$. For measured creatures the label counts
and the fixed-point bound make $b$ narrow too.

## Two ways to verify validity

* Localization gives avoidance at the original width. The Capture
  arguments retain `D.Valid V Num.s'`. The other tree constructions
  can use `Valid.for_trees` since $g\le s'$.
* For the measured iterations,
  [SuppliedRates.avoiding_of_suppliedR](../../../lean/TopologyByExample/Forcing/SuppliedRates/Avoiding.lean)
  uses a good submodel containing the slalom and the code for primitive
  recursive functions. Restrict each slice of the slalom to the possible
  values of the ground functions. These sets are arithmetic in the submodel,
  and the restriction preserves narrowness. Applying `Free.eventually_subset`
  to this family, constant in the prefix and auxiliary index, puts the
  restriction eventually inside a single ground slalom. All later ground
  functions eventually miss that slalom, so they miss the original one too.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
