# Joint values, second parcel: Mp, Al and V with the exact properties and with Tr, A, B, N, L, K

Labels as in `BRIEF.md`: PROVED HERE (one author, **no second reader**), PUBLISHED (read / not read), LEAN, CHECKED (a recorded value confirmed by a second reader; file named), GUESS. "PV" = `property-V.md`, "MA" = `menger-alpha.md`, "B6" = `property-B-proof-side-6.md`, "AP" = `property-A-power.md`, "WD" = `weak-diamond-more.md`, "R8" = `axioms-check-8.md`. "pic" = the aleph2-properness isomorphism condition. A poset is *totally proper* if it is proper and adds no reals; such a poset adds no countable sequences of old elements. Nothing here is claimed to be new. Entries: `values-joint-2.yaml`.

## 0. Doubts first, and results
1. Sections 1 and 2 put into *one* iteration posets which were checked in separate iterations. The new point is 1.1: at a stage of cofinality aleph1 several totally proper posets are used one after the other, and each must still find the objects of that stage. A reader should attack 1.1 first.
2. Sections 1 and 2 are relative to what AP and B6 are relative to: the pic iteration theorem, Malykhin's theorem on products and Shapirovskii's on pi-character.
3. Section 3, Borel's conjecture after aleph3 random reals: relative to Judah, Shelah, Woodin, Theorem 3.9, which I did not read; `property-B-check-14.md`, section 2, did.
4. In section 4 the forcing S* has property (H) by a short fusion which is mine.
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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
