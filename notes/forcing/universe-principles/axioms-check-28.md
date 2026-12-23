# Report 28: axioms-14.md section 7 (Tr in cell 10 by the poset MS)

Reader: not the author. LEAN = statement read, nothing rebuilt; MEMORY = published, not read here. W is a stage model, V the ground model, "Report 27" = axioms-check-27.md.
*Independence.* I reached the verdicts and repairs 1-3 below from the manuscript and the library. A command then showed me the first page of Report 27 (its result and error list); I read its section 2 only after that.

## 0. Errors first

**No statement needed for a row is false. All six rows stand**, relative to Theorems T' and T'' (Reports 16, 24). Repairs, most serious first:
1. *7.5, joint one-step property of MS.* "Finitely many members of F at each step" is not enough: the light sets of these members have no small union, since their number depends on the index. Repair in 2.1. (Report 27, 2.5 has the same repair, found separately.)
2. *7.5, (E): "restrict to the infinitely many i at which the sets chosen in N avoid the first few far points"* has no proof in the text, and N need not be good. It follows from LEAN `exists_catches` (2.2). **Report 27, 2.6 gives here a stronger statement** ("a point outside N meets the union of a sequence of light sets of N with summable weights only finitely often"), **which is not proved for an arbitrary N**, as that union need not be in V. The weaker statement is enough.
3. *7.2, "the same argument with interpretations"* and *7.3, Sacks property*: the clause needed at limits is not written. Supplied in 2.3.
4. *7.5, (E)* does not say that the points x_l with l outside Y and x_l in N, once listed, are removed from the conditions chosen in N (Report 12, 3.3, step 2). They must be.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| 7.5 one-step property for MS; for Silver forcing | CORRECT AFTER REPAIR (2.1) |
| 7.5 (E) for the coding poset | CORRECT AFTER REPAIR (2.2) |
| 7.2 Claim | CORRECT |
| 7.2 Proposition (fusion) | CORRECT; clause for limits supplied (2.3) |
| 7.1 Conditioning Lemma (entropy bound), Fusion Lemma, limits, no ties, (Meet) | CORRECT (2.4) |
| 7.3 | CORRECT AFTER REPAIR (2.3); Miller forcing and the limit theorem: LEAN for the systems of `RandomGuess`, else MEMORY |
| 7.4 | CORRECT |
| 7.6 dominating reals refute the lemma of section 5 | CORRECT. The positive statement for |I_n| <= h(min I_n) is a sketch, NOT CHECKED, not used |
| 7.7 r = aleph1 < d gives not Tr | CORRECT (u = r by Aubrey: MEMORY) |

| Row of cell 10 | Tr |
|---|---|
| power T, power S, plain T, plain S | STANDS |
| Q T, Q S | STANDS after repairs 1, 2 |

## 2. Details

### 2.1 MS has the one-step property of `RandomGuess/Basic.lean`
LEAN `tests`: a name t to be caught is a sequence of relations t(i) in V whose value at *each* point has weight <= 2^(-i); it is caught if t(i)(y) is inside S for infinitely many i.
Let u be a node of (T, mu) in M, av(z) the event "z avoids the names from their thresholds on", H = {z : mu(av(z) | u) > 0}, D dense in M. For each i the Claim, for the dense set of the members of D which decide t(i), gives a countable family F_i; the sequence (F_i) is in M. The function "first member of F_i which serves z" is measurable on H.
So there is in M a clopen function j_i with finitely many values such that, outside a set of measure 2^(-i) in H, the member number j_i(z) of F_i serves z. Let A_i be the relation whose value at z is the value at z of the relation which member j_i(z) decides for t(i). It is a finite combination of relations of V, so it is in V, its value at each point has weight <= 2^(-i), and (A_i) is in M.
If y is in H, then member j_i(y) serves y for almost all i, by Borel-Cantelli in M. As (A_i) is caught, there is i >= k with this and A_i(y) inside S. Take this member at u: it is in D, forces t(i) to be caught, and gives the bad event probability <= eps. If y is not in H, only the catching is needed. Each node u has its own i. QED
*Good submodel:* a double sequence in M[G] is free from the diagonal on since the bad sets of row i have measure <= 2^(1-i) in all and y is random over M[G]. The trace is kept by genericity.
*Silver forcing.* Above the 2^n stems of step n let the i-th candidate decide t(i + n). The union of the 2^n values has weight <= 2^(-i), the sequence is in M, and one i serves; for the names to be avoided use `Good.select` at the same time.
*Miller forcing, posets without new reals:* LEAN `steps_miller`, `steps_totallyProper`. The other clauses of LEAN `IsCompanion` (isomorphism condition, small names) hold for MS, whose conditions are sets of strings.

### 2.2 (E) for the coding poset, for every countable N
*No joint property is needed.* Each stage model is `Supplied`, by 2.1 and LEAN `supplied`, below the trivial condition; and in such a W the argument works for each countable elementary N, good or not. So it applies to M[x][G_beta], for the x and q' chosen in Theorem T''.
*Property (P).* Let (G_i) in N be a sequence of light sets of V of weight <= 2^(-i) and b a finite set of l with x_l not in N. Then for infinitely many i no x_l, l in b, has an initial segment in G_i. *Proof.* LEAN `exists_catches` holds for each N with the usual parameters and gives a stage delta: for l in b below delta this is its conclusion. For l in b, l >= delta, x_l has only finitely many initial segments in the light set S of the stage, and G_i is inside S with strings of length >= i. QED
A single light set E of N, applied to its tails, gives: x_l has only finitely many initial segments in E.
*The step.* State: end nodes s with F in N, F within a light set E in N, the strings of the walk from s in S and not met by the listed far points. Let b be the listed l with x_l in N' minus N.
1. In N, as in Report 12, 3.3: for each i a level m_i, r_i below F above the m_i-th node of the walk, in the next dense set of N, reading the name e, omitting the listed x_l with l outside Y and x_l in N, a light set G_i for r_i, and a big node u_i of r_i above which G_i has weight <= 2^(-i-3). e has three values (0, 1, undefined). Such r_i exist by the fusion, which has finitely many nodes at each step.
2. By (P) the set I of the i such that no x_l, l in b, meets the path from the m_i-th node of the walk to u_i, or G_i beyond |u_i|, is infinite. I is in N'.
3. For i in I and each successor v of u_i, let a = b minus Y and u = u_i v. *F^y is a condition:* at big nodes at most |a| strings are removed and, by the weight of G_i, at least two stay, also for the union of two tuples; the removed strings form a light set of V; at other nodes nothing is removed as y does not meet G_i; labels with index in Y differ from those of y from some level on.
   So two tuples cannot force different values, e_u is a function, and it is in N since the definition speaks of all tuples with index outside Y. By escape there is n in A, n >= k, with F^(x_a) not forcing e(n) = z(n). As all nodes of length >= l(n) decide e(n), some node t of F^(x_a) has F_t forcing "undefined or different". F_t is in N and lies within the *same* G_i, so the next walk is not met by b either.
4. Let B_i consist of the path to u_i, G_i beyond |u_i|, and the paths from u_i v to t_v. Sum of the last over all v: at most 2^len(e) times the sum of 2^(-len m), m > e = |u_i|, which is <= 2^(-2e-2). So the weight of B_i is <= 2^(-i), after a shift of the index. (B_i), i in I, is in N', not in N. `Catches` for N' gives i in I with B_i inside S and free of the first points outside N'.
*Labels in the limit tree q.* x_l in N: by the list. x_l in N' minus N, l not in Y: the paths avoid it from the step at which it is listed. The same with l in Y: missing successors occur only at the u_i and lie in G_i. x_l outside N' and listed: `Catches`. All others have only finitely many initial segments in S. So q is a condition; it is N-generic, and refutes z for each name and each k. QED
*Attack: one-sidedness.* With a two-sided coding F^y would have to contain some points and omit others, and two tuples could disagree. Here all demands are "omit". The clause for l in Y asks for x_l at big nodes only, and q has no big nodes on the paths.

### 2.3 The clause for limits
Let r_i in M decide the names C_m, m < i, as C*_m, with y outside C*_m for m >= m_0. It is enough to find some i and a start below r_i for which the bad event of C_m, m >= i, is improbable.
*MS.* Take (T_i, mu_i) in M below r_i reading the names. The sum over m >= i of mu_i(z in C_m) has integral over z at most 2^(1-i). By Borel-Cantelli in M it is < 1/4 at z = y for almost all i. Start the fusion of 7.2 there.
*Sacks property.* Below r_i there is a condition of M and a cover in M of the union of the C_m, m >= i, by a set of measure at most the sum of (m - i + 1) 2^(-m), which is 2^(2-i). For almost all i it omits y. Then every M-generic condition below serves. *No new reals:* some condition of M below r_i decides the whole sequence; same count.

### 2.4 Sections 7.1 and 7.2
* *Entropy.* The density of nu is 1_C / c, so the relative entropy is log(1/c) and the D_k sum to at most this. b_k(nu) <= nu-mean of |mu_k - 1/2| plus nu-mean of |nu_k - mu_k|; the first is <= b_k(mu)/c, the second <= (D_k/2)^(1/2) by Pinsker and Jensen. Correct.
* *Fusion.* At a level k in [L_(j-1), L_j) three groups contribute: the finished parts <= eps/2 by the choice of L_j, the part over w_j at most half its mass, the untouched parts at most b_k(mu). Masses of nodes of length <= N are kept. D is used for finitely many trees only, so it may be outside M. Correct.
* *Claim.* A_b is a closed set depending on b upper semicontinuously; also lambda(A_b cap [s]) for each s, so C is closed. T' is chosen inside C, so the bound holds at *every* branch of T' and mu' is arbitrary. A mean >= 1 - eps/2 gives at least half of [s] with value >= 1 - eps, and such z lie in A. This contradicts maximality. Correct.
* *Fusion for y.* Nodes at which the bad event has conditional probability 1 have total mass <= beta_n, so beta grows by <= eps. In the limit each finite part of the bad event has a frozen mass. The complement is closed of positive measure and contains a condition by the Conditioning Lemma. Correct.
* *The two uses of MS are separate*: T'' uses (Meet) with sets depending on a, 7.2 another generic condition. Both speak about V[G] through forced statements, so no common q is needed.

### 2.5 The values
non(M) = aleph1 by (Meet) and Report 24, 2.5 and 2.6; cov(M) <= non(N) = aleph1 in the non-Q rows; in the Q rows both by LEAN `meagreUniformityEqAleph1In` and `meagreCoveringEqAleph1In`, which ask only for `Supplied`. b and s are <= non(M). d > aleph1 by Miller reals, so ~Pa; ~Z by b = aleph1. ~BE since b < c. Q-set and 2^aleph1 = c: LEAN `last_model`. Trees: (Meet) for MS and Silver forcing, LEAN for Miller and the coding posets; in the S rows destroyed as in the earlier rows. Plain rows by Proposition C.
*Attacks that failed.* Bounded localisation refutes Tr: it fails, as a narrow slalom would tie two late coordinates. MR with Me gives PT and so not Tr: r = c, as x splits all old sets. A Laver-type bound on x: excluded in the same way. The older models of not Tr in the Q rows have neither Silver nor MS stages.

## 3. Report 27, sections 2.4 and 2.5
2.4 (interpretations): CORRECT. The library does not ask that the interpreting conditions decrease, and the argument does not use it. 2.5: CORRECT, the same as 2.1 above; for Silver forcing the index must be shifted, as there. 2.6: conclusion CORRECT, but its last reason in the fourth point is to be replaced by (P). I agree with its verdicts on section 7.

## 4. Entries
Added to `values-Tr-2.yaml` in this folder, `checked: true`: `tr-ms-cell10-{power,plain,qset}-{tree,souslin}`; the lists of 7.9 with ~BE. The copy under notes/ was not touched.
Test on scratch copies of one snapshot of notes/: no conflict at the levels checked and paper; models 1317 to 1323 (checked), 1351 to 1357 (paper); clauses unchanged (251, 255) and the number of combinations unchanged (65728). Each entry lies in exactly one of the 101 rows, the six rows are different, and none had a model of Tr before.
Weakest points: 2.2 (paper only), and T' and T'' themselves.

## 5. Log (UTC, 23 December 2026, from `date`)
05:31:55 start; 05:37:05 library read, own verdicts reached; 05:39:36 sections 2.3 to 4 of Report 27 opened; 05:41:14 writing. No Lean build, no web search, no git operation, no memory note used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
