# Free or bounded sets after random reals (cells 6 and 9, S rows)
FB is the principle `FreeOrBounded`, which gives L (`FreeOrBounded_imp_L`). Theorems 9.2 and 9.3 of [perfect-normality.md](../perfect-normality.md) are stated for L; their proofs give FB, and no space is needed. The proof for cell 6 is partly in Lean, as described in the last section.
**Theorem A.** V satisfies MA(aleph1), kappa >= aleph2, R = random poset with kappa coordinates. Then V^R satisfies FB. (So both rows of cell 6: `exists_random_martin(_power)`.)
Let r be a name of a relation on w1, e(a,b) in R the truth value of a r b for a<b. Let I0 be a set of aleph1 coordinates which contains the supports of p0 and of all e(a,b), a<b<w1. Let p0 force that r has no uncountable bounded set (bounded: each finite subset has a strict upper bound).
*Free side.* Q = finite sets a of countable ordinals with mu(p0 & OR_{x in a, x<b} e(x,b)) < mu(p0)/2 for all b in a; more points = stronger. Subsets of conditions are conditions, so no functions p(b) in R_b
 (as in 9.2) are needed. If Q is ccc, MA gives an uncountable H all of whose finite subsets are in Q; phi_b = p0 minus OR_{x in H, x<b} e(x,b) has measure >= mu(p0)/2; some condition below p0 puts uncountably many phi_b into G. They form a free set. The argument is that of `Forcing/RandomSouslin/Destroy.lean`, but the statements there assume a Souslin relation (`IsForcedRelation.souslin`) and cannot be quoted; `Free.lean` and `Heavy.lean` below replace them.
*Bounded side.* If Q is not ccc: Delta-system with root c, disjoint increasing parts a_xi of size n, slack eps. For xi<eta failure gives i,j with mu(p0 & e(a_xi(i),a_eta(j))) >= eps/n =: d. With a uniform ultrafilter D fix i,j
 and an uncountable Gamma: for xi in Gamma this holds for D-almost all eta. Write E(xi,eta) = p0 & e(a_xi(i),a_eta(j)), and for x in R, c finite in Gamma: lam(x,c) = lim_D mu(x & AND_{xi in c} E(xi,eta)).
 (1) lam is the law of a measure nu on 2^{I0} x 2^Gamma with first marginal mu. (2) **Sampling lemma:** with fresh coordinates u_xi (xi in Gamma, outside I0) there are b_xi in R with mu(x & AND_{xi in c} b_xi) = lam(x,c) for all c and all x with support in I0.
 (3) If x forces "{a_xi(i) : xi in c} has no strict upper bound" (an event with support in I0), then lam(x,c)=0, so x is disjoint from AND b_xi. So all finite subsets of A = {a_xi(i) : b_xi in G} are bounded. As E(xi,eta) <= p0, lam(1-p0,{xi}) = 0, and 1-p0 has support in I0; so b_xi <= p0.
 mu(b_xi) >= d for all xi in Gamma, so the join of {b_xi : xi>g} is constant from some g on, has measure >= d, lies below p0, and forces A to be uncountable. Contradiction. QED
 (I0 must contain the support of p0: otherwise the condition found need not be compatible with p0.)
 Here kappa >= aleph2 gives the fresh coordinates. Neither the covering number of the null ideal, nor translations, nor the zero-one law (step 1 of 9.2 and its repair) is used.
 *All measure algebras.* FB holds after every measure algebra R over MA(aleph1), also without fresh coordinates: in V[G] carry out the recursion of (2) as a measure-preserving map u -> A_u from [0,1]^{w1}, for the measure on 2^Gamma given by the generic point. A set A_u is as wanted if u lies in the set {u : A_u uncountable}, of positive measure, and outside the aleph1 null sets {u : c contained in A_u}, c finite without strict upper bound.
 Such u exist, since the covering number of the null ideal of 2^{w1} is still > aleph1 in V[G] (9.2, step 1), and by homogeneity the same holds on each set of positive measure.
*Proof of (2).* Recursion on xi: h_xi = conditional probability of the coordinate xi of nu given I0 and the coordinates below xi, evaluated at (r, b_{<xi}); b_xi = [u_xi < h_xi]. h_xi depends on countably many coordinates.
**What does not work (tried):** (a) limits of E(xi,eta) as sets in ultrapower coordinates: clopen approximations of E(xi,eta) may need unboundedly many coordinates along D (parity of k(eta) coordinates), as D is not countably complete.
 (b) MA in V for finite approximations to (b_xi): not ccc (all E_xi the same coin, copied to different coordinates). (c) greedy choice of b_xi without fresh randomness: mass is lost after w steps.
**Lean.** 9.2 uses Maharam's theorem at this place ("embeds in that of 2^{w1}"). It is not in the library; (2) replaces it. Do not work over M[G0], G0 = the coordinates in I0: D generates no ultrafilter there, so the limits have to be formed in M, and one would need that u is random over M[G0].
 Instead take one external measure on the coin space. Almost every point x gives a generic filter G_x over M (`MeasureRep.ae_isGeneric`, `RandomSouslin/Points.lean`), and x is chosen at the end. Steps:
 1. Free side for a name of an arbitrary relation, and p0. 2. Heavy pairs: Gamma, the two functions and the uniform ultrafilter, all in M.
 3. Comparisons "a times the limit for c is at most b times the limit for c'" are given by sets of conditions in M. So the densities h_c(x) of lam(.,c) are read off in M[G_x], almost everywhere.
 4. |I0| <= aleph1; a block of w coordinates outside I0 for each xi gives the number u_xi(x).
 5. Recursion in M[G_x], with enumerations of the xi fixed in M: xi in A_x iff u_xi(x) < limsup_n N_n/D_n, D_n = measure of the pattern of A_x on the first n members of xi, N_n = the same together with xi, quotient 0 if D_n = 0.
 6. Law, from outside: P(c contained in A_x | coordinates outside the blocks) = h_c(x) almost everywhere. Induction on xi, with Levy's upward theorem at successor steps and finite patterns at limits.
 7. If q forces that c has no strict upper bound, or is incompatible with p0, then lam(q,c) = 0 (c nonempty), so h_c = 0 almost everywhere on q. There are countably many c from outside. So for almost all x all finite subsets of the set given by A_x are bounded, and p0 is in G_x if A_x is nonempty.
 8. For xi_n in Gamma cofinal in w1 of M, P(xi_n in A_x) >= d for all n, so by Fatou's lemma A_x is unbounded with probability >= d. Choose x with 7, 8 and G_x generic.
**Theorem B (cell 9, new models as in 9.3).** The same with P** of 9.3: replace Z by the closure of the columns x_b in 2^{w1}, x_b(a)=1 iff a<b and a r b, and 1-g_c by "z(c)=0". (dagger) becomes: nu{z(c)=1} -> 0 as c -> w1 for nu in the compact set of measures on
 the name of this closure; otherwise the sampling lemma gives an uncountable bounded set (a positive E_c is a nonempty relatively open set of the closure, so contains a column x_b, b > max c). ccc, Lemma 8.3 and "keeps B unbounded" are then as in 9.3. Details:
 *The sampling lemma needs first marginal mu,* and the measures nu of 9.3 have a projection pi which is only <= mu. Suppose nu{z(c)=1} >= eps for all c in an uncountable Gamma of the stage model. Put nu' = nu + (mu - pi) x delta_0, delta_0 the point mass at the zero sequence. Its projection is mu, and nu' = nu on the sets {z=1 on c}, c nonempty.
 So there are b_xi with mu(x & AND_{xi in c} b_xi) = nu(x x {z=1 on c}). If x forces that c has no strict upper bound, no column is 1 on c; {z=1 on c} is open, so it misses the closure and the measure is 0. So the finite subsets of {xi : b_xi in G} are bounded; mu(b_xi) >= eps and b_xi <= p0, a contradiction as in Theorem A.
 *Pointwise convergence nu{z(c)=1} -> 0 suffices.* The products have a fixed number n of factors, and int prod_{g in a} (1-z(g)) dnu >= nu(1) - sum_{g in a} nu{z(g)=1}. For the ccc take c with z_i{z(g)=1} < sigma/(2n) for all g > c and each of the finitely many limit measures z_i; Lemma 8.3 too concerns finitely many measures at a time. "x_b(g) = 0 for g >= b" takes the place of "g_g = 0 on F_g".
 *Bookkeeping.* The poset is defined at a stage with CH which contains r and p0. The book must also list all ccc posets of size aleph1 which keep B; then the ground model satisfies `KeepingMartinAxiomIn`, and `randomPoset_keepingProfile` gives the other values of the row.
 The proof does not apply to the existing models `exists_random_keeping(_power)`: P** needs limits of columns, so a stage with CH; `KeepingMartinAxiomIn` speaks only about posets of size aleph1 of the last ground model, and a limit of measures formed there need not lie in the stage model. Whether FB holds in them is open, so no value of FB may be recorded for `realised_random_keeping(_power)`. For Theorem B a new iteration is needed.

## The part in Lean (cell 6)
The modules are in `lean/TopologyByExample/Wip/HereditaryRandom`. The main results are `exists_sample` (`Sample`), `IsHeavy.not_forcesNoLarge` (`Bounded`), `exists_isThreshold` and
`isSubRep_randomPoset` (`Coins`). In the steps of the plan above: 1 = Name, Free; 2 = Heavy; 3 = Density, Algebra, Dominated, Trace; 4 = Threshold, Coins; 5, 6 = Sampling, Sample; 7, 8 = Bounded. The support set must contain the support of p0.


Five steps remain. (1) Phi : omega_1 x omega_1 -> maximal antichains deciding (a,b) in E, by exists_selector_of_definable;
Z = support (randomPoset_support_card_le) + omega + support of p0, |Z| <= aleph_1. (2) j : omega_1 x omega -> kappa \ Z as in
RandomEscape/Columns `reserve` (needs aleph_2 <= kappa). (3) hypothesis hz of not_forcesNoLarge: event = union of the
antichain members in E, a.e. (cf. ae_flip_iff in RandomSouslin/QSet). (4) FreeOrBoundedIn: exists_not_acceptableCCC +
exists_isHeavy + exists_isThreshold + not_forcesNoLarge. (5) joint theorems from exists_random_martin(_power).
For cell 9 only the sampling (steps 3-8) carries over. Missing: the compact set of measures, the convergence nu{z(c)=1} -> 0, the ccc, Lemma 8.3 of perfect-normality.md, the restriction of P** to the stage model, `KeepsFamily`, and the new book.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
