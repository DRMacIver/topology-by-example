# Referee report on `property-B-12.md`, sections 36 and 37.1-37.4

[12] = `property-B-12.md`; [C26], [C30], [C31], [C33] = `property-B-check-26.md`, `-30.md`, `-31.md`, `-33.md`. Read: [12], sections 31-36 in full, and again 2, 20, 26-28 as far as 36 uses them. Also 27.3, 28, 32 and 37.1-37.4, and [C33] 0, 4. No build, no literature. "PROVED HERE" = my proof, no second reader.

**Result.** The point named for attack, r_w random over the model with the list, holds (1.1). 36.1 and 36.3 are correct, 36.2 is correct after a repair. **37.1-37.4 stand after the repairs in 5.2 and 6.2: on paper, A, B and SA fail in row 11 Q T.** The value is entered (section 7).
*Reservation:* two arguments of mine, Lemma U (6.2) and the choice of K(s) (5.2), and [C33] 4.4 have no second reader. Lemma M of [C31] was confirmed in `property-B-check-34.md`.

## 0. Errors, most serious first
1. **37.2: that answers with small error exist is not proved.** (a) shows that S(P,M) is true for some P, M if G is generic over V below an N-generic q. The answers must be *legal*, and are found with coupled filters that are generic for N only. "Least possible error" does not help: a true S(P,M) is decided by some g in G, and g may be illegal for K, F, so the least error of the legal answers need not tend to 0 (example: [C33] 4.2). *Repair:* Lemma U in 6.2, which proves (a) for every filter generic for N.
2. **28.1, 28.2 at Z_Y: the set of the positions must be fixed in V** ([C33] 4.4). The repair there takes one h for all positions, "whatever G_c is". At a stage c > 0 the answer to x = (f,K,F) is T(s,x)(c) with s chosen in V[G_c] after K, so the bound of its gap is a function of K in V[G_c], and B_h need not escape it. *Repair:* choose K after s (5.2).
3. **36.2: the data must be taken over the nodes of N[G_c], for each coding stage c of N, not over those of N[G]** (2.2). As written, an option names nodes that may depend on coding generics after the stage of s, and the model over which r_s is random cannot compute their values at w. 36.3 is not affected; 37.2 has the right form.
4. **36.3: "u the least possible error" is not needed:** u = 0 (1.2). By error 1 this matters, since 34.2 is wrong at Z_Y.

## 1. 36.3, no convergent sequence: CORRECT
### 1.1 Is r_w random over the model that contains the list? Yes
* *Coordinate.* w has height d = N n omega1, so it is not in N[G]. s -> c_s is one-to-one and in N, and N[G] n omega2 = N n omega2. So c_w is outside N.
* *Stage.* c_w is chosen when w has appeared, so its random stage m is not before the stage n of w, and w, all w|b and the reals r_{w|b}, b < d, are in V_m. (The w|b are in N[G]; they appeared not later than w.)
* *The model.* The reals with coordinates in N at stages < m are in V_m. Those at stages >= m, together with r_w, are jointly random over V_m (11.3), and c_w is not among the coordinates in N. So r_w is random over V_m[r|N].
* *The list.* The strategy is in V: a function on the systems of N, with e_N as parameter. An answer consists of a clopen function of r|N with finitely many values, each value a finite set of *ordinals* b < d for each branch. So the list of the answers is in V[r|N]. The value at w of a point which leaves w at the level b depends on b only; it is computed from e_N, w and the r_{w|b'}. So the whole hypothesis of 27.3 is evaluated in V_m[r|N].
* *What the model does not know* is which options are true (this depends on the coding generics after m and on q). 27.3 does not ask for it: the Borel-Cantelli argument is over all options, and the true ones may be any infinite subset.
* *Conditions below q with smaller random parts:* 11.3 is proved for arbitrary conditions. Right.
### 1.2 The answers exist, with arbitrarily small error (PROVED HERE)
Let G' be any filter generic for N, with x, D read by it, p in G', and w' = x[G']|d. Each point of D other than x leaves x below d. A value v_{w'}(y) <= B, by e_N, means that y is on the wrong side at one of the levels b' with e_N(c_{w'|b'}) <= B. The set of the coordinates numbered at most B is a finite subset of N, so it is in N, and there are finitely many such b'. D converges to x, so only finitely many y in D have value <= B. So there are r points with different values > m. "Points of D leave x at the levels b_1,...,b_r, with different values > m" is, for given levels and the finite part of e_N below a bound, a sentence of N. There are countably many such sentences, and one is true for each G'. So 11.4 and 20.3, with the coupled filters of [C26] 1.2 at Z_Y, give answers with error below eps_s, legal for given K, F. No infimum u is needed.
### 1.3 The rest
* e_w and e_N differ at finitely many coordinates, so large values agree. As m_o -> infinity this is enough.
* r_o is larger than the index of the position plus its number of branches; so the sums over all branches of all positions converge. At a poset against partitions, or Miller forcing, a position has one condition there, and infinite fronts do no harm.
* *End.* Both sides at w contain points of true options with values tending to infinity, so infinitely many points of D. The side of x at w is a clopen neighbourhood of x (x is above w, on the side x(d)), and it misses infinitely many points of D. Contradiction. Right.
* It uses 28.2 (with 5.2) for one strategy in V and the dense sets of N, and nothing about N'-genericity.

## 2. 36.2
### 2.1 27.1, on which it rests, with the repair [C30] 7.1: CORRECT
I went through the proof again. For late n a node of x_n with number <= B is one of finitely many nodes: nodes not on x have closed cones that miss x, so x_n does not pass through them; nodes on x at levels >= a = sup a_n are not on x_n, as x_n leaves x at a_n < a. So the nodes of x_n with number <= B are those of x|a. The limit x is in L(D), as infinitely many y_n are different (their values at x tend to infinity). Right.
### 2.2 The theorem: CORRECT AFTER REPAIR
*Gap.* "P good at every w in L(D), w a chain of nodes of N[G]" is a sentence for N+, and some P has the property. But P is a set of nodes of N[G], so of names. If s appears at the stage n, the model V_m[r|N+] knows the coding generics only up to n. It cannot say at which level a node named by a later generic leaves w.
*Repair (PROVED HERE).* For each coding stage c in N take a strategy T_c. It answers, for the set Z_c of the nodes of N[G_c], with a finite set P of names in N[G_c] of nodes of Z_c, each with a point of D above it, such that P has r different values > m at every w in L_c(D), the set of the chains of Z_c that are limits of D in the sense of 27.1. 27.1 gives such P for Z_c, since D may lie in an extension, and "at every w" is a sentence of N+[G], absolute for V[G] by elementarity. There are countably many T_c, all in V. Now let s appear at the stage n, and let c be the first coding stage of N at or after n. The w|b, b < |w|, are in V_n n N[G], so in N[G_c], and w is in L_c(D). The trace of G_c on N is determined by coding stages of N below n and by r|N; so V_m[r|N+] evaluates the names in P and the values at w. True options have r different values at w. 27.3 applies. If there is no such c, all coding stages of N lie below n; use one more strategy, for the set Z of all nodes of N[G]. Its answers are names in N, and V_m[r|N+] evaluates them. QED
* *All s|b, b >= |w|, are outside N+[G]:* otherwise w = (s|b) restricted to |w| would be in it, as |w| <= d is in N+. Right.
* *w a limit of D in L(D)* requires infinitely many points of D that do not extend w; this is part of the definition of L(D) and has to be checked in applications.
### 2.3 HS: a counterexample is tame: CORRECT
Checked with D = {y_v : v < d}, which is in N+ but not in N[G]. A neighbourhood O of w_u is given by finitely many nodes of N[G]; {v : y_v in O} is in N[G] and contains u >= d, so it is uncountable and has infinitely many members below d. Different y_v, y_{v'} with v, v' < d differ below d, so at most one of them extends w_u. So w_u is in L(D). If w_u is outside N+[G], the theorem at all s = y_u|b, b >= |w_u|, puts y_u into cl D, against left separation. So w_u is in N+[G] for all u >= N+ n omega1; for smaller u this is clear, so the set {w_u : u < omega1} is countable. The condition q depends on N; the statement for each N follows since such q are dense. Right.

## 3. 36.1, (L) is false for all legal strategies: CORRECT
* *(a).* The set of all dense subsets of Q n N in V' is in N'. If G n N missed one of them, N'[G] would contain one that is missed, and N'[G] n V' = N'. So G n N is generic over V' for a countable atomless poset (incompatibility in Q n N and in Q is the same, by elementarity), which adds a Cohen real. Right.
* *(b).* The same step gives all legal strategies of V', as "legal strategy on Q n N" is defined from Q, N, Y, the tower. k_i exists for i in Y by (ii); d is countable, so bounding applies to i -> k_i. If A_i n free(q') were infinite, one value 1 above h(i) would be a finite extension of q' that contradicts q'. Then q' is 0 at almost all points of A_i, i in Y n d. Existence of l: f is in N, so some B_e, e < d, is almost contained in free(f), and A_l is almost contained in B_e for l >= e. A_l is almost disjoint from the finitely many A_i, i in F, so z exists. The answer has its only new point above K and no new 1 on A_i, i in F: legal by [C26] 1.2 (a), (b). It is in N, and incompatible with q'. T is defined in V' from q'. Right.
* It is necessary that Y n d is unbounded in d; for bounded Y the poset is trivial at the relevant places. The restriction is stated.
* What it does *not* show, as the text says: nothing about the special strategies T_w.

## 4. 36.4
The reduction (28.2 inside N+, then an N+-generic condition below) is right if the countable set of the w is contained in a set of N+ that is known before the condition is chosen. The remark that (L) for the T_w is as strong as the theorem is a heuristic, not a proof of anything; I found nothing false in it.

## 5. What 37 rests on
### 5.1 27.3, 28.3, 32
* **27.3: CORRECT.** At limits the common values c_b do not depend on the option, and m < c_b <= e_s(b) makes C infinite. The points above a node u of P have the value of u at all s above w.
* **28.3 for the posets against partitions: CORRECT.** `FinitelyDecisive` (statement read) allows external sets D_n contained in N and dense there. Take D_n = the answers of T to positions of index >= n; it is dense, as there are infinitely many positions below each condition.
* **32: CORRECT AFTER REPAIR**, as in [C33] 2.2 (the errors of old values are carried along as processes). The rest I checked again: for j >= k_0 one has h^k(j) <= h*(j) <= g(j), and for m <= j < k_0 h^k(j) <= H(j) <= g(j), so one m serves for all n. So d = aleph1, and (U) holds at all stages.
### 5.2 28.2: CORRECT AFTER REPAIR
*Limits:* one s at each a_n, chosen in V[G_{a_n}]; the next tail is the tail of the answer. All branches of an answer are served, so the generic choice of the branch at later stages does no harm. Each T is taken up infinitely often. Random parts stay full, so the result is a condition. Right.
*Stage c, poset where every stronger condition is legal:* for x in N[G_c] with name x' the rule s -> T(s followed by x')|c is a strategy on P_c in V. G_c follows it at infinitely many s; the errors at c have a finite sum, so some s has an error below a number given for x. Right.
*Stage c = Z_Y (PROVED HERE, on top of [C33] 4.4).* Let T answer (f,K,F) at Z_Y for all finite F contained in omega1, with r and eps functions of the position without its sets F, and with the bound H*(s;f,K,F) of the gap of the answer, as in [C33] 4.4. Let N' in V be countable elementary with N, T, H*, the tower in it, h = N' n omega1. For given names f in N, finite F contained in h and L < omega define a strategy on P_c: to s it assigns the least K = K(s) > L, index of s, number of F, with next(B_h,K) > H*(s;f,K,F). K exists by (U), since for fixed s in N the function K -> H*(s;f,K,F) is in N'. The answer is T(s followed by (f,K(s),F))|c. These are countably many strategies *in V*; include them. G_c follows each, so in V[G_c] there are, for the f_k, F_k, L_k reached in the construction of [C26] 1.3, infinitely many s with a true answer below c, and one of small error; use its K(s) as K_k. The step of [C26] 1.3 needs just next(B_h,K_k) > H* and K_k large. So one h in V serves at all stages c, and the positions that can be followed have sets F contained in h with number below K; for a given position without its sets F there are finitely many, so the sums converge. QED
Y is known in V[G_c], and q may depend on it above d0; the list does not depend on q. This removes the difficulty of [C26] 2.3.

## 6. 37.1-37.4
### 6.1 37.1: CORRECT
The value of u at x, if it is <= M, depends on the nodes of F_M on x and the sides at them. A node of F_{M_0} on x_n above the level a_n leaves x at a_n, so it determines a_n; the a_n increase strictly, so late x_n pass through no such node. Values at x|a, not at x, are used. Right.
### 6.2 37.2: CORRECT AFTER REPAIR
*(b):* right. t in E n N[G] on z_u is a proper restriction of w_u, since restrictions above w_u are outside N[G]; and w_u in V[G_c] gives t in V[G_c].
*(a):* right for G generic over V: if w' is in N[G] but not in N[G_c], it is outside V[G_c], as N[G] n V[G_c] = N[G_c].
**Hypothesis (H), in place of the one about N alone:** *p forces that for every countable elementary submodel M with the names in it and every u >= M n omega1 the point z_u has a first restriction outside M, and infinitely many points of D (or y_v, v < M n omega1) not extending it converge to it.* The proofs in 37.3 give this for every M.
**Lemma U (PROVED HERE).** *Let G' be any filter generic for N with p in G', c a coding stage in N, Z = the nodes of N[G'_c]. For all r, m there are P, M such that S(P,M) holds in N[G'].*
*Proof.* Suppose not. Take M_0, M_1, ..., increasing, each a countable elementary submodel in the sense of N[G'] and a member of N[G'], with union N[G']; the sequence is not in N[G']. Let E_n be the nodes of M_n outside the stage c. Let P_n increase through all candidates. As S(P_n,n) fails with E_n, there is u_n >= M_n n omega1 in N such that P_n is not (r,m,n)-good at z_n := z_{u_n}, and z_n is above no member of E_n. Let w_n be the first restriction of z_n outside M_n; its proper restrictions are in Z. Let the chains of Z given by the z_n converge to x (subsequence), and O_0, O_1, ... be a base at x, decreasing. O_k is given by finitely many nodes, so it is in M_n for late n; we may assume z_n in O_k and O_k in M_n for k <= n.
*z_n above x for infinitely many n.* Then x is not in N[G']: otherwise it is outside the stage c, so in E_n for late n. So at most one point of D extends x. O_k contains z_n, so by (H) infinitely many points of D. So x is in L(D), some (P,M) is good at x by 37.1, hence at z_n for late n. Contradiction.
*Otherwise* let a_n = Delta(z_n,x); as in 27.1 e(x|a_n) tends to infinity, and we may assume that a_n increases strictly to some a. *There is y_n in D n O_n with Delta(y_n,x) <= a_n.* If a_n < |w_n|, then x|a_n = z_n|a_n is in M_n. The nodes on w_n in M_n of number <= e(x|a_n) are finitely many and define a neighbourhood of w_n. By (H) take y_n in it and in O_n, not extending w_n. Were Delta(y_n,z_n) = a_n, y_n would be wrong at z_n|a_n, a node used in the neighbourhood. So Delta(y_n,z_n) is < a_n or > a_n, and Delta(y_n,x) <= a_n. If a_n >= |w_n|, take y_n in O_n by (H), not extending w_n; then Delta(y_n,x) < |w_n| <= a_n.
So y_n -> x, and the values of the y_n at x|a are at least those at x and tend to infinity. Choose r of them with different values > m, all <= M_0. As in 37.1, for late n the nodes of F_{M_0} on z_n are those on x|a, so (P_n,n) is good at z_n. Contradiction. QED
*Use.* The sentences S(P,M) form a countable set with parameters in N. By Lemma U one is true for each filter generic for N, so also for the coupled filters of [C26] 1.2; 20.3 (11.4 for one branch) gives answers for all branches at once, legal for K, F, with error below eps_s. No infimum is needed, and 34.2 is not used.
### 6.3 37.3: CORRECT
* *One list for all s above w.* c depends on the stage of w only. Each s|b, b >= |w|, appears at n or later, has its coordinate outside N, and its real is random over V_m[r|N], which contains s|b, the earlier r_{s|b'}, the trace of G_c on N (its coding stages are below n), and the list. No null set common to all s is needed; each r_s avoids its own. If N has no coding stage from n on, D is in V_n[r|N] and is split. Right.
* *HS.* (H) for D = {y_v : v < M n omega1}: [C25] 4.1 (`property-B-check-25.md`); at most one y_v, v in M, extends the first restriction, since members of M differ at a level of M. Right.
* *(CC), pointwise.* D is contained in M, so again at most one point extends w. Right.
* *CC_K, the case t_d in M\*.* The proper restrictions of t_d are in V[G_j], so in M\*, and N[G] n M\* = K_{N n omega1} is contained in K_d. So t_d is outside N[G], and the first restriction v of x_d outside N[G] lies on t_d. The nodes on v are nodes on t_d, so v is a limit of D. Enumerate the uncountable set of the d increasingly to get a sequence as in 37.2; (H) holds in the same way for each M. If t_d is not in V[G_j], all nodes from t_d on have reals over models with D. Right.
* *T5.* [C25] 4.2 uses of N[G] only: C and E are contained in it, its points differ at its levels, and CC(C), CC(E). So K_d serves. H and L need not be in K_d. Right.
### 6.4 37.4, row 11 Q T: CORRECT, given the above
X is an infinite HS, T5 compactum without nontrivial convergent sequences, so A, B and SA fail. d = aleph1 by 32, so b = s = cov(M) = aleph1; non(M) = c = 2^aleph1 = aleph2; a Q-set by Z_Y; no partition by bookkeeping. *Souslin tree:* 21.1 needs that V[t*] computes the same P_a and that 11.4 holds there. The thin trees are defined from reals and the given family, and `thinPoset_finitelyDecisive` holds in V[t*] for the same family. The strategies "answer in E_t" are countably many. Right.

## 7. Verdicts and value
| Item | Verdict |
|---|---|
| 36.1 (a), (b) | CORRECT |
| 27.1 with [C30] 7.1 | CORRECT |
| 36.2, theorem | CORRECT AFTER REPAIR (2.2) |
| 36.2, HS counterexamples are tame | CORRECT, given 2.2 |
| 36.3 | CORRECT (r_w: 1.1; u = 0: 1.2) |
| 36.4 | no error found; not a proof |
| 27.3, 28.3 | CORRECT |
| 28.2; 32 | CORRECT AFTER REPAIR (5.2 with [C33] 4.4; [C33] 2.2) |
| 37.1, 37.3, 37.4 | CORRECT, given 6.2 |
| 37.2 | CORRECT AFTER REPAIR (Lemma U) |

*Entered* in `values-B.yaml`, `checked: true`: `measured-supports-11-Q-T`, with ~A, ~B, ~SA. Test with `tools/universe_rows.py`, levels checked and paper, scratch copy and real files: no contradiction.
*Not refereed, by instruction:* 37.5, 37.6 (cell 9). One remark for later: in 37.5, at limits, each Psi'^n is in V_b, but the sequence of them is chosen in the extension, so "p' in V_b" is not proved.

Session: start 06:26:55 UTC, 23 December 2026.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
