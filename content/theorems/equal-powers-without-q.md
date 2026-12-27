---
name: 'Equal powers with no uncountable $Q$-set'
kind: general
status: lean
lean: TopologyByExample.Forcing.LargeQ.consistency
---
## Statement

It is consistent relative to ZFC that
[$2^{\aleph_1}=\mathfrak c$](../axioms/continuum-power-aleph-one.md)
and [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).

## Proof

We describe an iteration and show why it defeats every proposed
uncountable $Q$-set.

*The iteration.* Start with GCH. Iterate ccc partial orders of
size at most $\aleph_1$ with finite supports for $\omega_2$
stages. At each stage use either a countable order, an order
adding no reals, or, more generally in place of a countable
order, one with a countable colouring such that every extension
of a condition is compatible with every condition of that colour.
A countable order can use distinct colours for distinct conditions.

Arrange that every countable order and family of at most
$\aleph_1$ dense subsets of it is handled at a later stage
by forcing with that order. Indeed, below $\omega_2$ the
iteration can be presented using finite functions into
$\omega_1$, so each stage has size at most $\aleph_1$.
Countable antichains deciding membership give at most
$\aleph_2$ names for these requests at each such stage
under GCH. Schedule each pair of a stage and a request
at some later stage, using trivial forcing when necessary.
Every request in the final model occurs earlier, since
the union of the supports in its name has size at most
$\aleph_1$. Here we use that a finite support iteration
of ccc orders is ccc.

Each stage before $\omega_2$ satisfies CH by the same count
of names for reals. In the final model CH fails, since for
any list of $\aleph_1$ reals one can meet the dense
requirements on finite binary strings to give a real
different from every listed one. Counting names for subsets
of $\omega_1$ gives $2^{\aleph_1}\le\aleph_2$, as
$\aleph_2^{\aleph_1}=\aleph_2$ in the ground model.
This proves equality of the powers.

*An unbounded set of indices.* Any list $(x_i)_{i<\omega_1}$
of distinct binary sequences in the final model appears at
an earlier stage. In that model write $r_i$ for the set of
finite prefixes of $x_i$. List all sets of finite words as
$(U_j)_{j<\omega_1}$. Choose $g(j)>j$ with
$r_{g(j)}\subseteq U_j$ whenever such an index exists,
and otherwise put $g(j)=j+1$. The set
$$
 A=\{i<\omega_1:\ i\text{ is a nonzero limit and }
     g(j)<i\text{ for every }j<i\}
$$
is unbounded by countable iteration of closure under $g$.
It misses the range of $g$. For every unbounded
$Y\subseteq\omega_1$, the union $\bigcup_{i\in Y} r_i$
contains $r_k$ for some $k\notin A$. Indeed, write the union
as $U_j$ and take $k=g(j)$.

*Preservation.* At a coloured successor stage group the members
of a new unbounded $Y$ by the colours of conditions in the
generic filter forcing their membership. Some colour accounts
for unboundedly many. Take the earlier set of all indices
whose membership is forced by some condition of this colour.
It is unbounded and contained in $Y$. To see the inclusion,
a condition of that colour in the filter has no extension
forcing the exclusion of any of these indices, by compatibility.

If no new reals are added, the union of the prefix sets for $Y$
belongs to the preceding model. Use the earlier unbounded set
of all indices whose prefix sets are contained in that union.
The same argument works at a limit of uncountable cofinality,
since the name of a real uses only countably many coordinates.
At a limit of countable cofinality, $Y$ is a countable union
of earlier sets. Fix a cofinal sequence of stages, and at
each one take the indices whose membership in $Y$ is forced
by a condition from the generic filter restricted to that stage.
Finite supports ensure these sets cover $Y$, so one is unbounded.
In each case the desired $k$ is supplied by the earlier model.

*The obstruction.* If $\{x_i:i\in A\}$ were a relative
$F_\sigma$ in the list, some closed set in Cantor space
would contain $x_i$ for unboundedly many $i\in A$ and
miss every $x_k$ for $k\notin A$. The preserved property
gives such a $k$ all of whose prefixes are prefixes of
points in that closed set, a contradiction. Thus the list
cannot be contained in a $Q$-set. $\blacksquare$
