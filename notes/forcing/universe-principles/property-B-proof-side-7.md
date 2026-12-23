# Property B, proof side, seventh file: J with b > aleph1 and with a Q-set, beside the promise poset

Labels: PROVED HERE = my proof, no second reader; READ (where); LEAN = statement read in the library, not its proof unless said; MEMORY; LEAD = not proved.
P is the poset with promises of `colouring-kept-notebook.md`, Q = P(omega)/fin, R the library's totally proper poset against Souslin trees, S = {a < omega2 : cf a = omega1}. "CS" = countable supports, "FS" = finite supports.

## 0. Results, errors first
1. **Error in the question, which comes from my wording in `property-B-check-10.md` 5.6.** E => J is a rule (LEAN, `E_imp_J`). So in the six rows with E and b > aleph1 it is not J that is missing, it is **E**: a model of that kind has to be shown to lie in the row at all. J by another way does not show E. **None of the six rows is obtained here** (section 5).
2. "P keeps inseparable steps" is true and trivial for one step: Q, P and R add no reals (`Inseparable.of_no_new`, LEAN). **The difficulty is the limit stages**: the library's models with IP use finite supports, and P needs countable supports. I do not prove that IP itself passes CS limits. A weaker statement does, and it gives J (Theorem 2.3).
3. **PROVED HERE: FP, SA, J and B hold together in three exact rows with a Q-set and without Souslin trees:** cell 1 Q, cell 5 Q, and the row t > aleph1 without MA(aleph1). All have c = 2^aleph1 = aleph2. (Section 4.)
4. Cells 3 Q, 7 Q and 8 Q: J is kept, FP is obtained, **but the invariant of the cell (b, s or non(M) = aleph1) is not proved to survive CS limits beside Q-set posets**. Exact stop in 4.5.
5. The other 11 Q rows (4, 9, 10, 11, 11P, 12, 12P, 2, 2B, 6, 6B): not reached. Coding posets do not have the property used here. In MA(aleph1), the 18th row, B is recorded already.
6. A remark in `j-and-t.md` section 1 ("sigma-centredness alone is not enough") is too pessimistic: over CH it is enough, see 3.2.

## 1. Limits: one parameter at a time
**1.1 Setting.** E is a closed subset of omega^omega. A *test* x is given by open sets O_k(x), k < omega, of omega^omega. x is *good* for a set H of reals if each W in H n E lies in O_k(x) for all k. E is coded in the countable elementary submodels N below; x need not be in N.
A proper poset Z *keeps x-goodness* if for all countable elementary N containing Z and E, all x of the given kind which are good for N, and all p in Z n N, some N-generic q <= p forces x to be good for N[G].

**1.2 Theorem (PROVED HERE).** *Let P_b be a CS iteration of proper posets, each forced to keep goodness, a <= b in N, q_0 in P_a N-generic, q_0 forcing that x is good for N[G_a], p a P_a-name, q_0 forcing p in P_b n N and p|a in G_a. Then some N-generic q in P_b, q|a = q_0, forces p in G_b and x good for N[G_b].*
*Proof.* Induction on b. *b = c+1:* the claim for c, then the hypothesis on the c-th poset in V[G_c], for N[G_c] and p(c).
*b limit:* take a = a_0 < a_1 < ... in N, cofinal in sup(N n b). List the dense sets D_n of P_b in N, and the pairs (W_n,k_n), W_n in N a P_b-name of a member of E, k_n < omega. Construct q_n in P_{a_n}, q_{n+1}|a_n = q_n, N-generic, forcing goodness for N[G_{a_n}], and P_{a_n}-names p_n of members of P_b n N, decreasing, p_n|a_n in G_{a_n}.
Step: work in V[G_{a_n}]. There is p' <= p_n in D_n n N with p'|a_n in G_{a_n}. In N[G_{a_n}] choose p' = r_0 >= r_1 >= ... in P_b, r_l|a_n in G_{a_n}, r_l deciding W_n|l. Let W* be the union of the decided values. Each W*|l extends to a member of E, since r_l forces this and E is closed (absoluteness of a tree without end nodes). So W* is in E, and in N[G_{a_n}]. As x is good for that model, W* is in O_{k_n}(x). This set is open, so [W*|l] is contained in it for some l. Put p_{n+1} = r_l. It forces W_n in O_{k_n}(x), and it is in N[G_{a_n}] n V = N. The claim for a_n, a_{n+1} gives q_{n+1} for p_{n+1}|a_{n+1}.
q = the union of the q_n, trivial elsewhere. As in the usual proof q forces all p_n into G. So q is N-generic, and each W_n is in O_{k_n}(x). QED
*Remark.* The sequence (r_l) is in N[G_{a_n}], x is used only at the end to choose l. This is why x may be outside N, and why the iterands need not be definable. *One* x (or countably many) is treated; for uncountably many x at once the proof fails.

**1.3 The same for FS (PROVED HERE).** For ccc iterands and p in P_b, b of cofinality omega, p forcing W not in O_k(x): p is in some P_a, a in N, a < b. In V[G_a], p in G_a, form W* in N[G_a] as above from conditions r_l with r_l|a in G_a. [W*|l] is in O_k(x) for some l, and r_l is compatible with p. Contradiction. For cofinality omega1, sup(N n b) has cofinality omega, and reals of N[G_b] are in N[G_a] for some a in N n b. QED

**1.4 Tests used.**
| Name | E | O_k(x) |
|---|---|---|
| pair (a,b) of subsets of omega | 2^omega | {W : some i >= k is in a \ W or in b n W} |
| splitting set x | increasing functions (enumerations of infinite sets) | {W : some values >= k of W lie in x and some >= k outside x} |
| late member A of a sequence | the same | {W : some value >= k of W lies in A} |
| null G_delta set H = the intersection of open H_k | 2^omega | H_k |

A pair (a,b) is good for N iff no W in N has a \ W and b n W finite. Say then that no W in N *separates* it.

**1.5 Posets without new reals** keep every goodness: they give N[G] and N the same reals, for N-generic totally generic q. So do Q, P, R.

## 2. J from pairs
**2.1 Steps under CH (PROVED HERE; the library has it, LEAN `inseparableStepsIn_of_chIn`).** Let A be an increasing omega1-tower, CH. There is g with a < g(a) such that Y_a = A_{g(a)} \ A_a is inseparable: each W almost contains only countably many Y_a, or is almost disjoint from only countably many.
*Proof.* List the W_v, v < omega1. If for some a all A_b \ A_a, b > a, are almost contained in W_v, then all Y_c, c >= a, are, so none of these is almost disjoint from W_v; dually for "almost disjoint". Otherwise for each a there is b > a such that A_b \ A_a is neither, and larger b do as well. Choose g(a) above these b for the countably many v < a of the last kind. QED

**2.2** Choose c_v, v < omega1, with g(c_v) <= c_w for v < w, and a partition of omega1 into uncountable T_0, T_1. For N containing all this, d = N n omega1, and v in T_0, w in T_1, both >= d: *the pair (Y_{c_v}, Y_{c_w}) is good for N.* If W in N separated it, the set of the a with Y_a almost contained in W, a member of N, would have a member >= d, so it would be uncountable; the same for "almost disjoint". This contradicts 2.1.

**2.3 Theorem (PROVED HERE).** *Let V satisfy CH, and let P_{omega2} be a CS iteration of proper posets which keep goodness of pairs, with CH at all stages below omega2, and such that each set of aleph1 reals of the last model is in an earlier stage (for instance, by the aleph2-pic). Then J holds in the last model. The same with FS and ccc posets.*
*Proof.* If J fails there is an increasing omega1-tower A with gamma(A) completely normal (LEAN, `not_separableCompletelyNormalTightness_iff`). A is in some V[G_g]. There take g(.), (c_v), T_0, T_1 as in 2.1, 2.2. By the proof of `not_completelyNormalSpace_gammaN_of_steps` (READ) complete normality gives one W which almost contains Y_{c_v} for all v in T_0 and is almost disjoint from Y_{c_w} for all w in T_1; only the disjointness of the intervals is used, and this is absolute. Let p force this for a name W. Work in V[G_g], take N with all names in it, any v in T_0 and w in T_1 with v,w >= N n omega1. The pair is good for N. By 1.2 some q <= p forces that it is good for N[G], which contains W. Contradiction. QED
The two classes T_0, T_1 are fixed at stage g. For IP itself the uncountable sets would depend on W; then no pair can be named in advance, and I do not claim IP.

## 3. Iterands which keep pairs
**3.1 Lemma (PROVED HERE).** *Let Z be the union of Z_i, i < omega, each Z_i linked (any two members are compatible in Z). Then Z keeps goodness of pairs.* Z is ccc, so all conditions are generic.
*Proof.* (Z_i) is in N by elementarity. Let (a,b) be good for N, W in N a name, and suppose p forces a \ k in W and (b \ k) n W empty. p is in some Z_i. Let U = {n : some z in Z_i forces n in W}. U is in N. p itself shows that a \ k is in U. If n in b \ k were in U, by z in Z_i, then z and p are compatible, and a common extension forces n in W and not in W. So U separates (a,b), against goodness. QED
*Examples:* Cohen, random, Hechler, Laver-Prikry and Mathias-Prikry posets, the avoiding posets of `HechlerQSet`, the finite posets which make a set of reals a Q-set, every sigma-centred poset.

**3.2 Is this too much?** `j-and-t.md` section 5 (READ) has a model where t > aleph1 and J fails, by an iteration in which sigma-centred posets are used. No conflict: there the posets Q_C (finite support products of the NSV poset P(A,C)) are used as well. Q_C is ccc and not sigma-linked; it adds countably many W such that each relevant pair is separated by one of them. Only *after* Q_C is P(A,C) sigma-centred. That P(A,C) is not sigma-centred under CH is also what that file says at its end. The remark in its section 1, that the poset needed to separate the two classes "may be sigma-centred", is wrong under the hypothesis (G) used there: by 3.1 it is not even sigma-linked. The models of cells 7 Q and 8 Q without J start from a universe with c = aleph2 in which A is already a sigma-centred NSV tower, so 2.1 is not available. MA(aleph1) may hold with or without J; it needs ccc posets which are not sigma-linked.
*By-product (LEAD, one thing to compare):* `CanjarIteration.Stage` has a clause `colour`, which gives a sigma-centred order. So by 1.3 and 3.1 J should hold in the *recorded* models `realised_qset_largeSplitting_*` of cell 3 Q, if all their other iterands add no reals. `j-and-t.md` has it only for a variant.

**3.3 Lemma (PROVED HERE): pure decision.** *Let Z have a relation <=_0 of pure extension in N such that each statement about "m in W" is decided by a pure extension of p. If (a,b) is good for N, W in N a name, k < omega and p in Z n N, then some pure extension p' in N of p forces W in O_k(a,b).*
*Proof.* Let W' = {m : no pure extension of p forces m not in W}. W' is in N. By goodness there is i >= k in a \ W' or in b n W'. In the first case a pure extension forces i not in W. In the second a pure extension decides "i in W", and cannot force "not", so it forces i in W. It is found in N. QED
So posets with a fusion in which at each step finitely many parts are replaced by pure extensions keep pairs: the fusion is done with members of N, meets the dense sets of N in the usual way, and treats the countably many tasks (W,k). *Laver and Mathias forcing* have this (pure decision for finitely many values: MEMORY; for Laver the library has `Proper/LaverDecision.lean`, not read in detail). For *Sacks and Miller* forcing any extension of a part counts as pure.
For posets of finitely branching trees with norms it suffices that norms are 2-big: if the successors are divided into two parts, one part loses at most 1.
*What does not have it:* posets which code a set of reals, or uniformise a tower, by trees with norms. There the norm says that each finite set of requirements "value 0 here, value 1 there" is satisfied by some successor; the two halves "m in W" and "m not in W" may both be small. It must be so: the uniformising posets make J fail (UT => ~J).

## 4. Part (b): rows with a Q-set
**4.1 Frame.** V: CH, 2^aleph1 = aleph2, diamond on S. CS iteration of length omega2. At stages in S: Q * P for the guessed relation (`property-B-check-10.md` 2.5). At the other stages, by bookkeeping: R for the Souslin trees; the sigma-centred posets of the row, all of size aleph1 under CH. All have the pic (size aleph1 under CH; R: library; Q * P: Lemma 6 of the notebook, read in check 10). So aleph1, aleph2 are kept, CH holds below omega2, c = 2^aleph1 = aleph2. FP and SA hold by check 10; J by 2.3, 3.1 and 1.5; **B** by SA and J. No Souslin trees, by R. Each subset of aleph1, and each poset of size aleph1 of the last model, is in an earlier stage and is treated at a later one. "ccc" iterands are proper, so CS causes no problem.

**4.2 The row t > aleph1, not MA(aleph1), no Souslin trees.** Use *all* sigma-centred posets of size aleph1. For aleph1 dense sets each such poset of the last model, with its countable decomposition, occurs at a stage. So MA(aleph1) for sigma-centred posets holds, and t = p > aleph1 (published, MEMORY). There is a Q-set (LEAN: C => ~E).
*MA(aleph1) fails: cov(N) = aleph1.* Test: null G_delta sets H. For countable N some H in V contains all reals of N, so it is good for N.
*Lemma (PROVED HERE).* A sigma-centred Z keeps this goodness. Let y in N be a name of a real, p in Z_i, p forcing y not in H_k. For each l some s in 2^l is such that no member of Z_i forces y|l to be different from s; otherwise finitely many members of Z_i, which have a common extension, would exclude all values. These s form an infinite tree in N, so it has a branch y_i in N. y_i is in H, so [y_i|l] is in H_k for some l, and p forces y|l different from y_i|l. Contradiction. QED
By 1.2 every real of the last model is in one of the aleph1 null sets H of V. So MA(aleph1) fails. **Row:** ~BN ~X ~D C Hu Me R M ~E ~Z ~Co O ~Pa.

**4.3 Cell 1 Q: t = aleph1 < s, b, cov(M).** Iterands: those of the library's model (`Forcing/TowerQSet`, READ: descriptions and statements): Hechler, the avoiding posets for a fixed set X of aleph1 reals, Laver-Prikry posets L(U); all are sigma-centred.
*The tower.* Let (T_v), v < omega1, be a tower in V and A_v the complement of T_v, increasing modulo finite sets. *Claim: at each stage each infinite b meets some A_v in an infinite set.* Since the A_v increase, all later A_w do as well, so this gives: for each N the set A_d, d = N n omega1, is good for N ("late member" in 1.4). Conversely, goodness of A_d for N[G], forced by some q <= p for each p and name b, gives the claim. This equivalence is what makes the step usable again after a CS limit.
Limits: 1.2. Hechler and avoiding posets: for a name in N there are countably many sets in N such that each set which meets the infinite ones among them in infinite sets meets the named set in an infinite set (LEAN, `Avoid.exists_test_sets`, statement read; it is for one set a, as needed). L(U): the ultrafilter U is chosen at the stage, under CH, good for the increasing sequence, which is narrow there (LEAN `Tower.robust_dual`). Q, P, R: no new reals.
So t = aleph1. The rest is as in the library: L(U) adds a set not split by the earlier model, s > aleph1; Hechler reals give b > aleph1 and, as they add Cohen reals, cov(M) > aleph1; X becomes a Q-set. **Row:** ~BN ~X ~D ~C Hu Me R M ~E ~Z ~Co O ~Pa.

**4.4 Cell 5 Q: s = aleph1 < b, cov(M).** Iterands: Hechler and the avoiding posets (`Forcing/HechlerQSet`). Test: splitting sets. For N countable some x in V splits all infinite sets of N. The iterands keep goodness of x: apply `exists_test_sets` to x and to its complement; the test sets are in N, so x and its complement meet the infinite ones in infinite sets. By 1.2 each infinite set of the last model is split by one of the aleph1 reals of V. So s = aleph1, and t = aleph1. The rest as in 4.3. The library's posets with countable traces, used there against Souslin trees, are replaced by R. **Row:** ~BN ~X D ~C Hu Me R M ~E ~Z ~Co O ~Pa.

**4.5 Cells 3 Q, 7 Q, 8 Q: exact stop.** All real-adding iterands of the variants in `j-and-t.md` are sigma-linked, so J is kept, and FP and B hold in the last model. But the row needs b = aleph1 (3), s = b = aleph1 (7), non(M) = aleph1 (8). The finite posets for a Q-set have conditions with finitely many points y of X as negative requirements. The library therefore keeps a statement with labels: *one* x (or one function) works for *all* y in Z, Z uncountable (`QSetIteration/Escape.lean`; `CanjarQSet/Stage.lean`, `Keep`: "there is r such that for all y in Z ..."; READ). In the limit step of 1.2 the condition r_l depends on y; it serves a neighbourhood of y. One decreasing sequence has to serve all y in X. The avoiding posets need no labels, but they add dominating reals, so they cannot be used in 3, 7, 8.
*LEAD.* One has to choose from countably many open covers, one after another, one set each, such that these cover X: this is the game form of Rothberger's property for the finite powers of X (equivalent to the property, Pawlikowski, MEMORY). If the finite powers of X have this property at all stages, the limit step goes through for non(M). That this property of X survives the iteration is not proved.

**4.6 Rows with coding posets** (4, 9, 10, 11, 11P, 12, 12P, 2B, 6B with Q): the iterands which make the Q-set are not covered by 3.3. It would be enough that the pairs of 2.2 are kept by the posets which code subsets of X only; in the recorded models without J the same kind of poset is applied to the tower itself. Not attempted in detail. Cells 2 Q and 6 Q have no recorded model at all.

## 5. Part (a): the six rows with E and b > aleph1
Cells 1, 5, 2B, 6B, 2, 6 in the plain column. What 2.3 and 3.3 give: *in the CS iteration of Laver (or Mathias, or Hechler) forcing with Q * P and R, the statements FP, SA, J, B and b > aleph1 hold.* The model lies in the plain or in the Q column. **To name the plain row one needs "no uncountable Q-set".**
*Attempts.*
1. *The pair (A,W) of check 10 with 3.1:* p in Z_i forces x_v in a closed set C which is forced to miss W. The set of the x for which no member of Z_i excludes a neighbourhood is closed, in N, and contains x_v, but it may meet W, as different conditions of Z_i are not used for x in W. Stop. For Laver forcing the same stop is in `property-B-proof-side-3.md` 4.1 (READ).
2. *Analytic, or arbitrary, sets of N instead of closed ones:* with arbitrary subsets of X in N the statement is false at the start, since A is one of them; the analytic version stops at limits (same place, READ).
3. *A pair of points x_v, x_w, v in A, w not in A, as a test:* two different points are always separated by a set in N, so no pair is good. This is where Q-sets differ from towers.
4. *Two of the aleph2 many subsets A, A' of X in one stage with isomorphic models:* names of codes for A and A' use different coordinates of the iteration, and the pic does not make the generic objects at different coordinates equal. If it did, no model with coding posets could exist. Stop.
So E stays open in these models. In 2B and 6B Borel's conjecture would have to be proved for the new iteration too.
*Rows 1 and 5:* the Q column is reached by 4.3 and 4.4, the plain column is not. In cell 1 plain B is recorded already from other hypotheses (`coherent-tree-B`).

## 6. List of exact rows with FP and J, hence SA and B (all with ~BN, ~X, O)
| Rows | Source |
|---|---|
| plain 3, 4, 7, 8, 9, 10, 11, 11P, 12, 12P | `property-B-check-10.md`, section 5 |
| 1 Q; 5 Q; t > aleph1 without MA(aleph1) | here, 4.2-4.4, no second reader |

Thirteen rows. Checked with the clauses of `tools/universe_rows.py` (level paper): SA and J are consistent with the three new rows, B follows, UT and NM are false there, and none of the three has a recorded value of B. Nothing entered in a values file: no second reader.

## 7. What to check first
1. 1.2: that W* is in N[G_{a_n}] and x is used only for the choice of l. 2. 3.1 against `j-and-t.md` section 5. 3. 4.3: the equivalence for increasing sequences. 4. That the FP stages do not disturb the bookkeeping for X: the avoiding poset is defined in the current model from the codes of X and a subset of X.
*For Lean:* the finite-support framework `Book` does not apply; the CS framework of the notebook does. 1.2 with the tests of 1.4 is one theorem.

## 8. Log (`date`, 23 December 2026, UTC)
| Work | Times |
|---|---|
| start; reading the definitions of IP and the posets | 03:33:05 |
| (a) and (b) together: 1.2, 2, 3, the attempts of section 5 (in thought); reading `j-and-t.md`, `HechlerQSet`, `TowerQSet` | up to 03:39:52 |
| rows with the tool, 4.2-4.5 | 03:41:23 - 03:41:39 |

The separate attempts have no times of their own: I did not run `date` between them. No build was run.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
