# Property I (TBE-OP-0562) with s > aleph1

I: every infinite compact Hausdorff space contains a copy of beta N, a point of countable pi-character, or a nontrivial convergent
sequence (Lean: `PearlC52CompactContainsBetaNatOrPiCharOrConvSeq`, `OpenProblems/PearlTopologyProceedings1.lean`).

Labels as in the brief: PROVED HERE, PUBLISHED (read), PUBLISHED (not read), LEAN (declaration checked), GUESS.

## 0. Summary (updated as I go)

* **Theorem 1 (PROVED HERE, from LEAN components).** If s <= kappa < c and cf([kappa]^omega, subset) <= kappa, then I fails.
  In particular I fails whenever s < c and s < aleph_omega (cf([aleph_n]^omega) = aleph_n is LEAN, `cofinalCountable_aleph`).
  This covers all s = aleph1 cases already in Lean and every model with aleph1 < s < c, s < aleph_omega.
* **Model 10: I fails** (s = aleph2 < c = aleph_{omega+1}; s = aleph2 is argued in `notes/forcing/topological-extremes.md`,
  "Why the large-continuum Martin's axiom model loses T", not in Lean; see section 2).
* Hence: **I and not CH imply s = c or s >= aleph_omega** (more exactly: no kappa in [s, c) has cf([kappa]^omega) = kappa).
* Remaining: models 4, 6, 6b, 7a, 7b, 8, 12, in all of which s = c = aleph2. See sections 3 onwards.
* The (*) proof of compact-convergence-check-2.md section 4 is checked: CORRECT, details for Lean in section 1.
* s = c: two obstructions proved (Prop. 4.1: every resolution tower with free bits and >= c coordinates contains beta N, by Hajnal's
  free set theorem; Koppelberg: simple-extension chains do not map onto 2^{omega1} unless the base does), one positive tool
  (Prop. 4.2: Koppelberg at aleph2 excludes beta N from simple-extension chains over a base of weight aleph1), and the exact missing
  lemma between them (a base of weight aleph1 mapping onto 2^{omega1} whose points stay splittable along convergent sequences; Lemma O).

## 1. Theorem 1

**Setting.** `OpenProblems/Conditional/EfimovSplittingTower.lean` (LEAN, read in full). Data P: labels Kc, a splitting family S,
and for each stage alpha < omega1 and label e a countable set D(alpha, e) of earlier coordinates (beta, (e', s)), beta < alpha.
The coordinate space at (alpha, (e, s)) is the two-point Watson resolution Res(Z, s) of Z = prod_{j in D(alpha,e)} stage(j), where
a point q != p of Z goes to side cut(p,q) = [lev(p,q) in s] of p, lev(p,q) being the first basic clopen neighbourhood of p missing q.
X = threads(P), the closed subspace of the full product of points compatible with all the resolution maps.
LEAN facts used:
* `not_hasNontrivialConvergentSequence` : if S is splitting and P `Covers` (every countable set of coordinates is contained in some
  D(alpha, e)), X has no nontrivial convergent sequence.
* `thread_mem` / `threadOf` : for every b : Idx -> Bool there is a thread whose bit at every coordinate is b.
* `exists_tower` : if s <= kappa and cf([kappa]^omega) <= kappa there is such a P with |Idx| <= kappa.
* `topPiCharacterAt_le` : every subspace of X has pi-character <= kappa at each point.
* `exists_isClosed_continuum_le_topPiCharacterAt` (0562 files): beta N has a nonempty closed subspace of pi-character >= c at each point.

**Modification.** Add one label `0` to Kc with D(alpha, 0) = empty for every alpha. Countability and `Covers` are unaffected (Covers only
asks that each countable set be fed into *some* stage), and |Idx| <= kappa still. For i = (alpha, (0, s)) the factor stage(i) is
Res(point, s), the point doubled. In the resolution topology a basic neighbourhood of (p, b) is {(p, b)} together with the points (q, c),
q != p in a neighbourhood U of p, with cut(p, q) = b; over a one-point Z there are no such q, so stage(i) is the discrete two-point space.

**Claim.** The map f : X -> 2^F, F = {(alpha, (0, s)) : alpha < omega1, s in S}, x |-> (bit of x(i))_{i in F}, is continuous and onto.
Continuity: each coordinate is the composition of the projection x -> x(i) with the bit map of a discrete two-point space.
Onto: given c in 2^F extend it arbitrarily to b : Idx -> Bool; the thread threadOf(b) has bit b(i) = c(i) at each i in F.
|F| = aleph1 * |S| >= aleph1.

**Proof of Theorem 1.** X is infinite, compact, Hausdorff, has no nontrivial convergent sequence, and X maps onto 2^{omega1}
(compose f with a projection). By Shapirovskii's theorem (a compactum maps onto [0,1]^tau iff some closed subspace has pi-character
>= tau at each of its points; PUBLISHED, Shapirovskii 1980, not read; the library has the cube-family form,
`Theorems/Sapirovskii/Mapping.lean` and the equivalence `iff_cubeFamilies` used for 0562, which I take as LEAN without rechecking
the statement in detail) some nonempty closed K in X has uncountable pi-character at every point. K is infinite (a finite space
has isolated points), compact, has no nontrivial convergent sequence (it is a subspace of X), and contains no beta N: otherwise
the closed subspace of beta N given by `exists_isClosed_continuum_le_topPiCharacterAt` would have pi-character >= c at some point,
while every subspace of X has pi-character <= kappa < c. So K refutes I. QED

*Direct proof without Shapirovskii (checked; this is the (*) proof of compact-convergence-check-2.md section 4).* Verdict: **CORRECT**.
X itself has no point of countable pi-character, so no closed subspace need be taken. Details for formalisation:
1. *Bits determine threads.* For a thread x, x(alpha,k) = unf^{-1}(proj_{alpha,k.1} x, bit x(alpha,k)) (definition of `threads`), so by
   well-founded induction on alpha, x = threadOf(bits of x). Consequently, for a stage b, the coordinates x(alpha,k) with alpha < b depend
   only on the bits at stages < b (induction: D(alpha,e) contains only stages < alpha). Lean: prove
   `threadOf b α k = threadOf b' α k` when b, b' agree on all indices with first component <= α, by `WellFoundedLT.induction`; and
   `x = threadOf (bits x)` for x in threads by the same induction.
2. *Basic sets.* A nonempty open V in X contains a nonempty set W = X cap {x : x(i_1) in O_1, ..., x(i_m) in O_m}, i_j in Idx (product
   topology, `nhds_pi`/`isOpen_pi_iff`). Let a(V) = max of the stages of i_1..i_m (< omega1).
3. *Free clopen sets.* For i = (b, (e0, S)), U_i^c = {x : bit x(i) = c} is clopen (projection to the discrete two-point stage(i);
   `Res Unit S` has the discrete topology because the only resolution neighbourhood of (p, c) over a one-point space is {(p, c)}).
4. *Argument.* Let (V_n) be a countable local pi-base at p. Choose b < omega1 above all a(V_n) (`OmegaOne.bddAbove_of_countable`), any S
   in the splitting family, i = (b,(e0,S)), and U = U_i^{bit p(i)}. Some V_n is contained in U. Take y in the basic W_n contained in V_n
   and let y' = threadOf(bits of y with bit i flipped). By 1, y' agrees with y at all coordinates of stage < b, in particular at
   i_1..i_m, so y' in W_n contained in U; but bit y'(i) != bit p(i). Contradiction.
   (Stage b strictly above the a(V_n) is needed: i itself has stage b, and coordinates of stage b other than i are unaffected too,
   since a coordinate of stage b depends on its own bit and stages < b; so b >= a(V_n) would do, but strictly above is simpler.)
5. *No beta N.* Unchanged: `topPiCharacterAt_le` with |Idx| <= kappa < c, and `exists_isClosed_continuum_le_topPiCharacterAt`.
6. *Data change.* Kc := Option C (or C + Unit), D(alpha, none) = empty; `Covers` proof unchanged (use `some E`); size bound
   |omega1 x (Option C x S)| <= kappa. `not_tendsto` is generic in P and needs no change.
No repair is needed. The Shapirovskii route above is an alternative and is not needed.

**Corollary (PROVED HERE).** If s < c and s < aleph_omega then I fails (kappa = s, `cofinalCountable_aleph`). More generally I fails
if some kappa with s <= kappa < c has cf([kappa]^omega) = kappa. So **I with not CH implies s = c or s >= aleph_omega**, and in the
second case cf([kappa]^omega) > kappa for all kappa in [s, c), which needs a failure of the covering lemma (Shelah's pcf: cf([kappa]^omega)
= kappa for aleph_omega < kappa ... below the first fixed point only under SCH-type hypotheses; PUBLISHED, not read).
For the library and the 101 rows, where c <= aleph2 or (model 10) s = aleph2, the corollary reads: **not CH, I => s = c.**

Lean route: the change to `exists_tower` is the addition of an `Option` to Kc; `not_tendsto` needs no change. The surjection is a
short lemma from `thread_mem` and the discreteness of `Res Unit s` (`resTop` of a one-point space).


## 2. Model 10 and the other models with s > aleph1

* Models 4, 6, 6b, 7a, 8, 12 satisfy MA(sigma-centred) (or full MA / PFA) with c = aleph2, so p = t = s = c = aleph2 (LEAN for the
  models' t > aleph1 / MA statements; t <= s <= c is ZFC). Model 7b: s = b = aleph2 = c (Mathias iteration of length omega2; from
  the model's specification "p < b, s"). In all seven, **s = c**, and Theorem 1 says nothing.
* Model 10: c = aleph_{omega+1} (LEAN, `exists_ctm_model10_ma_aleph1_large_continuum`: aleph_omega <= c, MA(aleph1)) and s = aleph2
  (argued in prose in `notes/forcing/topological-extremes.md`; the argument there: the iteration has aleph2 constant Cohen stages
  with empty dependencies; every real lies in a dependency-closed subiteration of size aleph1, which embeds completely; a Cohen real
  from a stage outside it splits the real. I read the argument and find it correct in outline; it is not in Lean). Hence
  **I fails in model 10** (Theorem 1 with kappa = aleph2). Value: PROVED HERE, depending on the prose claim s = aleph2.
* ZFC rule (PROVED HERE): s <= min(d, non(M)) (PUBLISHED, standard; not reread), so **if min(d, non(M)) < c and min(d, non(M)) <
  aleph_omega then I fails.** This is convenient for models: any model with non(M) = aleph2 < c refutes I (or s = aleph1 and not CH).

## 3. The case s = c > aleph1: what a counterexample must look like

Let X refute I (WLOG, by Shapirovskii and the Lean equivalence, X is any compact space without nontrivial convergent sequences that maps
onto 2^{omega1} and has no closed subspace mapping onto 2^c). With s = c:
1. Every infinite closed subspace has weight >= s = c (LEAN, `seqCompactSpace_of_basis_lt_splittingNumber`).
2. No forcing-absoluteness shortcut: a witness of weight aleph1 from a model of s = aleph1 cannot survive forcing s = aleph2 (by 1),
   and adding one Cohen real makes every ground-model Stone space of an infinite algebra have a convergent sequence (Koppelberg, cited
   and used in Dow, *An Efimov space with character less than s*, Lemma 18; read).
3. Under MA(aleph1), a closed subspace mapping irreducibly onto 2^{omega1} is ccc of pi-weight aleph1, hence separable (MA_{aleph1}
   for the ccc poset of its pi-base; standard, PUBLISHED not read). So under MA a counterexample can be taken separable, of weight c.

## 4. Approaches tried for s = c

### 4.1 (a) Resolution towers: the splitting tower with kappa = c. OBSTRUCTION (PROVED HERE).

With c = aleph2 we have cf([c]^omega) = c, so `exists_tower` applies with kappa = c: X = threads has no convergent sequences (LEAN), no
point of countable pi-character (section 1, with free labels). The previous attempt's obstacle (new convergent sequences at limits of
cofinality omega in an inverse limit) does not arise here: `Covers` feeds every countable set of coordinates into one stage, which is
exactly where cf([kappa]^omega) <= kappa is used. The failure is elsewhere: **X contains beta N.** More generally:

**Proposition 4.1 (PROVED HERE).** Let X be the space of threads of any system of this kind (each coordinate i is a two-point
resolution Res(Z_i, g_i) of the product Z_i of a countable set D(i) of earlier coordinates, every bit pattern is realised by a
thread). If the set Idx of coordinates has size >= c, then X contains beta N.
*Proof.* Let cl(i) be the downward closure of D(i) under D; it is countable (each D countable, the order well-founded with countable
levels of dependence: cl(i) is the union of the countably many finite D-chains below i). By Hajnal's free set theorem (a set mapping
f : kappa -> [kappa]^{< lambda}, lambda < kappa, has a free set of size kappa; PUBLISHED, Hajnal 1961, not read; for kappa = aleph2,
lambda = aleph1 it can also be proved by a closure argument with elementary submodels of size aleph1) there is I, |I| = |Idx| >= c,
with i notin cl(j) for distinct i, j in I. Let J = union of cl(i), i in I; J is downward closed and disjoint from I. Fix a thread x0 and
put H = {x in X : x restricted to J = x0 restricted to J}, closed. For i in I the base point proj_{D(i)} x is the same point z_i for all
x in H, and {z_i} x 2 is a discrete subspace of Res(Z_i, g_i) (the only resolution neighbourhood of (z_i, b) above z_i is (z_i, b)).
So x |-> (bit x(i))_{i in I} is continuous on H, and it is onto 2^I because threads with prescribed bits exist and coordinates in J are
determined by bits in J. A closed subspace mapping onto 2^c gives beta N (LEAN, `containsBetaNat_iff_cubeFamily`). QED
Since s = c forces weight >= c, hence |Idx| >= c, **no tower of this kind refutes I when s = c.** The same argument applies to Dow's
z-partition construction (*Efimov spaces and the splitting number*, Lemma 5: the bits phi(Z) at points of Z(omega) are free) and to
Fedorchuk-type resolutions with two-point fibres whenever c many fibres can be fixed independently. Exact point of failure: free bits.
*What to try next:* resolutions whose fibres over a point are not free: the bit of coordinate i over z must be a function of other
coordinates over z (dependent fibres, as in Koszmider's T-algebras or Dow's coherent sequences), so that no c coordinates are
independent over a common base point. Both known methods of that kind are minimally generated, see 4.2.

### 4.2 (c) Minimally generated algebras and simple extensions. OBSTRUCTION in one direction, missing lemma in the other.

**Koppelberg's theorem (PUBLISHED, read in Dow's proof, *Efimov spaces and the splitting number*, Proposition 1).** An inverse limit
of simple extensions (one point split into two at each successor step, continuous at limits) maps onto I^{omega1} only if X_0 does.
Dow-Shelah's Efimov space from b = c and Dow's Efimov space of character aleph1 < s = c (Theorem 26 there; read) are Stone spaces of
T-algebras, which are minimally generated (Koszmider; cited in Dow-Shelah 3.3, read), starting from a metrizable base. **They never map
onto 2^{omega1}, so by Shapirovskii every closed subspace has a point of countable pi-character: they satisfy I's second alternative.**
(Checked against Dow-Shelah Theorem 3.3, which proves directly that the closure of every countable set has such a point.)

**Proposition 4.2 (PROVED HERE: Koppelberg's argument at aleph2).** If c = aleph2 (more generally, c regular) and X_kappa is an inverse
limit of simple extensions whose base X_0 has no closed subspace mapping onto I^{c} (e.g. w(X_0) < c), then X_kappa contains no beta N.
*Proof.* Closed subspaces of X_kappa are again limits of simple or trivial extensions of closed subspaces of X_0, so it suffices that X_kappa
does not map onto I^{omega2}. Run Dow's proof of Proposition 1 with omega2 in place of omega1: take lambda minimal with X_lambda mapping onto
I^{omega2}; the successor case is word for word the same (it removes two indices and pushes the dyadic family down); at limits, if cf(lambda)
!= omega2 one of the T_{lambda,gamma} contains aleph2 of the basic sets (pigeonhole, omega2 regular), and if cf(lambda) = omega2 one fixes a
countable S at a level delta and, for each alpha < omega2, the finite descent gives finite S_0^alpha, S_1^alpha in S; aleph2 many alpha share
them, and they give a dyadic family of size aleph2 of closed sets in X_delta. Shapirovskii's lemma (an uncountable dyadic family of closed
sets of size tau gives a map onto I^tau; LEAN, `IsDyadicSystem.exists_continuous_surjective_cube`) contradicts minimality. QED
So **a counterexample to I under s = c = aleph2 would follow from a chain of simple extensions over a base X_0 of weight aleph1 that maps
onto 2^{omega1}, killing all convergent sequences.** Point of failure: the base. In 2^{omega1} (and in any product Y x 2^{omega1}, Y compact
metrizable) no point can be split, even locally: if W \ {x} = U_0 u U_1 with x in both closures, the regular open set int cl U_0 depends on
countably many coordinates C (ccc product), so its boundary is a union of fibres of the projection to 2^C x Y and is not {x}
(PROVED HERE). The same holds in the splitting tower with kappa = aleph1 if its bases are chosen invariant under flipping free bits
(flipping a free bit above the stage of the countably many coordinates on which cl U_0 depends is a homeomorphism fixing cl U_0 and
moving x; PROVED HERE, assuming the tower is ccc, which I did not check). Chains over such bases are trivial.
Splittable points with uncountable pi-character do exist in spaces mapping onto 2^{omega1}: the wedge of two copies of 2^{omega1} at a
point (PROVED HERE, elementary). **Missing lemma (either way):** is there a compact X_0 of weight aleph1 mapping onto 2^{omega1} such that,
throughout a chain of simple extensions, every point that is the limit of a sequence remains splittable along that sequence? If yes,
b = c bookkeeping (Dow-Shelah) or diamond(S^{omega2}_omega) (which follows from 2^{aleph1} = aleph2 by Shelah's theorem, so holds in the
models with c = 2^{aleph1} = aleph2; PUBLISHED, not read) would be the tool to kill the sequences, and Proposition 4.2 excludes beta N.
My GUESS is no: points of a closed subspace mapping irreducibly onto 2^{omega1} cannot be split (Lemma O below), and the sequences
there must be killed. **Lemma O (GUESS, unproved):** if g : F -> 2^{omega1} is irreducible, no point of F is locally splittable. Attempt:
the two sides give disjoint regular open V, V' with cl V cap cl V' = {x}; they correspond to regular open O, O' of 2^{omega1} depending on
countably many coordinates C, with g(cl V) cap g(cl V') = pi_C^{-1}(boundary) large; each fibre over that set meets both V and V'. I could not
turn this into a contradiction: irreducibility controls fibres only on a dense set. If Lemma O holds, then (with Koppelberg at omega1
applied to a closed subspace mapping irreducibly onto 2^{omega1}, after checking that its images in the chain stay irreducible) no chain of
simple extensions over a base of weight < s refutes I.

### 4.3 (b) Products, hyperspaces, absolutes. OBSTRUCTIONS (PROVED HERE).
* Infinite products of nontrivial spaces have convergent sequences (vary one coordinate at a time). Finite products of spaces that do not
  map onto 2^{omega1} do not map onto 2^{omega1} (Shapirovskii's characterisation via dyadic families and pigeonhole). So products of the
  known Efimov spaces (Dow-Shelah, Dow) do not help, and K x 2^{omega1} has the convergent sequences of 2^{omega1} in its fibres.
* Absolutes (Gleason covers) of spaces mapping onto 2^{omega1} are extremally disconnected, hence contain beta N.
* Hyperspaces: exp(K) contains {F : F closed, F contains a point} type subspaces; when K has an uncountable family of disjoint open sets
  accumulating at one point (as in A(omega1)) exp(K) contains 2^{omega1}, with convergent sequences. I did not pursue scattered K further.
* Quotients: identifying points can only create convergent sequences or keep them; a quotient of a space without convergent sequences
  can acquire them. Not pursued.

### 4.4 (d) Positive theorem from s = c, MA or PFA. No proof; point of failure.
Under MA(aleph1) a counterexample can be taken separable, ccc, of pi-weight aleph1 and weight c, with no point of character < c in the closure
of its dense set (a point of character < p in the closure of a countable set is the limit of a sequence from it; standard). A positive proof
must produce an independent family of size c from the absence of convergent sequences together with the map onto 2^{omega1}. The absence of
convergent sequences alone does not suffice (Dow-Shelah under MA), and the map onto 2^{omega1} alone does not (2^{omega1}). I found no way to
combine them; the natural tool, Todorcevic-style PFA arguments for countably tight compacta (Tall's list of PFA(S)[S] consequences, read), needs
countable tightness, which a counterexample never has (a compactum mapping onto I^{omega1} has uncountable tightness).

### 4.5 (e) Forcing the space, then iterating.
Dow's method in *An Efimov space with character less than s* (read in full): diamond and 2^{aleph1} = aleph2 in the ground, finite support
iteration of length omega2 of sigma-centred posets (Cohen, a permutation poset extending the T-algebra at all countable branches, and
L(D) for ultrafilters D chosen so that L(D) preserves the stationary covering property). Result: s = c = aleph2 and an Efimov space of
character aleph1 < c. Character < c excludes beta N (beta N has a closed subspace of pi-character c at every point; LEAN). My check of the
construction: every countable branch present at a stage of E is extended there, so in the final model the tree has no countable maximal
branches and every point has character aleph1 (PROVED HERE from the definitions of Lemma 25 and Theorem 26). But the algebra is a T-algebra,
minimally generated, so the space does not map onto 2^{omega1} (4.2). **Next step:** the same scheme for a structure that maps onto 2^{omega1}
and has character aleph1: points of character aleph1 are needed to exclude beta N cheaply, and free bits must not be independent over a base
point (4.1). A concrete candidate: T-algebras on 2^{<omega1} x 2^{omega1} where the set a_sigma at a node depends also on finitely many free
coordinates, chosen generically (Cohen) along the iteration. Not attempted in detail.

## 5. Results for the table and the rows

| Model | I | hypothesis | status |
|---|:-:|---|---|
| 1, 5a (CH) | + | CH | LEAN (`of_ch`) |
| s = aleph1, not CH (2, 3, 5b, 9 group, 11, 13, A, B, ...) | - | s = aleph1 < c | LEAN (`not_of_small_splitting`) |
| 10 | - | aleph1 < s = aleph2 < c | PROVED HERE (Theorem 1; s = aleph2 from the notes) |
| 4, 6, 6b, 7a, 7b, 8, 12 | ? | s = c = aleph2 | open: section 4 |

Rules (ZFC): `s < c, s < aleph_omega => ~I`; `~CH, I => s = c or s >= aleph_omega`; `min(d, non(M)) < c, < aleph_omega => ~I`.
Rows: the MA(aleph1) special row now has ~I realised (model 10). For the other rows with s > aleph1 (cells 1-4, t > aleph1 rows) ~I is
realised as soon as the row has a model with aleph1 < s < c; lead: lengthen the iterations of 7a and of the mixed model to omega3 after
aleph2 constant Cohen stages, as in model 10 (then s <= aleph2 < c by the notes' argument); not checked. I itself is realised in no row with
not CH.

## 6. Literature read or searched
Read: Dow, *An Efimov space with character less than s* (arXiv/Dow's page, full); Dow-Shelah, *An Efimov space from Martin's axiom*
(sections 1-4 opening); Dow, *Efimov spaces and the splitting number* (full); Hart-van Mill, *Problems on beta N* (Problem 41 and comments).
Searched without useful result: Efimov spaces mapping onto 2^{omega1} or with no point of countable pi-character under b = c, MA, s = c;
Koppelberg's minimally generated algebras (only through Dow's proof); Hart's 2007 survey *Efimov's problem* (server unavailable).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
