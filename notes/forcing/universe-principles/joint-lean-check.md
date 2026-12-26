# Check of "FB with random reals" (joint-lean-notebook.md): Theorem A, Theorems 9.2 and 9.3, Theorem B, the Lean plan

23 December 2026. Independent reader. Labels: PROVED (argument written here or redone in full by me), READ (seen in the file named), JUDGEMENT.
No Lean was built. The repairs, the remark in 1.6 and the plan in section 5 are mine and have no other reader.
Notation: mu is the measure of R, e(a,b) the truth value of "a r b" for a<b, E(xi,eta) = p0 & e(a_xi(i),a_eta(j)), Gamma the uncountable set of the bounded side.

## 0. Errors first

No false step that destroys a result. In order of weight:

1. **The Lean plan is not complete** (section 5). It omits: how lam becomes a function of the generic point (D is not an ultrafilter in M[G0], so the limit must not be taken there);
   that u is random over M[G0] (a product theorem); why A is uncountable; and everything needed for cell 9. A shorter plan without M[G0] is in 5.2.
2. **Theorem A, bounded side: I0 must also contain the support of p0.** The text takes I0 only for the name r. The step "A is uncountable below p0" uses lam(1-p0,{xi}) = 0 for the element 1-p0, so p0 must have support in I0. Otherwise the condition found need not be compatible with p0.
3. **Theorem B: the sampling lemma does not apply as it stands.** The measures nu of 9.3 have projection *at most* mu, and the lemma needs projection *equal* to mu. Repair in 3.2.
4. "The existing models do NOT follow" (end of the section) is more than is shown. The *proof* does not apply to them. Whether FB holds there is open.
5. `Destroy.lean` and `Unrelated.lean` cannot be used as they are: their statements assume `IsForcedRelation`, which contains "p0 forces a Souslin relation" (READ, `Cross.lean:161`).

| Statement | Verdict |
|---|---|
| Sampling lemma (1), (2) | CORRECT |
| Theorem A (FB, cell 6, both rows) | CORRECT AFTER REPAIR (item 2: one phrase) |
| Theorem 9.2 as printed (L) | CORRECT (with the earlier referee's repair, which is in the text) |
| Theorem 9.3 as printed (L, cell 9, new models) | CORRECT |
| Theorem B (FB version of 9.3) | CORRECT AFTER REPAIR (item 3) |
| Plan in five parts | cell 6: right idea, INCOMPLETE; cell 9: not covered |

## 1. Theorem A

**1.1 Reduction.** Given p, either some q<=p forces an uncountable bounded set, or p =: p0 forces that there is none; then a condition below p0 forcing an uncountable free set is enough. By density FB holds in every extension. R is ccc, so omega1 is kept, each relation of V[G] on omega1 has a name in V, and the name has aleph1 coordinates. Correct.

**1.2 Free side.** Correct (PROVED). Singletons are conditions, subsets of conditions are conditions, |Q| = aleph1. If Q is ccc, some condition forces the generic union to be uncountable, and MA(aleph1) below it gives H. The set H∩b is countable, so the measure of the join over H∩b is the supremum over finite parts, hence <= mu(p0)/2, and mu(phi_b) >= mu(p0)/2.
The joins of {phi_b : b>g} decrease with g and are constant from some g on, with value of measure >= mu(p0)/2. This value forces uncountably many phi_b into G. For a<b in H, phi_b & e(a,b) = 0. So that set is free.

**1.3 Heavy pairs.** Correct (PROVED). Thin out so that the parts a_xi lie above c and increase. If a_xi ∪ a_eta ∪ c is not a condition for xi<eta, the bad b is not in c or a_xi, since the points below it are then in one condition. So b is in a_eta and the points of a_xi contribute at least eps. The slack eps is made uniform by passing to an uncountable subfamily.
D lies in V, and i, j, Gamma are chosen in V. Different xi give different points a_xi(i).

**1.4 Sampling lemma.** Correct (PROVED). This was the point at issue, so in detail.
* *(1).* For a finite pattern s let lam_s(x) be the limit along D of mu(x & [pattern s]). It is finitely additive in x and in s, and lam_s <= mu. A finitely additive function below mu is countably additive, so lam_s has a density. The densities are additive in s almost everywhere, for each finite set of indices.
  A decreasing sequence of sets from the algebra of finite unions of rectangles uses countably many indices, and there Kolmogorov's theorem applies. So nu exists on the Baire sets. The first marginal is mu since lam(x,∅) = mu(x). **Countable completeness of D is not used.**
* *(2).* Claim: for each xi<=omega1 the law of (r,(b_zeta)_{zeta<xi}) is the restriction of nu. *Successor:* b_{<xi} is a function of r and u_{<xi}, so u_xi is independent of (r,b_{<xi}). Hence P(b_xi=1 | r,b_{<xi}) = h_xi(r,b_{<xi}). By the induction hypothesis the argument has the law for which h_xi was defined. So the choice of the version of h_xi does not matter, and the law at xi+1 is right.
  *Limit:* a Baire measure is determined by finitely many coordinates at a time. Length omega1 causes no difficulty, and no mass is lost at limits, because laws are compared and not sets.
  Each h_xi is a Baire function, so depends on countably many coordinates, and b_xi is in R.
* *Freshness.* Each u_xi is a uniform real, so needs omega coordinates of its own outside I0, aleph1 in all. With |I0| = aleph1 and kappa >= aleph2 they exist. The equation in (2) holds only for x with support in I0 (as the text says); in (1) x should be restricted in the same way.

**1.5 The contradiction.** Correct after the repair. For eta above c, E(xi,eta), xi in c, puts a_eta(j) strictly above all a_xi(i) and in relation to them. So if x forces "no strict upper bound", all terms of the limit are 0 for eta > max c. Hence x & AND b_xi = 0.
"No strict upper bound" is the complement of a join of finite meets of values e(.,.), so has support in I0. Finite subsets of A lie in V.

*Repair in full.* "Let I0 be a set of aleph1 coordinates which contains the supports of p0 and of all e(a,b), a<b<omega1. ... As E(xi,eta) <= p0, lam(1-p0,{xi}) = 0, and 1-p0 has support in I0. So b_xi <= p0 for every xi in Gamma. Since mu(b_xi) >= d for all xi in Gamma, the join of {b_xi : xi>g} is constant from some g on, has measure >= d and lies below p0. It forces A to be uncountable. Contradiction."

**1.6 Names, models, and what is not needed.** Everything (Q, D, lam, nu, h_xi, b_xi) is in V; only A is in V[G]. No measure is evaluated in a wrong model in the paper proof. This changes in the Lean form over M[G0], see 5.1.
*Remark (PROVED, no other reader).* kappa >= aleph2 is only a convenience. For any measure algebra R over MA(aleph1), take nu_G on 2^Gamma in V[G] and carry out the recursion there as a measure-preserving map u -> A_u from [0,1]^{omega1}. A must avoid the aleph1 null sets {u : c ⊆ A_u}, c unbounded, inside the set of positive measure {u : A_u uncountable}.
The null ideal of 2^{omega1} still has covering number > aleph1 in V[G] (9.2, step 1), and by homogeneity this holds on each set of positive measure. So **FB holds after every measure algebra over MA(aleph1)**, and the recursion replaces Maharam's theorem there as well.

## 2. Does Theorem A prove too much?

* *Random reals over CH.* The bounded side is a theorem of ZFC about random forcing and gives no FB. MA is used exactly once, for H. If the ground has a Souslin tree and r is its order, Q is the poset of finite antichains, which is ccc without an uncountable antichain. So the proof stops at the right place. FB fails under CH (FB gives L, READ in `Separable.lean`; CH gives a compact L-space).
* *r in V.* Then all e are 0 or 1, D gives a two-valued lam, the b_xi are 0 or 1, and the bounded side becomes the known ZFC fact: if the finite free sets are not ccc, there is an uncountable bounded set. Correct.
* *K fails in the same model* (Moore, as quoted). For a locally countable S-space let "a r b" mean a in U_b. Free sets would be discrete, and bounded sets lie finitely often in one U_b, which is no contradiction. FB is not symmetric, and the proof does not give the reversed principle.
* *Relations where each b has at most one a with a r b.* Bounded sets have at most one point, so FB claims a free set. It exists in ZFC (Fodor).
* *b = aleph1 with FB* already occurs in Lean, in another cell: `exists_smallBounding_noTree_freeOrBounded` (only its entry in `universe-theorems.yaml` READ). So there is no ZFC conflict with b = aleph1.
* *Souslin trees.* FB excludes them, in agreement with `randomPoset_not_existsBinarySouslinTreeIn`.

I found no conflict with a known model.

## 3. The theorems in the two cells

### 3.1 Theorem 9.2, cell 6

As printed (L): CORRECT. I redid both steps. *Step 1:* for y in V the Fubini argument is right, and the repaired choice of y (translates by finite supports) is right. *Step 2:* the values at the common part r meet in measure > 1/2 since R_beta is separable. The function m is well defined: if c forces E = E', the integrals agree below c, so h_E = h_E' on c.
cl V_alpha ⊆ U_alpha misses F_alpha, and the F_alpha increase, so a bound for uncountably many alpha gives it for all.

As FB: this is Theorem A. The ground models of `exists_random_martin` (kappa = aleph2) and `exists_random_martin_power` (kappa > aleph2) satisfy MA(aleph1) (READ, `RandomCohen.lean`). So FB holds in both rows, and FB => L is in Lean.

### 3.2 Theorem 9.3 and Theorem B, cell 9

*9.3 as printed (L): CORRECT*, in new models. I checked (†), ccc, Lemma 8.3 for P**, the restriction to P**∩M, and consequence 1.

*Theorem B: CORRECT AFTER REPAIR.* Let Z be the name for the closure of the columns x_b in 2^{omega1}, and "nu is concentrated on Z" mean: nu(x × O) = 0 for each basic clopen O and each x forcing O∩Z = ∅. Everything is relative to p0, whose support is included in the aleph1 coordinates.

*Repair of (††), in full.* Claim: for nu in the compact set, nu{z(c)=1} -> 0 as c -> omega1. Otherwise there are eps>0 and an uncountable Gamma in the stage model with nu{z(c)=1} >= eps for c in Gamma. Let pi be the projection of nu, pi <= mu, and put nu' = nu + (mu - pi) × delta_0, where delta_0 is the point mass at the zero sequence.
The projection of nu' is mu, and nu' = nu on all sets {z(xi)=1 for xi in c}, c nonempty. The sampling lemma for nu' gives b_xi, xi in Gamma, with mu(x & AND_{c} b_xi) = nu(x × {z=1 on c}).
If x forces that c has no strict upper bound, no column is 1 on c, because x_b(xi)=1 needs xi<b and xi r b. The set {z=1 on c} is open, so misses Z, and the measure is 0. So all finite subsets of A = {xi : b_xi in G} are bounded. mu(b_xi) >= eps, and b_xi <= p0. So a condition below p0 forces an uncountable bounded set in W. Contradiction.
(The fresh coordinates exist since kappa >= aleph2 in W. The b_xi may be computed in the stage model.)

*Why the pointwise (††) is enough*, although 9.3 has nu(Z\F_c) -> 0:
* the products over a_zeta have a fixed finite number n of factors, and int prod_{g in a}(1-z(g)) dnu >= nu(1) - sum_{g in a} nu{z(g)=1};
* for ccc take c with z_i{z(g)=1} < sigma/(2n) for all g>c, for each of the finitely many limit measures z_i;
* in Lemma 8.3 the condition u_z is finite, so finitely many measures are concerned, each with a positive margin;
* x_b(g) = 0 for g >= b replaces "g_g = 0 on F_g". So the inequalities for the points b in a are not disturbed by later parts.

*Free set.* For b in the generic set A only the countably many g in A∩b matter, so the infimum is a countable one and has measure >= 1/2 (relative to p0). The free set follows as in 1.2.
*Bookkeeping.* The poset is defined at a stage with CH that contains r and p0. (††) at that stage is contradicted in the final model W, so the argument is not circular: if r and p0 are a counterexample in W, then (††) holds at each stage after r appears, P**∩M is ccc and keeps B there, and it was used.
*The other values of the row.* The new ground still satisfies `KeepingMartinAxiomIn`, b = aleph1 and cov(M) > aleph1, if the book also lists all ccc posets of size aleph1 which keep B. So `randomPoset_keepingProfile` applies.

*Existing models.* A cluster point of the measures y_zeta in V' need not lie in the stage model, so Lemma 8.3 is not available in V' for the small poset, and `KeepingMartinAxiomIn` cannot be applied. That is a gap in a method and no refutation of FB. **FB must not be recorded for `realised_random_keeping(_power)`, neither true nor false.**

## 4. The list "What does not work"

Not needed for any result. (a) and (c) look right; I did not check (b) in detail.

## 5. The Lean plan

### 5.1 Is the plan in five parts complete? No

For cell 6 the missing parts are:
1. *A general free side.* `Acceptable`, `exists_large`, `isCountableIn_of_acceptable` and `exists_unbounded_acceptable` take `IsForcedRelation`, with its field `souslin`. `exists_large` uses only regularity (READ). In `isCountableIn_of_acceptable` the Souslin property enters only at the end, through `false_of_large`. So the statement "not ccc => heavy pairs (U, i, j, Gamma)" must be cut out of that proof,
   and the end of `false_of_martinAxiom` stated for a forced relation without `souslin`.
2. *lam as an object.* D is an ultrafilter in M only; in M[G0] it generates no ultrafilter in general. "lam read in M[G0]" must mean the density of the element lam of M at the point G0. The density for c depends on uncountably many coordinates at first sight, so a countable support in M is needed before anything can be evaluated.
3. *Randomness of u over M[G0].* This is a product theorem. `randomPoset_isGeneric_of_subset` (Wip/CompactnessFails) goes from a larger model to a smaller one and is not this statement. I did not find it in the library in the needed form.
4. *A is uncountable, below p0*, and the choice of I0 and of the fresh coordinates.
5. *Conventions* for conditional probabilities with denominator 0 and for sequences without a limit.
For cell 9 nothing in the plan applies except the sampling recursion: it needs the compact set of measures, (††), ccc, Lemma 8.3, P**∩M, `KeepsFamily`, and a new book.

### 5.2 A plan that is complete for cell 6 (JUDGEMENT: shorter; the mathematics is PROVED here)

Idea: do not use M[G0]. By `MeasureRep.ae_isGeneric` (`RandomSouslin/Points.lean`) almost every point x of the coin space gives a generic filter G_x over M. So work with one external measure and all points x, and choose x at the end.

1. **Free side** for a regular name E and p0 (item 1 above).
2. **Heavy pairs** in M: Gamma, the two term functions, and U from `exists_isUniformUltrafilterIn` (`Unbounded.lean`).
3. **The sets S(c,q) in M.** For p in P, c a finite subset of Gamma, q>=0 rational, "mu(p & AND_c E(xi,eta)) > q" means that some r<=p of measure > q forces all these relations. So it is definable in M, and lam(p,c) is given by a set in M.
   Let S(c,q) = {p : lam(p',c) >= q mu(p') for all p'<=p}. A maximal antichain of conditions in S(c,q) or without extension in S(c,q) is countable in M. So all S(c,q), q rational, are decided by a countable set J_c in M of coordinates.
   For a point x put h_c(x) = sup{q : S(c,q) meets G_x}. Then h_c is the density of lam(.,c) almost everywhere, depends on J_c only, and x -> h_c(x) is computed in M[G_x].
4. **Coordinates.** In M let I0 be the union of the J_c, of size at most aleph1, and choose disjoint countable blocks outside I0, one for each xi in Gamma. The block of xi gives a uniform real u_xi(x).
5. **Recursion.** In M fix enumerations of Gamma∩xi in type <= omega. In M[G_x] define A_x: xi in A_x iff u_xi(x) < limsup_n N_n/D_n. Here D_n is the nu_x-measure of the pattern of A_x on the first n members of Gamma∩xi, N_n that of the same pattern together with xi, both by inclusion and exclusion from the h_c(x), and the quotient is 0 if D_n = 0. So A_x is in M[G_x].
6. **Law (external).** Gamma is countable from outside, so for almost all x the h_c(x) come from one probability nu_x on 2^Gamma. By induction on xi, given the coordinates outside the blocks, A_x∩xi has law nu_x. Successor step: Lévy's upward theorem and Fubini. Limit step: finite patterns. Result: P(c ⊆ A_x | coordinates outside the blocks) = h_c(x) almost everywhere, for each c.
7. **Bounded.** The event {h_c = 0} depends on I0 only, so P(c ⊆ A_x and h_c(x) = 0) = 0. If q forces "c has no strict upper bound" or q is incompatible with p0, then lam(q,c) = 0 (c nonempty), so h_c = 0 almost everywhere on q. There are countably many c. So for almost all x: every finite subset of the points given by A_x is bounded, and if A_x is nonempty then p0 is in G_x.
   (In this form the supports of p0 and of E are not needed: h_c is taken with respect to all coordinates.)
8. **Uncountable.** Let xi_n in Gamma be cofinal in omega1 of M (from outside this is a sequence of length omega). P(xi_n in A_x) >= d for all n, so by Fatou's lemma P(xi_n in A_x for infinitely many n) >= d.
9. **Assembly.** Choose x with 7, 8 and G_x generic. Then p0 is in G_x and M[G_x] has an uncountable bounded set, against the choice of p0. Then FB for the given G by the usual argument with forced statements.

Templates (READ, statements only): `Points.lean` (`ae_isGeneric`), `ColumnModels/RandomDensity.lean` and `Bounding/Levels.lean` (conditional expectations for `coinMeasure`). Many lemmas on `coinMeasure` in `RandomMeasure.lean` are private.
The hard parts are 5 and 6 (one recursion, seen in M[G_x] and as a measurable map from outside). Parts 1, 2, 8 and 9 are close to existing files.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
