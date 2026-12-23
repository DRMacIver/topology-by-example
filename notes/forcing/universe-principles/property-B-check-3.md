# Property B: third check, of `property-B-proof-side-2.md`

Referee report, 23 December 2026. Numbers are those of the manuscript; "file 1" is `property-B-proof-side.md`, "check 2" is `property-B-check-2.md`.
A, B, J, SA as there. "V_g" is the model at stage g. FS, CS: finite, countable supports. Nothing here has been compiled in Lean, and the repairs below have had no second reader.

## 1. Verdicts, errors first

| Item | Verdict |
|---|---|
| **1.7, second statement** (the same in V_g[h], for every ccc or proper E in V_g) | **FALSE.** Counterexamples in 2.1, one for each kind of support |
| **1.8, "S(L_g) x E is ccc for each ccc E in V_g"**, and "the same in V_g[h_1], in the iteration E_1 = R_g" | **FALSE**, by the same examples |
| 1.7 and 1.8 without E, or with E in a model V_x, x < g | **CORRECT** (3.1, 3.2). This is what is needed after a change of the iteration |
| **1.6** (first R_g, then S(L_g)) | **Does not work as written**: S(L_g) need not be ccc after R_g. Repair: first S(L_g), then R_g |
| **1.1** (MA(aleph1), OCA(aleph1), c = aleph2, not A) | **CORRECT AFTER REPAIR** (3.3). No forcing theorem beyond FS iteration of ccc posets is used. B and J hold there too, by Lean rules |
| **1.2** (the same with SA) | **CORRECT AFTER REPAIR** (3.4). With the new order the poset of 6.2 of file 1 can no longer be used for SA; the poset of 1.15 can |
| 1.12 (a), (b) | CORRECT AFTER REPAIR (3.5) |
| **1.15** (MA(aleph1), OCA(aleph1), A, B) | **CORRECT**, relative to the aleph2-pic theorem. Details in 4 |
| **2.2.1 (b)** (a poset for a sequence without convergent subsequence) | **The proof is wrong** (2.2). The statement is CORRECT AFTER REPAIR, in three lines |
| 2.2.1 (a) | CORRECT, relative to Eisworth 2006 (section 5) |
| 2.1 (the universe of CH) | CORRECT, as a citation of Dow and Eisworth, Theorem 3 with 1.3 |
| **2.2** (cells 10 and 12P plain S) and **2.4** (cell 8 plain S) | **CORRECT AFTER REPAIR** of 2.2.1 (b), relative to Eisworth 2006 and the aleph2-pic theorem |
| **2.2.3** (no uncountable Q-set; Miller fusion; limit stages), and J there | **CORRECT** (section 6) |
| **3.1** | **CORRECT AFTER REPAIR** of 2.2.1 (b). The theorem of Judah and Repicky was found and read; its hypotheses hold (section 7) |
| 3.3; 1.16, collapse lemma; 3.2 | CORRECT (3.2 read once) |
| 1.14 | CORRECT |
| 2.3 (a), (e), 1.13, 3.4 | remarks and leads; **not certified**. In 2.3 (a), Borel's conjecture in cells 2B and 6B is not a "preservation theorem that is trivial for posets without new reals"; this needs an argument |

No item is left as a GAP. The answers to the author's questions (1) and (2) stand.

## 2. The errors

### 2.1 Lemma 1.7 is false for arbitrary E
**Where the proof breaks.** With E, the value v of a_n is decided by some (q,e') in N in the generic filter. The proof takes a determined r, whose evaluation e(w) misses v, and passes to r' <= r which puts v outside w. One needs that (r',e) is still compatible with (q,e').
Without E this is clear, since q is in P_{g_N} and r' agrees with r below g_N. With E, "e and e' are compatible in E" is a statement about V_g. A condition r_1 <= r may decide it, but r' need not be compatible with r_1.
The proposed remedy, "choose first r deciding also the value of the one a_n which misses e(w)", is circular: e(w) depends on r, and after r is strengthened e(w) can grow and meet a_n.

**Counterexample for countable supports.** Let cf g = omega1 and let L_g be countably compact in V_g (true for club many g if the bookkeeping is that of 1.9). K_g = L_g u {z_g} is a countably tight compactum of weight aleph1 (it is one by 1.7 without E, as in 1.9). Under CH let E be the poset of Dow and Eisworth for X = L_g and z_g.
It is totally proper and adds an uncountable W in L_g such that every countable subset of W is contained in a member of a given open cover; take the cover by the W_x (their Lemma 4.4). Let a_n be the n-th point of W, n < omega1. Every initial segment of (a_n) lies in one compact set. So the statement fails with k = 1.

**Counterexample for finite supports (self-contained).** The bookkeeping of 1.9 gives, in V_g for some g of cofinality omega1, a set Z = {x_v : v < omega1}, increasing and cofinal in g, such that the point x_v is y_h for a stage h with A_h = {x_u : u < v} for all v >= omega, and z is in the closure of {x_u : u < omega} at all stages:
take for x_v the first later stage which treats {x_u : u < v}; z stays in the closure by (P).
Let E consist of the finite subsets of Z. For t in E and x in t let O_t(x) be the intersection of the W_{x'} with x' in t, x' >= x, x in W_{x'}. Let t' <= t if t' contains t and each v in t' \ t which is below some member of t is in O_t(x), x the least member of t above v. This is transitive, by the argument in Step 5 of section 4 of file 1.
*E is ccc in V_g.* Let p force that (t_n), n < omega1, is an antichain. By a Delta-system t_n = s u a_n with a_n above s, the a_n nonempty, of one size, increasing and pairwise disjoint. Let N, d, g_N, G be as in 1.7. Z n g_N is countable, so choose n with a_n = {x^1 < ... < x^k} above g_N.
O = O_{t_n}(x^1) is an open set containing x^1, so W_{x^1} \ O = c is compact, open and contained in L_{x^1}. Take a determined r in G which decides a_n and c and forces W_{x^1} \ c in O. Let ((a_i,u_i),S) be the last part of r(x^1), and T = S u c u U u_i, a compact open set of L_{x^1}.
By 1.7 without E there is m < d such that a_m misses e(T). By the Claim of 1.7, applied to T, there is r' <= r with the same part below g_N, forcing a_m to miss T; only coordinates in [g_N, x^1) are changed. The points of a_m are in A_{x^1}, since a_m is contained in Z n x^1.
So r'(x^1) can be extended by the points of a_m, with small disjoint neighbourhoods outside T. Now a_m is forced to be contained in W_{x^1} \ c, so in O. Hence t_m u t_n is a condition below t_m and t_n, a contradiction. QED
*E refutes 1.7 and 1.8.* As E is ccc, some condition forces the union Y of the generic filter to be uncountable. For x in Y take t in the filter containing x and let v be the predecessor of x in t. All points of Y between v and x are in W_x. By descent Y n (x+1) is covered by finitely many W_{x'}. So Y is in no compact set, but each countable subset of it is. This contradicts 1.7 with k = 1.
If S(L_g) x E were ccc, then omega1 would be preserved, L_g would be special and 1.5 (a) would give a countable subset of Y in no compact set, a contradiction. QED
The analogy is a Souslin tree T: the specialising poset and T are ccc, and the product is not.

**Consequence.** The iteration of 1.6 allows R_g = E. Then S(L_g) is not ccc after R_g, and in V_g[R_g] the space K_g is not countably tight. So the proofs of 1.1 and 1.2 fail as written. The theorems do not; see 3.

### 2.2 Section 2.2.1 (b): the limit z is never in V
The claim is that L \ {z} is countably compact in V[U], where z is the U-limit of d. The proof says: a sequence (y_n) in L \ {z} converging to z is in V, as Q is countably closed. But a point of K(F) is a function on F and |F| = aleph1. Q is only countably closed, so y_n, computed in V[U], need not be in V; z itself is not in V, by the author's own argument.
**The statement is wrong in general.** Let M be a countably tight compactum and (s_m) a sequence in M without convergent subsequence. K = M x (omega+1) is countably tight, and an enumeration d of {(s_m,n) : n < m} has no convergent subsequence. If U contains the set of the indices of the points (s_m, m-1), then z = (w,omega), w the limit of the s_m along the image of U.
The points (w,n) are in L \ {z} and converge to z. So L \ {z} is not countably compact. (The case "K is no longer countably tight in V[U]", in which the author stops, is not excluded for each M; but nothing in his argument uses it.)
**Repair.** The ultrafilter is not needed.
**Lemma R.** *Assume CH. Let D be the range of a sequence d without convergent subsequence in a compactum K. Then |cl D| >= 2^{aleph1}, and there is a countably compact X with D in X in cl D, |X| = aleph1, X not closed.*
*Proof.* Choose infinite b_s in omega for s in 2^{<omega1}, almost decreasing along branches, such that b_{s0}' and b_{s1}' are disjoint: b_s' has two points; take neighbourhoods with disjoint closures. At countable limits take pseudointersections. For x in 2^{omega1} the intersection of the b'_{x|a} is not empty by compactness, and these sets are disjoint for different x. So |cl D| >= 2^{aleph1} > c.
Close D in omega1 steps under one accumulation point for each countable infinite subset. The result X has size at most c = aleph1 < |cl D|, so it is not all of cl D. As D is dense in cl D, X is not closed. QED
So 2.2.1 (b) follows from (a), applied in V to X and any z in cl D \ X. (This is the theorem of Ismail and Nyikos used by Dow and Eisworth in 1.3.) In particular a reflected counterexample to SA is a reflected counterexample of the kind treated for A.

## 3. Repairs for section 1

### 3.1 The correct form of 1.7
**Lemma T.** *Let cf g = omega1 [or let L_g be special]. Let E be the one-point poset, or a poset in V_x for some x < g such that P_g * E is ccc (FS) or proper (CS). In V_g[h], h E-generic: if (a_n), n < omega1, are pairwise disjoint nonempty subsets of L_g with at most k elements, some d < omega1 is such that no compact subset of L_g meets all a_n, n < d.*
*Proof.* (i) is as in the manuscript; indices: given that for each d some w_d meets all a_m, m < d, choose recursively d_i above all earlier indices and m_i >= d_i with a_{m_i} disjoint from w_{d_i}. For i < j the set w_{d_j} meets a_{m_i}. If the colours of the pairs (y,w_{d_i}), y in a_{m_i}, agree for i < j (listed in order), no point of a_{m_i} is in w_{d_j}, a contradiction.
(ii) Let N contain x, E and the names, (p',e) an (N, P_g * E)-generic condition in the filter, d = N n omega1, g_N = sup(N n g); so x < g_N. Let (r,e_0) in the filter, r determined for w, force "w meets all a_n, n < d". Put e(w) as in the manuscript; it depends on r only, and on G|g_N.
Let n < d. By genericity a_n is decided, with value v, by some (q,e') in N in the filter. q is in P_{g_N}, as supports of conditions in N are contained in N (finite or countable). In E the members e_0 and e' of h have a common extension e'' in h. **E and its order are in V_{g_N}**, so this fact does not depend on coordinates from g_N on.
If v missed e(w), take r' <= r from the Claim, with r'|g_N = r|g_N. Work over V[G_{g_N}], which contains q. Then (r',e'') is a condition below (r,e_0) and (q,e'), and forces a_n = v to miss w, a contradiction.
So all a_n, n < d, meet e(w), which is contained in L_b for some b in N n g. The end is as in the manuscript, with (i) for L_b in N[G*h]. QED
I checked in the Claim: determined conditions are dense (the largest undecided index decreases, and strengthening r|x does not undo decisions above x); adding W_v to S is allowed when v is in an old u_i or outside all of them; only the last parts of r(x) for x in the finite set H change; e(w) is compact open in L_{g_N}, and g_N is a limit, so b exists.

### 3.2 The correct form of 1.8
**Lemma S.** *Let cf g = omega1 and E be as in Lemma T. Then S(L_g) is ccc in V_g[h]; so S(L_g) x E is ccc in V_g if E is ccc there.* The author's proof is right with Lemma T: t_n(y) and t'_n(y) are finite sets of colours, disjoint in one condition, and constant after thinning; the sets D_m are countable; one m < d with a_m n D_n empty is found from Lemma T.

### 3.3 Theorem 1.1
**New order at stage g:** if cf g = omega1, first S(L_g), and take R_g trivial; at the other stages R_g; then B(L_g,A_g). Then:
* L_x is special in V_g for all x < g: successors and cofinality omega by 1.5 (b), (c); cofinality omega1 by the generic colouring. Later posets keep this, since compact open sets are given by finite expressions.
* All iterands are ccc of size at most aleph1. CH holds before omega2. Every ccc poset of size aleph1 of the last model is treated at a successor stage, and is ccc there. MA(aleph1) and OCA(aleph1) (5.4a of file 1) follow, and c = 2^aleph1 = aleph2.
* 1.9 uses 1.7 only for k = 1, in V_g, without E. I checked it: (P) also at limits and through R_h and S(L_h); countable compactness; the case |Y| = aleph1 (L_g special, g a successor); the case |Y| = aleph2 (pressing down on finitely many indices, then Lemma T, D in V_g).
So 1.1 holds. **B and J hold in this model by Lean rules** (Co, O1 => B; O1 => J). This already gives "MA(aleph1) + OCA(aleph1) + J + B does not imply A", with no published iteration theorem.
1.3-1.5 are correct. In 1.5 (b) take w' = W \ W_y, which is compact open and contained in L_g, and tag the colours by the four cases.

### 3.4 Theorem 1.2 (SA added)
With S(L_g) first, the diamond stage has a new problem: S(L_g) adds Cohen reals, and after a Cohen real d can have a convergent subsequence in K(F_g). So the poset of 6.2 of file 1, which needs a sequence without one, is not available in V_g[s]. Forcing with it before S(L_g) is what 2.1 forbids. **Lemma R solves this.**
At g of cofinality omega1 force with S(L_g); let s be generic. Let diamond give F_g with d without convergent subsequence in K(F_g) in V_g. In V_g the set cl D has at least 2^{aleph1} = aleph2 points, by the proof of Lemma R. They are still different points of K(F_g) in V_g[s], where c = aleph1 and aleph2 is preserved.
So in V_g[s] a countably compact X of size aleph1 with D in X in cl D is not closed, whether or not d has convergent subsequences there. K(F_g) is countably tight in V_g[s]: an uncountable free sequence there would persist and lift to K(F). Force with the poset of 1.15 for X and a z in cl D \ X. It is proper with the aleph2-pic and adds an uncountable free sequence to K(F_g), which lifts to K(F). So SA holds in V[G].
L_g was special before this poset, so it stays special, and B(L_g,A_g) follows. The rest of 1.11 is right, and 1.9 applies. B and J: as in 3.3. QED

### 3.5 Corollary 1.12
(a) S (the coherent tree) is in V_0, so Lemmas T and S apply with E = S. Use the order of 3.4. For the poset of 1.15 one needs its version with E = S: replace V by V[h] in the proof of (D), h S-generic. S adds no countable sets, so Q is still countably closed, X is still countably compact, the countable sets found are in V, and K is countably tight in V[h] by the hypothesis of 6.2. (D_E) and the main lemma are then those of 6.2.
So SA_E holds in V[G]. After S, B holds as in 6.2 (2) of file 1, and not A as the author says: D is in V_g because S adds no countable sets.
(b) The posets E_i of file 1, 5.2 are in the model after the first Cohen real. Lemmas T and S apply, with trivial R_g at cofinality omega1. No B is claimed there, and none follows.

## 4. Theorem 1.15
Correct. Reconstruction of the points where it could fail:
* *(D) for closed sets.* x is least with z in cl{y_v : v < x}, so x is a limit and z is in cl{y_v : u < v < x} for u < x. The closed sets cl_X{y_v : u < v < x} n p_u, u < x, decrease and have z in their closures. Q is countably closed, so some A in Q is below all p_u and is contained in cl{y_v : v < x}; and it forces all y_v, v < x, into H.
* *Poset.* In file 1, 6.2 replace b' by A in U. T(D) is a nonempty closed subset of X. Positive sets, main lemma, symmetry (S), properness and Step 6 go through: x_u is in A_{x_{u_i}}, whose closure misses W^+ of x_{u_i}, as W^+ is open.
* *aleph2-pic.* The parameters X, U, the enumerations (k_i), (A_i) and w are in the structure. The isomorphism fixes all countable ordinals below the common height, so it fixes the points k_i and sets A_i with index below the height. **Nothing outside the common part is claimed to be fixed**: the models in a condition are moved by h, and the condition q contains N_p and h[N_p] together. This is not the error of `normality-2.md`, Theorem 5.
* *Reflection.* "r is good for F" means that iterated limits exist for each coordinate f, so it is arithmetical in f and r. For club many g of cofinality omega1 all witnesses are found below g: (1), (2), (3) hold, and z_g is in V_g by the usual closure of names. X_g is countably compact in V_g by (3); (3) uses SA in V[G], which must be proved first (by 6.2, or by Lemma R).
* *Stages.* V_g satisfies CH for all g < omega2 by the aleph2-pic theorem, and F is a set of at most c = aleph2 reals, so diamond on cofinality omega1 in L guesses it.
* MA(aleph1) and OCA(aleph1) come from posets of size aleph1 at the other stages. B and J from Lean rules.
"SA + J + B + MA(aleph1) + OCA(aleph1) does not decide A" follows with 1.2. PFA models A, B, so there is no conflict with known rules.

**The iteration theorem.** Statement in Dow-Eisworth, 5.4, 5.5 (Shelah, *Proper and Improper Forcing*, VIII, 2.4 and 2.5, there cited by page) and Golshani, 1.4: for a CS iteration of proper posets with the aleph2-pic, initial segments of length < omega2 have it and keep CH, and at length omega2 the aleph2-c.c. holds if CH holds at the start. A proper poset of size aleph1 has it. I read these statements, not the book.
The library proves the chain condition for its own form `IsPicIn` (`csIter_hasAleph2CC`), where h is not assumed to be the identity on the common part; only the poset and its order are assumed fixed. All uses here satisfy the hypotheses. For Lean, the parameters named above must be coded into the poset. This has not been done.

## 5. Section 2.1, 2.2.1, 2.2.2
**What Dow and Eisworth prove, and what they quote.** Proved there: Theorem 1 (the first poset), Lemmas 4.4 and 4.5, Theorem 3 from the quoted facts. Quoted: that P[X,F] is proper and adds no countable sequences (Eisworth, Topology Appl. 153 (2006), sections 4-6 there), that it has the aleph2-pic under CH if |X| = aleph1 (Theorem 7.2 there), and for CH in the last model the iteration theorem of Eisworth and Nyikos (2005).
I could not obtain Eisworth 2006 and did not reconstruct its properness proof. I proved only its one-step lemma: *under CH, for a condition p and a dense open D in N, all points x outside a set missed by a member of the filter in N have the property that each neighbourhood of x contains [q] \ [p] for some q <= p in D n N.*
(Proof: otherwise list the countable sets [q] \ [p], q in D, in type omega1; for each a < omega1 choose x_a in the a-th member of a base of the filter with a neighbourhood O_a containing none of the first a sets. No countable set is large, so the promise x_a -> O_a on {x_a} can be added to p, and an extension in D contradicts it.) The passage to a lower bound of a generic sequence is the hard part, and there hereditary countable pi-character is used.
So 2.1, 2.2, 2.4 and 3.1 rest on that paper. **1.1, 1.2, 1.12, 1.15 do not**: they use the finite-condition poset, which has a complete proof in file 1 and here.

**2.2.1 (a).** Correct. Decide in V[U] whether K(F), computed there, is countably tight. If not, an uncountable free sequence persists. If it is, Shapirovskii's theorem gives hereditary countable pi-character, and the second poset applies. W has z in its closure, and each countable subset of W in any extension with the same omega1 is contained in an initial segment. So K(F) is not countably tight later, and K(F) for a larger F maps onto it.
**2.2.2.** Correct with Lemma R. In a CS iteration that adds reals only properness and the aleph2-pic of the iterands are needed; the special iteration theorem for no new reals is not. Cardinals:
* Cell 10: every iterand has the Laver property (LEAN for totally proper posets: `hasLaverProperty_of_totallyProper`), so cov(M) = aleph1; the ground reals stay nonmeagre, so non(M) = aleph1, hence s = b = aleph1; the Miller reals give d = aleph2.
* Cell 12P: totally proper posets preserve the closed partition (LEAN: `preservesLines_of_totallyProper`), as Sacks forcing and the tree poset do (LEAN), so the partition into aleph1 closed sets survives and d = aleph1; non(M) = aleph1 as before.
* c = 2^aleph1 = aleph2 over L. Souslin trees: each lives at an earlier stage and is destroyed by the tree poset.
**2.4 (cell 8).** Correct. If x is Cohen over N and c is Cohen over V, then x is Cohen over N[c]; so Cohen forcing keeps the ground reals nonmeagre in the strong sense, and non(M) = aleph1. cov(M) = d = aleph2 from the Cohen reals.

**Attempts to refute B in cells 10, 12P, 8.**
1. *All rules.* I ran the clauses of `tools/universe_rows.py` at level `paper` on each proposed set of values: all are consistent. They force ~LS, ~FG, ~Dia, ~DP there (section 8).
2. *LS* holds for iterations with an additive real c_t for each node which splits all sets with a support not containing t; its known models are FS iterations and measure algebras. It implies not A, so it must fail here; there is no direct contradiction with the cardinals.
3. *FG* (`property-B-2.md`, section 3) is the serious test: it gives not A and not B for CS iterations with the Laver property and nonmeagre ground reals. Its proof needs Borel iterands, each equivalent to its product with a two-atom algebra, so that P = P0 * (T x P') with P' not depending on T. The posets for K(F_g) are not Borel: they are defined from a guess F_g which uses the generic for T. The factorisation fails, so there is no contradiction. The space built in V_{omega1} from FG is countably tight, without convergent sequences, and is exactly what such a stage destroys.
4. *Diamond* fails as c > aleph1. The parametrised diamonds of Moore, Hrusak and Dzamonja need the same factorisation.
5. *b = aleph1* gives a compact S-space (K fails). It is countably tight, and nothing prevents it from being sequential. *D and not CH* give not I. Such a space has no point of countable pi-character, so it is not countably tight; no conflict with A.
6. *Dow's countably compact, countably tight nonsequential space* (b = c) is not compact, and b < c here.
7. *Isomorphisms of countable models.* Used only for the aleph2-chain condition. A is obtained by reflection to one stage, not by comparing names in two models.

## 6. Section 2.2.3
Correct. In detail:
* *Choice of A.* By CH list the closed sets C of V_g with C n X uncountable, and choose for the v-th one a point of C n X different from those put into A before; so A is uncountable and each such C meets W.
* (i) needs only that the enumeration (x_v) is one-to-one and in N. (ii) For an N-generic q one has N[G] n V = N, and all codes of closed sets are in V.
* (iii) E_p = {x : no q <= p forces a basic neighbourhood of x to miss C} is closed, in N, and misses W: if x is in W then x is forced not to be in the closed set C. So x_v is not in E_p. As O is in N, elementarity gives q in N. No property of A is used here, so CH is not needed in the later models.
* Names C with "C misses W" not forced: replace C by the empty set when it meets W.
* *(iv) Miller fusion.* Let t be a splitting node of the n-th front and s one of its infinitely many immediate successors in the tree. The part above s is a tree in N; replace it by a stronger tree in N n D_n which forces a neighbourhood of x_v to miss C_n. The union over s still splits infinitely at t, and the front is kept. The choices of the trees for all s are made outside N, which is harmless.
  In the end every branch passes through some s of the n-th front, so q forces a member of D_n n N into the filter and x_v outside C_n. Sacks forcing is the same with finite fronts. A stem above s may be lengthened in both posets.
* *(v) Limits.* Apply (iii) in V[G_{x_n}] to the quotient and N[G_{x_n}], a countable elementary submodel for which (+) holds. This gives p_{n+1} <= p_n in N, in the n-th dense set, with p_{n+1}|x_n in the filter, forcing some O_n around x_v to miss C_n. The induction hypothesis extends q_n to q_{n+1} in P_{x_{n+1}}, forcing p_{n+1}|x_{n+1} into the filter. The union q forces all p_n into the filter, since their supports are in N n y. Cofinality omega and omega1 are treated in the same way. Successors: the assumption on the iterand in V_x, for N[G_x].
* *Cohen forcing* (2.4) and posets without new reals satisfy the one-step property.
* *End.* If {x_v : v in A} were a relative F_sigma set, take N containing the names and v in A with v >= N n omega1. Then x_v is in some C_k, which is in N[G] and misses W. Contradiction.
*Transfer of J.* E is equivalent to "no uncountable Q-set" (LEAN), E => J (LEAN), and A, J => B (LEAN). Nothing in the transfer depends on the iteration.
*Laver and Mathias:* the author is right to stop. (iii) would need pure extensions.

## 7. Theorem 3.1 and the theorem of Judah and Repicky
Source read in full: H. Judah, M. Repicky, *No random reals in countable support iterations*, Israel J. Math. 92 (1995), 349-359 (author's page).
**Theorem 3.** Let P_omega be the inverse limit of an iteration (P_n, Q_n : n < omega). If every P_n is proper and adds no E-dominating real, then P_omega adds none. **Corollary 4 (a):** the case of random reals over the ground model. **Theorem 5:** CS iterations of sigma-centred posets add no random reals; its successor step is Lemma 6.
*Hypotheses here.* The property is "no real is random over L", L the ground model: this is the property of P_n, not of the iterands, as in Theorem 3. For a limit y of cofinality omega choose x_n increasing to y; P_y is the inverse limit of the P_{x_n}, which are proper, with proper quotients. At uncountable cofinality no reals appear. So the theorem applies to 3.1.
Properness cannot be dropped, and two-step iterations are not covered by the theorem: the paper notes that "P adds none, and Q adds none over V[G]" is not enough in general and asks for a proper example. The author has separate arguments for successors, and they are right:
* *sigma-centred:* the tree of all s not excluded by a member of P_n is infinite, so z_n exists. Countably many null sets coded in L are covered, by properness, by a countable set in L of codes, so by one null G_delta set coded in L. The density argument is that of Lemma 6 of the paper.
* *posets without new reals:* trivial. *precaliber aleph1 (3.3):* correct; the centred set J is in V, so the point x is found in V by compactness.
So cov(N) = aleph1 and MA(aleph1) fails. t > aleph1 from sigma-centred posets of size aleph1, Souslin's hypothesis from the tree poset, A and SA from section 5 with Lemma R. **J is not claimed and is not known there**; so neither is B.

## 8. Records which may be entered as checked
Values are for the order BN X D C Hu Me R M E Z Co O Pa. They are all forced by the values proved and the rules (computed with the clauses of `tools/universe_rows.py`).

| Record | The 13 values | Further values | Relative to |
|---|---|---|---|
| R1 (3.3) | ~BN ~X ~D C Hu Me R M ~E ~Z Co O ~Pa | O1, C2, J, B, **~A** | nothing published: FS iteration only |
| R2 (3.4) | the same | O1, C2, J, B, SA, **~A** | aleph2-pic theorem |
| R3 (1.15) | the same | O1, C2, J, B, SA, **A** | aleph2-pic theorem |
| R4 (3.5 (a)), cell 1 plain S | ~BN ~X ~D ~C Hu Me R M E ~Z ~Co O ~Pa | C2, J, B, **~A** | aleph2-pic theorem |
| R5 (3.5 (b)) | ~BN ~X ~D C Hu Me R M ~E ~Z ~Co O ~Pa | O1, C2, J, **~A**; B not known | nothing published |
| R6 (3.1) | as R5 | C2, cov(N) = aleph1, SA, **A**; J and B not known | aleph2-pic; Eisworth 2006; Judah-Repicky |
| R7 (2.1), CH | BN X D ~C ~Hu ~Me ~R ~M E ~Z ~Co **O unknown** Pa | J, A, B | Dow-Eisworth, Theorem 3 (published) |
| R8 (2.2), cell 10 plain S | ~BN ~X D ~C ~Hu Me ~R ~M E ~Z ~Co O ~Pa | C2, J, A, SA, B, ~LS, ~FG | aleph2-pic; Eisworth 2006 |
| R9 (2.2), cell 12P plain S | ~BN ~X D ~C ~Hu ~Me ~R ~M E ~Z ~Co O Pa | C2, J, A, SA, B, ~FG | the same |
| R10 (2.4), cell 8 plain S | ~BN ~X D ~C ~Hu Me R ~M E ~Z ~Co O ~Pa | C2, J, A, SA, B, ~LS, ~FG | the same |

* **Enter as `kind: paper, checked: true`:** R3 and R7 as they stand; R8, R9, R10 with Lemma R in place of 2.2.1 (b); R6 likewise. Say in the source field on which publications each depends.
* **R1, R2, R4, R5 depend on repairs which I wrote and nobody has checked.** I recommend one short reading of 3.1-3.5 before they get `checked: true`. R1 and R5 need only 3.1-3.3.
* R7 must not be given a value of O.
* Refuted by these: B => C, Co, Hu, R, M, Me, K, L (R7, and R8 or R9 with c = aleph2); B => I (R8, R9, R10); B => ~E (R7); B => A (R1). A => C, Co, Hu, R, K, L, I also fail (R7, R8). No new rule.
* Do not enter: anything from 2.3, 3.4, 1.13; "B in cells 2B, 6B"; J or B for R6.

**Text to correct in the manuscript:** 1.6 (order), 1.7 and 1.8 (E only from an earlier stage), 1.11 ("which 1.8 allows"), 1.12 (a), 2.2.1 (b).

## 9. Order of lemmas for Lean: the easiest row in which B is new
**Choice: cell 1 plain S** (`realised_all_large_noTree` has these 13 values; B is not known there). The theorem is 6.2 (2) of file 1, checked in check 2, with values ~BN ~X ~D ~C Hu Me R M E ~Z ~Co O ~Pa and B, J. Neither A nor Eisworth 2006 is needed.
Cells 8, 10 and 12P look simpler as iterations (the library has the Cohen, Miller and Sacks alternations with the tree poset), but their poset has no proof in our files. If a proof of Eisworth's theorem is written, cell 8 is the next one: Cohen forcing needs no fusion.
B with MA(aleph1) is already in Lean, so R1 is new only for ~A. It is the easiest of all the new models: FS iteration, ccc posets of size aleph1.

*Part I, topology in ZFC (no forcing).*
1. K(F) for F a set of functions N -> [0,1]; for F_0 in F the projection K(F) -> K(F_0) is onto; a free sequence of length omega1 with separations by finitely many rational boxes lifts.
2. A compactum is countably tight iff it has no free sequence of length omega1 (one direction may be in the library: search first).
3. d has a convergent subsequence in K(F) iff all f in F converge along one infinite set.
4. Reduction: SA for all compacta follows from SA for the spaces K(F).
5. SA, J => B is in Lean (`SA_and_J_imp_B`).

*Part II, one step under CH, S a Souslin tree closed under finite changes, F of size at most aleph1, K(F) countably tight after S.*
6. The poset Q of infinite sets modulo finite; U; b' is disjoint from W_y^+ for some b in U; pseudointersections of countably many members of U.
7. (D) in V[h]: a recursion of length omega1; and (D_E), with a countable maximal antichain of S.
8. Countable elementary submodels of the fixed structure on H(aleph2): (I), models of one height agree on their intersection up to collapse.
9. The poset P of finite symmetric systems with points: transitivity, adding a model on top, symmetry (S). Purely finite combinatorics; do this first, as it is the largest risk for the definitions.
10. Main lemma. It gives properness and "S stays ccc" at once.
11. The generic free sequence (Step 6 of section 4 of file 1), and its persistence when omega1 is preserved.
12. `IsPicIn` for Q * P: first for Q, then for P with q = N_p, h[N_p], M_i, M_j. Code the parameters into the order of the poset.

*Part III, iteration.*
13. CS iteration of length omega2 over L, bookkeeping for posets of size aleph1 whose product with S is ccc, diamond at cofinality omega1 (`Constructible/`, `ProperIteration/`; `csIter_hasAleph2CC`, CH at stages). `IsPicIn` for proper posets on omega1.
14. S stays Souslin (preservation for CS iterations is in the library for the tree posets; check that its one-step hypothesis follows from "proper and keeps S ccc"; otherwise prove 5.1 of file 1).
15. t > aleph1 and Martin's axiom for posets P with P x S ccc in the last model.
16. Reflection: for club many g, F n V_g is given by the restricted name, every infinite b in V_g has a witness in F n V_g, and K(F n V_g) is countably tight after S. Hence SA_E.

*Part IV, forcing with S.*
17. Theorem 3.1 of file 1: the recursion along S with t > aleph1; homogeneity of S; lifting. Hence SA in V[G][h].
18. No uncountable Q-set and Souslin's hypothesis after S, and the values of the cardinals: `Forcing/CoherentTree/Models.lean`, `SouslinExtension/Profile.lean`. E => J is in Lean.
19. Conclusion by 5.

*For R1 (not A with B), after Part I:* L_g and (P); 1.5 (a)-(d); Lemma T without E; Lemma S without E; the FS iteration with S(L_g) at cofinality omega1; 1.9; then `Co_and_O1_imp_B`. The only unusual point is the density of determined conditions and the Claim in 1.7.

## 10. Sources read for this check
The manuscript; file 1; check 2; `property-B-2.md`, sections 1-4; the rule and value files. Dow and Eisworth, arXiv 1409.0579 (all). Judah and Repicky (all). Golshani, arXiv 2304.03953, 1.3 and 1.4. Eisworth, Nyikos and Shelah, *Gently killing S-spaces*, definition of the aleph2-pic.
Not read: Eisworth 2006 (not obtained); Eisworth and Nyikos 2005; Shelah's book; Ismail and Nyikos; Juhasz and Szentmiklossy.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
