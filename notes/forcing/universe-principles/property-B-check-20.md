# Referee report on `property-B-proof-side-10.md`: FP, SA, J and B in the exact rows 12 Q, 11 Q, 9 Q, 4 Q

Material: the manuscript in full; `property-B-proof-side-7.md`, `-8.md`; `property-B-check-10.md` section 5; checks 13 and 15; `property-B-proof-side-3.md` 1.4, 1.5; `property-B-check-4.md` in part. Lean: see section 7. Citations are marked READ (where) or MEMORY. No build, no paper opened. Sections 0.2, 4 and the leads of the manuscript are not judged.

**Result.** The four rows stand, after three repairs, written out in full below. Two are real errors in the text: the test of 2.3 is not kept as it is defined, and the conditions of 3.2 are not closed under joining finitely many cones, which 3.4 uses. Four entries with `checked: true`.

## 0. Errors, most serious first
1. **3.2 (ii) is the wrong definition: 3.4 (a) fails as written.** "For infinitely many j, x_i(j) is not fixed in at *any* node of length j" is not kept when finitely many conditions with different stems are joined: one may have x_i(j) fixed in at all even j, the other at all odd j. The join then violates (ii). 3.4 joins such conditions twice. *Repair:* weaken (ii) to a statement about branches (section 4.1). All later steps were checked again with the new definition.
2. **2.3 and 2.5 step (2): the number h(K,s) does not see the string.** The composed challenge must bound the zeros used to decide the functions e at the string x|m. m is not known in advance, so no number h*(K',s) does this. *Repair:* let h depend on the string too (section 3.1).
3. **3.4 and 3.6 (b): the indices i in F_n \ Y are forgotten.** The trees there are found by colouring and are not known to be conditions. A colouring may fix x_i(j) *in* at every level, for i outside Y, so (ii) can fail for the limit. *Repair:* in these two proofs prescribe both signs (4.3, 4.6). This is harmless: one-sidedness is needed in 3.5 only.
4. **3.3: the threshold t(n,p,i) depends on F n N as well** in both applications. Harmless, as L_n is chosen after F_n and p_n. t* must also tend to infinity.
5. **3.1 (c)** is not the library's `Big.remove`, which goes through a colouring and may give new fixed points. (c) is true; proof in 4.6.
6. **3.7, s = b = aleph1 in 9 Q** is quoted for the library's iteration, not for this one. A direct proof is in 5.

## 1. Search for a contradiction with known theorems: none found
* *Tool* (`universe_rows.py`, levels lean, ordinary, checked, paper): each of the four assignments is exactly one row. With C2, J, SA it is consistent, and ~B is then excluded. J is not forced by SA.
* *J is recorded as false* in other models of all four rows (`uniformised-tower-qset-12-noTree`, `-11-noTree`, `creature-tower-coding-9-noTree`, `-4-noTree`, `exists_qSet_*_uniformisingTower`). They use posets which uniformise a tower, and UT => ~J. The present posets do not separate. Z_Y gives W with W n A_i finite for i in Y and only *infinite* for i outside Y. The posets for Y and for its complement together give two such sets, and no Boolean combination of them is forced to almost contain an A_i. This is the most dangerous point, since the complements of the B_i are an increasing tower with A_i inside its steps. No conflict.
* *cov(M) = aleph1 with a coding of all subsets:* the library has this in cells 9 and 4 (READ, `CreatureModel/Final`, `FiniteNorm/Instance`: `realised_qSet_splitting_noSouslin`, `realised_qSet_unsplit_noSouslin`), and d = aleph1 in cells 11 and 12 (READ, `BoundedQSet/SouslinFree`). The cardinals of the rows are therefore not in question, only the new posets.
* *non(M) = aleph1 with a Q-set of size aleph1:* some set of size aleph1 is not a Q-set. No conflict.
* *Check 4 of file 3:* a poset which adds a relative F_sigma code for a set {x_v : v in A} cannot have (G). Z_Y and L_Y do not have (G), and are not claimed to.

## 2. One-sided coding gives an uncountable Q-set: CORRECT
*Definition used* (READ, `QSetExtent.IsQSubset`, `E_iff`): every subset of Q is the trace of an F_sigma set. Taking complements, F_sigma and G_delta traces are the same demand once *all* subsets are treated.
* *Z_Y.* {A : A n W finite} is F_sigma in 2^omega and meets {A_i} exactly in {A_i : i in Y}. For i in Y, a condition may be 0 on A_i n free(f) from some point on, by the second fact of 2.2: A_l, l outside Y, meets A_i in a finite set, so (iii) stays, and B_l with l > i stays free. For i outside Y, (iii) gives density of "one more 1 on A_i".
* *L_Y.* {x : the graph of x is almost contained in W} is F_sigma. For i in Y prescribe x_i(j) in at all late levels. By (b) the only new fixed points are the x_i(j). They differ from x_l(j) for late j, so (i) and (ii) stay for l. For i outside Y, with the new (ii), take a node u above a given one at which x_i(|u|) is not fixed in, pass to the cone of u, and keep only the successors which omit the point.
* *At the end.* omega1 is kept, the points are different, each subset of omega1 is in an earlier stage, and the poset for it is used later. Both statements are absolute. So the set is an uncountable Q-set, and E fails.

## 3. Section 2 of the manuscript
### 3.1 The test, 2.3: CORRECT AFTER REPAIR
*Where it fails.* In 2.5 (2) the challenges Phi^e(K') are read with zeros put at the free points in [K',l). To decide the function e_{K',s} at a string one needs l to depend on this string. "Won" allows any string x|m, m >= K', and in the composition the second function is applied to a string longer than K'. So the bound cannot be a function of (K',s) alone, and with a fixed m = K' the composition is no longer of the required form.
*Repair.* Let h be a function h(K,s,t), t in 2^{<omega}. **Phi is won at K** if there are s as before and m >= K such that next(B,K) > m, next(B,K) > h(K,s,x|m), and x extends e_{K,s}(x|m). This is still open in Phi, and the set of challenges is closed.
*Composition.* Let Phi^1,...,Phi^r be the finitely many challenges at K'. A history of the new game is s = s_1...s_r. For a string t put t_0 = t, t_q = e^q_{K',s_q}(t_{q-1}); e*(t) = t_r; h*(K',s,t) = the maximum of all h^q(K',s_q,t_{q-1}), all |t_q|, and all points needed to decide c^q(K'), the membership of the moves of s_q in the sets W^q, h^q at (s_q,t_{q-1}) and t_q. All this is in N. If the new challenge is won at K' by s and m, then each Phi^q is won at K' by s_q and m_q = |t_{q-1}|, since x extends t_r, hence every t_q.

### 3.2 2.4, the start: CORRECT with the repaired test
Attack on the quantifiers: the moves i_1, i_2, ... exist because each W_{K,s|r} is in N and (a,b) is good for N, which gives arbitrarily large i in a \ W or in b n W (file 7, 2.2, READ). The function K -> s(K) uses a and b, so it is in N' and not in N; this is why h = N' n omega1 is needed. Put H(K) = the maximum of K+1 and of h(K,s(K),t), t in 2^K. It is in N'. By (U) in the form T0 for N' the set of K with next(B_h,K) > H(K) is infinite, and it lies in the countable model over which x is Cohen. The strings which extend e_{K,s(K)}(t) for some such K and t in 2^K are dense. So m = K works infinitely often. (U) and CH are needed at the stage where the start is made only.

### 3.3 The limit theorem for this test: CORRECT
File 7, 1.2 (READ, confirmed in check 13) asks for a closed set and open sets O_k. "Won at some K >= k" depends on finitely many values: c(K), r memberships, one value of h and one of e. (a,b,B_h,x) is not in N and need not be. T0 for B_d is a second countable list of open sets; the two are treated together, and 2.5 gives one condition for both.

### 3.4 2.5 step (1): CORRECT
This was the first point of attack. Written again, for f = f_n in N and D, Psi in N:
* Giving 0 on A_i n free(f) above K_n for i in Y n F_n n d uses finitely many i in N, so the result f' is in N. B_h and B_d miss these A_i above K_n, as i < d <= h.
* g_K is made by treating the e in 2^{free(f') n K} one after another. After e_j the domain contains all points of f' and all free points below K, so the new points are >= K; remove e_j again. A finite change of a condition is a condition.
* For each K, B_{d_K} is almost contained in free(g_K) for some d_K < d. The sequence is in N, so d' = sup d_K < d, and B_{d'} \ H(K) is contained in free(g_K) with H in N.
* T0 for d gives infinitely many K with no point of B_d in [K,H(K)). For large K also B_d \ K is contained in B_{d'}. So **no point of B_d which is >= K is a new point of g_K.** For i in F_n \ d, A_i is contained in B_i and so almost in B_d; also for i = d; and B_h is almost contained in B_d. F_n is finite, so one large K serves for all.
* K is chosen outside N, but g_K is a member of N. Only f_{n+1} in N is used.
So i in F_n \ d gets no new point at all, and i in Y n F_n n d gets only zeros. The claim holds.

### 3.5 2.5, the other steps
* *Step (2):* CORRECT with 3.1. For large K' the points of B_h miss [K',l) because next(B_h,K') > h* >= l. Zeros are allowed on all A_i, i in Y; finitely many zeros do not hurt (iii).
* *Step (2'):* CORRECT. B_h is almost contained in B_d, so an interval without points of B_d has no late point of B_h.
* *Step (3):* CORRECT. If f is 1 at finitely many points of A_i only, (iii) gives infinitely many free points. i < h, so A_i is almost disjoint from B_h, and from the A_l, l in Y n F_n. It is a finite change, so it stays in N.
* *Limit:* CORRECT. No f_n has a new point in B_h, so B_h is almost contained in free(q). For i >= h (ii) and (iii) follow from A_i being almost contained in B_h. For i < h, i in Y: after i has entered F_n no new 1 is put on A_i. For i < h outside Y the number of ones tends to infinity.
* *Genericity, bounding:* CORRECT. r <= q decides or can be extended to decide the finitely many free points below K; then it is compatible with g_K u e in D n N.
* *Reading:* CORRECT, no circle: the sets "decides the first n values" are open dense, and step (1) for them does not use reading. h = d, with (U).

### 3.6 2.6: CORRECT
* *Sacks, Miller, partition posets.* For a part R and a name Psi choose in N, for each K, a decreasing sequence deciding Psi(K) more and more. The interpretation is a challenge in N. It is won at K by some s and m, through finitely many values, and one member of the sequence decides them. No gap is needed in these posets. For the partition posets (file 3, 1.4 (ii') as repaired in check 4, READ) use the first n tasks in each cone treated at move n: every extension of the limit has an extension in a late treated cone.
* *Wide trees, test without x.* A pure decision between two values may cost 2 instead of 1 for a norm which is only 2-big (three classes: 0, 1, undecided). The number of moves is bounded before the level l is chosen, so a constant factor does not matter. If no pure extension forces m out of W and a pure extension decides "m in W", it forces m into W. The result after a history is a function of (K,s) in N. The composition is that of 3.1 without strings.

### 3.7 2.7, the rows 12 Q and 11 Q: CORRECT
The rows are in section 6. (U) holds at every stage by induction, so every Z_Y is proper when it is used. In 12 Q all iterands keep x: with e_{K,s}(t) an extension t' of t with [t'] inside the K-th of a decreasing sequence of dense open sets coded in N[G], x lies in infinitely many of them, so in all. N varies, x is always in V. In 11 Q the test is used without x, which J does not need.

## 4. Section 3 of the manuscript
### 4.1 The poset, 3.2: CORRECT AFTER REPAIR
*Repair.* Replace (ii) by
**(ii\*) for i not in Y: every branch of p passes through infinitely many nodes t such that x_i(|t|) is not fixed in at t.**
As p is finitely branching, compactness gives: *for each L there is L' such that every branch of p has a node of length in [L,L') of this kind.*
* (i) and (ii\*) are kept by passing to a cone, by joining finitely many conditions above different nodes of one length, and by changing a condition at finitely many levels.
* The full tree is a condition (READ, `Params.fixed_all`: no point is fixed in it).
* Prescribing points (b), and removing a label (c), keep (ii\*) for all other i.
* S_p(j) has at most (number of nodes of length j) * 2 m_j points.
* The coding works: section 2.

### 4.2 3.3, the fusion lemma: CORRECT with (ii\*) and points 0.4
Second point of attack, the recursion of the b_k.
* *No circle.* F^k_n is defined from b_k and e_k. U^k is defined from F^k_n and the rule. b_{k+1} is defined from U^k. Nothing at step k uses a later ordinal.
* *Where U^k lives.* The rule may use reals outside N, so U^k is not in N. It is in the current model V[G_c], and (A) is a statement about that model. This is why b_{k+1} may be larger than N n omega1, and why the lemma works for a pair outside N.
* *Width.* U^k(j) is a union over n, m, L <= j, and U* over k <= j: at most (j+1)^4 sets S_T(j). With W_j >= (nodes of length j+1) * (bound for fixed points) * (j+1), `Num.pow_W_le` (READ) gives ((j+1) W_j)^{j+2} <= s'_j, so all are narrow for late j; early j do not matter (READ, `Avoiding.of_eventually`).
* *e = the union of the e_k is finite-to-one:* e(i) <= n implies i < b_n, and e_n is finite-to-one.
* *One function for all i >= b.* For i >= b* the slalom U* gives t_i(k) <= max(k,const_i); for the countably many others take a dominating function; let t* be above both and tend to infinity.
* *The limit.* The successor sets of q at the levels in [L_n,L_{n+1}) are those of p_{n+1}. i >= b: L_n >= t*(k_n) >= t_i(k_n) for late n, and p_n is among the first L_n members of E, so x_i(j) is not in U^{k_n}(j) for j >= L_n; it is not fixed at all. i < b, i in Y: for late n i is in F_n, and rule (2) applies because L_n is above the threshold of p_n. i < b, i outside Y: with (ii\*) for p_n choose L_n so large that every branch of p_n has a node of length in [L_{n-1},L_n) at which x_i is not fixed in; the levels below L_n are final. So (ii\*) holds for q.
* L_n is chosen after p_n, F_n, k_n. So thresholds may depend on all of them.

### 4.3 3.4, pure decision and reading: CORRECT AFTER REPAIR
*(a), written again.* Fine nodes as in the manuscript. *Joining:* if the fine successors of t contain a big set of exponent >= r, join the finitely many conditions above them; by 4.1 the join is a condition, this time without a gap; D is open, so one length l serves. So t is fine.
*If t is not fine:* let F be finite and |t| so late that the points x_i(|t|), i in F, are different and few. Prescribe x_i in for i in F n Y if not fixed out at t, and x_i **out** for i in F \ Y if not fixed in at t. This costs 1. Colour by "fine": costs 1. So a big set of successors obeys this and has no fine member.
*The limit.* E = the finite changes of p_t. T_n(p',L,F) = the tree of such choices from L on; p_{n+1} = this tree below L_{n+1}, and p_t above. It is a finite change of p_t, so a condition, and its thresholds are those of p_t. (2) holds as x_i is prescribed in. For i in F_n \ Y: every node of T at which x_i was not fixed in for p_t has x_i fixed out, so not in; as every branch of T is a branch of p_t from L on, 4.2 applies. For i >= b, T fixes nothing at x_i, late. So q is a condition, its exponents are those of p_t minus 2, and none of its nodes is fine. An extension q' in D has a node s above which its exponents are >= r, so q'_s shows that s is fine, and s is in q. Contradiction. So all nodes of length L are fine; join them. QED
*(b)* CORRECT. The rule is in N for fixed F n N: prescribe x_i in from L on for i in F n N n Y, then apply (a) in N. For i in F \ N the union of the S_T(j), L <= j, is a narrow slalom in N. By (A) and elementarity it is avoided by all i >= some ordinal in N, so by i. This gives the threshold. The total loss is 3, not 2; irrelevant. Here T is a condition, so (ii\*) needs no prescription. Proper and bounding follow.

### 4.4 3.5, "possible under z": CORRECT
Third point of attack.
* *Monotone:* a subtree whose labels contain z u z' has labels which contain z. So possible under z u z' implies possible under z. No norm is lost in this step, as the subtree is the same one.
* *Some value is possible under each z of at most 2f points per level:* prescribe z (cost 1; all points are not fixed out, and there is only one sign, so z and z_F never disagree), then colour the nodes from l(m) down to L with two colours (cost 1).
* *W' is in N.* It is defined from p^3, t, f and the lengths l(m), not from F. "Not fixed out" for z means: at no node of p^3_t of that length.
* *z_F is allowed:* for i in (F \ N) n Y and L above the threshold of 4.3 (b), x_i(j) is not fixed out in p^3 for j >= L.
* *m in a \ W':* some z does not have the value 1. Under z u z_F some value is possible, hence possible under z, hence it is 0; so 0 is possible under z_F. *m in b n W':* 1 is possible under z_F, as z_F has at most f points per level.
* Each node t of length L has its own W' and its own m; the changes above different t are independent. T is a finite change of p^3, so it is in N, and a condition. (2) holds: x_i(j) is fixed in up to l(m), and unchanged above.
* With two signs the step "z and z_F are compatible" fails. So the claim that one-sidedness is what saves J is right.

### 4.5 3.5, the use of 3.3: CORRECT
T depends on (a,b), which is outside N, but each value T is in E. The only property used of the map is that it is in the current model. N-genericity comes from 3.4 (a) for D_n. In an iteration read N[G_c] for N and V[G_c] for the current model.

### 4.6 3.6: (a) CORRECT; (b) CORRECT AFTER REPAIR; (c) CORRECT
*(a)* (c) of 3.1 is proved so: given a pattern on a set s of at most C^{n-1} points which are not fixed, add one more point p, not in s and not fixed, and ask there for the value which the removed label does not have. Such p exists, as fewer than 2m < P points are excluded (READ, `two_mul_m_lt_P`, `Big.card`). So the set without this label is rich outside the *old* fixed points, and by `RichOff.fixed_subset` (READ) has no new ones. The functions which are eventually different from the generic one form a meagre set which contains the old ones.
*(b), written again.* p reads h; l_0 < l_1 < ... with h|l_m decided at the nodes of length l_{m+1}. For finite F, F' let R(m,F,F') be the part in window m obtained thus: prescribe F in window m and F' in window m+1, **with both signs as in 4.3**; colour window m+1 from the top by h|l_{m+1}, and window m from the top by h|l_m; now the nodes of length l_{m+1} decide h|l_{m+1}; colour window m once more from the top, a node of length i+1 by the value of h|i. There are at most C_{l_m} <= C_j, and at most C_i, colours. Each level loses 3. Going down, a node of length i decides h|i.
Here p and the windows are fixed. So e_k must be chosen large enough: for i with e(i) <= m, i in Y, x_i(j) is not fixed out in p for j >= l_m; the x_i(j) with e(i) <= m are different for j >= l_m; there are few of them compared with C_{l_m}. This is possible, as each i needs only a lower bound for e(i). Let U^k(j), j in window m, contain the fixed points at level j of R(m,F^{k'}_m,F^{k''}_{m+1}), k',k'' <= k. Let k_m tend to infinity so slowly that l_m >= t*(k_{m+1}). Put F_m = F^{k_m}_m and let q have the part R(m,F_m,F_{m+1}) in window m. i >= b: not fixed, late. i < b: in F_m for all but finitely many m; so x_i is prescribed in for i in Y, and for i outside Y it is prescribed out at each node where p does not fix it in, and by (ii\*) for p every branch has infinitely many of these. So q is a condition. QED
*(c)* READ: `LocalizesIn`, `StepsLocalize`, `between_iteration`, `localizesIn_iteration`, `Bound.prod_le`, `Params.W_le`, `Avoiding.extend`, `Avoiding.meagreCoveringEqAleph1In`. The theorem is for any proper countable support iteration whose iterands localize over the model before them, for one class of bounds and widths. (b) gives this for L_Y: h(j) has at most as many values as there are nodes of length j+1, which is <= W_j, below each width of the class. Posets without new omega-sequences localize trivially. So (A) holds at all stages below omega2, by induction, and L_Y is proper when it is used.

## 5. 3.7, the rows 9 Q and 4 Q: CORRECT
* *9 Q, Miller forcing.* Localization: READ, `isPartner_miller`, from the Laver property. Pairs: file 7, 3.3; any extension of a cone counts as pure.
* *9 Q, s = b = aleph1.* A direct proof with file 7, 1.2. Test, for x in V: for each h in N there are infinitely many k with [k,h(k)) contained in x, and infinitely many with [k,h(k)) disjoint from x. This is open, and some x in V has it for a given countable N (check 15, T2 without gaps). *Bounding proper posets keep it:* h in N[G] is below some H in N; the intervals for H contain those for h. So Q, P, R and L_Y do. *Miller forcing keeps it:* for a cone R and a name h choose in N extensions R_k <= R deciding h(k) = H(k); take k large with [k,H(k)) contained in x, or disjoint from x, and use R_k. At the end, h(k) = next(W,k)+1 shows that x splits W, so s = aleph1; and next(x,k) >= h(k) infinitely often shows that the aleph1 functions next(x,.) are unbounded, so b = aleph1.
* *4 Q, the poset of `FiniteNorm`.* READ, statements: `IsUnsplitIterand` with `nonempty_unsplitIteration` (pic, almost bounding, localizes for the same class of widths and bounds as in 3.6, adds an unsplit real); `unbounded_iteration` and `boundingNumberEqAleph1In_iteration` for all proper almost bounding iterands over CH; bounding posets are almost bounding (`of_givesBounding`).
* *4 Q, pairs.* `exists_decision` (READ): a property with finitely many values which is decided densely is decided by an extension with the same stem. So file 7, 3.3 applies to each part. For the fusion: `exists_step` (READ) allows any class K closed under the operations on parts and any open property D of parts which can be reached with the same stem; it asks for no definability of D. Take K = the conditions in N, and D = "in the first n dense sets above longer nodes, and forces W into O_k(a,b) for the first n tasks". So each stage is in N though (a,b) is not. The limit is a condition (`limit_cond`), below all stages, and each extension has a node above a late part (`exists_node`). So it is N-generic and keeps the pair.

## 6. The iteration and the 13 values
*Frame:* CORRECT, as in checks 13 and 15. All real-adding iterands have size aleph1 under CH, so the pic (MEMORY: Shelah, Proper and Improper Forcing, VIII 2). FP needs of the other iterands only properness, the pic and CH at the stages (READ, checks 13 and 15 on check 10). SA from FP. J by file 7, 2.3: all iterands keep pairs. B from SA and J (rule). J, the row invariants and (A) are separate applications of the limit theorems; nothing asks for one condition which serves all.

Common to the four rows: ~BN, ~X (c = 2^aleph1 = aleph2); ~C (t <= b = aleph1); ~Hu (b = aleph1); ~R (cov(M) = aleph1); ~E (section 2); ~Z (READ, `not_borelIn_of_boundingNumberEqAleph1In`); ~Co (rules of the tool; MA(aleph1) fails); O (R at cofinally many stages); ~Pa. Translations READ in `Translations.lean`: D iff s = aleph1, C iff t > aleph1, Hu iff b > aleph1, Me iff d > aleph1, R iff cov(M) > aleph1, M iff non(M) > aleph1, Pa iff there is a partition of the interval.

| Row | D | Me | M | ~Pa | Verdict |
|---|---|---|---|---|---|
| 12 Q | D, s <= d = aleph1 | ~Me, all iterands bounding | ~M, the points x | partition posets; a partition of the last model is one at an earlier stage | CORRECT AFTER REPAIR |
| 11 Q | D | ~Me | M, wide trees make the old reals meagre | the same | CORRECT AFTER REPAIR |
| 9 Q | D, section 5 | Me, Miller reals | M, 3.6 (a) | d > aleph1 (READ, `not_closedPartitionIn_of_not_dominatingNumberEqAleph1In`) | CORRECT AFTER REPAIR |
| 4 Q | ~D, unsplit reals | Me, s <= d | M, s <= non(M) | the same | CORRECT AFTER REPAIR |

These are the profiles of the library's models: `realised_qSet_noPartition_noSouslin`, `realised_qSet_noPartition_noSouslin_uniformity`, `realised_qSet_splitting_noSouslin`, `realised_qSet_unsplit_noSouslin` (READ, statements). A is not known. The count of 24 rows (20 before and these four) is right.

## 7. Verdicts, and what was read
| Step | Verdict |
|---|---|
| 1.1, 2.2, coding | CORRECT |
| 2.3 | CORRECT AFTER REPAIR (3.1) |
| 2.4 | CORRECT with the repaired test |
| 2.5 step (1) | CORRECT |
| 2.5 step (2) | CORRECT AFTER REPAIR (3.1) |
| 2.5 the rest, 2.6, 2.7 | CORRECT |
| 3.1 (a), (b), (c) | CORRECT ((c) proved in 4.6) |
| 3.2 (ii) | as written not closed under joins; CORRECT AFTER REPAIR (4.1) |
| 3.3 | CORRECT with (ii\*) |
| 3.4 (a) | FALSE proof as written; CORRECT AFTER REPAIR (4.1, 4.3) |
| 3.4 (b), 3.5, 3.6 (a), (c) | CORRECT with (ii\*) |
| 3.6 (b) | CORRECT AFTER REPAIR (4.6) |
| 3.7 | CORRECT, given the Lean statements |

Lean, statements, with proofs only where named above: `CreatureQSet/{Creature,Numbers}` (in full), `Params`, `Class`, `ClassIterate`, `Avoiding`, `AvoidingFamily`, `Poset` (description); `CreatureModel/{Covering,Final,Instance,Interface,Iteration,LocalTests,Model,QSet}`; `FiniteNorm/{Norm,Conditions,Fusion,Decide,Dichotomy,Model,Localize,Iterand,Instance,Unbounded,Bounding,Proper,Real,AlternateModel}`; `BoundedQSet/SouslinFree`. For Lean: use (ii\*) as the definition of the poset, and the test of 3.1.

## 8. Entries in `values-B-proof.yaml`
`bounded-one-sided-Q-noTree-B` (12 Q), `bounded-one-sided-wide-Q-noTree-B` (11 Q), `label-trees-miller-Q-noTree-B` (9 Q), `label-trees-good-families-Q-noTree-B` (4 Q), all `checked: true`, with the repairs named. Values: the exact row with C2, J, SA, B.

Times (`date`, UTC, 23 December 2026): first look at the library 04:30:03; rows with the tool 04:35:49; report written 04:38:23.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
