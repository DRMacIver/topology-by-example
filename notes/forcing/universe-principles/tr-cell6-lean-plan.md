# Lean plan for cell 6 T with Tr (power and plain)

Parcel `axioms`. Started 04:33:51 UTC, this text written at 04:52:58 UTC, 23 December 2026 (`date`).
Labels: PROVED HERE = full informal proof below. **Second reader: `axioms-check-25.md`; Theorem V' is correct after the repairs listed in section 7.** LEAN = declaration looked at. SIZE = my estimate in lines, a guess.

## 0. Result of the comparison

* **S\* is not needed, and neither is Silver forcing.** Cohen stages alone suffice below the last random forcing. The reason: the hypothesis left after the reduction is that
  Theta fixes *all* sets of V0. So the set of the places where the Cohen real agrees with a given real b, which lies in V0, is fixed by Theta. This gives coordinatewise liftings directly (section 2).
  It replaces 1.3, 1.4 and the first half of 1.5 of `axioms-12.md`, and the preservation theorem for escaping measurable pairs.
* **Silver in place of S\* would not work** in the proof of 1.3. Silver forcing has the Sacks property (known; I did not look for it in the library): a generic element of a product of finite sets P(X_j) of quickly
  growing size is captured by a ground slalom with few values at each j. So no condition can leave whole blocks free, and 1.3 needs a condition agreeing with a random b on infinitely many blocks.
* The preparation can be a **finite support** iteration of sigma-linked posets of length omega2 over CH with Cohen stages at limits. No properness, no elementary submodels, no master conditions.
* Theorem S (relative Maharam theorem, Velickovic's theorem on Borel liftings) is replaced by an elementary argument (section 1).

**Theorem V'.** Let M satisfy CH. Let P be a finite support iteration of length omega2 of sigma-linked posets, with Cohen forcing at the limit stages, V0 = M^P (so c = aleph2). Let kappa >= aleph3 and let G be generic
over V0 for `randomPoset` on kappa. Then all automorphisms of P(omega)/fin in V0[G] are trivial. *PROVED HERE, sections 1 to 3.*

For cell 6 T use Hechler forcing at the successor stages.

Notation. mu = product measure on 2^kappa. Names of subsets of omega are sequences of clopen sets, up to a set of measure 0 and a finite set of places (errors 2^(-k), Borel-Cantelli). For a condition p put w = mu(p meet .)/mu(p).

## 1. Reduction to rigidity

**(R)** In V0[G] the identity is the only automorphism which fixes the class of every set in V0.

**Proposition 1.** If c(V0) < kappa and (R) holds for all generic G, then every automorphism Phi in V0[G] is trivial. *PROVED HERE.*

1. *Supports.* Some p in G forces that Phi^ is an automorphism, and names t_c in V0 represent Phi(c) for all c in V0. Let S contain supp p and the supports of all t_c. Then |S| <= c(V0) < kappa.
2. *Invariance.* Let pi be a measure-preserving bijection of 2^kappa, coded in V0, which does not change the coordinates in S. If g is generic then so is pi(g), and V0[pi(g)] = V0[g]. The evaluations of Phi^ at g and pi(g)
   are automorphisms with the same values on V0, so by (R) they are equal. Two kinds of pi are used: permutations of coordinates, and r -> r + h(other coordinates), where r is a block of omega coordinates and h is measurable.
3. *One function.* Let r be a block of coordinates outside S. Then Phi(r) = H(r, v, u), v from S, u from other coordinates. Moving u to fresh coordinates u' gives H(r,v,u) =* H(r,v,u') almost surely, so with
   F(r) = {n : mu_u(n in H(r,v,u)) > 1/2} we have Phi(r) =* F(r); F uses countably many coordinates of S, which we add to the ground model W0.
   By translation, **Phi(C) =* F(r) + F(r + C) for every real C of V0[G] and every r fresh for C** (r + C is the value of r at pi(g)).
4. *Characters.* Take F_n(r) = truth value of n in F(r), clopen, depending on finitely many digits. Put e_n(C) = min over c in {0,1} of the measure of {r : F_n(r) + F_n(r+C) != c}. By 3, e_n(C) -> 0 for each C; moreover Phi(C)(n) is
   the minimising c for almost all n. In W0 the closed sets {C : e_n(C) <= 1/100 for all n >= N} cover the Cantor space, so one of them contains a basic open set [s]. As e_n(C + C') <= e_n(C) + e_n(C'),
   e_n <= 1/50 on [0^|s|], and with representatives of the finitely many cosets, e_n(C) <= 1/20 for all C and n >= N'. So the minimising value L_n(C) is unique and additive in C, and depends on finitely many digits:
   L_n(C) = parity of |C meet c_n|, c_n finite. Hence **Phi(C) =* {n : |C meet c_n| odd} for all C in V0[G].**
5. *Points.* Phi(omega) = omega gives c_n nonempty of odd size for almost all n; Phi(finite) = finite gives min c_n -> infinity along the n with |c_n| >= 3 (each number is in finitely many c_n: apply it to singletons). If infinitely many c_n had two elements, choose such n with pairwise disjoint c_n, and
   let C contain one element of each and D another one. Then Phi(C) and Phi(D) contain almost all these n, but Phi(C meet D) = Phi(empty) none. So c_n = {e(n)} for almost all n, and e induces Phi. QED

Remarks. The last model needs only kappa > c(V0); kappa = aleph2 is not covered. In 4 the additivity uses 3/20 < 1/2.

## 2. Coordinatewise liftings from a Cohen stage

Assume p forces that Theta is an automorphism fixing V0 but not a certain c. Let D be a countable set of coordinates carrying c, y = G on D; c = {k : y|g(k) in q_k} with g, q in V0.
Data: an interval partition (J_j) of omega and l : omega -> omega. X_j = disjoint union of 2^(l(k)), k in J_j. B = product of P(X_j). For b in B let x_b = {k : y|l(k) in b} (that is, (k, y|l(k)) in b) and Z^b a name of Theta(x_b),
Z^b_j = its trace on J_j, a clopen function 2^kappa -> P(J_j). Boolean combinations: x_(b meet b') = x_b meet x_b', and so on. For K in V0 a union of blocks, Theta(x_b meet K) = Theta(x_b) meet K.

*Reflection.* xi < omega2 of cofinality omega1 such that p, D, c, g, q are in U = M^(P_xi), and Z^b in U for all b in B in U and all (J, l) in U. This is a closure argument in V0 as reals of V0 appear at stages before omega2 and U satisfies CH.
(kappa may be larger than omega2; clopen codes are finite sets of ordinals below kappa, so nothing changes.)

**Lemma 2 (countable cover).** Let (J, l) in U and eps > 0. There are F_i, i < omega, forming a sequence in U, where F_i assigns to j and beta in P(X_j) a clopen function F_i(j, beta): 2^kappa -> P(J_j), such that for every b in B meet U some i has
w(F_i(j, b_j) != Z^b_j) <= eps for almost all j. *PROVED HERE.*

Proof. Let x in B be the Cohen real over U given by the stage xi (through a map of U from omega^omega or 2^omega onto a product of finite sets). Let T_j be the name of the trace of Theta(x_x) on J_j; T is in M^(P_alpha) for some alpha < omega2.
For b in U let a = union of the J_j with x_j = b_j. It is in V0, so
   Theta(x_x) meet a = Theta(x_x meet a) = Theta(x_b meet a) = Theta(x_b) meet a  (mod finite).
Hence in V0 there is m with w(T_j != Z^b_j for some j >= m with x_j = b_j) <= eps/2 - (small). Some r in P_alpha, compatible with the generic filter of the stage xi + 1, forces this.
P_alpha beyond the stage xi + 1 is sigma-linked in U[x] (Lemma 3): sets C_n, any two members have a common extension. For n and j let F^n_j be *some* clopen z for which a member of C_n forces w(T_j != z) <= eps/2, if there is one. If r is in C_n then two
members of C_n which force w(T_j != Z^b_j) <= eps/2 and w(T_j != z) <= eps/2 are compatible, so w(F^n_j != Z^b_j) <= eps for j >= m, x_j = b_j. The sequence F^n is in U[x].
So some finite Cohen condition s, n and m force: w(F^n_j != Z^b_j) <= eps for all j >= m with x_j = b_j. For j outside the domain of s let F_(s,n)(j, beta) be the value of F^n_j decided by the first extension of s which contains x_j = beta and decides
F^n_j. Then w(F_(s,n)(j, b_j) != Z^b_j) <= eps for almost all j. QED
(The error eps is used once. No weak limits of measurable functions and no iteration of a preservation property.)

**Lemma 3.** A finite support iteration of sigma-linked posets of length alpha < omega2, over a model with omega1 <= 2^omega, is sigma-linked; the same beyond a stage xi + 1, in the form: C_n in M^(P_(xi+1)) are sets of p in P_alpha with p|(xi+1) in the generic filter, and any two members of C_n
have a common extension with this property. *Standard.* Proof: conditions p such that p|beta decides the index of p(beta) for each beta in its support are dense (induction on alpha, finite supports); there are countably many h_n : alpha -> omega such that each finite partial function is contained in one; C_n = the p whose indices are given by h_n.

**Lemma 4 (one lifting).** There is F in U with w(F(j, b_j) != Z^b_j) -> 0 for each b in B meet U. *PROVED HERE.*
Proof. Fix eps. Some F_i has w(F_i(j,b_j) != Z^b_j) <= 2 eps for almost all j, for *all* b: otherwise for each i choose b^i for which this fails for infinitely many j, and pairwise disjoint infinite sets K_i of such j; let b = b^i on K_i. Then Z^b_j = Z^(b^i)_j for j in K_i up to
an error tending to 0, so no F_i is good for b, against Lemma 2. Let F^n be this function for eps = 1/n. For n <= n' and almost all j: w(F^n(j,beta) != F^n'(j,beta)) <= 5/n for all beta, since otherwise bad beta_j for infinitely many j form a b. Glue: F = F^n' on [j_n', j_(n'+1)). QED

**Lemma 5 (points).** There are clopen maps theta_k, k in J_j, with values in 2^(l(k)), such that w(Z^b_j != {k in J_j : theta_k in b}) -> 0 for each b in B meet U. *PROVED HERE.*
Proof. Let d_j be the largest of the numbers w(F(j,b + b') != F(j,b) + F(j,b')), the same for products, and w(F(j,X_j) != J_j), over b, b' in P(X_j). Then d_j -> 0, since otherwise bad pairs form two elements of B. By the theorem `exists_points_near` (LEAN, done, section 4) there are maps
theta : J_j -> X_j, depending on the point, with w(F(j,b) != {k : theta_k in b}) <= 32 d_j for all b. For K a subset of J_j let b_K = the part of X_j over K. As Theta fixes the sets of V0, w({k : theta_k in b_(K_j)} != K_j) -> 0 for every choice of K_j. If theta_k is not over k for some k, then at least half of all K show this;
so with the best K_j the measure of such points tends to 0, and we may change theta there. QED

## 3. Theta is the identity

Theta moves c. So (maybe with a smaller p) there is an interval partition (J_j) in V0, hence in U after a choice of xi, such that with w-measure > 0.9, for almost all j, some k in J_j lies in c + Theta(c). (Choose J_j long enough for the error 2^(-j).)

1. Let theta be given by Lemma 5 for (J, g). Since c = x_q: with measure > 0.8, for all large j there is k in J_j with theta_k != y|g(k). (Pass to infinitely many j for which the errors for q are summable.)
2. *Convergence.* For a fixed string t, {k : y|g(k) extends t} is almost omega or almost empty. So w(theta_k|m != y|m for some k in J_j with g(k) >= m) -> 0 for each m (we may take g(k) -> infinity).
3. Thin out: j_1 < j_2 < ... such that, with G_i = max g on J_(j_i), theta_k|G_i = y|G_i for all k in J_(j_(i+1)) outside a set of measure 2^(-i). So for most points the wrong values theta_k(i), k(i) in J_(j_i), for different i are pairwise incomparable strings.
4. Groups: the n-th group consists of N_n = 8 * 4^n consecutive i's. Let J' be an interval partition whose n-th interval contains the n-th group; l = l(n) constant on J'_n, larger than all g(k) there. Let theta' be given by Lemma 5 for (J', l). As x_b for g is x_b' for l, where b' is the preimage of b under restriction, theta'_k|g(k) and theta_k for k in J_j
   differ with a measure that tends to 0 for j -> infinity (a random b in P(X_j) detects a difference with probability >= 1/2, so some b_j detects half of it). By averaging, for large n and most points at most half of the i in the group have a difference. So with measure > 0.6 the theta'_k, k in J'_n, take at least N_n/2 different values.
5. *Random set.* Colour 2^(l(n)) at random with 2^n colours and let A_n be a colour class. The expected measure of {y|l(n) in A_n} is 2^(-n), and a set of N_n/2 = 4 * 4^n strings misses A_n with probability (1 - 2^(-n))^(4*4^n) <= e^(-4). So there is A_n with measure of {y|l(n) in A_n} <= 4 * 2^(-n) which is hit with measure > 0.5 (Markov: failure 1/4 for the first, less than 1/10 / (1 - 1/4) for the second).
6. Let b_k = A_n for k in J'_n. By 5 and Borel-Cantelli x_b is finite almost surely, so Theta(x_b) is finite. But by Lemma 5 its trace on J'_n is {k : theta'_k in A_n} up to an error tending to 0, so it is not empty with measure > 0.4 for all large n. Contradiction. QED

(Measures are for w; y need not be uniformly distributed for w, and 5 and 6 do not use it.)

*Attack.* The map theta_k(y) = "y|g(k) with the last digit changed" passes every test with sets of V0 at one level g; it is excluded only in 4, by a second lifting for longer strings. So the lifting for one g is not enough, and Lemma 5 must be available for all (J, l) in U at the same stage xi. It is.

## 4. What exists

| Needed | State |
|---|---|
| Finite approximate homomorphisms are near point maps | **DONE**: `Wip/RandomAutomorphisms/ApproximateHom.lean`, `exists_points_near` (constant 32), `exists_ringHom_near`, linearity test `exists_addMonoidHom_of_card`; standard axioms |
| Finite support iteration with Cohen stages at limits, sigma-centred iterands | LEAN: `IndependentSplitting/StageBook` (`IsStage`, `cohenAt`, `isSigmaCentredIn`, `chIn_stage`); its successor iterands are others, so a new rule "limit: Cohen, successor: Hechler" through `GenericBook.exists_generic_book`; Hechler copies from `HechlerIteration/Poset` |
| b, cov(M) > aleph1, c = aleph2 in V0; Souslin tree of M kept | LEAN: `Hechler.not_bounding_and_not_meagreCovering` (for an all-Hechler book; check its hypotheses for the mixed book), `continuumEqAleph2In_of_ccc`, `fsIter_sigmaCentred_preserves_binarySouslinTree` |
| Souslin tree kept by random forcing | LEAN: `randomPoset_preserves_binarySouslinTree`, any kappa |
| Values after the random reals | LEAN over any model: `randomPoset_existsSierpinskiSetIn` (s, cov(M)), `randomPoset_boundingNumberEqAleph1In_iff`, `randomPoset_not_meagreUniformityEqAleph1In`, `randomPoset_not_borelIn`, `randomPoset_not_existsQSetIn`. `randomPoset_martinProfile` itself is not usable: its hypothesis is Martin's axiom and it gives no Souslin tree |
| c = aleph3 and plain/power | LEAN: `ColumnModels/RandomContinuumRows` (`SuccessorBase.of_ccc`, `exists_generic`: aleph3 random reals over a ccc extension of GCH of size aleph2, tree kept, no last step): the plain row. Power row: ground with 2^aleph1 >= aleph4; count of names to be added |
| Reflection for finite support iterations | LEAN: `AutomorphismModels/Reflect.lean` reflects automorphisms F of the last model. We need it for the function b -> Z^b of names; `Forcing/TrivialInPowerRows/Reflect.lean` treats first-order relations between reals and names for countable supports |
| Random forcing as positive sets; generic function; reading of reals | LEAN: `RandomSouslin/{MeasureRep,Points,RandomMeasure}`, `RandomExtension/PartitionGeneric` (`exists_genericFun`, `exists_read`), subsets of coordinates: `SplittingCompacta/RandomPart` (`randomInclusion`) |
| Permutations and translations of the coordinates of `randomPoset` | not found by a word search |
| Lemma 3 for finite support iterations | not found by a word search ("centred", "linked"); `IndependentSplitting/Extension` has finite supports for quotients |
| Tr, automorphisms in a model | LEAN: `AutomorphismsInducedIn`, `exists_inducesMap`, `isTrivial_of_addMap`, Principle "TrivialAutomorphisms" |

From aad6 and a8a7: `Local`, `Glue`, `Escape`, the Silver step and `automorphismsInducedIn_of_stages` are for the last model of an iteration and are **not used** here. Useful: the coding of lifted automorphisms as sets of pairs, the passage from "induced by a relation with finite rows" to Tr, dependent choice in a transitive model (`Cube.exists_chain`),
closure under omega2 (`exists_reflecting_stage`).

## 5. Files, in this order (directory `Wip/RandomAutomorphisms`)

ZFC and finite parts:
1. `ApproximateHom` (done, 431).
2. `Hitting` (written; SIZE was 150): *finite X, weights w on finite Y with total 1, v : Y -> X, S : Y -> Finset X with N <= #(S y) for y in Q; then there is A with w(v y in A) <= 4/m and w(y in Q, S y disjoint from A) <= 2(1-1/m)^N.* Also: a random subset detects a difference of two point maps (at least half).
3. `Characters` (written; SIZE was 250): step 1.4 for clopen F_n with weights: from "e_n(C) <= 1/20 for all C, n >= N" to finite c_n; and step 1.5 for families of sets closed under the needed recursion.
4. `Names` (SIZE 350): clopen functions on 2^kappa as finite objects in a transitive model, their w-measure in the model and its agreement with `RandomMeasure`; **translation lemma**: p forces S =* T iff for each eps there is m with w(S, T differ at some k >= m) <= eps.
   This is the statement about the last random forcing on which all the rest is based; everything after it is arithmetic of finite weighted sets.
One transitive model U with a function b -> Z^b in U, abstractly:
5. `OneLifting` (SIZE 400): Lemma 4. Hypothesis `Covered`: Lemma 2 for all eps. Uses choice in U only for sequences of finite objects.
6. `PointLifting` (SIZE 300): Lemma 5 from 1 and 5.
7. `Rigid` (SIZE 600): section 3 from 2 and 6. Conclusion: *if `Covered` holds in U for all (J, l) in U, then w(c and Z^c differ beyond m) -> 0 for all c.*
Forcing:
8. `LinkedIteration` (SIZE 500): Lemma 3. If it is troublesome, state Lemma 2 for a hypothesis `LinkedTail`, so that the rest does not wait.
9. `CohenCover` (SIZE 500): Lemma 2.
10. `ReflectNames` (SIZE 300) and `FixedGround` (SIZE 250): (R) for the iteration and any kappa >= omega.
11. `Homogeneity` (SIZE 500): 1.2, for the generic function g : kappa -> 2 and the two kinds of maps. For translations use that a.e. point is generic (`Points.ae_isGeneric`) only as a guide: in the model one needs that preimages of null sets are null.
12. `Reduction` (SIZE 500): Proposition 1 from (R), 3 and 11. It is independent of 5 to 10 and of cell 6.
13. `CohenHechler` (SIZE 300): the iteration and its values; `Rows` (SIZE 250): cell 6 T plain and power.

Total about 5000 lines. 2, 3, 4, 8 and 11 can be done in parallel. Risks: 4 (weights inside the model against real measures) and 11. The statements of 5 to 7 should be fixed only after 4 is there.

## 6. Points for the second reader

* Lemma 2: a is in V0, not in U. Theta fixes it since the hypothesis is about all of V0. This is the only place where the Cohen real is used, and the point where the argument would fail for an automorphism Phi which is only known on U.
* Proposition 1, step 2: both evaluations are automorphisms since p does not depend on coordinates outside S.
* Consistency: for V0 = the Cohen model over CH and kappa = aleph3 the theorem gives Tr after adding the random reals. I know of nontrivial automorphisms in the Cohen model itself (memory), which is not in conflict: they are not claimed to extend.
* Other rows: with only Cohen forcing in the iteration, Theorem V' has b = aleph1 and c = aleph3. I have not assigned it to a cell.
* Theorem V' does not cover side S of cell 6 (no Souslin tree), since iterations which destroy Souslin trees are not sigma-linked.

## 7. Repairs from `axioms-check-25.md`, and where the iteration is used (added after 04:59 UTC)

Repairs, all accepted:
* **Hypothesis from file 5 on:** the function (J, l, b) -> Z^b restricted to U is an *element* of U. Pointwise closure of U is not enough. File 10 proves it for a suitable xi of cofinality omega1 (check-25, section 3).
* Section 1, step 4: use two independent fresh blocks r, r'. This gives a set A, not depending on r, with F(r) + F(r+C) =* A for almost all r. Additivity needs 3/20 < 1.
* Section 1, step 5: Phi(C) =* e^(-1)[C]; that e is a bijection between cofinite sets uses that Phi is injective and surjective.
* Separative sigma-linked posets have size at most c, so CH holds at the stages before omega2. Lemma 3 only for alpha < omega2.
* `LinkedIteration` and `Homogeneity` (files 8 and 11) are done by a2d5 in `Wip/RandomAutomorphisms2`.
  * Interface of `Homogeneity` (built, with `CoinMaps` for the measure part; a2d5). It works with sequences `x : ZFSet -> Bool` and `RandomColumns.pointFilter M hκ hω x`, `RandomColumns.model`,
    not with automorphisms of the poset: conditions must have omega in their support, and translations do not map closed sets to closed sets.
    `exists_point`: every generic filter is `pointFilter M hκ hω x` for some x. `model_subset`: if `graph y κ` is in the model of x, then the model of y is contained in it.
    `isGeneric_of_quasiMeasurePreserving`: a map of sequences which preserves null sets and is given on generic sequences by a `PureDelta0` formula with parameters in M maps generic to generic.
    `permute κ π x` (value `x (apply π ξ)`): `isGeneric_permute` for injections π in M, `model_permute` (same extension) for bijections.
    `translate a e c x`: adds the set `value c (along x e)` to the coordinates `a n`; a, e : ω → κ injections in M with disjoint ranges, c in M: `isGeneric_translate`, `model_translate`, `translate_apply`, `translate_of_notMem`, `translate_translate`.
    Every set of naturals of the extension is `value c (along x e)` for some c, e in M (`RandomColumns.exists_value`). `val_eq_of_agree`: a name whose conditions have supports in S has the same value for sequences agreeing on S.
    Not included: the choice of `a` or π fresh for a given support (cardinal arithmetic in M), left to `Reduction`.
  Interface of `LinkedIteration` (a2d5; namespace `RandomAutomorphisms`), for a book `B` over `M`:
  - `IsLinked P R c`: the sections of `c` (pairs (n, p), n in omega) cover `P`, and members of one section are compatible in `P`.
  - hypothesis `hB`: for all beta < omega2 and all generic `K` for the stage beta, some `c` in `M.extend _ hK` has `IsLinked (aleph1In M.carrier) (B.rel hβ K) c`.
  - `exists_isLinked_quot hB hG hζ hα hs : ∃ c ∈ St hG hζ, IsLinked (quot G hζ α) (fsIterLe M.carrier B.f α) c`, for zeta <= alpha < omega2. CH is not needed.
  - `exists_isLinked_stage hB hα`: the same for the whole stage alpha, with `c` in `M`.
  - `exists_isLinked_iff`: the form with pairs (p, n), as in `TrivialGluing.SigmaLinkedIn`.

**Where the proof uses the iteration.** Only in Lemma 2 and in the reflection, at these points:
(a) x is in V0 and is Cohen over U. Since x is in V0, the set a where x and b agree is in V0, so Theta fixes it.
(b) Z restricted to U is in U, *before* x is added. This needs aleph1 reals in U and a length omega2 of cofinality greater than omega1.
(c) The name of Theta(x_x) belongs to a sigma-linked extension of U[x].

* *Random reals over V0 with CH.* For U = V0 no x as in (a) exists. For smaller U, (b) or (c) is not available: if V0 = M^(P_alpha) with alpha < omega2 there need not be a stage xi < alpha to which Z reflects, and over an arbitrary V0 nothing makes Theta(x_x) generic over U[x] in a linked way.
  So the proof says nothing there. I do not know a theorem that nontrivial automorphisms exist in that model; `axioms-check-25.md`, section 6, reports it as an open question of Brian and Dow. Only the Cohen case is a theorem.
* *Plain Cohen model, no last forcing.* (R) is trivially true, but Proposition 1 fails: step 3 needs fresh coordinates, that is kappa > c(V0).
* *aleph3 Cohen reals as last forcing over the same V0.* (a), (b), (c) all hold, and the result is false (Shelah-Steprans, Brian-Dow, as quoted in check-25). So the iteration alone cannot be what excludes nontrivial automorphisms: **the last forcing must be random, not Cohen.**
  By the sketch in check-25 the proof breaks in section 3, steps 5 and 6: a Cohen real y cannot avoid the sets A_n when nearby points hit them. This is `exists_hitting_set`, whose proof averages the measure of {y in A_n}; it has no version for category.

## 8. Files 4 to 6 as built, and the changed design (added 05:46 UTC)

`Events` (abstract half of file 4), `OneLifting` (5) and `PointLifting` (6) are built. LEAN; the hypotheses below are **not** proved yet.
* The argument is done with real measures outside the model. `EventModel N mu` is a class of sequences of events with: rational comparisons of the measures of Boolean combinations given by a set in N; closed under pairs and under
  sequences of Boolean combinations given in N. `EventModel.lt_measure`: comparisons for definable events are definable in N. `EventModel.mem_seqs`: definable sequences of events belong to the class.
* **One error is enough.** Lemma 4 is not glued over eps = 1/n. `exists_lifting`: one F with q * error <= 2 for all b. `exists_points`: points theta_k with q * error <= 702 for all b. Section 3 must work with a fixed small error (averages over a group) and end with a measure bounded below; not written yet.
* A sequence b is a function omega -> finite sets of numbers, `Nat.pair k s` in b_j standing for (k, s). No bound b_j in P(X_j) is asked for.

Hypotheses to be proved in the forcing part:
1. an instance of `EventModel` for the clopen sequences of U and the measure w (concrete half of file 4);
2. `Covered` (file 9, Lemma 2 with eps = 1/q);
3. `Selects` (file 10): bad b^i and the places can be chosen in U; from "Z restricted to U is in U";
4. `IsLocal` and `IsHom` (file 10): from Theta being an automorphism which fixes the sets of V0. Both are stated for almost all j *at which* the relation holds, so the set of these j is used as a fixed set.
`Reduction` (file 12) has been taken over by a2d5 as well.

## 9. Section 3 with one fixed error (PROVED HERE, informal; written before the Lean files)

**Hypotheses.** Y = the sequence of events "the i-th digit of y is 1", in the class E. gen(Y) = sequences A of events with A_k = combo Y (t_k), t in U. Z maps gen(Y) into E ("Z(A) is a name for Theta({k : A_k})"). A ~ B means: for each eps there is m with
mu(A_k, B_k differ for some k >= m) <= eps. Assumed (`NameAut`): Z(A + B) ~ Z(A) + Z(B); Z(A meet B) ~ Z(A) meet Z(B); Z(A) ~ A if A is constant, or if A_k is everything or nothing according to a set in U; A ~ 0 implies Z(A) ~ 0.
`IsHom` and `IsLocal` for each (J, l) follow from this (cut with sets of U), so only `Covered` and `Selects` remain besides.
**Claim.** Z(A) ~ A for all A in gen(Y).

Suppose not for A = combo Y t. Then there is delta = 1/q0 such that mu(Z(A), A differ beyond m) > delta for all m.
1. *Blocks.* Choose in U intervals J_j = [a_j, a_(j+1)) with mu(Z(A), A differ on J_j) > delta. Let l be increasing, l(k) >= (t_k)_1. Let eta = delta/40, and theta the points for (J, l) with error <= eta for each b, almost all j.
2. *Wrong points.* E_j = {some k in J_j has theta_k != y|l(k)}. With b for A: mu(E_j) >= delta - eta for almost all j.
3. *Convergence.* C(j, m) = {some k in J_j has theta_k|m != y|m}. For a set beta of strings of length m the sequence {y|m in beta} is constant, so {some k in J_j with not (theta_k|m in beta iff y|m in beta)} has measure <= eta + eta/2 for almost all j. A detecting beta
   gives mu(C(j, m)) <= 3 eta for almost all j (m fixed). **The factor 2^m of a union over all strings is avoided by the detecting set.**
4. *Thinning.* Choose j_0 < j_1 < ... in U with mu(C(j_(i+1), l(a_(j_i + 1)))) <= 3 eta. Since l is increasing, l(a_(j_i+1)) >= l(k) for k in J_(j_i') with i' <= i.
5. *Groups.* c = 64 q0^2; the n-th group is c 2^n <= i < c 2^(n+1), of size N_n = c 2^n. J'_n = union of the J_(j_i) in the group, l' = L_n = l(a_(j_i + 1)) for the last i in the group. theta' = points for (J', l') with error <= eta.
6. *Comparison.* For b on J let b' be its preimage on J'. The events of b and b' agree on K = union of the J'_n, so Z(b), Z(b') agree on K up to ~. So for all b and almost all i the points theta_k and theta'_k|l(k), k in J_(j_i), give the same answers for b except on measure 3 eta;
   this is uniform in b, and a detecting b gives M_i = {theta'_k|l(k) != theta_k for some k in J_(j_i)} with mu(M_i) <= 6 eta for almost all i.
7. *Averaging.* H_i = E_(j_i) minus C(j_i, l(a_(j_(i-1) + 1))) minus M_i has mu(H_i) >= delta - 10 eta = 3 delta/4. In a late group let psi = number of i with H_i. Then integral psi >= (3 delta/4) N, psi <= N, so mu(psi >= delta N/4) >= delta/2.
8. *Many values.* If H_i and H_i' hold, i < i', with wrong k, k', then theta'_k' | l(k) = theta_k' | l(k) = y|l(k) != theta_k = theta'_k|l(k). So theta' takes at least psi values on J'_n, all strings of length L_n.
9. *Hitting.* m = 2^n colours, delta N/4 = 16 q0 2^n = 16 q0 m values: (1 - 1/m)^(16 q0 m) <= 1/(1 + 16 q0) (Bernoulli). So there is A_n with mu(y|L_n in A_n) <= 4/2^n and mu(some theta'_k in A_n, k in J'_n) >= delta/2 - 2/(1 + 16 q0) >= delta/2 - delta/8 = 3 delta/8.
   Choose A_n in U. The sequence x_k = {y|L_n in A_n} (k in J'_n), 0 elsewhere, is ~ 0, so Z(x) ~ 0. But on J'_n it is {theta'_k in A_n} up to eta: measure >= 3 delta/8 - delta/40 > 0 for almost all n. Contradiction. QED

Choices in U: a (1), j (4), A_n (9), and those in `eventually_all` (6). Files: `NameAut.lean` (gen, ~, `IsHom`, `IsLocal`, points for each (J, l)), `Rigid.lean` (steps 1 to 9).

**Built 06:16 UTC** (section 9 is in Lean): `NameAut.lean`, `Averaging.lean`, `Compare.lean`, `Rigid.lean`; theorem `NameAut.close_self`. `IsHom` and `IsLocal` are now proved from `NameAut`. Hypotheses left: an `EventModel`, `NameAut`, and `Covered` and `Selects` for all (J, l, q).
In Lean q = 20000 q0 and the error of theta is 702/q.

Also built: `ClopenEvents.lean` (concrete `EventModel`: `clopenEvents` for coin tosses conditioned on a closed set K given in N, of positive measure; `closedIn_randomSet`: the set of a condition (e, T) in N is such a K) and
`PointwiseAut.lean` (`close_iff_ae`; `NameAut.of_describes`; `ae_fixes`).
What is left for (R), with N = U:
1. *Names* (`Describes`): Y = cyl of a sequence of coordinates (or a random real of U), Z A a sequence of clopen sets with Z A(x) =* Theta(A(x)) for almost all x in p. From names of reals in the random extension: approximate the k-th Boolean value by a clopen set up to 2^-k. Then the reflection: Z A in clopenSeqs U for A in gen U Y.
2. `Selects`: from "(J, l, b) -> code of Z(lev Y J l b) is in U" by choice in U; the sequences chosen for all i need one common sequence of coordinates.
3. `Covered`: Lemma 2, with `exists_isLinked_quot` of a2d5.

## 10. State of `Reduction` (a2d5; file 12, NOT finished)

Built in `Wip/RandomAutomorphisms2`, no sorry:
* `Lifts`: `mapOf F`, `ModLift`, `liftsAut_iff`, `RigidOver M N` (this is (R)), `RigidOver.agree` (two automorphisms in N which agree on the sets of M agree).
* `Coordinates`: `Coord M kappa a` (injection omega -> kappa in M); `Coord.tail`, `interleave`, `exists_swap`, `exists_omit`, `Small`, `exists_coord_notMem` (fresh coordinates).
* `Reading`: `exists_reader` (a value as a function of one block; numbers d in M, sets f in each model with the other tosses), `real_value`.
* `Blocks`: `Gen`, `exists_eq_value`, `exists_addAt_value`, `exists_addAt_tosses`, `exists_addAt_finset` (adding a set to a block: generic, same extension).
* `Averages`, `Transfer`: `Additive.ae_typical` (the change of a value is constant on 95 percent of the block, for almost all y).
* `Induced`: `eventually_eq_index` (from the counting form of this to Phi(C) =* C o index), `real_index`.

Missing, in this order:
1. Support: for F = val G sigma not induced, a condition q (by `PureFormula.exists_forcing`) and a small S such that generic points of q which agree on S give the same F on the sets of M
   (`ccc_nice_antichain_map` with the name of {(A,n) : n in F(A)}, `randomPoset_support_card_le`, `mem_pointFilter_iff_of_agree`); then `RigidOver.agree`.
2. `Additive` for Psi y C = F_y(k + C), block a(k + .), X = randomSet p1, where p1 <= q forces the reading of F(r). Choose k by `RandomDensity.ae_eventually_lt`.
3. For almost all y, `Typical` holds for y o pi for all pi in M (countably many) and all codes. For C in the model of y swap the blocks a, b with fresh coordinates (`exists_swap`): `Typical` then holds for y and C.
   Convert the measure into the counting form (`coinMeasure_level`, `exists_reader`) and apply `eventually_eq_index` with N = the model of y.
4. The relation {(k + index n, n)} has finite rows and induces F_y. Contradiction.

Text finished 04:53 UTC; file 1 built with `lake build --wfail` (own module only).

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
