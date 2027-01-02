---
name: 'Eight joint profiles in ZFC'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
  spaces: [increasing-word-tree, tagged-level-space, labelled-almost-disjoint-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.basic
---
## Statement

Consider [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and
the [full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomies, denoted here by $F$ and $P$.
Prescribe truth values respecting the chain
$\alpha_1\Rightarrow\alpha_{1.5}\Rightarrow\alpha_2\Rightarrow\alpha_3\Rightarrow\alpha_4$
and the factorisations
$$
 \alpha_{1.5}\ \Longleftrightarrow\ \alpha_2\land F,\qquad
 \alpha_3\ \Longleftrightarrow\ \alpha_4\land P.
$$
If the assignment also satisfies
$$
 \alpha_2\ \Longrightarrow\ \alpha_1,\qquad
 \alpha_4\land F\ \Longrightarrow\ \alpha_3,
$$
then it occurs at some point in ZFC. These two extra conditions
select eight [of the eleven profiles](transversal-eleven-profiles.md).
They are sufficient conditions for this construction.

## Proof

We consider the strongest $\alpha$-property prescribed to hold.
To use global examples, take
[a point with their seven truth values](transversal-profile-point.md).

* If $\alpha_2$ holds then all seven properties hold, as at an isolated
  point of a singleton.
* If $\alpha_3$ holds and $\alpha_2$ fails then $P$ holds. To get $F$,
  take the tree of increasing words, which
  [has $\alpha_3$](../spaces/increasing-word-tree/alpha-3.md),
  [fails $\alpha_2$](../spaces/increasing-word-tree/alpha-2.md) and
  [has the full dichotomy](../spaces/increasing-word-tree/full-transversal-dichotomy.md).
  For failure of $F$ use the [tagged levels](transversal-countable-example.md).
* If $\alpha_4$ holds and $\alpha_3$ fails then both dichotomies must
  fail for the assignments under consideration. The space of a labelled
  almost-disjoint family [has $\alpha_4$](../spaces/labelled-almost-disjoint-space/alpha-4.md)
  and [fails $\alpha_3$](../spaces/labelled-almost-disjoint-space/alpha-3.md),
  so [fails $P$](alpha-4-partial-transversal-dichotomy-implies-alpha-3.md).
  Since $\alpha_2$ fails, we can
  [arrange failure of $F$ with the other six values unchanged](transversal-drop-full.md).
* When $\alpha_4$ fails,
  [all four assignments](transversal-independence.md) to $F,P$ occur.

This gives $1+2+1+4=8$ assignments. $\blacksquare$

One more [profile is realised in ZFC](transversal-nine-profiles.md),
by dropping the extra condition on $\alpha_4$ and the full dichotomy.
