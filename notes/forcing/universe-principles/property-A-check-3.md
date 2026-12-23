# Property A in the Q rows and in cells 2 and 6: check of property-A-Q.md

Second reader, not the author. "PA" = `property-A.md`, "Power" = `property-A-power.md`, "check n" = `property-B-check-n.md`, "A-check-2" = `property-A-check-2.md`, "8-check-n" = `eight-check-n.md`; section numbers without a file are those of `property-A-Q.md` (state 04:58 UTC). Labels: PROVED (here), READ, MEMORY. "ct" = countably tight, k = omega2.

## 0. Errors first
1. **3.1 step 5 with 3.2 (O3): WRONG AS WRITTEN, REPAIRED HERE.** Step 5 forces with the poset E of countable safe sets, and 3.2 calls common lower bounds for aligned models "trivial (1, 5)". For E they need not exist. If z in N_0 is safe and h: N_0 -> N_1 is the isomorphism, z u h(z) must be safe, and nothing gives this for i in N_0 \ N_1 and h(i) in N_1 \ N_0.
   *Example (PROVED).* Let X be an Ostaszewski space of the stage (countably compact, closed sets countable or co-countable) whose compactification K = X u {z} T still forces to be ct after step 4. Let i, j be two codes of the triple of K. Any two closed noncompact subsets of X are co-countable, so they meet; the A_i^b and A_j^b are of this kind (closed under limits, with z in the closure, in a first countable space). Choose y_a = (s_a,t_a) in A_i^a x A_j^a, s_a not t_a, and disjoint boxes O_a, O'_a around them. The promise f(a) = O_a x O'_a has the whole diagonal in ban(f), and the diagonal meets each A_i^b x A_j^b. So {i,j} is not safe, while {i} and {j} are safe (Power 3.2). "All triples" contains 2^aleph1 = aleph3 codes of K (change the base). *The conditions {i}, i a code of K, are an antichain of E of size aleph3.*
   So E is not k-cc, H_{i+1} is not known to be k-cc, and alignment, the bounded codes and 2^aleph1 = aleph3 fall with it. With omega1 such spaces whose codes can be chosen independently, E even collapses aleph3 to aleph1.
   *Repair:* no forcing for Z. Choose Z by a well-order **of codes** fixed in the ground: section 3 below. This keeps (O4), which was the reason for E. All later uses in the file (4.1, 4.2) need the repaired step.
2. **Section 0 and the table there are out of date.** The row models of file 11 have a second reader (check 22), Power has one (A-check-2). With 1.1, the nine Q rows are unconditional apart from pic and the cited theorems.
3. **3.2 (O1), (O2) must use the system hypothesis (S)** of A-check-2, section 0, item 1, in the place of "countably compact" (the start of A(e), the sets L and the choice of (k,m)). It holds for the systems of steps 2 and 4 with T, since V and V[G_T] have the same countable sequences.
4. **3.1 (i)** needs one sentence: it is used only for conditions and names with all slots below a, and Z must then be invariant under permutations above a. With the choice of section 3 this is so; with a choice by an arbitrary well-order of W_a[F_a] it would be false.

No other error. **The 13 values of 2 power S, 2 plain S, 6 power S (the `eight-models` version) and 6 plain S are not recorded as checked in any values file, so I made no entries for cells 2 and 6.**

## 1. Theorem 1.1: CORRECT
* *Frame.* CS iteration of length omega2 over L; the stages in S are free. Diamond on S guesses a pair (type, object); each type is guessed on a stationary set. PA 6.2 gives a club of a for a given bad triple, so it is guessed at some a of that club and killed at once. FP is handled by the other type.
* *2B Q.* Mathias forcing and the tower act at a+1. T(X_a) and Q * P add no countable sequences, so the reals, the coideal and its decreasing countable sequences are the same at a and a+1; the coideal stays selective. check 22, 2.3 uses of the stage a only this. Localization and the Laver property are trivial for a totally proper iterand. Borel's conjecture uses properness, pic and localization.
* *4 Q, 9 Q:* N and N[G] have the same reals, so pairs, localization, splitting intervals and almost bounding are trivial. *11 Q, 12 Q:* the test of file 10, 2.3 speaks about reals of N[G]. *11P Q, 12P Q:* `preservesLines_of_totallyProper` assumes TotallyProper only. *10 Q:* `steps_totallyProper` with the pic. *6B Q:* (V) and (P) through the totally proper case.
* The coding posets are defined in the current model from a fixed family; nothing asks that the stages between them be of a special kind. New Souslin trees have size aleph1 and are killed later by R.
* *Values.* The nine entries, closed at the levels checked and paper: satisfiable, all 13 exact values determined, nine different rows, each equal to a library row `realised_qSet_*_noSouslin*`.

## 2. Theorem 2.1: CORRECT
* *Gamma(N') is countable:* "G n N' = g" for different g are incompatible events, and each is in V. Members are N'-generic by ccc.
* *P_1(X) and T:* a countably closed poset keeps T ccc (build a decreasing omega1-sequence which decides an antichain; no bound at omega1 is needed); it is countably closed in V[G], so V[G][F] has no new countable sequences.
* *(g,D):* the lemma holds in V[G] for the dense set D^G = {q : some s in G has (q,s) in D}: counterexamples y_a, U_a are a promise with a T-name, which may be added to q. In N[g n N] this gives a bound b < d and q in N.
* *(g,f):* the statement "V n A^c is in f(x) for a large set of x" has d as a parameter; N' contains N and d, so g in Gamma(N') decides V and c. Later open sets are contained in V, so f stays large when G n N' = g, and each G has one such g.
* *T afterwards; not ct:* as written.

## 3. Theorem 3.1 with (O1)-(O4): CORRECT AFTER REPAIR, conditional on `eight-models`
**Replacement for step 5 (PROVED).** In the ground model fix for each i < k a well-order <_i of all codes (nice names of hereditary size at most aleph1, with explicit slots, 8-check-3, R8) *all of whose slots are below i*. At stage i, V = W_i[F_i], let list 4 be the set I of the triples of V which have such a code, ordered by the least code. After step 4, in V2, define by recursion along this order: i enters Z if T forces it to be still ct and forces that each finite part of Z_{<i} u {i} is safe. Then force with P_T(Z). Check:
 * *Z is safe and maximal in I':* safety is of finite character; if i is in I' \ Z, some t in T forces a promise on a finite v u {i}, v in Z, whose ban meets all A^b.
 * *No triple is lost:* R_a, z and the codes have slots below a (the reflection in 3.1), so the triple of K_{R_a} is in I.
 * *(O4):* a permutation tau which is the identity below alpha, i < alpha, fixes <_i and the codes. By induction on codes it fixes the triples named, carries T_i to tau T_i with the triple codes fixed, and so carries "T_i forces safe" to the same statement for tau T_i. So tau carries the definition of Z to the definition of Z.
 * *(O3):* the sequence (<_i) is one of the common data of the models, so h[Z n N_0] = Z n N_1, all in *one* safe set Z. Then the case i, h(i) is the one in A-check-2, section 1 (pic).
 * *(O2):* the trace on N of Z is decided by the trace of steps 1-4, the same in all pictures.
**The other steps.**
| Item | Verdict | Points attacked |
|---|---|---|
| T-names in steps 1-5 | CORRECT | V and V[G_T] have the same countable sequences, CH, the same countably closed posets of steps 1, 2, 4; their filters are generic over V[G_T]. A new G_delta point of a compactum read again would be coded in V. A countable base at a point of a closed set in V persists |
| (O1), countably closed steps | CORRECT | tasks (g,D), g in Gamma(N); chains by going up in the next model |
| (O1), P_T(Z) | CORRECT with (S) | *B(e):* y_b, U_b are in V, so the promise is in V and is large in V[G] by ccc; v is safe. *A(e):* T-names occur only as promises of the condition; B is applied for the boxes f(x), which are elements of V; countably many answers, so one q in M serves for a large set, and g in Gamma(N'), N' containing M, decides q. The new points at coordinates outside the finite v are free; a coordinate which enters gets its box then |
| (O2) | CORRECT with (S) and the new Z | sides (picture,g), countably many. y in N is the same point name in all pictures. The bounds for "safe" and for the dense sets are ordinals of N, so below d. In steps 2 and 4 each picture has its own lower bound, which is all that (12) asks |
| (O3), steps 1-4 | CORRECT | a compactum common to both models is fixed by h: its code c in omega1 and h(c) agree below d and are both in N_1, so a first difference would be below d (the argument of `alignment.md`). An index i in N_0 \ N_1 has h(i) in N_1 \ N_0, so no coordinate gets two demands. h may move pattern coordinates; the two families of g are separate sides |
| (O3), step 5 | WRONG, repaired | above |
| (O4) | CORRECT with the new Z | codes of size aleph1 by the k-cc |
| prefix cuts after each step | CORRECT | H_i * R * (first m steps) keeps T_i ccc by (O1), so it commutes with P_{ik}, as in 8-check-3, R8 |
**(i) CORRECT.** *Does the permutation fix the condition and the names?* Yes: q, R_a, z and the codes have all slots below a. The posets H_j, j < a, are carried to themselves: steps 1-4 take all objects, with no choice, and Z is chosen by codes with slots below j. *After each of the five steps:* let q_1 <= q, in the prefix cut after step m, and t in T_a force a free sequence of length omega1 in K_{R_a}. A name for it uses, after strengthening q_1, at most aleph1 coordinates >= a, in a set C of the ground. tau moves C into D and is the identity below a. tau q_1 <= tau q = q, and tau t in T_D forces a free sequence for the same R_a. tau q_1 speaks about P only below a, so it can be extended by an element of P_{ak} which puts tau t in the generic filter of T_D. The free sequence stays in the last model, as omega1 is kept, and is one of K_R. q forbids it. The step posets at a itself need not be fixed by name; they are carried to those defined from tau T_a, which is enough.
**(ii) CORRECT with the new Z.** A closed H without G_delta points is ct if T forces K_{R_a} to be ct, so it is on list 2, stays in I' by (i), and is killed in step 3. Else (H) holds, and for the sets cl A_j^d, which are in V. For a triple not in Z take t forcing the bad promise f, and G_T with t in G_T. The filter of P_T(Z) is generic over V2[G_T], since T and P_T(Z) commute; the promise g of Case 1 has a T-name (default outside t) and is in some condition of the filter. Case 2 speaks about V2[G_T] with filters mutually generic over V[G_T]. So t forces K_{R_a} to be not ct, against (i).
**3.0: CORRECT** (checks 18, 21). **2 plain S** by PA 6.4 from 2 power S: CORRECT.

## 4. Cell 6
**4.2 The lemma for C5: CORRECT (PROVED again), with these details.**
 * *r over W_i[h]:* T_i adds no countable sequences, so W_i[h] has the same Borel codes of null sets; so r, which avoids those of W_i, is random over W_i[h]. T_i x B is ccc, as B is sigma-linked.
 * *f_b.* Pure truth respects finite operations only, so l_b is finitely additive and may be 0 although b is forced to be positive. l_b(u) <= measure(u) gives f_b. For a Borel set E of W_i the pure answer for measure(b n E) is the integral of f_b over E (approximate E by clopen sets). So if f_b(r) > 0, for almost all r, (p,b) is in the quotient by (G_i,r): on each positive E in {f_b > 0} a matching witness forces measure(b n E) > 0. The choice of a version of f_b does not matter: r avoids null sets of W_i.
 * *The map.* t depends on h. Let D be the set of the (p,b) for which *some* t (containing the pattern of p and the supports of the witnesses) gives f_b(r) > 1/2, and choose one t. All assertions about witnesses with prefix in G_i are absolute.
 * *Density in the quotient.* p', matching G_i, exists because E_0 is contained in the projection. From l_{b'}(u) > (1-e) measure(u) follows measure{f_{b'} > 1/2} > (1-2e) measure(u), and f_{b'} <= 1_{E_0}. So the r with an extension in D are predense below each condition.
 * *Compatible:* f_{b n b'} >= f_b + f_{b'} - 1 > 0 at r; then the first detail with the condition (p n p', b n b').
 * *Common tail:* the same proof for P'_j and h on [i,j), after the trailing factor. The compatibility statement is about fixed posets, so P'_j/(G_i,r) x T_j stays ccc in each extension which keeps T_i ccc.
**4.2, the other conditions: CORRECT.** C4: reals at a cut of uncountable cofinality appear earlier, by ccc. At countable cofinality only the ccc quotient is used. C6: r is random over W_k, so over W_a[g]; (g,r) is generic for T_D x B, so each t in T_D is possible over W_a[r]. C7: Proposition A of 8-check-2 (READ). In the chain condition at the last cut the models have the same r, so h lifts.
**4.1, C6: CORRECT.** The recipe at i is chosen in V'[A_i][P_i] from the enumeration there, the rows, p_alpha(i) and the packed keys. The rows are in V'; the labels have ordinal stages as tags, not pattern coordinates. tau acts on A_k only, so it fixes V' and the recipes below alpha. A good model and later stages occur in the *proof* that a list succeeds, not in the definition; a list which fails is dropped. The recipes at and above alpha are not carried, and `alignment.md` does not need this. *Discrete coordinates:* the transfer at such a step is evaluation at the letter of the pattern; interval property 3 holds, as the actual condition has the same letter there. They need no row step. *Without coding:* only the section "The coding alphabet" of `signs.md` and column prescriptions drop out. *Ground:* say explicitly which objects made with diamond are made before the row preparation and kept, or made again in V'.
So 6 power S and, by PA 6.4, 6 plain S have models with A, by either route, **conditional on `eight-models` and with the repair of section 3**.
**4.3, items 3 and 4: CORRECT.** Item 4: Y \ V is sequentially closed, hence countably compact in K sequentially compact, and its image is closed.

## 5. Search for a contradiction
* An Ostaszewski space of a stage: it passes step 3, is on list 4 with many codes, exactly one code of which can enter Z; the others die by Case 1. Consistent, and it shows why Z cannot be all of I'.
* DP from random reals (3.0) against 4.2: DP is forced by reals added last; H_k here comes after r and depends on it. No conflict.
* Tool: nothing new for cells 2 and 6 was run by me.

## 6. Verdicts
| Item | Verdict |
|---|---|
| 1.1, nine Q rows | CORRECT; nine entries `*-Q-noTree-A-B` added, `checked: true` |
| 2.1, 2.2 | CORRECT |
| 3.0 | CORRECT |
| 3.1 (i) | CORRECT |
| 3.1 (ii), (O1), (O2), (O4) | CORRECT AFTER REPAIR ((S), new Z) |
| 3.2 (O3) for step 5 | WRONG; repair in section 3 |
| 3.1: 2 power S, 2 plain S | conditional on `eight-models`; no entry |
| 4.2, lemma and route | CORRECT, conditional as 3.1 |
| 4.1, C6; the table | CORRECT, conditional as 3.1; diamond in V' to be said |
| 3.4, 3.5 | not judged (they claim nothing) |
| 4.3 | items 3, 4 CORRECT; others not judged |

*Limits:* one reader, no Lean. pic, Shapirovskii and Dow and Eisworth as in the earlier checks. Of `eight-models` I took the core and the sign argument as in 8-check-1 to 3. **The repair of step 5 is mine and has had no second reader.**

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
