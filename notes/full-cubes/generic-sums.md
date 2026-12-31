# Finite sums of generic spaces and CoreCube grids

What if we keep the generic points separate? We can put an upper bound on the number of profiles
of **all positive finite disjoint sums** built from the following two families,
using all 273 properties to distinguish the results.

* $G$ consists of all $T_0$ spaces with a
  [generic point](../../content/properties/has-generic-point.md).
* $R$ consists of the [original CoreCube grids with local generic
  attachments](local-attachments.md#the-operation). The vertex is a countable
  path connected Alexandrov space. We allow both rules for the row cutoffs
  and any disjoint family of arbitrary spaces attached at any base sites.
  The grids may have either sign of $T_0$.

On the 19:07 UTC snapshot this gives at most **358,050,177,094 profiles**,
worth about **0.5182 bits**. Requiring every summand to be $T_0$ gives at
most **259,819,849,126**, about **0.3936 bits**. The target for one bit
is **829,475,063,915**. These are ceilings on the contribution to the
lower bounds. We count every candidate as new on both sides and keep the
upper bounds fixed. The [formula](local-attachments.md#what-a-bit-costs)
also applies to partial descriptions that already disagree in some sign.

This count is independent of the current supply of examples and of any
proposed laws for transferring properties from the attached spaces.
Ordinary sum laws enter only after constructing the spaces.

## Four classes

There are 222 ordinary conjunction or disjunction laws for sums of nonempty
spaces in these snapshots. A sign is **absorbing** if one summand with
that sign determines the result. False is absorbing for a conjunction and
true for a disjunction.

Consider the number of summands and whether at least one of them is a grid.
For a single term use the global generic point condition or the
[grid restrictions](local-attachments.md#what-survives-on-the-grid)
directly. Every sum of at least two terms is
[disconnected](../../content/theorems/sum-not-connected.md).

**At least two terms, all in $G$.** On 37 of the ordinary laws the theory
forces a common sign on $G$. Every such sign survives the sum. This gives
124,218,408,603 candidates. Adding back the single terms gives
158,532,383,182, about 0.2528 bits.

**At least two terms, including a grid.** On 165 of the ordinary laws
the grid restrictions force a sign. Keep a sign whenever it is absorbing
or it is also forced on $G$. This keeps 164 signs. The one lost is the
absence of isolated points. A singleton in $G$ can supply an isolated
point. A grid has infinitely many homeomorphism orbits, and
[reflection from a connected summand](../../lean/TopologyByExample/Theorems/ProjectionGroupConnected.lean)
gives infinitely many orbits on the whole sum.

Write $I$ for being
[locally injectively path connected](../../content/properties/locally-injectively-path-connected.md),
$C$ for cozero complementation and $S$ for second category. Every grid satisfies
$I\Rightarrow C$ and every member of $G$ satisfies $C$. Both $I$ and
$C$ are conjunctions on disjoint sums, so $I\Rightarrow C$ holds
on the sum. We can also use a disjunction of two sets of requirements.

1. If **all terms are grids**, the sum has no isolated points. Each of
   $\alpha_4$, countable fan tightness and radiality implies countable
   $\pi$-character. These implications survive because each premise and
   the conclusion are conjunctions. Moreover $I\iff C\land\neg S$
   survives because $C$, $I$ and meagreness are conjunctions.
2. If **some term is in $G$**, the sum is of
   [second category](../../content/theorems/sum-second-category.md)
   and [admits an H-space structure](../../content/theorems/sum-h-space.md).
   Every member of $G$ has both properties, and they are disjunctions.

The two sets of requirements can overlap on candidate profiles. Taking
their union gives

$$
97{,}290{,}389{,}376 + 101{,}255{,}781{,}240 - 24{,}322{,}597{,}344
= 174{,}223{,}573{,}272.
$$

Of these, 88,299,310,968 have $T_0$. Repeating the count in disjoint
cases according to each of $T_0$, Lindelöfness and the presence of an
isolated point gives the same total.

## Verification and counts

The [calculation](generic_sums.py) encodes the four descriptions as
Boolean clauses. For each of the 16 ordered pairs it checks satisfiability
of the input conditions and the binary sum relation, then asks if any
clause of the required output description can fail. Both Glucose and
MiniSat reject all 2,288 possible violations. This checks the induction
using the recorded sum theorems. The orbit restriction is applied
separately, by putting a connected grid summand first. The structural
results are in Lean. The logical deductions and profile counts are external.

Two further checks were made separately and are not part of the script.
On the later snapshot the native counter agreed with the Boolean model counter on the single-term cases, the generic sums and each term of
the inclusion-exclusion calculation. To test the induction, adding
the absence of isolated points to every sum containing a grid makes the
test fail already on the sum of a generic space and a grid.

Both snapshots are from 2026-12-30. The first uses 13:26 UTC at
`adcabeeff4`, the second 19:07 UTC at `7efc51aa3d`. The effective lower
counts on the latter are $L_{\rm ZFC}=748{,}634{,}330{,}322$ and
$L_{\rm cons}=924{,}157{,}428{,}449$.

| Family | 13:26 UTC | 19:07 UTC |
|---|---:|---:|
| One term in $G$ | 34,315,737,633 | 34,313,974,579 |
| At least two terms, all in $G$ | 124,220,208,235 | 124,218,408,603 |
| One grid | 25,294,220,640 | 25,294,220,640 |
| At least two terms, including a grid | 174,223,573,272 | 174,223,573,272 |
| Total | 358,053,739,780 | 358,050,177,094 |
| Gain in bits, rounded | 0.55175 | 0.51817 |
| One-bit target | 768,696,243,923 | 829,475,063,915 |

For a stronger estimate on the unconditional side, every unconditional
distinction must survive in the same consistent context. Using the
[Laver principles](../../content/axioms/laver-principles.md) on that side
alone leaves 244,489,542,276 candidates on the later snapshot. With the
same 358,050,177,094 on the consistent side this gives about 0.44007 bits.

## Letting a grid occur alongside other examples

We can add a second source of profiles. Take sums containing at least one
grid, allowing **both** the other summands eligible for the scoring branch
and every member of $G$ as additional summands. Use the
[finite-sum projection and refinements](local-attachments.md#putting-the-result-back-into-ordinary-sums)
for this source. We give the first source all 273 properties as before,
even though we may now count some sums twice.

The presence of a grid still fixes 147 of the 222 ordinary signs, leaving
75 ordinary columns and four group columns for the refinement calculation.
Compute masks of possible changes on these 79 columns for members of $G$,
just as for the grids. For each change, keep all minimal supports containing
it and verify with a second solver that every possible support containing
it contains one of them. This gives 71 masks including zero. We may allow
arbitrary unions of these masks with those for the grids. In particular
we need no supply of named generic spaces.

As in the previous calculation let $D$ be the number of extra group
signatures and $E$ the count for the Euler correction. We allow both
homeomorphism fixed point signs and both Euler signs for every correction.
The allowance for the second source is therefore

$$
2(127{,}878{,}892{,}032+D+2E).
$$

We also allow all four connected images of doubled sums, both for sums
containing a grid and for sums of generic spaces alone. For the latter,
project the 37 fixed signs and the snapshot theory onto the copied
properties. This gives 571,583, 4,545,129, 27 and 27 candidates on the
19:07 snapshot, in addition to 840,576 from sums containing a grid.

| Original grids | 13:26 UTC | 19:07 UTC |
|---|---:|---:|
| Grid and generic sums on all 273 properties | 358,053,739,780 | 358,050,177,094 |
| Extra group signatures $D$ | 18,367,387,134 | 18,367,459,078 |
| Euler count $E$ | 2,098,874,544 | 2,099,034,288 |
| Second source, including the group and Euler allowances | 300,888,056,508 | 300,888,839,372 |
| Connected images | 5,958,623 | 5,957,342 |
| Total | 658,947,754,911 | 658,944,973,808 |
| Gain in bits, rounded | 0.89317 | 0.84371 |
| Shortfall in profiles | 109,748,489,012 | 170,530,090,107 |

This is already short of a bit before imposing any additional consistency
condition on the unconditional inputs. In the Laver context
[$\alpha_2$ implies $\alpha_1$](../../content/theorems/laver-alpha-2-implies-alpha-1.md).
Apply this implication when counting the ordinary signs of the sum and
when constructing the masks of grids and generic spaces for unconditional
outputs. Keep the other supplier descriptions unchanged. This reduces
127,878,892,032 to 87,673,339,200 and leaves 69 generic masks including
zero. On the later snapshot this gives 206,278,014,124 for the second
source. Including the first source and the same images, we get at most
450,773,513,742 unconditional additions and 658,944,973,808 consistent
ones, or about **0.72827 bits**.

## Changing the time fibres

We have weaker restrictions on the
[enlarged grids](local-attachments.md#what-survives-on-the-grid).
For comparison, keep the full alphabet for single terms and use only the
scoring projections for sums of two or more terms. For sums containing
a grid, allow all eligible inputs from the recorded pool and arbitrary
members of $G$. Guarded inputs enter only the unrestricted branches.
For sums consisting of generic spaces alone, count on
the 222 laws plus the homeomorphism fixed point property, the Euler sign
and the five group signs. The 37 fixed signs leave at most 19,214,427,016
profiles on these 229 properties on the later snapshot.

The next table gives separate experiments on that snapshot. For the
unconditional count use the Laver context for single terms and for
sums containing a grid. For both counts add the same 19,214,427,016
projected generic sums and 5,957,342 connected images. This grants
every consistent profile available to those two sources on both sides.
Restrictions on grid summands apply only to those summands, and may
differ from the restrictions on direct outputs.

| Grid summands | Direct grids | Unconditional | Consistent | Gain in bits, rounded |
|---|---|---:|---:|---:|
| Original | Original | 266,531,552,791 | 379,717,418,949 | 0.46799 |
| Weakly locally contractible | Weakly locally contractible | 552,171,838,051 | 787,763,330,385 | 0.84324 |
| $T_0$ | $T_0$ and weakly locally contractible | 592,543,963,027 | 849,730,378,369 | 0.89094 |
| All enlarged | Locally contractible | 572,851,065,259 | 822,573,769,561 | 0.86914 |

The third consistent count exceeds the target for *equal* additions to
both lower counts. The unconditional count is smaller. With the two
different additions $a$ and $b$ the one-bit test is
$(L_{\rm ZFC}+a)(L_{\rm cons}+b)\geq 4L_{\rm ZFC}L_{\rm cons}$,
and all four rows fall short. The largest gain in
the corresponding experiments at 13:26 UTC is about 0.94660 bits.

These estimates leave open what one could get by using every enlarged
grid for both the direct and sum calculations at once. They also leave
out sums mixing generic spaces with unrelated examples when no grid
occurs. New products, a change of base or a different set of properties
require their own analysis. There is no exclusion of profiles from the
universe of all spaces and no change to the measured bounds.

## Reproduction

Use the content and counting code of the selected snapshot with
[generic_sums.py](generic_sums.py), [local_attachments.py](local_attachments.py),
[local_suppliers.py](local_suppliers.py) and [local_sums.py](local_sums.py)
together in `notes/full-cubes/`. Run from that checkout's root.

```sh
uv run --with pyganak==2.12.0 python notes/full-cubes/generic_sums.py --pool --cross-check
```

Omit both flags to check just the four classes. The pool expansion uses
several GB of memory. With both flags, the native procedure and an
independent Boolean encoding count three matrices for each of four
families in each of two contexts. All 24 pairs of counts agree on each
snapshot.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
