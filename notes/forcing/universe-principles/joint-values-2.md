# Joint values, second parcel: Mp, Al and V with the exact properties and with Tr, A, B, N, L, K

Labels as in `BRIEF.md`: PROVED HERE (one author, **no second reader**), PUBLISHED (read / not read), LEAN, CHECKED (a recorded value confirmed by a second reader; file named), GUESS. "PV" = `property-V.md`, "MA" = `menger-alpha.md`, "B6" = `property-B-proof-side-6.md`, "AP" = `property-A-power.md`, "WD" = `weak-diamond-more.md`, "R8" = `axioms-check-8.md`. "pic" = the aleph2-properness isomorphism condition. A poset is *totally proper* if it is proper and adds no reals; such a poset adds no countable sequences of old elements. Nothing here is claimed to be new. Entries: `values-joint-2.yaml`.

## 0. Doubts first, and results
1. Sections 1 and 2 put into *one* iteration posets which were checked in separate iterations. The new point is 1.1: at a stage of cofinality aleph1 several totally proper posets are used one after the other, and each must still find the objects of that stage. A reader should attack 1.1 first.
2. Sections 1 and 2 are relative to what AP and B6 are relative to: the pic iteration theorem, Malykhin's theorem on products and Shapirovskii's on pi-character.
3. Section 3, Borel's conjecture after aleph3 random reals: relative to Judah, Shelah, Woodin, Theorem 3.9, which I did not read; `property-B-check-14.md`, section 2, did.
4. In section 4 the forcing S* has property (H) by a short fusion which is mine.
6. Section 8 (Al => D) settles nothing; see 8.3 for the time spent. 6.1 is now LEAN in a Wip module (reported by another agent).
5. Section 6 is new since the first reading and has no second reader. 6.1 rests on MA 4.3 and 4.4.

| Model | Implications of the list which it refutes |
|---|---|
| joint-miller-noTree (1) | B => ~V, N => ~V, A => ~V, B => ~Mp, Mp => ~N, A => ~Mp |
| joint-laver-noTree, plain or power (2) | Al => ~B, Al => ~N, Al => ~K, A => ~Al |
| joint-random-tr-noTree (3) | Tr => ~V, L => ~V |
| joint-random-over-laver (3) | V => ~Z |
| joint-tr-hechler-* (4) | Al => ~Tr |
| rule, not a model (6.1) | none; it proves Al => ~C and Al => ~Co |
| rule, not a model (5) | Mp => ~Tr holds when r = aleph1, so when c = aleph2 |

## 1. Miller forcing with all the killing posets: cell 10, power S and plain S
**The iteration.** Ground V: CH, 2^aleph1 = aleph3 (L with aleph3 subsets of omega1 added by countable conditions). Countable supports, length omega2. For a limit stage a let
 K_a = Q * P (the joint poset of B6 9.2 for all splitting far relations of V_a) * T_a (AP, section 4) * P(X) (Eisworth, Nyikos and Shelah, for all relevant spaces of that stage; `perfect-normality-3.md` 4.1).
Stage a, a limit: K_a. Stage a+1: Miller forcing. Among the other stages, R (the poset against all Souslin trees of the stage) and Miller forcing, each cofinally often.
All iterands are proper with the pic (B6 9.3 (a); AP 4; `perfect-normality-3.md` 4.1; R: LEAN; Miller forcing has size aleph1 under CH). So P has the aleph2-chain condition, CH holds before omega2, and at the end c = aleph2, 2^aleph1 = aleph3. K_a and R are totally proper.

**1.1 Lemma (PROVED HERE).** *Let cf(a) = omega1, and let V1 be an extension of V_a by some of the factors of K_a. Then each factor, defined in V1, still treats the objects of V_a.*
Proof. V1 has the same countable sets of elements of V_a as V_a, so the same reals and codes, and CH.
 *Far relations* (Q * P). B6 9.0 and `property-B-check-16.md` treat relations of V_a without a free sequence in V1. A relation which got a free sequence keeps it, and that is what is wanted. P is the first factor in any case.
 *Compacta* (T_a). This is item 4 of section 0 of `property-A-check-2.md`: each far relation R of V_a is on the list of T_a as long as K_R is still countably tight; if it is not, there is nothing to do, as free sequences persist. The set X_R of limits of sequences is computed from reals.
 *Spaces* (P(X)). Let X_a in V_a be the trace of a counterexample to N, as in step 3 of `perfect-normality-3.md` 4.1. In V1 it is still first countable and regular (its base is the same), countably compact (its countable subsets are old) and of size aleph1. It has an open cover, closed under finite unions, which has no countable subcover, since a countable subfamily is old; so it is not compact. If it has an uncountable free sequence in V1, that persists and gives the contradiction of step 4. If not, it is relevant in V1 and P(X) adds one. QED

**1.2 Values, power row.**
* *Exact values.* ~BN, X, E, ~C, ~Co from aleph1 < c < 2^aleph1. d = aleph2 by Miller reals: Me, so ~Pa. b = s = cov(M) = non(M) = aleph1: K_a and R are totally proper, and the preservation properties used for Miller/R hold for each totally proper poset (`property-B-check-16.md`, table of section 5, cell 10; `n-rows-check.md` 5.2). So D, ~Hu, ~R, ~M, and ~Z from ~Hu. O: a Souslin tree of the last model is one at an earlier stage, and a later R destroys it.
* *FP, SA, A* as in B6 9.3 (d) and AP 5.1, whose only hypotheses are that the posets are used at the stages a of cofinality omega1 before a new real, by 1.1. J by X => E => J (LEAN); B by SA and J (LEAN).
* *N* by `perfect-normality-3.md` 4.1 with 1.1. *~K* by ~Hu (LEAN).
* *MR.* An ultrafilter of V which is a P-point (CH) generates an ultrafilter at the end: Miller forcing preserves P-points, totally proper posets do so trivially, and so do countable-support limits (MA 2.11).
* *MG* by MA 2.11, "generic reals at reflection stages": for a in the club of the reflection lemma with cf(a) = omega1 the next iterand which adds a real is Miller forcing at a+1, and K_a is bounding.
* *MB* by Theorem A of `menger-alpha-3.md`. Given F, take a in the club with cf(a) = omega1. V_(a+1) has the reals of V_a, so F(x) is in V_(a+1) for each x in V_(a+1). In the proof of Theorem A put W = V_(a+1) and let m be the Miller real of stage a+1. The tail from a+2 on has the Laver property, since all iterands have it (Miller forcing: LEAN; totally proper posets: LEAN; limits: LEAN). The rest of the proof is unchanged; it uses only that W contains F(x) for its own reals x and that W[m] is followed by such a tail.
* *Mp* by MR, MG, MB (LEAN). *~Al* by ~Hu. *SH* by property (H) (MA 2.12), which Miller forcing and all posets without new reals have; the passage from (H) to SH in the form of `al-6B-check.md`, E5. *PT, ~Tr*: section 5. *~V* by X.

**1.3 Values, plain row.** Let C be the collapse of 2^aleph1 to aleph2 with conditions of size at most aleph1, over the last model W. It adds no omega1-sequences. Now ~X.
* The cardinals, O, E, ~Z, ~Pa stay as in the recorded plain rows (`property-B-proof-side-9.md` 1.2; an uncountable Q-set would have a subset of size aleph1 which is a Q-set in W). J by E.
* A and SA: `property-A.md` 6.4, whose only hypothesis is that W has c = aleph2 and A. FP, B: `property-B-proof-side-9.md` 2.1. N: `perfect-normality-3.md` 4.2.
* MR, MG, MB, SH: MA 2.14 (a), (b'). So Mp and ~Al. PT, ~Tr: the tower and its ultrafilter are old, and no reals are added.
* **V.** Every iterand has property (E) of PV 1.3: posets without new reals by (a) there, Miller forcing by (b), and two-step iterations are a case of (c). The theorem of PV 1.3 asks for CH in the ground, length omega2, the aleph2-chain condition, CH at all proper stages, and c = aleph2 at the end. It does not ask for 2^aleph1 = aleph2 or for a special form of the limit stages. So SC without its clause 2^{<c} = c holds in W, and by PV 1.3.1 V holds in W[C]. (The principle SC of the tables contains 2^{<c} = c and fails in the power row; it is not entered.)
QED for the two entries.

## 2. Laver forcing with all the killing posets: cell 6B, power S and plain S
**The iteration.** As in section 1, with Laver forcing in place of Miller forcing, and with
 K_a = Q * P * T_a * P(X) * P(Z) * P(I) * P(Z'),
the last four as in WD 6.4. Lemma 1.1 for the last three factors: this is the order of WD 6.4, confirmed in `perfect-normality-check-16.md`, section 3, where V1 is any extension of V_a with the same countable sets; the ultrafilters U_a are chosen along the iteration and nothing about them has to be preserved. That Q * P and T_a come before them changes nothing, as they are totally proper.
* *Exact values, power row:* ~BN X D ~C Hu Me ~R M E Z ~Co O ~Pa, by `perfect-normality-check-16.md`, section 5. The proof of Borel's conjecture there uses of the other iterands only the aleph2-chain condition and the Laver property of the tail; both hold here.
* FP, SA, A, J, B as in 1.2. N and K by WD 6.4 (b = aleph2).
* *SH:* Laver forcing has (H) (LEAN, `laver_extension`), as do posets without new reals; limits LEAN. *Al* by SH and Hu (LEAN). *~Mp* by Hu and C2, or by Mp => ~Al.
* *BL, so ~Tr:* by the Laver property over V each h below a given b of V_a is caught by a slalom of V_a of a fixed width; b of the last model lies in some V_a, where there are aleph1 slaloms.
* *Plain row:* the collapse as in 1.3; N, K, Z by `perfect-normality-check-16.md`, section 5; SH, Al by MA 2.14 (b'); BL speaks about reals and aleph1 slaloms, which are old. V is not known there (PV 1.6), and is left out.

## 3. V with aleph3 random reals: cells 6 and 6B
**3.1 (CHECKED, PV 1.1 with `property-V-check.md`).** If c <= aleph2 and 2^aleph2 = aleph3 in V0, then V holds after adding aleph3 random reals to V0.
**3.2 General values.** Let V0 be an extension of L by a proper poset with a dense set of size aleph2 (up to equivalence) and the aleph2-chain condition, with c = b = aleph2; so 2^aleph2 = aleph3 there. Add aleph3 random reals. Then c = 2^aleph1 = aleph3 (~X, ~C2, ~BN). non(N) = aleph1 and cov(N) = c (NU, NE), so s = cov(M) = aleph1 and non(M) = c: D, ~R, M, ~C, ~Co, ~TC. Random forcing is bounding, so b = d = aleph2: Hu, Me, ~Pa. E: `property-B-8.md` 1.2. ~Mp by NE, ~Al by NE and NU (LEAN rules). LS, since aleph3^omega = aleph3 >= c(V0) (`property-B-8.md` 1.3), so ~A, ~B (LEAN). N and K fail after a homogeneous nonseparable measure algebra over any model (Moore, Topology Appl. 131 (2003), Theorem 5.2; PUBLISHED, read with proof in `perfect-normality.md`, section 9). V by 3.1.
**3.3 Cell 6, plain S.** V0 the model of `axioms-12.md`, Theorem V+: MA(aleph1), c = 2^aleph1 = aleph2, an iteration of length omega2 over L of proper posets of size aleph1. After aleph3 random reals Tr holds (CHECKED, `axioms-check-23.md`). L holds after any measure algebra over a model of MA(aleph1) (`perfect-normality.md` 9.2, CHECKED as the value of L in the library's model `realised_random_martin`; Todorcevic; the proof puts no bound on the algebra). O and ~Z are recorded for this model. **So Tr, L and V hold together.**
**3.4 Cell 6, plain T.** V0 the model of Theorem V there, over L (S* and Hechler forcing). Tr is CHECKED; V by 3.1; ~L by ~O.
**3.5 Cell 6B, plain T.** V0 = the iteration of Laver forcing of length omega2 over L. It has c = b = aleph2 and keeps a Souslin tree of L (LEAN, the row `realised_laver`), and random forcing keeps it, by property K. Borel's conjecture after any number of random reals: Judah, Shelah, Woodin, Theorem 3.9; the factor condition is verified in `property-B-check-14.md`, section 2, for this iteration, and the number of random reals is arbitrary. So Z and V hold together, with b > aleph1. (No statement about Tr or about V in the Laver model itself is made.)

## 4. Al with Tr: cell 5
**The model** (R8, sections 3 and 4, CHECKED with repairs in `axioms-check-10.md`): over L[Add(omega1, omega3)], countable supports of length omega2, S* on a stationary set E1, Cohen forcing on E2, Hechler and Cohen forcing at the others, and R for the S row. Tr holds, with the exact values of cell 5, power T or S.
**4.1 Lemma (PROVED HERE).** *S\* has property (H): if N is countable elementary, B meets each infinite subset of omega in N in an infinite set, and p is in N, some N-generic q <= p forces the same for N[G].*
Proof. A condition is (I,f), f a function with finitely many values on a set which misses infinitely many intervals I_n; extending means extending f. After a first step fix I. Let p_n in N be given, and F_n the union of its first n free intervals. The assignments t on F_n are finitely many. Treat them one after the other: let r in N extend p_n u t; the part of r outside F_n is added to p_n, the part on F_n is not. So the free intervals in F_n remain free, infinitely many others remain, and the new condition with t added is below r.
 For a dense set of N choose r in it. For a name A in N of an infinite set and k < omega let E be the set of the j > k such that some r' <= p_n u t forces j into A. E is in N and is infinite. So B meets E, and there are j in B, j > k, and r in N forcing j into A. After finitely many steps t is replaced by the next assignment; go on with n+1. The union q leaves infinitely many intervals free. Each extension of q by assignments on some F_n is below the conditions chosen for them, and these are predense below q. So q is N-generic and forces B to meet each A in an infinite set. QED
**4.2** Cohen and Hechler forcing are tame (MA 2.12 (ii), (iv)), so have (H); R has it, adding no reals; countable supports keep it (LEAN limit). So SH holds, by MA 2.12 with `al-6B-check.md`, E5 (CH at the stages and the aleph2-chain condition hold). b = aleph2, so **Al** (LEAN), and ~Mp.
**4.3 Plain rows.** Collapse 2^aleph1. Tr by Proposition C of R8, SH by MA 2.14 (b'), so Al. The exact values are those of the recorded `tr-collapse-cell5-*`.
So Al and Tr hold together in cell 5: power T, power S, plain T, plain S.

## 5. Mp and Tr: a rule for r = aleph1
**5.1 Theorem.** *If r = aleph1 < d, some ultrafilter is generated by a tower of length omega1. That is, MR, Me => PT.* Together with PT => ~Tr (LEAN, `UltrafilterTower.not_tr`), Mp => d > aleph1 (recorded), and Mp, C2 => MR (recorded): **Mp and c = aleph2 refute Tr.**
Proof (PROVED HERE; the first step is known from Aubrey, J. Symbolic Logic 2004, and the second from Ketonen, both quoted from memory and not used).
 *Step 1.* Let S be a family of aleph1 infinite sets such that each x contains or misses one of them mod finite. For finite F in S let g_F(n) be the least m > n such that [n,m) meets every member of F; g_F is weakly increasing. The aleph1 functions g_F o g_F do not dominate, so there is a strictly increasing h, h(n) > n, which is below no g_F o g_F at almost all points. Let i_0 = 0, i_(k+1) = h(i_k).
 *Claim: for each F infinitely many intervals [i_k,i_(k+1)) meet all members of F.* Otherwise g_F(i_k) > i_(k+1) for almost all k. For n in [i_k,i_(k+1)) we have h(n) < h(i_(k+1)) = i_(k+2), and i_(k+2) < g_F(i_(k+1)) <= g_F(g_F(i_k)) <= g_F(g_F(n)). So h is below g_F o g_F at almost all points, a contradiction.
 Let f(n) = k for n in [i_k,i_(k+1)). By the claim the sets f[s], s in S, have infinite finite intersections. If y is a set of numbers k, some s in S is almost contained in f^(-1)[y] or almost disjoint from it, so f[s] is almost contained in y or almost disjoint from it. So these sets and the cofinite ones generate an ultrafilter U with a base of aleph1 sets, closed under finite intersections: (B_x), x < omega1.
 *Step 2: U is a P-point.* Let A_0, A_1, ... in U be decreasing. Let g_x(n) = min((B_x n A_n) \ n). As d > aleph1 there is g such that for each x g_x(n) < g(n) for infinitely many n. Let Y be the union of the A_n n g(n). Y contains g_x(n) for these n, and g_x(n) >= n, so Y meets each B_x in an infinite set. So the complement of Y contains no B_x mod finite, and Y is in U. Y \ A_m is contained in the union of the sets g(n), n < m, so it is finite.
 *Step 3.* Choose T_x in U by recursion, almost contained in B_x and in all T_z, z < x. This is a tower of length omega1 which generates U. QED
**5.2 What is left of Mp => ~Tr.** By MA 3.2 Mp gives r = u < d. Step 2 needs only u < d. So a universe with Mp and Tr has c >= aleph3 and r >= aleph2, and a P-point with fewer than d generators. I have neither such a universe nor a proof. *Failure point of the proof:* with a base of size aleph2 there need not be a tower of length omega1 generating U, and extending a coherent sequence of permutations past length omega1 needs pseudointersections of omega1-sequences in U.

## 6. Al => t = aleph1 (rule C => ~Al)
**6.1 Theorem (PROVED HERE, no second reader).** *If t > aleph1, then Al fails.*
Proof. As t = aleph1 iff p = aleph1 (Rothberger, classical), any aleph1 subsets of a countable set with infinite finite intersections have an infinite pseudointersection. By MA 4.3 we may suppose b = d; also b >= t > aleph1. By MA 4.4 it is enough to find an omega-hitting family H of size at most b without a hitting subfamily of size less than b.
 *The family.* Let x_i (i < omega1) be different points of 2^omega. Let N be the set of triples (j,l,T), j >= 1, T a set of at most j elements of 2^l; N_j is the part with first entry j. Let Z_i be the set of the (j,l,T) with x_i|l in T. For e in omega^omega let h(i,e) be the set of the (j,l,T) which are not in Z_i or have l <= e(j). Let H consist of the h(i,e), i < omega1, e in a dominating family of size d. So |H| <= d = b.
 *H is omega-hitting.* Let Y_m (m < omega) be infinite subsets of N. If Y_m meets some N_j in an infinite set, fix such a j. Then Y_m n N_j is almost contained in Z_i for at most j indices i: for j+1 indices take l beyond the level where the x_i are separated; a member of Y_m n N_j with such an l would have j+1 elements in T. So some i is excluded for no m, and Y_m minus Z_i is infinite for all these m. The other Y_m have finite columns; let f_m(j) be the largest l in Y_m n N_j. Choose e in the dominating family above all these f_m modulo finite. Then h(i,e) hits every Y_m.
 *Fewer than b members do not hit.* Let H0 have size less than b, and let e* dominate all e with some h(i,e) in H0. Consider the sets A_i = {(j,l,T) in Z_i : l > e*(j)}, i < omega1, and the unions of all N_j, j >= m. Finitely many of them have infinite intersection: for a finite set J of indices take j >= |J|, m, any l > e*(j) and T = {x_i|l : i in J}. Let x be an infinite pseudointersection. It has finitely many elements in each column. For h(i,e) in H0 almost all (j,l,T) in x are in Z_i with l > e*(j) >= e(j), so they are not in h(i,e). So no member of H0 hits x. QED
 *What is used.* Only one uncountable set {x_i}, of size at most d, with: for each e there are infinitely many j, for these j some l_j > e(j) and T_j of at most j strings of length l_j, such that each x_i|l_j is in T_j for almost all these j. So if Al holds, no uncountable set of reals has this property; it holds for null-additive sets (Shelah's characterisation, from memory).
 *Checks.* (a) In the Hechler and Laver models, where Al holds, t = aleph1. (b) In the iteration of `joint-values-1.md`, section 3, t > aleph1 and s = aleph2; there s >= b (aleph2 Cohen reals stay unbounded), so Al fails by MA 4.5 as well. (c) The two-valued version of the argument, with "unsplit" in place of "pseudointersection", does not work, so s > aleph1 is not enough; see 7.1.
 *Effect.* C => ~Al removes 1120 combinations (65728 to 64608 at level paper) and contradicts no entry. It settles **Al => ~C and Al => ~Co: both hold.**

**6.2 Proposition (PROVED HERE, no second reader).** *Let X be a set of at least b reals such that each countable set Y of reals lies in a G_delta set G with |G n X| < b. Then some omega-hitting family has no hitting subfamily of size less than b. So Al fails if also b = c (MA 4.7).*
Proof. Let H be the set of the h, subsets of 2^{<omega}, for which fewer than b points of X have infinitely many initial segments in h. *Not hitting:* fewer than b members of H miss the branch of some x in X, as b is regular. *Omega-hitting:* thin given infinite sets A_n of strings to sequences converging to points y_n of 2^omega (each level is finite, so the lengths tend to infinity). Let G, the intersection of decreasing open U_n, contain all y_n, and let h be the union of the {t in A_n : [t] contained in U_n}; almost all t in A_n are of this kind, so h hits A_n. A point with infinitely many initial segments in h is some y_n or is in infinitely many U_n, so it is in G. QED
 *Use.* Start with W0 with c = aleph3 (aleph3 Cohen reals, or aleph3 Sacks reals side by side, over GCH) and add aleph2 Hechler reals with finite supports. Then b = d = aleph2 < c. With X the reals of W0, each countable Y has such a G with G n X countable (the later Hechler reals dominate the functions n -> |x n y_n|, x in W0). So the sufficient condition MA 4.6 for Al is not available there. This was my first candidate for "Al and V" with a large continuum.

## 7. Not settled, with the place where the attempt stops
**Settled elsewhere:** V => D, C => ~V, K => ~V, Co => ~V and V => J are refuted by `martin-aleph3-V` and `nsv-martin-aleph3-V` of `joint-values-1.md`, section 3. **Settled here:** Al => ~C, Al => ~Co (6.1).

### 7.1 Al => D (13104 combinations at level paper)
By 6.1 a model has t = aleph1 < s < b = d, so c >= aleph3.
*Realising.*
* R1. Finite supports, length omega3, all ccc posets of size aleph1, with Hechler reals. Refuted: it gives t > aleph1 (6.1). The same holds for Martin's axiom for sigma-centred posets.
* R2. Hechler forcing and Mathias-Prikry posets M_F for *selected* filters F with aleph1 generators. `menger-alpha-5.md`, Proposition S0, says that no tail can be tame. Its addition "or after any stage below which omega1 Cohen reals were added" is not justified: it needs that these reals still split everything at that stage. If s > aleph1 holds at the stage a (cofinality omega2), S0 says nothing against a tail tame over V_a. Example: aleph1 Cohen reals added *together with* an almost contained infinite set are tame over the ground, as each new real lies in a countable complete suborder. So this door is open.
  What I have: let Q be a sigma-centred tail over V_a, s > aleph1 in V_a, S a set of aleph1 new reals. In V_a there is an infinite y which decides all traces of members of S on the centred pieces. Then there is a choice of sides e such that every finite intersection of the chosen sides contains infinitely many members of each infinite disjoint family, in V_a, of finite subsets of y (compactness). Such choices for a cofinal chain of stages a can be joined along an elementary submodel of size aleph1.
  *Stops at:* this does not make M_F tame over V_a. For f in the last stage model f[F] may contain a tower of V_a of length aleph1 without pseudointersection; the generic real then fills it, and kills an omega-hitting family of V_a. One would need sides e for which no such f exists, simultaneously for aleph2 many f, while F has only aleph1 generators. Choosing e generically, or by an ultrafilter of V_a containing no unfilled tower (for which one seems to need aleph1 < h), was not carried through.
*Refuting.*
* P1. The proof of 6.1 with an unsplit set in place of a pseudointersection. Stops at: an unsplit x is homogeneous, but one does not control on which side; every infinite set in a single column can be homogeneous for the same sides, and then H is not omega-hitting.
* P2. 6.2 with a set X of size b. Stops at: no such X from aleph1 < s < b in ZFC.

### 7.2 Al => ~V (7380)
The candidates are the plain models of cells 5 and 6B, or c >= aleph3.
*Realising.* (i) Hechler iteration of length omega3 over GCH with the supports of `joint-values-1.md` 3.2. The sets A*_p, B*_p lie in L(x) as there; stops at: later Hechler reals dominate earlier ones, so G_S and G_T are not mutually generic, and M0 cannot be found (for the graph A of a Hechler real, a set M0 below all A*_p is a function dominating the ground, which a later graph misses). (ii) For aleph3 Sacks reals side by side there is a fusion which chooses M0 = {m_k} and, for each c in the ground, a condition forcing m_k into A or B according to c(k); this is a plan for V there, not written out. It fails for Laver forcing, whose fusion does not allow longer stems. With Hechler reals added to it, 6.2 removes the known proof of Al.
*Refuting.* Al gives t < b = d, s < b; V gives 2^t = c and no failure of 2^k = c for k < s. No contradiction found in cells 5 and 6B, plain.

### 7.3 Al => ~L (7104)
*Realising.* Cell 5 with L: `perfect-normality-3.md` 5.1 and `perfect-normality-20.md` 1.6 have countable local iterations of sigma-centred posets. Small hitting subfamilies are needed. The free-set poset has conditions (a,H) with H from a compact family Z of sets. The generic free set is almost disjoint from all members of Z, and Z may be omega-hitting in the stage model; then the poset destroys an omega-hitting family of that model, so it is not tame. This is not a refutation: Z is not omega-hitting in the last model. Stops at: whether an omega-hitting family of the last model can have such traces at stationarily many stages.
*Refuting.* Al with c = aleph2 gives cov(N) = aleph1. Stops at: the notes know no proof that cov(N) = aleph1 gives a compact L-space.

### 7.4 L => ~Mp (9200), Mp => ~R (9184), Hu => ~Mp, K => ~Mp
* L => ~Mp, c = aleph2: needs u = aleph1 < non(M), so cells 4 and 9. The posets known to me which destroy compact L-spaces by finite approximations seem to add a splitting real (GUESS; the free set restricted to a countable set of indices, when no finite union of bounded sets covers an infinite part of it), so they destroy P-points; the models with random reals have r = c. Stops at: a proper poset with fusion which adds an uncountable discrete subspace and keeps a P-point. Refuting side: not tried.
* Mp => ~R, Hu => ~Mp, K => ~Mp: `menger-alpha-8.md` treats them (cov(M) > aleph1 = b there) and has not settled them. Nothing added here.

### 7.5 Time
`date` was read (UTC, 23 December) at 05:29:35, 05:30:52, 05:38:50, 05:40:51, 05:41:16, 05:46:37, 05:49:02, 05:50:10, 05:51:10 and 05:52:24. It was not read between the approaches inside one interval, contrary to the instruction, so sides are not separated.

| Interval | Work |
|---|---|
| 05:29:35 - 05:30:52 | reading |
| 05:30:52 - 05:40:51 | 7.1, realising, R1 and R2; this led to 6.1 |
| 05:41:16 - 05:49:02 | 7.1, refuting, P1; then 7.2, both sides, and 6.2 |
| 05:49:02 - 05:52:24 | reading; 7.3 and 7.4; writing |

**Every side is far below 30 minutes. So on this record none of 7.1 to 7.4 may go on the list of open questions.**

## 8. Al => D: a concerted attempt (second round)
Al => D needs t = aleph1 < s < b = d (6.1, MA 4.3, 4.5), so c >= b >= aleph3. Note: 6.1 is now also LEAN in a Wip module (`UniversePrinciple.C_imp_not_Al`, `Wip/TowerAlphaRule/`), as another agent reported; I have not read the Lean file. Nothing below settles Al => D.

### 8.1 Realising side
* **A. Mathias-Prikry M_F, F with aleph1 generators, FS iteration of length omega3 over GCH, with Hechler forcing (05:57:10 - 05:58:22).** Al would come from HS (b = c), and HS from reflection to a stage a of cofinality omega2, H' = H n V_a, as in MA4.
  *Lemma A1 (PROVED HERE).* Over V_b, M_F is tame (MA 2.12) iff F is countably generated. If F is generated by e_0 >=* e_1 >=* ..., then E = {e_n} works. Conversely the generic real r is hit by B iff B is F-positive, so a countable E would give F^+ = {B : B hits all e in E}, and then F = {f : some e in E is almost contained in f} is countably generated. A countably generated F has a pseudo-intersection in V_b, and then M_F is not needed for s.
  *So in every approach of this kind the tails are not tame.* HS then needs some h in H' that is F-positive for an F with aleph1 generators, coming from a later model. Omega-hitting gives this only for countably many generators. **Point of failure: an omega-hitting family need not be aleph1-hitting.** A1 is about tameness over the stage V_b itself. Over an earlier V_a only sets B of V_a count, so A1 does not decide the doubt about S0 in 7.1 R2. For HS, though, it is exactly the sets of H' that must be F-positive.
* **B. Laver-Prikry forcing for filters chosen for a tower, length omega3 (05:58:22 - 06:02:42; then 06:10:44 - 06:11:25).** The Lean models in `Forcing/TowerQSet` and `Forcing/FilterLaver/Model.lean` (statements read) keep t = aleph1 < s, b with c = aleph2, using good ultrafilters under CH. s = aleph2 < b needs filters F with aleph1 generators at stages where c >= aleph2.
  *Lemma B1 (PROVED HERE).* Let T = (t_xi) be the tower and A_xi = omega minus t_xi. If some finite-to-one f in V_b has f^{-1}[t_xi] in F for all xi, then f[r] (r the range of the generic real) is an infinite pseudo-intersection of T. So T must not be Katetov-Blass below F through functions of V_b. Conversely the name f[r] is harmless as soon as some f^{-1}[A_xi] is F-positive.
  *Lemma B2 (PROVED HERE).* The goodness used in Lean (every f is constant on a member of F or maps a member into some A_xi) is impossible for F with aleph1 generators lying in V[G_S], when V_b has a Cohen permutation over V[G_S]. Its image of each member of F splits every A_xi. So the Lean lemma cannot be used as it stands; only the weaker Katetov condition of B1 can be.
  *Lemma B3 (PROVED HERE).* If a filter G satisfies "for every finite-to-one f there is xi with f^{-1}[A_xi] G-positive", then so does G + a or G + (omega minus a). Proof: if f1 fails on G + a and f2 fails on G + (omega minus a), let f be f1 on a and f2 off a. Then f fails on G. The property passes to unions of countable chains: take the supremum of the xi, since the A_xi increase.
  **Point of failure:** the union of a chain of length omega1. Then the least xi for f can tend to omega1, and there are c functions f against omega1 steps. Whether some aleph1-generated F deciding a given family survives this is open here. Even with such F, the HS step of A remains.
* **Literature (06:02:53 - 06:04:33).** Fischer and Mejia (arXiv 1508.01068, abstract read) have p = s large, so t = s and Al fails (6.1). Clontz (arXiv 1911.02627, the passage on Dow read) repeats Dow's Laver-model result and Clontz's conjecture on omega-splitting families with subfamilies of size < b. I found no model with t = aleph1 < s < b = d and Al.
* **D. Filters chosen generically (06:06:02 - 06:06:44).** (i) Adding the filter by a sigma-closed poset of countable side choices for the family adds a subset of omega1 like a Cohen subset, and so collapses c to aleph1 if c = aleph2 at the stage (GUESS that the two are equivalent). (ii) A filter generic over an elementary submodel M of size aleph1 closed under omega-sequences meets the dense sets of M. "h is F-positive" is not such a dense set, as it concerns all later generators. Same point of failure as A.
* **C. Symmetric copies (in 06:04:33 - 06:06:02).** Reflect with N of size aleph2 closed under omega1-sequences, and copy the name of A into N with new parts disjoint from N. Omega-hitting gives an h hitting countably many copies. Nothing stops the support of h from meeting the new part of every one of them, and then "h hits the copy" says nothing about A. In addition, GKMS symmetry is available only for Suslin iterands, and those keep s = aleph1 (Judah-Shelah, as quoted in `menger-alpha-5.md`).

### 8.2 Refuting side
* **P1 again, the dual of 6.1 (06:02:53 - 06:06:02, mixed with C).** *Proposition P (PROVED HERE, stated informally).* Let I be an uncountable index set and C_i (i in I) subsets of a countable column N_j such that every infinite Y in N_j meets C_i infinitely for all i outside a countable set. If the family of 4.4 is to miss a set x with infinitely many members in N_j whenever x is unsplit by the Z_i = N_j minus C_i, then the Z_i must split every pair set of that column. Consecutive pairs (`menger-alpha-5.md`, Lemma H1) then make {Z_i} a splitting family on N_j with countably many exceptions. Any aleph1 of the Z_i then split everything, so s = aleph1. With finitely many exceptions, Ramsey's theorem already gives a contradiction: j+1 sets have an infinite homogeneous set.
  So a refutation of the 6.1 kind cannot use s: an unsplit set does not choose its side, and every way to make the sides irrelevant (pairs, countably many sets per index) brings back a splitting family of size aleph1.
* **P2. Capture from a countable dense set (06:09:33 - 06:10:44).** One could try to get the property used in 6.1 (a capture of aleph1 points at levels l_j > e(j) by at most j strings) from s, through the functions G_i(j) = max over m < j of the level where x_i leaves d_m. For a given e this needs one infinite J on which G_i > e for every i: a pseudo-intersection of aleph1 sets again. The e* of 4.4 can dominate all aleph1 functions G_i (as aleph1 < b). So this fails for any choice of points fixed in advance.
* **P3. 4.5 pushed from s to b (06:09:33 - 06:10:44).** With fewer than b partitions, all dominated by one P*, the block index of n under P is not fixed by P*. So a branch z avoiding all E_P would need to avoid all strings tau_j of all lengths at once, which is impossible. 4.5 gives exactly the bound s.
* **P4. Towers of length b (06:11:25 - 06:12:19).** An unbounded tower of length b refutes Al (MA 4.2). Building one as in 4.3 needs pseudo-intersections below b, which t = aleph1 does not give. s > aleph1 says nothing about towers. Stops at once.

### 8.3 Time (UTC, 23 December)
| Side | Approach | From - to |
|---|---|---|
| realising | A | 05:57:10 - 05:58:22 |
| realising | B | 05:58:22 - 06:02:42, 06:10:44 - 06:11:25 |
| realising | literature | 06:02:53 - 06:04:33 |
| both | C and P1 (not separated) | 06:04:33 - 06:06:02 |
| realising | D | 06:06:02 - 06:06:44 |
| refuting | literature (Dow, Clontz) | 06:06:44 - 06:09:33 |
| refuting | P2, P3 | 06:09:33 - 06:10:44 |
| refuting | P4, writing | 06:11:25 - 06:12:19 |

**Totals: realising about 9 minutes, refuting about 7, plus 1.5 minutes not separated. Both far below 30 minutes, so Al => D may not go on the list of open questions on this record.** What I have is a sharp statement of where each method stops: A1, B1-B3 and Proposition P. B3's chain of length omega1 is the most concrete next step.

## 9. Al => D, third round
**Error in the brief first.** Refuting "with b = d = c = aleph2" is empty: with c = aleph2, s > aleph1 gives s = c = b, and s >= b refutes Al (MA 4.5; rule `~D, C2 => ~Al`). So the refuting side has to work with c >= aleph3, as in sections 7 and 8.

### 9.1 Realising
* **B3a. Reductions of the Katetov condition (06:17:31 - 06:21:43).** Write K(G) for: every finite-to-one f has some xi with f^{-1}[A_xi] G-positive.
  (i) *(PROVED HERE.)* If U is an ultrafilter with K(U), then the filter F generated by the U-sides of a family satisfies K(F), since F^+ contains U. K(U) says that U is an I_T-ultrafilter in Baumgartner's sense, for finite-to-one maps, where I_T is the tall ideal generated by the A_xi.
  (ii) *(PROVED HERE.)* If U contains no tower of height omega1, then K(U) holds: f^{-1}[T] would be such a tower in U. But then every aleph1-family already has an unsplit set in that model (the U-sides arranged as a decreasing omega1-sequence, using that U is a P-point). So route (ii) gives s > aleph1 without any Mathias steps.
  (iii) *(PROVED HERE.)* The way out of B3 with a fixed choice xi = theta(f), decided in advance, fails. Unions of chains would keep it, but the gluing step of B3 forces theta(f) >= theta(f') whenever f and f' agree on an infinite set. That makes theta constant. A constant xi* fails for f = the increasing enumeration of t_{xi*}.
  (iv) The sides of the family form a countably closed tree of height omega1 whose nodes satisfy K. A branch can meet any aleph1 dense sets. "f satisfies K along the branch" is not a dense condition, though, and adding f^{-1}[A_xi] to a node can destroy K. **Point of failure:** c functions against omega1 levels, with no commitment that is safe.
  (v) *Matrix iterations (GUESS-level plan).* With omega2 rows and Cohen reals between the rows, the row Cohen reals split every real of the final model, so s <= aleph2 comes for free. The filters fixed in a column before a row is added then need only decide aleph1-families. The Katetov condition is again needed for ultrafilters of row models where c >= aleph2. That is (i) or (ii) once more. No coherent sequence (square, club guessing, a Kurepa-type matrix) was found that makes the omega1 choices of (iv) agree across the c functions.
* **B4. Ultrafilters without towers (literature 06:21:55 - 06:22:08, reading and argument 06:22:08 - 06:23:52).** Brendle, Farkas and Verner, arXiv 1605.04735, section 5 (read): NCF gives towers in every ultrafilter. CH gives an ultrafilter without towers (Corollary 5.5). Theorem 5.9: from t = c = kappa, forcing with B = (lambda^{<lambda}, superset) gives t = lambda and c = kappa, with a selective ultrafilter without towers. With lambda = omega1 this gives t = aleph1 < s (by (ii)) and b = d = c, but s = c = b there, so Al fails.
  *Lemma B5 (PROVED HERE).* If W is contained in W' and they have the same reals, then Al in W' implies Al in W. For a given J, both "alpha2" and "P-ideal" are statements about reals and countable sequences of reals. So t = aleph1 cannot be bought at the end by a forcing that adds no reals, B included: the 6.1 witness of the inner model survives. **This closes the "cheaper tower" route**, as long as the cheap part adds no reals.

### 9.2 Refuting
* **P5. What 6.1 really uses (06:24:16 - 06:24:56).** The 6.1 argument works from any uncountable set X of reals with property (P): for every e there are an infinite J and sets T_j of at most j strings of length l_j > e(j) such that every x in X has x|l_j in T_j for almost all j in J.
  *(PROVED HERE)* (P) implies strong measure zero. For every infinite J' inside J, X is covered by the [T_j], j in J'. Given eps_m, choose e with j 2^{-e(j)} below eps_m for all m <= j^2, and J' sparse. So under Borel's conjecture there is no uncountable (P)-set, and arguments of the kind of 6.1 cannot refute Al in rows with Z.
  From s > aleph1: an unsplit set does not give the uniform capture. Capture means x|l_j in T_j for *almost all* j in one J, which is a pseudo-intersection condition (P2). Stops there.
* **P6. Reduction of every refutation to families (06:23:52 - 06:24:16).** If b = c, Al is equivalent to HS (MA 4.7), so a refutation is exactly an omega-hitting family without hitting subfamilies of size < b. Through 4.1 and 4.4 every J refuting Al with graphs of functions encodes one. With s = aleph2 < b = c = aleph3 one would need, for instance, an omega-splitting family of size c in which every subfamily of size aleph2 has an unsplit set. Every aleph1-subfamily has one, by s > aleph1; nothing in ZFC gives the aleph2 case. This is Clontz's principle with the opposite sign. Stops at a reformulation.

* **B6. Keeping the Katetov condition through Hechler forcing (06:27:17 - 06:28:27 together with P7, then reading Lean 06:28:33 - 06:29:17).** A sufficient plan is to take each filter as a good ultrafilter U of a small submodel M = V[G_S] with CH (Lean's lemma) and to show (star): the later quotient adds no finite-to-one f with f_*U containing T.
  - Not every sigma-centred quotient satisfies (star). Finite functions with finitely many promises "f[x_eta minus n] inside t_xi" form a sigma-centred poset of size aleph1 that adds such an f (PROVED HERE). So (star) is a property of the particular iterands.
  - For Hechler forcing the Lean proof that it keeps a narrow sequence (`TowerQSet/Narrow.lean`, `Robust`, `Narrow.robust_of_test`, statements read) works with countably many test sets. GUESS: with the decision functions phi_s of the stems in place of the tests, and goodness of U in M in place of narrowness, it gives (star) for one Hechler real over M.
  - **Point of failure:** where the stems that decide f(n) are not fixed. That is, the uniformity in n needed to pass from countably many phi_s to f. Not settled. Beyond it, (star) would still be needed for the Laver-Prikry steps of other small models, and the step for small hitting subfamilies (8.1 A) would remain.
* **P7. The type problem in general (06:27:17 - 06:28:27, together with B6; literature 06:26:23 - 06:27:17).** In every family met so far, s yields a bound only through "h hits Y if and only if h splits Y". That gives hitting numbers >= s (4.5, Lemma H1) and never a jump to b. The jump of 6.1 needs the sides to be chosen, that is p.
  - Pospisil ideals from hitting trees (Guzman and Hrusak, Topology Appl. 259 (2019), section on omega-hitting, read): for the branch family [T] of a hitting tree, the least hitting subfamily lies between p and non(M) (PROVED HERE: complements of finitely many branches meet in an infinite set by independence; the branches missing a given infinite set form a meagre set).
  - Hernandez-Hernandez and Hrusak, as quoted in Guzman's survey: add(N) <= cov*(I) <= non(M) for tall analytic P-ideals. Neither bound involves s.
  - GUESS: Al is consistent with s > aleph1. No proof.

* **R-K. Reflection to many small models (06:29:17 - 06:30:41).** For N elementary of size aleph1, closed under omega-sequences (CH in the GCH ground), with S = N n omega3 closed, H n V[G_S] is omega-hitting in V[G_S], and V[G_S] has CH. A union of aleph2 such traces has size aleph2 < b. It would be hitting if every infinite A lay in one of the V[G_S]. That needs aleph2 sets of size aleph1 covering [omega3]^{aleph1}, and cof([omega3]^{aleph1}) = aleph3. With stages alpha of cofinality omega2 in place of the S the traces have size aleph2, and cofinally many of them (aleph3) are needed. **Point of failure:** counting alone never gives HS. One must transfer hitting to reals outside the support of the subfamily, which is A1 again.
* **P8. Cardinal patterns (06:29:17 - 06:30:41).** The values needed are aleph1 = t = cov(N) < s = aleph2 < b = d = c = aleph3. Al also forces cov(N) < b when c = d. No ZFC inequality that we know excludes them. The iteration S2 of `menger-alpha-5.md` is expected to give exactly these values (GUESS there). So a refutation cannot be a computation with cardinal invariants alone; it must build a family, as in P6.
### 9.3 Time (UTC, 23 December), this round
| Side | Approach | From - to |
|---|---|---|
| realising | B3a (i)-(v) | 06:17:31 - 06:21:43 |
| realising | literature (three searches) | 06:21:55 - 06:22:08 |
| realising | B4, B5 (reading Brendle-Farkas-Verner) | 06:22:08 - 06:23:52 |
| refuting | P6 | 06:23:52 - 06:24:16 |
| refuting | P5, writing | 06:24:16 - 06:24:56 |
| refuting | literature (Arhangelskii, omega-hitting ideals, Pospisil) | 06:26:23 - 06:27:17 |
| both | P7 and B6 (not separated) | 06:27:17 - 06:28:27 |
| realising | B6, Lean reading | 06:28:33 - 06:29:17 |
| both | R-K and P8 (not separated) | 06:29:17 - 06:30:41 |

**Totals for Al => D over rounds 2 and 3:** realising about 16 minutes, refuting about 10, and about 4.5 not separated. **Neither side has reached 30 minutes.** The entry in 9.4 is drafted for when the time is complete, and it says so.

### 9.4 Entry for the open list (draft, in the form of `property-I-check-15.md` section 4)
**Question.** *Is it consistent that t = aleph1 < s < b = d and every alpha2 space of size aleph0 is alpha1 (Al)?* Equivalently, by 6.1 and MA 4.3-4.5: *is Al consistent with s > aleph1?* When b = c this is: *is "every omega-hitting family has a hitting subfamily of size < b" consistent with s > aleph1?*
**Status.** We found no answer. Al holds in the Laver model (Dow) and, by `menger-alpha.md` 2.12 and 4.6 (one reader), in Hechler-type models; both have s = aleph1. It fails when t > aleph1 (6.1, LEAN in Wip), when s >= b, when b < d, and when c = aleph2 and s > aleph1. So a model needs c >= aleph3. Clontz (arXiv 1911.02627) asks whether alpha2 => alpha1 is consistent for strongly-Gamma-like classes, and conjectures that the Laver model's small omega-splitting subfamilies are the reason. We found nothing on Al under s > aleph1.
*Literature search:* ten web searches in rounds 2 and 3, and the papers named in sections 8 and 9 (Fischer-Mejia; Brendle-Raghavan, abstract; Brendle-Farkas-Verner, section 5; Guzman-Hrusak on Pospisil ideals; Clontz). Dow's 1990 paper was not accessible (HTTP 403).
*Rows:* 13104 combinations at level paper (Al => D in `targets`).
*Refute.* Every known refutation goes through an omega-hitting family without small hitting subfamilies. s > aleph1 gives such families only up to size s, because an unsplit set does not choose its side (Proposition P, P2, P3, P7). Under Borel's conjecture arguments of the kind of 6.1 are excluded altogether (P5). *Fails at* finding a family in which s > aleph1 forces hitting subfamilies of size b.
*Realise.* Finite-support iteration of length omega3 with Hechler and Mathias-Prikry or Laver-Prikry forcing for filters with aleph1 generators. *Fails at* two points. (a) Keeping t = aleph1 needs filters not Katetov-Blass above a fixed tower; the recursion breaks at unions of length omega1 (B3, B3a), and preservation by Hechler forcing is open (B6). (b) Small hitting subfamilies need omega-hitting families of a stage to contain positive sets for filters of later stages (A1). Adding no reals at the end does not help (B5).
*Time* (by the author's log): realising about 16 minutes, refuting about 10, about 4.5 not separated. **Below the 30 minutes per side required for listing.**

## 10. Al => D, fourth round (stopped by the coordinator at 06:36:47)
* **Error in the brief.** Suppose U is an ultrafilter of a stage V_b generated by a tower of length omega2 or omega3. Then U contains no omega1-tower, so it satisfies the Katetov condition (B3a (ii)). But every aleph1-family is then already unsplit in V_b. If U is used directly in a Mathias step, its real is unsplit by every set of V_b, so s = c = b at the end and Al fails. So "for free" is correct only for the Katetov condition, and only in a form that makes the Mathias steps unnecessary.
* **Coherent ultrafilters (realising, 06:31:29 - 06:36:47, together with the next item).**
  - (PROVED HERE) Suppose U_b is an ultrafilter of V_b for every b of cofinality omega2, increasing in b, and none of them contains an omega1-tower. Then s >= aleph2 at the end, with no Mathias steps. Moreover, at limits b of cofinality-omega2 stages, the union of the earlier U_g is again such an ultrafilter: an omega1-sequence of reals lies in an earlier stage.
  - At b = omega2 (xi+1) a new U_b must be built extending U_{omega2 xi}. A pseudo-intersection of the earlier ultrafilter would be unsplit by aleph2 reals and give s = c. So U_b has to be made by a recursion of length aleph2, filling only aleph1-sequences. This recursion keeps the Katetov condition only at successor steps; at limits of cofinality omega1 it breaks down exactly as B3 does.
* **B6 for one Hechler real (realising, same interval).** Setting: M has CH and U is a good ultrafilter in M.
  - (PROVED HERE) Use the ranks of Baumgartner and Dordal. If, from a stem s, the rank of f(n) drops through a path whose lower bounds form a finite tuple tau, the decision functions psi_{s,tau} are countably many functions of M. Goodness gives one xi for all of them. This settles the uniformity in n for every U-set on which the length of the path is bounded.
  - **Stops at** U-sets on which the path length grows with n. Then the thresholds N_tau of a single chain of tuples can exceed n for every n. A condition (s, g) of a large g cannot be made uniform over the aleph1 functions g of M.
* **Refuting (only in the interval above, mixed with realising).** A splitting family of size s together with a scale (pair coding on the members of the scale) is again of the kind of Proposition P: it gives hitting numbers >= s, not b. Nothing new.
* **Time, all rounds:** realising about 22 minutes, refuting about 11, about 8 not separated. **Both are below 30 minutes. Al => D is undecided, and the entry 9.4 must not go on the open list on this record.**

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
