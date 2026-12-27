---
name: 'A lower bound for covering dimension'
order: 7
status: lean
lean: TopologyByExample.FiniteLevels.Point.lower_dim
---
## Statement

For $0<k<n$,
$$
    \dim B_{k,n}(D)\ge n-k .
$$

## Proof

Fix a set $a$ of size $k-1$. Write $v_i=a\cup\{i\}$ for
$i\in D\setminus a$ and partition these indices into $n-k+1$
uncountable classes. For each class take the open set consisting
of its vertices and all nonvertices. These sets are open since
[every set of vertices is closed](../values/pseudonormal.md).
In any open shrinking each $v_i$ must stay in the member assigned
to its class. This member contains all supersets of $v_i$ in the
space avoiding some finite set $F_i$ disjoint from $v_i$.

Choose one index in each class so that no chosen index lies in
any other chosen index's forbidden set. To do this, induct on
the number of classes. For a single class there is nothing to
avoid. Otherwise, set aside countably infinitely many candidates
in the first class. Delete the union of their forbidden sets from
the remaining classes, leaving each uncountable. Make the remaining
choices by induction and then take one of the candidates outside
their finitely many forbidden sets.

The union of the chosen vertices has size $n$ and lies in every
member of the shrinking. Its order is $n-k+1$, as required.
$\blacksquare$
