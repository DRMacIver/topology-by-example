# Referee report on `property-B-12.md`, sections 20-22 and 26 (exact row 11P Q T), then 27 and 28

Material: the manuscript in the state of 06:00 UTC (sections 0-30); my report `property-B-check-26.md` = [C26]; `property-B-proof-side-11.md`, 1.1-1.3. Lean, READ with proofs: `PartitionTight/{Labels,Switch}`, part of `Reorder`; READ, statements: `PartitionTight/{Join,OneStep,Ground,Cover}`, `PartitionQSet/{Walk,Partition}`, `BoundedQSet.IsTower`. No build, no literature. "PROVED HERE" = my proof, no second reader.

**Result.** (1) *11P Q T:* I found no obstruction, but two places do not stand as written, also after the repairs of section 26: the positivity of the walks in 22.5, and the trimming lemma 26.2. I repair both here. **The value is not entered:** `checked: true` means that a second reader has confirmed the proof, and nobody has read these two new arguments (2.2, 4.2). The line for `values-B.yaml` is ready and tested (section 6). (2) *27.2 is WRONG* (counterexample in 7.2), so 27.3 cannot be applied, and 28.4 and the rows of section 29 fall back to "open". The row 11P Q T does not use 27 or 28.

## 0. Errors, most serious first
1. **27.2: the set of the x that are bad for P is not clopen, and cannot be covered as claimed** (7.2). This hits the main claim "each option has its own data; no joint choice is needed", hence 28.4 and 29.1, 29.2.
2. **22.4/22.5, also as repaired in 26.3: positivity of the walks is not proved for indices outside N.** The order now forbids new values 1 on A_l for l in F, d0 <= l < d+. Such A_l are not in N, so "by elementarity of N" (22.4) no longer applies, and 26.3 says only "by 20.3 as repaired". The case matters: b' and l are both outside N, and the tower and the closed sets are built together. *Repair:* Lemma 4.2, which uses that the closed sets are disjoint.
3. **Trimming, [C26] 4.1 and 26.2.** The author is right that my last sentence was wrong. But 26.2 is not complete either: the process can move at random stages outside the support, and shrinking there gives an uncountable support. *Repair:* 2.2.
4. **27.1:** "the values at x_n are the same" is false in general; the lemma is right, with a small change (7.1).
5. **20.2:** "equal below the splitting" needs an argument, since two branches have different generics later (1.2).
6. **22.5:** the failures at different steps belong to different error processes; "one of these copies has no error" needs that they are nested (4.4).

## 1. Section 20, with 26.3
### 1.1 20.1, 26.3: CORRECT
*Coupled systems:* at a stage Z_Y the siblings are f u e, e in 2^u, u a finite subset of free(f); stronger means a common f' and all f' u e. The route of 26.3 (20.2 for unbranched blocks in several models, branching stages as in 16.3 with coupled filters) is right. A shorter route also works: to strengthen along one branch b to f' u e, replace f by f'; the other siblings become f' u e', which are stronger than f u e', and later names of other branches are not touched. So branches can be treated one after another, and 20.1-20.3 hold for coupled systems with the given text.
The element read must have the form d_{j(r)}, j clopen. [C26] 4.4 states this for order type omega; the same class of errors works for every a: at a coding stage one z decides the finite object, at limits (iii) is unchanged, and for uncountable cofinality the proof uses only that e^n is 0 or 1 at a*.
### 1.2 20.2 (readings compatible for almost all r): CORRECT AFTER REPAIR
* *Along one branch.* Let R be the set of the r such that two elements read at steps in [k,L] are incompatible, or one of them contradicts r. R is clopen. If its measure is larger than the sum of the errors, "conditional measure of R minus the errors" is a process with positive start for the coding part s_L. By 11.2 (a) and trimming some condition forces r in R and no error. Then both elements are in G and agree with r, a contradiction. So the measure is at most the tail of the sum *for every L*, and the sets increase with L. Right. (The text says "no extension of s_l forces both"; it should be the incompatibility of the elements with each other and with r.)
* *Generic for N.* Each D occurs infinitely often. For d, d' among the elements read late, the set of the x that are below both, or incompatible with one, is dense and in N; the element read from it is below both. Right.
* *Two branches with splitting stage c.* Let x, x' be read along b, b', and R the clopen set of the r for which x|c, x'|c are incompatible. If its measure is larger than the two errors, some condition of P_c forces that the conditional measure of R at c is larger than the sum of the two errors at c. In V[G_c] the set of the later r with x|c not in G_c has measure at most the error along b at c (otherwise restrict to it); the same for b'. So for some later r in R both are in G_c. Contradiction. Pairwise compatible generic filters for N are equal. This also covers j(r) that depend on r beyond c.
### 1.3 20.3: CORRECT
The function d -> phi_b^d is not in N, but its restriction to the finitely many values of d(r) is, so D_b is in N. The set of the r where the late element decides negatively is clopen and of measure at most eps/2; it is added to the error as a process.
### 1.4 20.4: CORRECT ([C26] 1.3 in place of 16.4, as 26.3 says)
All w|b are in V_n n N[G], so in V_c n N[G] = N[G_c]. The branch t below c depends on coding stages of N below c, hence below n; so t is known in V_n. The list is in V[r|N]. r_s has a coordinate outside N and is random over V_m[the other reals]. If c < m, the model also knows the generic at c; this does no harm, as all options are served.

## 2. Trimming
### 2.1 26.2: the fault named there is real
My sentence was wrong. The author's estimate is right: over the kept part the integral of pi_{c+1} - tau_c is at least that over p(c), so at least pi_c - tau_c, and the drop e_c > 0 makes the new value positive at each point, also at limits.
### 2.2 The remaining gap, and its repair (PROVED HERE)
*Gap.* Let c be a random stage outside the support, and let the measure of a later p(c') depend on r_c. Then pi_{c+1} depends on r_c. If it falls below tau at c+1, one has to shrink at c. Nothing in 26.2 limits this to countably many c.
*Repair.* *Let N be countable with p, pi, b in N. After strengthening the coding part of p on [b,a), and after loss of an arbitrarily small amount of pi_b, there is a process which changes only at the stages of N and their limits.*
*Proof.* By S' ([C26] 4.4) there is a stronger coding part for which the filter is generic for N outside an error process w starting below a given number. Where there is no error, let c_2 be in N and c* = sup(N n c_2) < c_2. Then pi_{c_2} is in N[G_{c_2}], so it is determined by the filter on N n P_{c_2}, hence known in V[G_{c*}]. Give all stages in [c*,c_2] this value. (iii) at c*: from c* to c_2 the old process does not fall in the mean, and its last value is known at c*, so this value is >= pi_{c*} >= the limsup. Subtract w and replace negative values by 0. QED
Now 26.2 with S = the closure of N n a applies and changes only countably many stages.
*No circle:* S(a) needs trimming on [b,a), and for this S' on the bounded pieces [a_n,a_{n+1}), which is part of the induction hypothesis; the errors are summed along a cofinal sequence. In S(a) the coding part becomes stronger; u only increases. In the case of uncountable cofinality trim on [b,a*] with the model N used there. With this [C26] 4.1-4.5 stand.

## 3. 21.1, the Souslin tree: CORRECT
* *t is generic for T over N*: a dense open set in N contains a level below d. *E_t is dense in P_a n N.* Right.
* *The same P_a in V[t*].* T is ccc and adds no countable sequences, so omega1, the reals and CH are the same. For a statement phi which is absolute between V[G] and V[t*][G], p forces phi over V iff over V[t*]: a filter generic over V[t*] is generic over V, and if p does not force phi, some p' <= p forces the negation. The clauses (i)-(iii) of Z_Y, "positive measure", and the integrals are such statements, with the *old* name of Y. By induction on c, P_c is proper in V[t*] (11.4 there), so names of reals in V[t*] can be read from countable names, which are in V. Hence V[t*][G_c] and V[G_c] have the same reals, the next iterand is the same, and countable supports are the same. The induction must be simultaneous with 11.4 in V[t*]; the text has this. That V[t*] has new subsets of omega1 is irrelevant.
* *N[t]* is elementary in the corresponding structure of V[t*], and N[t] n V = N, so the answers and error processes are in N. [C26] 1.2 holds with N[t] in place of N, as both have the same reals; so new points can be kept off the A_l with l outside N.
* A is contained in the levels below d. For a = omega2 use 11.5. Right.

## 4. Section 22
### 4.1 22.4 for the plain order: CORRECT
For indices b' in N: right (finitely many values, one label with all parts). For b' outside N: the set of the labels obtained is a subset of omega in N, so "for each index it contains a good label" passes from N to V; for a label y a witness s' is in N. *The growing front:* a branch replaced by its sub-branches still forces what was forced, and for the next label one treats all sub-branches, merging the finitely many values by `exists_label`. So the join over all branches is one table on the set of *all* systems, with "along each branch" in its definition. This settles point (4) of section 24. *S^:* right (`On.under`).
### 4.2 Lemma: positivity for the restricted order (PROVED HERE; needed for 22.5)
*Let x be a name in N of a real outside all members of the family, S = the tree `nodesOf` of x, (s,w) in T_{S,eps}, s in N. Let b' be any index, m, K numbers, F a finite set of l >= d0. There are s' <= s in N and a label y with mark m, good for b', such that (s', w^y) is in the table, s' has no new points <= K, and no new value 1 on A_l, l in F, at the coding stages where s branches.*
*Proof.* *Constraint.* Let N_0 in N be countable elementary with s, x in N_0 (and b', if b' is in N), beta = N_0 n omega1 < d0. For l in F, A_l is almost contained in B_beta. Take L > K beyond the finitely many points of A_l \ B_beta, l in F. Consider systems s' <= s in N such that *new values 1 are >= L and not in B_beta, and no new point is <= K*. They have no new 1 on A_l. By 20.3 and [C26] 1.2 for N_0 (its proof keeps the new points off B_beta, and the filling uses only the value 0) each dense set in N_0 can be read below s, along all branches, by such an s', with any small error.
*Case 1: the tree T_{b'} is in N.* Put it into N_0. x is not in its body, so "some x|n is not in T_{b'}" is dense and can be read; the finitely many strings give y.
*Case 2: T_{b'} is not in N.* Then T_{b'} is infinite. Let delta > 0 be small compared with the free part eps 2^{-|w|-2} of the error. Let A be the set of the finite sets a of strings for which there is s' as above such that along each branch some member of a is an initial segment of x, outside an additional error starting below 3 delta. A is in N, as beta and L are. If some a in A is disjoint from T_{b'}, we are done. Suppose not. The set of the trees T_b, b an index, that meet each a in A is in N and contains T_{b'}, which is not in N; so it is uncountable. Let h be the number of branches of s and take p > h/delta different infinite trees T_1,...,T_p in it. Trees of the family with a common branch are equal (`IsDisjoint.disjoint`), so by compactness there is n such that no string of length n is in two of the T_i. Read x|n by some s' with error below delta; along branch b let the value be z_b(r). For each b the sets {r : z_b(r) in T_i}, i <= p, are disjoint. So for some i the set of the r with z_b(r) in T_i for some b has measure at most h/p < delta. It is clopen. Hence a = (all values) \ T_i is in A, with error below 2 delta, and a does not meet T_i. Contradiction. QED
*Several names x, and joined tables:* one after another, all parts being good for b', then one label by `exists_label`. *Additional l in F n Y, l < d0:* first fill A_l with 0 above K, as in [C26] 1.2. *Only trees of the form `nodesOf` are needed in 22.6.* I do not claim the lemma for all positive S.
### 4.3 22.5 (as in 26.3): CORRECT AFTER REPAIR (4.2, 4.4)
* *A move* for (b',m): first solve the task of the step by a system in N with new points > max(m,K) and no new 1 on A_l, l in F (20.3, 21.1, [C26] 1.2 (b)), then apply 4.2, then take a label that is larger than all new points of the domains in B_{d0} (finitely many up to a small error; where the bound fails, leave the condition at this stage unchanged). So the tree of walks is positive for all indices in N+, and as it is in N+, for all indices.
* *Change of F, K, tables:* `switch`, `reorder`, `join` allow a finer order, if the tables are positive for it. The systems are chosen by a function in N+, so the hypothesis "arithmetical" holds.
* *(i)* On the line label <= bd_j < num_{j+1}, and the marks are exactly the points of B_{d+}; new points lie above num_j and, in B_{d0}, below num_{j+1}. So no point of B_{d+} is used, except finitely many in all. *(ii)* l < d0 in Y: filled with 0. l in Y, d0 <= l < d+: no new 1 once l is in F. l >= d+: A_l is almost free. *(iii)* l < d0: by the dense tasks; d0 <= l < d+: points kept free for ever. Y above d0 is not used, so the list is in V[r|N], as 20.4 needs.
* N+ is necessary, as the author says: e_N is not in N, so the joint service of 20.3 is an external task.
### 4.4 One copy without error
For one copy of S let E_k be the event that the node w_k (its part for S) is not in S^. S^ is closed under initial segments, so the E_k increase with k. Each has an error process starting below eps. The least error processes for the E_k increase with k; their supremum is an error process for the union, by monotone convergence, and starts at most at eps. (The infimum of all error processes for one event satisfies the limit clause by the argument for u in 11.4.) So the copies have total errors with a finite sum, and 11.2 (a) applies as in 17.2.
### 4.5 22.6: CORRECT
A condition p with proper random parts is treated by its coding part with full random parts; p is brought back by 11.2 (a). `Lines.line` gives a line for each suitable submodel, so for N+. Clause 5 of `IsTower` gives (U).

## 5. The row
* *X* is a compact T5, HS space without convergent sequences: 16.1, 20.3, 20.4, [C26] 1.2, 1.3, [C25] 4. So A and B fail. **27 and 28 are not needed;** section 30 of the manuscript says "relative to these", which should be changed.
* *d = aleph1:* the list of tasks contains "decide h(k)"; at step k there are finitely many branches and values, all in V, and almost all steps succeed. So h is almost everywhere below a function of V. This closes, for 11P, the point which the author rightly marks in [C26] 4.4 (bounding only asserted). So b = s = cov(M) = aleph1.
* non(M) = aleph2 by the random reals; c = 2^aleph1 = aleph2 by 11.5; each Y contained in omega1 appears before omega2, so there is a Q-set; Souslin tree by 21; partition by 22.

## 6. The entry (tested on a scratch copy, NOT added)
```
- {id: measured-supports-11P-Q-T, values: '~BN, ~X, D, ~C, ~Hu, ~Me, ~R, M, ~E, ~Z, ~Co, ~O, Pa, ~A, ~B', kind: paper, checked: true, source: 'property-B-12.md sections 20-22 and 26, with the repairs of property-B-check-26.md and property-B-check-30.md'}
```
The code of `tools/universe_rows.py`, all four levels, on copies of the `values-*.yaml`: no contradiction with the rules or with a recorded model; the values fix exactly one of the 101 rows, that of `realised_qSet_partition_uniformity`. The rules alone leave A and B undecided there.
*Before it is added, a reader other than me should confirm 2.2 and 4.2* (also 1.2, third point, and 4.4, which are short).

## 7. Sections 27 and 28
### 7.1 27.1: CORRECT AFTER REPAIR
The choice of y_n is right: Delta(y_n,x_n) = a_n would give v_{x_n}(y_n) <= e(x|a_n). *Fault:* v_x(u) may be attained at a node x|b with b >= a = sup a_n (a may be less than |x|). This node is not on x_n, so the value at x_n can be larger than at x. *Repair:* use x|a in place of x. For fixed u with Delta(u,x) < a and late n, the nodes of x_n of number <= e(x|Delta(u,x)) are exactly those of x|a, so v_{x_n}(u) = v_{x|a}(u). And v_{x|a}(y_n) >= v_x(y_n) tends to infinity, so r of the y_n with different values > m at x|a can be chosen. The rest is unchanged.
### 7.2 27.2: WRONG
*Claim there:* the bad set of P is clopen and misses L. *Counterexample.* Let x be a chain with |x| >= a + omega, a a limit. By genericity of the r_s there are a_n increasing to a such that the points leaving x at a_n are, for each given finite set of nodes of x, finally on the side of x at them; so chains x_n through these places converge to x. In the same way let y_j leave x at levels b_j >= a and converge to x, and let D = {y_j}. Then L = {x}. Each node u with a point of D above it is a restriction of x or extends x|a. Let P be a finite set of such nodes. For late n those below a are restrictions of x_n and have no value at x_n, and all the others leave x_n at a_n and have *the same* value at x_n. So x_n is bad for *every* finite P, for late n. The bad set accumulates at x in L, so it is not clopen, and no finitely many O_j with "D n O_j finite" cover it (one of them would contain x).
*Why it matters.* The finite data of this option do not exclude that the true D, below another condition with the same data, has x_n as a limit. For w = x_n the true option then gives at w only one value c_o, known to the model over which r_s is random, and different for different options. A condition that knows r_s can choose options with c_o on the wrong side. This is again the case for which 16.1 needs *one common c for all options served together*. So 27.1 is true for the actual L, but "P is good at the true w" is not forced by finite data. **I see no repair in this form.** 27.3 (if the active true options have many values) is right as a statement.
### 7.3 28.1: the definition is fine
r is chosen after the index and the number of branches of s, and T(s) has the same branches as s, so there is no circle and the sums converge. The data must come from 27.2, and this fails. *Joint data for the branches of one s do not help:* then there is a common value c_s for each s, and infinitely many s may be followed for which r_s(c_s) is wrong.
### 7.4 28.2: no error found
*At a coding stage c:* for x in Q n N[G_c] with name x' the rule s -> T(s followed by x')|c is a strategy on P_c, defined in V; if G_c follows it, T(s,x')(c) is below x by definition, and legal for the K, F named by x'. One must choose among the infinitely many followed s one whose error at c is below a number given in advance for x; possible, as the errors at c have a finite sum. The hypothesis on Q is applied in V[G_c], where the new strategy lives. *Limits:* standard; the strategies must be taken up infinitely often. The lemma may be used for tasks which are dense sets, such as E_t in 21.
### 7.5 28.4: which model knows the list: right; the conclusion fails with 27.2
T is in V, and V_m[r|N] contains N[G_c] since c is the first coding stage of N at or after n; so M computes all values, and r_s is random over it. The idea that the list need not depend on q is right and useful. What is missing is that the true options are active at w.
### 7.6 Consequence
29.1 (11 Q T) and 29.2 (9 Q T) are not available from 27-28. For 11 Q T the obstruction 23.3 is again the state. 28.3, 29 were read only for this purpose.

## 8. Verdicts
| Item | Verdict |
|---|---|
| 20.1, 20.3, 20.4 with 26.3 | CORRECT |
| 20.2 | CORRECT AFTER REPAIR (1.2, two branches) |
| 21.1 | CORRECT |
| 22.4 | CORRECT for the plain order; not enough for 22.5 |
| 22.5 as in 26.3 | CORRECT AFTER REPAIR (4.2, 4.4) |
| 22.6 | CORRECT, given 22.5 |
| 26.1 | agreed, also on my error |
| 26.2 | CORRECT AFTER REPAIR (2.2) |
| 27.1 | CORRECT AFTER REPAIR (7.1) |
| 27.2 | WRONG (7.2) |
| 28.1, 28.2 | no error found |
| 28.4 | the model is the right one; the theorem falls with 27.2 |

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
