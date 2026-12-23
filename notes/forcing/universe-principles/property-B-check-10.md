# Property B, tenth check: the principle FP over CH and diamond

Object: `colouring-kept-notebook.md`, second task ("the notebook"). FP is `SplittingFarHasFreeSequence`. V is the model of a stage, Q = P(omega)/fin, U its generic filter, V1 = V[U], P the poset with promises. y << W means R(W^c,F) for some F in y. "h" is an isomorphism of countable elementary submodels N_0, N_1 as in the aleph2-properness isomorphism condition (pic).
Marks: READ (file named), MEMORY (known result, not looked up), MINE (proof written here, no second reader). I ran no build.

## 1. Verdicts, errors first

| Item | Verdict |
|---|---|
| "The posets have size aleph1" (wording of the task; the notebook does not say it) | **FALSE** for P, see 2.1. Harmless: the pic is used, not the size |
| "Diamond" as the hypothesis | **CORRECT AFTER REPAIR**: diamond on the points of omega2 of cofinality omega1 is needed; diamond on omega1 does not do, 2.2 |
| Lean plan: conditions of `Setting.poset` as values of small names | **GAP in the plan** (not in the mathematics): a condition contains `pars`, which is not hereditarily of size aleph1, 2.3 |
| The generic filter gives the free sequence | CORRECT AFTER REPAIR: the choice of the p_x and, for the Lean poset, the lost order, 2.4 |
| Reflection of a counterexample | CORRECT AFTER REPAIR: the Lean theorem is stated only with a Souslin tree; form without a tree in 2.5 |
| CH, NoFree, Close, Supplied, `Setting` in V1 | CORRECT; details which are not in the notebook in 3.1 |
| Lemmas 1, 2, 3, 4, 5 | CORRECT |
| Lemma 6, total properness, pic | CORRECT |
| FP gives SA; FP and J give B | CORRECT (read in Lean) |
| Shapirovskii's theorem and compacta are not needed | CORRECT |
| Compatible with other iterands and with "no Souslin trees" | CORRECT for countable supports, length omega2, all iterands with the pic; not shown for rows with a Souslin tree, for CH, or for 2^aleph1 > c |
| J and B through (A,W) | CORRECT, written out in section 5; exactly ten exact rows |
| Proving too much (Miller, FG) | no contradiction, section 4 |

I found no model which refutes the conclusion while the hypotheses hold.

## 2. The errors and their repairs

### 2.1 The size of P (MINE)
P has no dense subset of size aleph1. Let D be dense, |D| = aleph1. The promises which occur in members of D are at most aleph1 many, say g_i, i < omega1. Take a promise f. Choose by recursion pairwise different places a_i, c_i < omega1 with a_i in dom g_i and c_i in dom f, and let f' be f restricted to the c_i. Then f' is a promise, and no g_i is a restriction of f', since a_i is in dom g_i and not in dom f'. But the condition with the one promise f' has an extension q in D, and Phi_q contains a restriction of f'. Contradiction.
(Promises exist: take any y_a in K_0 with b_a in y_a, and W_a = omega; R(empty,omega) holds by 3.1.)
So |P| = 2^aleph1 = aleph2, and "size aleph1 under CH gives the pic" cannot be quoted. The pic has to come from Lemma 6, and it does. What the iteration needs beside it: |P_{omega2}| = aleph2 up to equivalence, and 2^aleph1 = aleph2 at each stage. Both follow by induction from 2^aleph1 = aleph2 in the ground model, the aleph2-chain condition and nice names.

### 2.2 The diamond
R is a set of up to c = aleph2 pairs of reals, so it cannot be treated by bookkeeping; it has to be guessed at stages of cofinality omega1. Diamond on omega1 says nothing about this. The hypothesis is diamond for the stationary set S = {a < omega2 : cf a = omega1}. It implies 2^aleph1 = aleph2. It does not follow from CH and 2^aleph1 = aleph2 by Shelah's theorem, which gives diamond at omega2 on cofinality omega only (MEMORY). It holds in L; from CH and 2^aleph1 = aleph2 one gets it by first adding a subset of omega2 with conditions of size aleph1 (MEMORY). The library uses `DiamondStatIn` through `OCAZFC.exists_guessing_sequence`, whose stages are `CountablyBounded` (READ), and this is the right form.

### 2.3 Lean: a condition is too big to be a small object
`cond` stores `pars V R k B` (READ, `FarRelationRows/Poset.lean`), and `pars` contains `rests`, the product of omega1 with the countable sets of promises, and the product of `supps` with it. These have size 2^aleph1 = aleph2. A set which is the value of a name in `Small` (hereditarily of size at most aleph1) is itself hereditarily of size at most aleph1 in the extension. So no condition of `Setting.poset` has a small name, and `exists_list_of_small` (READ, `SequentialModels/StageLists.lean`), which asks that all conditions of the iteration are small, does not apply.
*Repair.* Store only (R,k,B). Under CH in V1 these are small, and a promise is a subset of omega1 x reals of size at most aleph1, so conditions are small. `reals`, `supps`, `proms`, `rests` are definable from (R,k,B) in the structure H(theta), so they are in each elementary submodel which contains a condition; h fixes them because it fixes (R,k,B). *Or* use `exists_list_of_stages`, which asks only for a list H of the stages, with a set H which allows the fixed big object.

### 2.4 The free sequence (MINE)
Let G be P-generic over V1, s_G the union of the s_p, p in G.
*(a) Lengths.* For each a < omega1 the set D_a of the p with length l_p > a is dense. Induction on a. *One more point:* given p, choose for each f in Phi_p the set b_f of Lemma 4, then b in U almost contained in b_p and in all b_f (countably many). Take y in K_0 with b in y, and W', b' from Lemma 1 (a) for y. Put q = (s_p with y added, W_p u W', a member of U which is contained in b_p and b' and almost contained in b, Phi_p and the restrictions of the f in Phi_p to {a : W_a in y}). These sets are uncountable by Lemma 4, since y << W_a gives W_a in y. y is not in s_p, because W_p and some set almost containing b_p are disjoint. So q is a condition below p. *Limits:* if D_c is dense for c < a, let p and a be in N; the lower bound of Lemma 6 is below a member of D_c for each c < a. So D_a is dense.
*(b) Choice.* The notebook takes p_x in G with l_x increasing. That is enough, but the inequality b_{p_x} in the point l_n needs an argument, as p_x and p_{n+1} need not be comparable. Let i < length of s_G, p in G. If i < l_p then W_p is in the point s_G(i). If i >= l_p, take q in G below p with l_q > i (genericity and (a)); then s_G(i) is a new point of q over p, so it contains b_p. No decreasing sequence is needed.
*(c) Sequence.* P adds no countable sequences, so omega1 is kept and l_x < omega1 can be chosen strictly increasing, p_x in G with length l_x at least sup of the earlier l_v + 1. Put A_x = W_{p_x}; for B_x take the set b with R(W,b) of the condition. For n < omega1 the point s_G(l_n) contains B_x for x <= n (l_n >= l_x) and A_x for x > n (l_n < l_x). It is an ultrafilter, so finite intersections are nonempty. This is `IsFreeSequenceOfPairs` with eta = n.
*(d) For the Lean poset* the points form a countable set `sup p` without order. Then (b) reads: for p in G a member of s_G is in `sup p`, and contains W_p, or it is not, and contains B(ht p). Choose p_x in G by recursion with sup p_x containing sup p_v for v < x, and at least one more point. This is possible: a name for the sequence (p_v), v < x, and p are in some N; the lower bound of Lemma 6 can be taken below conditions which decide p_v and are below it, for all v < x; by density such a condition is in G, and (a) adds a point. Let y_n be in sup p_{n+1} and not in sup p_n. Then y_n contains B_x for x <= n and A_x for x > n. The order is not needed.
In the Lean poset `Apart` gives only the existence of W and b, and B(ht p) is *almost* contained in b. So take A_x = W and B_x = b, not B(ht p).

### 2.5 The reflection without a tree (MINE; the parts marked are in Lean)
`farSequencesOverTree_finalModel` (READ, `FarReflect.lean`) speaks of extensions by branches of a Souslin tree of the ground model. For rows without Souslin trees use `exists_stage_far` from the same file, in which no tree occurs, as follows.
Let R be a splitting far relation in the last model V_{omega2}. For each a < omega2 the reals of V_a are aleph1 many. So there is a club E in omega2 such that for a in E with cf a = omega1: each real of V_a is in some V_b, b < a (countable supports, proper, cofinality omega1); for reals A, B of V_b with R(A,B) some C with R(A,C), R(C^c,B) is in V_a; for infinite b in V_b a splitting pair is in V_a. Hence R n V_a is a far relation there, and splitting. It is in V_a for a club of such a, by the aleph2-chain condition. Code a name for R by a subset of omega2, as in 2.1. Diamond on S guesses at some a in E n S the name of R n V_a.
At stage a force with Q, at stage a+1 with P for R n V_a if this relation has no free sequence in V_a[U], and with the one point poset otherwise. (The choice is made in V_a[U]; so the iterand is a name defined by cases, and in both cases it is totally proper with the pic.) In V_{a+2} there is a free sequence for R n V_a. All later stages keep omega1. "R(A_x,B_x)" passes to R because R n V_a is contained in R, and the finite intersection property is absolute. So R has a free sequence in V_{omega2}. QED
The iteration and the guessed names are defined together: the guess at a reads only the list of the conditions of P_a, which is known at stage a. The notebooks say the same (READ, `sequential-models-notebook.md`, "No circularity").

## 3. The steps

### 3.1 The hypotheses hold in V1
V satisfies CH; Q is countably closed, adds no reals, has size aleph1. V1 satisfies CH.
* *Points.* K_0 is chosen in V with aleph1 members, one for each infinite set. In V1 there are no new sets of integers, so they are still ultrafilters, nonprincipal, and each infinite set is in one.
* *Tower.* U is closed under countable pseudointersections by density. Enumerate U in type omega1 and take b_a in U almost contained in all b_v, v < a, and in the a-th member; b_0 = omega. This is a decreasing base of U.
* *`far_empty`.* A splitting R has some pair R(A,B). Take C with R(A,C), R(C^c,B). By subsets and symmetry R(empty,C), R(empty,C^c), so R(empty,omega).
* *Supplied* is Lemma 1 (b) for S = {b_a : a < d}: `Good` asks for K with R(W^c,K), K n b_a infinite, a < d, and b contains some b_c up to a finite set.
* *Close* is Lemma 2 with the member b of U replaced by some b_c almost contained in it: if a is an infinite subset of b_c and R(A,a), then a n b is infinite and R(A, a n b).
* *NoFree* is the case hypothesis.

### 3.2 Lemma 1. CORRECT
(b) W = C^c, K = b_0 n A, b = b_0 n B: R(C,A) gives R(W^c,K), and R(C^c,B) gives R(W,b). K is an infinite subset of b_0, so it meets finite intersections of S in infinite sets. b is forced into U. S is in V, as Q is countably closed. (a) Both cases checked.

### 3.3 Lemma 2. CORRECT
The point to look at: the set a given by the negation is only known to be infinite, not in U. This is enough. Every infinite set is a condition of Q; a is a subset of the current condition, so a itself is a stronger condition, and forces a into U. H is a name, the y_x are decided one at a time, c = {y_v : v < x} is in V. For v < x: A_x is in y_v. For v >= x: b_v is in y_v and almost contained in b_x. So y_n contains b_x for x <= n and A_x for x > n: a free sequence, and it lies in V. For x = 0 the set c is empty and the negation still gives a pair. The contradiction is with "no free sequence in V1", as V is contained in V1 and has the same omega1.

### 3.4 Lemma 3. CORRECT
Checked by hand and against the statement of `exists_family` (READ). F_a << F'_a << V'_a << V_a needs two interpolations. New positive sets: with (O,K') good, K' << O' << O, and O' \ V_a meeting all b in S, the pair (O \ V'_a, O' \ V_a) is good, because the complement of the first is O^c u V'_a, which is far from O' and from V_a^c. For the F'-side only the case "t empty" occurs, since the new index lies above all others; there the good set K n (F_v) n F_a is in p. Free sequence: (V'_a^c, F'_a), with O_{s,t} not empty.

### 3.5 Lemmas 4 and 5. CORRECT
4: the only use of Close; if C^c were in all y in c, then R(C^c, F n b) with F n b infinite contradicts Close. So C is in some y in c and R(W_a^c,C). A countable c gives one y for uncountably many a. This contradicts the definition of H. 5: a new part Z_e met by the promise for uncountably many a is met by some a > e, and W_a was chosen against Z_e. CH is used for the list of the Z_e.

### 3.6 Lemma 6 and the pic. CORRECT
In the order: a point y in K_0 which contains K_n n b for all b in S exists because K_n and S have a pseudointersection. Lemma 5 in N gives b in U n N = S, so b is in y. Lemma 4 for f in N gives its bound in S, so y << W_a for uncountably many a; this set is not in N, and need not be. O_{n+1} is contained in O_n, so later points contain every earlier O. Later new points contain O_{n+1} and b_{p_{n+1}}, so W_a. Points added before are treated by the restriction to Y(f,p_{n+1},p_m). The lower bound: R(W_{p_0} u W_0, b_r) by unions, and all new points contain O_0 = W_0.
Transitivity: the new points of r over p are those of r over q and those of q over p, and restrictions compose.
*pic:* h fixes integers, reals in N_0 and countable ordinals, so sequences s_p, and U n N_0 = U n N_1 since N_0 n omega1 = N_1 n omega1. Conditions h(p_n) have the same points and the same b; only promises change. h(f) is in N_1 with the same S, so Lemmas 3, 4 apply to it. A condition r below all p_n and h(p_n) gives `Moves` (READ, `Proper.lean`, `Pic.lean`). For Q: h is the identity on Q n N_0, so a pseudointersection of a generic sequence serves.
*State of Lean:* I read the statements and did not build. At 03:19 the folder held compiled files for all modules, each newer than its source (`Proper` compiled at 03:17). I did not check the options of that build or the axioms.

### 3.7 FP gives SA. CORRECT (READ, `FarRelation.lean`, `FarRelationRules.lean`)
A sequence u without convergent subsequence in a compact Hausdorff X gives the relation "disjoint closures"; it is splitting, since the sequence indexed by an infinite b has two cluster points. A free sequence of pairs gives y_n in cl u[B_x] for x <= n and in cl u[A_x] for x > n. A complete accumulation point z of (y_n) is in the closure of a countable part {y_n : n < x}, so in cl u[A_x], and also in cl u[B_x] by the tail. These are disjoint. B from SA and J: pass to the closure of the sequence, which is separable and completely normal, so countably tight by J.

## 4. Proving too much

**FG.** `property-B-2.md`, 2.7 (READ): FG gives a hereditarily separable infinite compactum K without convergent sequences. It is countably tight, so FG refutes SA, not only A and B, and FP. By section 3 there (READ), FG holds after a countable support iteration of Miller forcing over CH. The row with d = aleph2, the other invariants aleph1 is also claimed for FP. So one of two things must happen in the mixed iteration: the proof of FG fails, or that of FP.
*The proof of FG fails at a definite step.* It writes P_{omega2} as P0 * (T x P') and needs that P' is the same in W^0 and in W^0[t]; this holds as all iterands are Borel posets with absolute definitions. The poset at stage a+1 depends on the guess, on K_0 and on U. It is not Borel, and a branch t of T changes it. So the factorisation is not there.
*What happens to K itself.* Let K be built in some V_g. Its relation R is in all later V_a. If it has no free sequence at the stages where it is guessed, P adds one, and then K, or rather its completion for the same relation, is not countably tight. This does not conflict with "P adds no countable sets". The clause of FG for *countable* subsets of K is kept by P. Hereditary separability of K uses FG for a sequence of length omega1, and the new free sequence is such a sequence; nobody guessed it.
**s = aleph1.** FG gives s = aleph1, but s = aleph1 does not give FG or not SA. s = aleph1 says that 2^{omega1} is not sequentially compact; this space is not countably tight.
**A stronger property of K.** Is there a K under CH whose countable tightness no totally proper poset can destroy? If so, FP would be false after all. Dow and Eisworth prove that CH is consistent with "compact spaces of countable tightness are sequential" by posets of the same kind (READ in `property-B-proof-side-2.md` 2.1 only, the paper from MEMORY). So ZFC + CH does not prove that such a K exists. The proof in section 3 excludes it under CH for every K whose relation has no free sequence after Q.
**Diamond at intermediate stages.** Q adds a Cohen subset of omega1 (countably closed, size aleph1), so diamond on omega1, FG and new Souslin trees hold at many intermediate stages. In the last model they are gone: c = aleph2, and every Souslin tree of the last model lies in an earlier stage and is destroyed by a later tree poset.
**The rules.** I added SA, J, B to each of the ten rows of section 5 with the clauses of `tools/universe_rows.py`, levels `lean` and `paper`: no contradiction. ~FG, ~LS, ~DP follow for these universes from the rules (values as in `property-B-check-4.md`, 4.1, READ).

## 5. J and B through the pair (A,W)

### 5.1 Definitions
Let V satisfy CH, let x_v, v < omega1, be different points of 2^omega, X their set. List the closed sets C with C n X uncountable as C_i, i < omega1. Choose different indices u_i, w_i with x_{w_i} in C_i. Let A = {u_i}, W = {x_v : v not in A}. So A is uncountable and every closed C with C n X uncountable meets W.
For a countable elementary N containing X (with its indexing) and A, and for v in A:
 (+)_N: x_v is in no closed C in N with C n W empty. Equivalently x_v is in each open U in N which contains W.
A poset Z *keeps (A,W)* if for all N containing Z, X, A, all v in A with (+)_N and all p in Z n N some N-generic q <= p forces (+)_{N[G]}.
**Start.** If v in A and v >= N n omega1, then (+)_N. Let C in N miss W. C n X is countable, so it is a subset of N. x_v in C would give x_v in N, so v in N.

### 5.2 Totally proper posets
Let q be N-generic, no new reals. A closed set in N[G] has a code in N[G] n V = N. So (+)_{N[G]} is (+)_N. This applies to Q, to P, to the poset for relations with a free sequence, and to the tree posets.

### 5.3 Posets with (G)
(G): in the game in which I plays names k_n of ordinals and II finite sets B_n of ordinals, II has for each p a winning strategy; II wins if some q <= p forces "k_n in B_n for infinitely many n".
**Then Z keeps (A,W).** Let s in N be a strategy for p. Let (a_j) list the names of ordinals in N and (C_j) the names in N of closed sets; we may suppose that every C_j is forced to miss W (otherwise replace it by the name which is empty when C_j meets W). Suppose a position in N is reached. For x in W let k(x) be a name for the code of ((a_j)_{j<n}, l), l the least number such that [x|l] misses C_j for all j < n. l exists since x is not in the closed sets C_j. Let B(x) be the answer of s, K(x) the largest second coordinate in B(x). The function x -> (k(x),B(x),K(x)) is in N. U = union of the [x|K(x)], x in W, is open, in N, and contains W. So x_v is in U, say in [t], t = x|K(x). The finite sequence t is in N, so there is x' in W n N with x'|K(x') = t. I plays k(x'). The next position is in N.
Let q <= p force k_n in B_n infinitely often. For j there is such an n > j. The value of a_j is a first coordinate of a member of the finite set B_n in N, so it is in N; hence q is N-generic. The true l is at most K(x'), so [t] misses C_j, and x_v is not in C_j. Every closed set of N[G] which misses W is some C_j. QED
**Examples.** *Cohen:* II takes the n-th member r of a list with infinite repetitions and answers with the value decided by some r' <= r; p itself wins. *Miller, Sacks:* fusion in which at each move one cone (one successor of one splitting node) is replaced by a condition deciding k_n; each branch of the limit passes through infinitely many treated cones, at different moves, so every r <= q and m have an extension in a cone treated after m. I checked these, wide trees (`property-B-proof-side-3.md` 1.4 (iii)) and narrow sets (1.4 (v)), and found them CORRECT. Partition posets, big families and the trees T_H (1.4 (ii'), (iv), 1.5): I read them with the repairs of check 4 and found no error, but I did not write them out again.

### 5.4 Iteration
**Claim.** Let P_b be a countable support iteration of posets which are forced to keep (A,W), a <= b in N, q_0 in P_a N-generic, q_0 forces (+)_{N[G_a]}, and let p be a P_a-name, q_0 forcing "p is in P_b n N and p|a is in G_a". Then there is q in P_b, q|a = q_0, N-generic, forcing p in G_b and (+)_{N[G_b]}.
*Successor b = c+1:* get q|c by induction. In V[G_c] apply the hypothesis on the c-th poset to N[G_c], (+)_{N[G_c]} and p(c).
*Limit b:* let a = a_0 < a_1 < ... be in N, cofinal in N n b. List the dense open sets D_n in N of P_b and the names C_n in N of closed sets forced to miss W. Construct q_n in P_{a_n}, q_{n+1}|a_n = q_n, as in the claim, and P_{a_n}-names p_n of members of P_b n N, decreasing, p_n|a_n in G_{a_n}. Given these, work in V[G_{a_n}], q_n in G_{a_n}. By genericity over N there is p' <= p_n in D_n n N with p'|a_n in G_{a_n}. Let U be the set of the x for which some r <= p' in P_b, r|a_n in G_{a_n}, and some m satisfy: r forces [x|m] to miss C_n. U is open and in N[G_{a_n}]. It contains W: x in W is forced not to be in the closed set C_n, so some r decides m. By (+)_{N[G_{a_n}]}, x_v is in U, with some r and m. The finite sequence x_v|m is in N, so by elementarity r can be taken in N[G_{a_n}], so in N[G_{a_n}] n V = N. Put p_{n+1} = r. By induction from a_n to a_{n+1} get q_{n+1} for p_{n+1}|a_{n+1}.
q = the union of the q_n, trivial elsewhere. Members of N have their countable supports in N n b, so q forces all p_n into G_b. So q is N-generic, and x_v is in no C_n. QED

### 5.5 Conclusion
**Theorem.** *Let all iterands of a countable support iteration of length omega2 over CH have the pic, and let each be totally proper or have (G). Then in the last model there is no uncountable Q-set, so E and J hold.*
Let Y be an uncountable Q-set there; a subset X of size aleph1 is a Q-set too. By the aleph2-chain condition X, with an indexing, is in some V_g, g < omega2, where CH holds. Take A, W in V_g by 5.1. Suppose that p forces {x_v : v in A} = X n (union of the closed sets C_k). Take N with g, p and the names in it, and an N-generic q_0 <= p|g in P_g which also decides a member v of A, v >= N n omega1. By 5.1 in V_g, for N[G_g], q_0 forces (+)_{N[G_g]}. By the claim there is q, q|g = q_0, forcing p into G and (+)_{N[G]}. x_v is in some C_k. C_k is in N[G], and it misses W, because C_k n X is contained in {x_v : v in A}. Contradiction. E is equivalent to "no uncountable Q-set" (`E_iff`, READ, statement), and E gives J by `UniverseProperty.E_imp_J` (READ, statement). QED
With 2.5: FP, SA, E, J, B hold together in the last model. This way is needed for J: the library's models with E start from 2^aleph1 > c (READ, notebook), and diamond on S forbids this.

### 5.6 The exact rows
Of the 101 rows, 34 have c > aleph1, 2^aleph1 = c and no Souslin tree (~BN, ~X, O). I listed them with the clauses of the tool.
**FP, SA, J, B, E by this method: exactly these ten.** All have ~BN, ~X, ~C, ~Hu, E, ~Z, ~Co, O.

| Cell | D | Me | R | M | Pa | Other iterands, beside Q, P and tree posets |
|---|---|---|---|---|---|---|
| 3 | ~D | Me | R | M | ~Pa | big families, Cohen |
| 4 | ~D | Me | ~R | M | ~Pa | big families |
| 7 | D | Me | R | M | ~Pa | narrow sets |
| 8 | D | Me | R | ~M | ~Pa | Cohen |
| 9 | D | Me | ~R | M | ~Pa | Miller, T_H |
| 10 | D | Me | ~R | ~M | ~Pa | Miller |
| 11 | D | ~Me | ~R | M | ~Pa | partition posets, wide trees |
| 11P | D | ~Me | ~R | M | Pa | wide trees |
| 12 | D | ~Me | ~R | ~M | ~Pa | partition posets |
| 12P | D | ~Me | ~R | ~M | Pa | Sacks |

These are all rows of the 101 with ~BN, ~X, O, E, ~Hu. Rows 8, 10, 12P, 7, 11P rest on arguments which I checked here; 3, 4, 9, 11, 12 also on check 4. That the cardinals stay is by the one step conditions for totally proper posets listed in `property-B-check-4.md` 3.6; I confirmed that the named theorems for the Laver property, bounding, partitions and P-points exist, not their proofs. That table was made for the topological posets; Q and P need only total properness, so it applies.
**Why no other row.**
* *The six rows with E and Hu* (b > aleph1): (G) fails for a poset which adds a dominating real, so 5.3 does not apply. FP and SA are not touched by this: they hold in such a row as soon as it has a countable support iteration with the pic, over diamond on S, in which totally proper posets may be inserted. J stays open there by this method.
* *The 18 rows with ~E:* (A,W) proves E, so it cannot be kept. FP and SA are possible under the same proviso, B only with another proof of J.
* *Rows with X:* diamond on S needs 2^aleph1 = aleph2 = c. J is automatic in them (`X_imp_J`, READ, statement), but FP is not reached.
* *Rows with BN (CH):* the iteration of these totally proper posets may add reals at limits; the notebook claims nothing, and Dow and Eisworth need a further iteration theorem.
* *Rows with ~O:* that P keeps a Souslin tree is not shown; besides, Q * P is used together with tree posets here.
So nothing new is added to the ten entries `*-noTree-A-B` of `values-B-proof.yaml` as far as SA, J, B are concerned; those have A as well. What is new is a shorter proof without compacta, and FP itself. FP alone does not give A.

## 6. What to do next
1. Change `pars` (2.3) before the iteration is set up. 2. The model V1 (3.1) is routine. 3. For the free sequence use 2.4 (d). 4. For the reflection use `exists_stage_far` and `HasFreeSequenceOver.lift` directly. 5. (A,W): order as in check 4, section 7; for cells 8 and 10 only 5.2, 5.4 and the two easy games are needed.

## 7. What was read
`AGENTS.md`; the notebook; `sequential-models-notebook.md`; `FarRelationRows/` (statements and most proofs; `Families` and `GoodSets` in part); `FarRelation.lean`, `FarRelationIn.lean`, `FarRelationRules.lean`, `SequentialBRules.lean`, `FarReflect.lean`; statements in `StageLists`, `SizeBound`, `GuessedRelations`, `Pic`, `Stages`; `property-B-2.md` sections 2-4; `property-B-proof-side-2.md` section 2; `property-B-proof-side-3.md`; `property-B-check-4.md`; `values-B-proof.yaml` in part. No paper was opened.

Time from `date`: first command 03:13:01, report written Wed Dec 23 03:19:34 UTC 2026, 23 December 2026 (UTC).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
