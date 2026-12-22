# Which larger cube to aim for

The known maximum is 34 and the upper bound is 42. This note compares sets
of 35 or more properties that the recorded theorems allow, and recommends
one. Unless marked as a judgement or a proof, a statement below is the
result of a calculation. A missing example is a gap in the catalogue, not
evidence that the combination is impossible.

The calculations use main at `25ea219b7` with pull requests 1526, 1529, 1530
and 1531 merged locally, the witness index of `tools/grow_cubes.py`, and 775
further product recipes from existing spaces. They were made with
exploratory scripts that are not in this repository.

## Torsion is no longer a target

Pull request 1529 proves that a semiregular space with a torsion
homeomorphism group, finitely many orbits, countable $\pi$-character and
density at most $\mathfrak c$ has cardinality at most $2^{\mathfrak c}$.
So none of the twenty 34-cubes extends by torsion. More generally, no set of
35 properties containing torsion has examples for all of its triples.

## What the search found

| Requirement on the set | Result |
|---|---|
| 37 properties, all triples filled | none, with the index before the extra recipes |
| 36 properties, all triples filled | exists; the best one found lacks 240 quadruples |
| 36 properties, everything up to quadruples filled | none |
| 35 properties, everything up to quadruples filled | exists, but uses the radial row below |
| 35 properties, avoiding that row | 23 variants found, each lacking one quadruple |

"None" means that the solver excluded it for this catalogue. A new space can
change the answer. The searches that found variants ran out of time, so
there may be others.

## A row that ZFC cannot fill

The first choice had radiality, $T_0$, semiregularity, density at most
$\mathfrak c$ and cardinality at most $2^{\mathfrak c}$ among its properties.
A full cube on it needs this row:

> $T_0$, semiregular, radial, density at most $\mathfrak c$,
> cardinality greater than $2^{\mathfrak c}$.

*Proof, in Lean.* If $\mathfrak c$ is singular, a space with the first four
properties has
[at most $2^{2^{<\mathfrak c}}$ points](../../content/theorems/radial-semiregular-singular-continuum-cardinality.md).

*Proof, informal.* It is consistent that $\mathfrak c$ is singular and
$2^{2^{<\mathfrak c}}=2^{\mathfrak c}$. Start with GCH and use Easton forcing
to get $2^{\aleph_0}=\aleph_{\omega_1}$,
$2^{\aleph_\alpha}=\aleph_{\omega_1+\alpha}$ for successor $\alpha<\omega_1$,
and $2^{\aleph_\beta}=\aleph_{\omega_1\cdot2+1}$ for successor $\beta$ with
$\omega_1<\beta<\omega_1\cdot2$. Then
$2^{<\mathfrak c}=\aleph_{\omega_1\cdot2}$. By König's theorem and
monotonicity $2^{\mathfrak c}=\aleph_{\omega_1\cdot2+1}$. The continuum
function is constant on the successor cardinals between $\mathfrak c$ and
$\lambda=\aleph_{\omega_1\cdot2}$, so
$2^\lambda=(2^{\aleph_{\omega_1+1}})^{\omega_1}=\aleph_{\omega_1\cdot2+1}$.
In this model the row has no example, so ZFC does not prove that one exists.
The forcing step is not formalised.

An independent pass checked both arguments. The result does not say that
the row is impossible in every model.

The same row with *pseudoradial* in place of *radial* has
[an example in ZFC](../../content/spaces/independent-powerset/index.md),
with a Lean proof.

The result does not lower the upper bound of 42: the thirteen 42-sets saved
in [projection42.json](bounds/projection42.json) also allow every sign
pattern in a model that omits the row. The option `--deny` of
`tools/cube_bound.py` adds such a model to a search.

## The recommended set

Take the 34-cube containing $\alpha_4$, countable extent and quasi-sobriety.
Remove countable metacompactness, replace radial by pseudoradial, then add
asphericity and $T_0$. The list, its variants and the missing rows are in
[bounds/target35.json](bounds/target35.json).

Removing countable metacompactness is what makes room for asphericity:
the [two obstructions at size six](growth.md#two-obstructions-at-size-six)
use both. The recorded theorems, together with the exclusion above, allow
every sign pattern on the 35 properties.

* All 595 pairs and 6,545 triples are filled.
* Of 52,360 quadruples one was missing: $\alpha_4$, finitely many orbits,
  $k_2$ and not pseudoradial. The
  [reflection tree of $\beta\mathbb N$](../../content/spaces/beta-reflection-tree/index.md)
  fills it, so all quadruples are filled.
* Of 324,632 five-property faces 67 are incomplete. They lack 69 rows: 64
  that require $T_0$ and five that are not pseudoradial. With the first index
  there were 113 rows beyond the missing quadruple. The reflection tree
  and products from it fill all but five of the 48 that are not pseudoradial.
* In a sample of 3,000 random full assignments, 68% had no indexed example.
  Filling the small faces is therefore only a start.

## First stage: the set without $T_0$

Without $T_0$ there are 34 properties. Its marked sum construction lacks
three suppliers. Each must keep every other property neutral:

1. an aspherical space whose homology is not finitely generated;
2. an aspherical space with torsion in its fundamental group;
3. a space that is not pseudoradial.

Completing this stage gives another cube of size 34, not a larger one.

*Judgement.* The first looks buildable. Let $K$ be a finite aspherical
2-complex of nonzero Euler characteristic with
$\pi_1(K)=N\rtimes\mathbb Z$, where $N$ is finitely generated and perfect.
Its infinite cyclic cover is aspherical with fundamental group $N$, and
$H_2(N)$ is free. If it had finite rank, the Wang sequence would force
$\chi(K)=0$. The deck group leaves finitely many orbits of cells. Small
cancellation presentations with generators $t,a_1,\dots,a_m$ and relators
equating $ta_it^{-1}$, $t^{-1}a_it$ and $a_i$ with suitable long words in the
$a_j$, the last in the commutator subgroup, should give such a $K$.

The second is harder. The size-six theorems force it to fail countable
metacompactness once the other neutral properties hold.

For the third no design is known. The reflection tree has density greater
than $\mathfrak c$ and is not locally connected. Adding a dense open point
repairs local connectedness. Semiregularity must then be restored with at
most $\mathfrak c$ isolated points and finitely many orbits.

## Second stage: adding $T_0$

In the calculation the sum construction then lacks 22 single changes,
including the three above. For each of the other 19, some existing supplier
is not known to keep $T_0$ but keeps everything else. The marked finite
factors in use have indistinguishable points.

| Missing rows | Common feature | What would help |
|---:|---|---|
| 31 | uncountable extent | a $T_0$ version of `paired-fan-wings` |
| 21 | meta-Lindelöf, not weakly Lindelöf | a $T_0$ version of `doubled-star` |
| 12 | mostly not an H-space | a $T_0$ version of the marked finite factor |

*Judgement.* The replacement factor must be infinite. In a finite connected
$T_0$ space, collectionwise Hausdorff appears to force a single closed
point, and the space is then contractible.

This note was written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
