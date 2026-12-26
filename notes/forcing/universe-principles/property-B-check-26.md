# Referee report on `property-B-12.md`, sections 9-13, 16, 17

Material: the manuscript with sections 16-19 (state of 05:46 UTC); `property-B-check-25.md` = [C25]; `property-B-proof-side-10.md` = [S10], sections 1, 2. No Lean, no build, no literature. "PROVED HERE" = my proof, no second reader. The gap in 12.2 (points extending all of w) I found independently before I saw section 16; the repair in 16.1 agrees with mine.

**Result.** The core of 12.2/12.5 and the new sections 16.1, 16.3 are right; 16.3 is a real simplification. But **(FF) is false for Z_Y** (11.6, used in 12.4, 16.4, 17.2). I give a weaker form, *coupled fronts*, which is true for Z_Y and suffices, and which also puts the list into the right model. The definition 11.1 needs one more clause; then 11.2-11.5 can be repaired. 17.1 needs a weight h. 13.3/17.3 remain an outline. **No value for any row.**

## 0. Errors, most serious first
1. **11.6 and 16.4, (FF) for Z_Y: WRONG** (1.1). Repair: 1.2, 1.3.
2. **12.4, 16.4: the list is not in V[r|N] with the fusion referred to,** since step (3) of [S10] 2.5 uses Y beyond N, and Y may code reals r_s (2.3). Repair: 1.3, which does not use Y beyond N.
3. **11.1:** r <= p|c need not be compatible with p (4.1). 11.2 (a), 11.3-11.5 use the contrary. Repair: clause (iv) and trimming.
4. **11.4, uncountable cofinality:** "no earlier part is changed" and "u_{c_n} tends to 1" are not justified. New proof in 4.4.
5. **17.1: "u_n <= 1" is false.** u_n is a sum of h errors and may be as large as h; then "no error occurs" does not follow. Repair: weight h (5.4).
6. **12.2: gap closed by 16.1.** The covering step of 12.2 also fails for some towers with (U) (1.4); with 16.3 it is not needed.
7. **16.4, 17.2:** almost all steps succeed, not all. So each dense set must be listed *infinitely often*, otherwise q need not be generic for N.

## 1. (FF) for Z_Y
### 1.1 Counterexamples
(FF) allows *any* extension in N, chosen outside N, above each member of the front.
* *Incompatible replacements.* Conditions of Z_Y are partial functions, not trees. Let z_1,...,z_h, h >= 2, be the front. Choose h new points free in all z_i; let z_i' be 1 at the i-th of them and 0 at the others, and let it decide the generic function up to k. Suppose {z_i'} is predense below q. The patterns on the h points which q allows form a subcube of 2^h contained in the set of the unit vectors. Two unit vectors differ at two places, so this subcube is one point, and q is compatible with only one z_i'. If this is done at each step, q decides the whole generic function, against clause (i).
* *Clause (ii).* Let i in Y, d = N n omega1 <= i. Let each replacement put the value 1 at one more point of A_i (a finite extension, so in N). Then q would be 1 infinitely often on A_i. Using B_h, h > d, as 11.6 does, protects only the A_i with i >= h, not those with d <= i < h. (The author asked for a check of (iii); the fault is in (ii).)

### 1.2 Lemma (coupled filters; PROVED HERE)
*Let N_1 be countable elementary with Y and the tower in it, d = N_1 n omega1, f in Z_Y n N_1, K < omega, u = free(f) n K, F contained in omega1 finite. There are f >= f^0 >= f^1 >= ... in N_1 and K <= K^0 < K^1 < ... with: (a) no f^j has new points below K; (b) no f^j has a new value 1 on A_l for l in F n Y or l in F \ d; (c) for e in 2^u let x_e be the total function that extends e and all f^j and is 0 elsewhere; then the conditions f^j u x_e|K^j generate a filter g^e generic for N_1.*
*Proof.* First give the value 0 to all free points above K of the A_l, l in F n Y n d. Let D be the next dense set. For each L let g_L extend f^j, with new points only >= L, such that g_L u e' is in D for all e' in 2^{free n L}, treating the e' one after another. The sequence (g_L) is in N_1, so there are d' < d and H in N_1 with B_{d'} \ H(L) contained in free(g_L) for all L. By (U) next(B_d,L) > H(L) for infinitely many L. For l in F \ d, A_l is almost contained in B_d, and B_d in B_{d'}. So for some such large L g_L has no new point on A_l. Put f^{j+1} = g_L and K^j = L. x_e|L contains one of the e'. QED
**Consequence.** Finitely many statements forced by the filters g^e, e in 2^u, are forced by f' u e with *one* f' = f^j u (0 on free(f^j) n [K,K^j)), j large. 12.2 and 16.3 allow such filters: both proofs say rightly that joint genericity is not needed. So in 16.3, for siblings t = f u e in one model, take the g^t from this lemma; the new conditions are then f' u e with a common f' that satisfies (a), (b).

### 1.3 Lemma (coupled fronts; PROVED HERE)
*Let T be a rule, perhaps not in N_1, which gives for f in N_1, K, F some f' = T(f,K,F) <= f in N_1 with (a), (b). There are f_n in N_1, K_n, and a condition q <= p, q <= all f_n, with f_{n+1} <= T(f_n,K_n,F_n). The construction uses only N_1, T, the tower, and an ordinal h > d with an enumeration, but nothing about Y n [d,omega1).*
*Proof.* Let N' be countable elementary with N_1, T, the tower in it, h = N' n omega1. Let R_n be the finite set of points to be kept free, F_n the first n members of h. For given f_n, F_n let H(K) > K be so large that B_d \ H(K) is contained in free(T(f_n,K,F_n)). H is in N', so by (U) next(B_h,K) > H(K) for infinitely many K. Take such K = K_n > max R_n, beyond the finite set B_h \ B_d. Put f_{n+1} = T(f_n,K_n,F_n). For the first n members l of h with A_l n free(f_{n+1}) infinite add a new point of this set to R_{n+1}. q = the union.
(i) No f_{n+1} has a new point in B_h, except finitely many in all. (ii) For i in Y, i < h, there are no new values 1 on A_i once i is in F_n. (iii) For i not in Y, i < h: either some f_n is 1 infinitely often on A_i, or infinitely many points of A_i stay free. For i >= h, A_i is almost contained in B_h, so in free(q). QED
*The difference from [S10] 2.5:* there step (3) puts the value 1 on A_i for i not in Y. Here points are only kept free, which harms no i in Y, so Y need not be known.
*Size of the fronts:* 2^{|free(f_n) n K_n|}, finite and known, but not bounded in advance. This is enough: choose r(k) after h(k), for example r(k) = k(k + log_2 h(k)); then the sum of h(k)2^{-r(k)/n} is finite for each n.

### 1.4 "h as slow as one likes": false for some towers with (U)
Let B_i be the union of the intervals I_n, n in b_i, with 2^{|I_n|} > n and a tower (b_i) such that the B_i satisfy (U). Each condition leaves infinitely many I_n free. So for a ground-model slalom S with |S(n)| <= n no condition forces G|I_n in S(n) for almost all n, and {x : x|I_n is not G|I_n, all n >= n_0} contains no closed set of positive measure of the ground model. So "(FF) and so the slalom property" (12.1) and the covering step of 12.2 fail there. **16.0 (c) is right that the slalom property is not needed.** (If wanted: with next(B_i,b+1) > H(b) for *almost all* b in B_i, some i for each H, fronts of size 2^{c+2n} should be possible; not used.)

For the posets against partitions nothing is proved, as the author says.

## 2. Section 12 with 16.1
### 2.1 16.1: CORRECT. The point attacked: one truth value of "serving" for all options
* *Values.* u_j = y_j|(Delta(y_j,w)+1) is in Z, since w|b is in Z for b < |w|. x near w does not extend u_j, so Delta(x,y) <= Delta(y_j,w) for all y above u_j, and v_x(y) depends only on Delta. Right.
* *The common node v.* For x in O with a = Delta(x,w) take the shortest w|Delta(y_j,w) longer than a among the finitely many in question. It extends w|(a+1), so it leaves x, and all relevant u extend it. So v is from a finite list, and c = v_x(v) is computed in Z. Right. This corrects [C25], where c was v_x(w).
* *Truth value.* The parameters are nodes of Z, their reals (coordinates in N), and e_N: common to all options. Only the quantifier over the chains x needs a remark, as the models of the options contain different chains. *Remark that closes this:* finitely many conditions "x has side i at s", "x extends s" (s in Z) hold at a maximal chain x of Z iff they hold at every point above x|b for some b < |x|, namely b above the finitely many Delta(x,s) and the |s| with s on x. x|b is in Z. So the sentence is a statement on nodes of Z only, and it is absolute. Right. ("Finitely many nodes" is not quite proved in the text, and not needed.)
* *Tagged options.* w_i is in N[G] and not in N_t. If the true option is tagged, w in O is a limit of D: w does not leave w_i (that would give a neighbourhood of w with finitely many points of D), and w_i is not a restriction of w. Right. This holds for *every* chain w in O, not only for the centre; needed, and given.
* *Sets D = {y_v : v < d}* that are not in N[G]: let the statements speak of the whole sequence ("only finitely many v < omega1 with y_v in O"). By elementarity this is the same as the statement for v < d. One line should be added.

### 2.2 12.2: CORRECT AFTER REPAIR
By 16.1, 16.3 and with coupled filters (1.2). *In which sense do all options serve?* With 16.3 the error set of option b lies in the model of b, so it is not known to the model M over which r_s is random. This is harmless: the true option fails only at finitely many steps; serving is a part of each sentence phi_b, so at the other steps serving is *true*; and M can evaluate serving, as its parameters are in M. So M discards the steps that do not serve. That is where "one truth value for all options" is used.

### 2.3 12.4: CORRECT AFTER REPAIR
Y is in V[r_0], and Y n [d,h) depends on reals r_c with c outside N. For Y = {i : r_{s_i}(0) = 1}, (s_i) an enumeration of the nodes of V, the fusion of [S10] 2.5 makes the list depend on bits of r_s for nodes s in N' \ N. For these s 12.5 (1) would fail. With 1.3 the list depends only on N, the tower and h (in V), on r_0|N, and on Y n d, which is computed from r_0|N. So it is in V[r_0|N][r_2|N].

### 2.4 12.3: CORRECT. 12.5 (1): CORRECT AFTER REPAIR (2.1-2.3)
Checked line by line; *the models are the right ones.*
* N[G] n V[r_0] = N_1 for generic q; c_s is outside N, since s -> c_s is injective. Right.
* *s in V.* r_s = r_0(c_s). M = V[r_0 without c_s][r_2|N] contains s, the r_{s|b} (all s|b are in V) and the list. (r_0, r_2|N) is random over V for the product measure, so r_s is random over M. Right.
* *s in V[r_0] \ V.* r_s = r_2(c_s), M = V[r_0][r_2 without c_s]. Right. In both cases g is not in M, so M does not know the true option; hence all must be served, as the text says.
* The c_k are computed in M from the data. The finitely many levels where e_s and e_N differ do not matter for large k. Then 2.4 applies as read in [C25] section 3.
### 2.5 12.5 (2) and limits: CORRECT
The model V[r_0][g][r_2 without c_s] contains D. s is a limit of D by induction, and no point of D extends s, so v_s takes infinitely many values on D near s. The cases (1), (2) mix along one branch, as the hypothesis at s is only that all smaller nodes above w are limits on both sides.

## 3. Sections 9, 10, 13.1
9.1, 9.3, 9.4 agreed; 9.2 must be extended by the tagged options. 10.2 CORRECT. 10.3, 10.4 make no claim. 13.1 right as a demand. 13.2 is replaced by 16.

## 4. Section 11
### 4.1 11.1 needs one more clause
*Example.* p does nothing at the first random stage; the later sets have measure 1 if r(0) = 0, and measure 1/2 each if r(0) = 1. Then pi_0 = 1/2 and p is a condition. But "r(0) = 1" <= p|1 has no common extension with p. So P_c is not completely embedded.
**(iv)** *p|c forces pi_c > 0 for all c in [b,a).* Then for r <= p|c, r followed by p|[c,a) is a condition.
**Trimming (PROVED HERE).** *Let pi be a process for p on [b,a), without (iv), 0 < t < pi_b, t in V_b. Replace p(c), c >= b random, by {x in p(c) : pi_{c+1} >= t}. The result is a condition, forces pi_c >= t for all c, and has the process (pi - t)/(1 - t).* *Proof.* If pi_c >= t, the integral of pi_{c+1} over p(c) is >= t, so pi_{c+1} >= t on a set of positive measure. The integral of pi_{c+1} - t over this set is at least that over p(c), so >= pi_c - t. Coding stages and limits are clear. For (iv) use t/2 in place of t in the process. QED
**Positive start (PROVED HERE).** *Pi_c(p) > 0 for each condition p in P_[c,a).* Induction on a. If the last stage is random, an extension of p|c' decides that the last set has measure > e; multiply its process by e. For cofinality omega an extension of p|b decides pi_b > e; multiply its process by e and go on with pi. Otherwise supports are bounded. (A process for smaller random sets is one for larger sets.) QED
### 4.2 11.2: CORRECT AFTER REPAIR
(a) The inequality is right, but p(c) n p'(c) may be null where the process is 0. If pi_b + pi'_b > 1, trim. (b) "The supremum is constant below some extension" is not proved, and not needed: if y is the supremum of the values that can be reached below r, a value v gives the value v/y, so v <= y^2 for all v, y <= y^2, and y = 1. **(c), to be added:** *some extension forces Pi_{c'}(p) > x for all c' >= c, for some c* (trim a process with value > x at x). Every argument with a limsup needs (c).
### 4.3 11.3: CORRECT AFTER REPAIR
(iii) for "conditional measure of K" holds because K is closed: "the section has measure < t" is decided by finitely many bits. If the process of p starts at b' > b, induct on sup E: the section at b' of the null set is null in V_{b'}. Trim at the end.
### 4.4 11.4: CORRECT AFTER REPAIR
*Successors:* right. *Cofinality omega:* right with 4.2 (c) for clause (iii), and with trimming for p*.
*Form needed in 17.1, order type omega:* **the element of D is d_{j(r)}, j a clopen function of the random reals with finitely many values.** Let u be the infimum over errors of this kind. At a random stage finitely many pieces suffice up to eps; at a coding stage a single z decides the finite object; at the end p' is one element. So the same proof gives this form.
*Properness, S'(a):* for f in N[G_b] and eps there is a coding part f' <= f, extending a given good one on [b,c), such that outside an error process starting below eps the filter is generic for N[G_b]. It follows along a cofinal sequence of N n a: at each step only the tail is strengthened.
*Uncountable cofinality.* The bound c_n of the support of f_n is a P_{c_{n-1}}-name; to bound it one must strengthen earlier parts, infinitely often. **New proof (PROVED HERE).** Let u_b = u > 0. Let N contain everything, b = a_0 < a_1 < ... cofinal in N n a, a* the supremum, d_n > 0 with the sum of the 2 sqrt(d_n) below u/4. By S' below a the coding parts on [a_{n-1},a_n) can be taken such that the filters are generic for N up to an error w^n starting below d_n. In N[G_{a_{n-1}}] let f_n be below the tail of f_{n-1}, with an error process e^n starting below u_{a_{n-1}} + d_n. Its support and the elements read are in N[G_{a_{n-1}}], so bounded below a*; e^n is 0 or 1 at a*. Let
B^n_c = (e^n_c - u_c)/sqrt(d_n) + w^n_c for c >= a_{n-1}.
It is >= 0, starts below 2 sqrt(d_n), does not grow in the mean, and at limits is at most the lower limit of its earlier values. So C_c = max(0, u_c - (the sum of the B^n_c with a_{n-1} <= c) - (the sum of the 2 sqrt(d_j) with a_{j-1} > c)) is a process on [b,a*] with C_b > u/2. Trim it at u/4: this gives a condition p* in P_{a*} that forces C >= u/4. So u_{a*} > 0, no element of D has been met, e^n = 1 at a*; and B^n <= 1 there, so u_{a*} >= 1 - sqrt(d_n) for all n. Hence u_{a*} = 1. But in V_{a*} there is a tail t in D below f, and Pi_{a*}(t) > 0 by 4.1, so u_{a*} < 1. Contradiction. QED
So (M1), properness and bounding, holds if the coding posets are proper and bounding.
### 4.5 11.5: CORRECT AFTER REPAIR
The last sentence is false for 11.1 as written and true with (iv). Take r_i <= p_i|c in the dense set of size aleph1, with *equal* r_i, rather than equivalent p_i|c.

## 5. Sections 16.2-17
### 5.1 16.3: CORRECT
* m = 0: the approximating function is a finite object, so each error set is Borel in its own model. Right.
* m-1 to m: psi_t^o speaks of one model only, so some z_t' in g^t forces it; for almost all r_0 this gives an object from a countable set, with sentences on single models N^i[r_0]. The sets of these r_0 are measurable. Right. No joint genericity is used, so coupled filters (1.2) are allowed, and for Z_Y necessary.
### 5.2 16.4: CORRECT AFTER REPAIR
"The new conditions" at siblings must be coupled (1.1, 1.2). *Fronts of later coding stages:* the free set of a later condition is a name. Index the members by e in 2^K (the restriction of the generic function to K, those that contradict f being void). Then **the fronts are finite objects of V**; which members are void is a part of d(r), up to the error. K is one number for all stages and branches; H(K) is the maximum over the finitely many values of d. H and N' are in V. Right. Whether the bound of the new points is respected is seen at the coding stage itself; if not, leave the condition there unchanged. Errors that occur later need no action. Use 1.3 at each coding stage with the same K_n, F_n, h (all in V), so that the list is a clopen function in V of the reals with coordinates in N, as claimed. With step (3) of [S10] 2.5 it would not be. List each dense set infinitely often.
### 5.3 16.5: CORRECT AFTER REPAIR (as 16.4)
r_s belongs to the first random stage after s appears; a coding stage c_j may lie between. t is the branch below c_j, and r_s is random over V_n with s and the other random reals, which does not contain the generic of c_j. This is what the proof uses. Options above a later t' are a subset of those above t. Right.
### 5.4 17.1: CORRECT AFTER REPAIR
**Repair.** Let e^l start below u 2^{-l-3}/h, and let W_n = u_n(f_n) - h (sum of the e^l_n). As u_n <= h, W_n >= u/2 gives e^l_n <= 1 - u/(2h) for all n. At the end u_n(f_n) <= the sum over i of the e^{l_i}_n <= h (sum of the e^l_n) <= u_n(f_n) - u/2, a contradiction as in the text. The points attacked:
* *(i), measurable choice.* "u < x" is a countable union over finite objects of conjunctions of sentences on single models, so u is measurable in the common real. Gluing: a clopen choice of the objects up to eta costs at most h eta. So u_n <= the mean. The e^l do not grow in the mean, so W does not fall in the mean; the set where W falls by at most the allowed loss has positive measure, so it contains a real random over the countably many models. Total loss at most u/4 + u/4. Right.
* *(ii)* If u < x after the choice of the g^i, the witness is one finite object, and its i-th part is forced by a member of g^i. Right, for any filters.
* *Genericity from the readings.* This needs the form of 11.4 in 4.4: j_l depends on finitely many coordinates. Then the element d is fixed at a finite stage, and "d is in the filter" fails only at a finite stage, where e^l becomes 1. Since e^l stays below 1 - u/(2h), d is in the filter. With only "finitely many elements" the reading might never be decided along the constructed sequence, which is not known to be generic before the end. Dense sets of the models M^i_n are those of tails. Right.
* The reduction to "no branching": right, as in 16.3.
### 5.5 17.2: CORRECT AFTER REPAIR
With coupled fronts, dense sets listed infinitely often, and trimming in the use of 11.2 (a). The sum of the errors is finite at each finite stage, since it does not grow in the mean at random stages or at coding stages. r_s is random over the model with the list by 11.3. Right.
### 5.6 17.3 (and 13.3): OUTLINE; I found no error
The comparison of means needs only witnesses for *upper* bounds of the later u and *lower* bounds of the e^l; both are sentences on single models, so the theorem for the block applies to them (u >= x would not be such a sentence). Still to be written: clause (iii) for u on tuples at limits inside N n a, S' for tuples, and names of tails across blocks.

## 6. Verdicts
| Item | Verdict |
|---|---|
| 12.2 | CORRECT AFTER REPAIR (16.1, 16.3, coupled filters 1.2) |
| 12.3; 12.5 (2) and limits | CORRECT |
| 12.4; 12.5 (1) | CORRECT AFTER REPAIR (1.3, 2.3); the models are the right ones |
| 11.1 | needs clause (iv) |
| 11.2, 11.3, 11.4, 11.5 | CORRECT AFTER REPAIR (11.4 with a new proof for uncountable cofinality) |
| 11.6 | WRONG (1.1); replaced by 1.2, 1.3 |
| 16.1, 16.3 | CORRECT |
| 16.4, 16.5 | CORRECT AFTER REPAIR |
| 17.1, 17.2 | CORRECT AFTER REPAIR |
| 13.3, 17.3 | outline, no error found; not a proof |

**On paper now, relative to my repairs, which have no second reader:** (M1); (M2) up to order type omega for Z_Y with a tower with (U). **Missing for 11 Q T:** 17.3; fronts for the posets against partitions; the Souslin tree. **No value.**
**Next:** a reader for 1.2, 1.3 and 4.4 of this report; then 17.3.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
