# Report 29: `axioms-14.md`, sections 8 and 9 (Tr in cell 6B with an uncountable Q-set)

Reader: not the author, 23 December 2026 (UTC). READ: axioms-14 sections 7-9; axioms-11 1.2 and 2; axioms-13 section 3; Reports 22, 27, 28; module headers of LEAN `MeasuredQSet`, `RandomKept`, `MeasuredModel`; `CreatureQSet/Numbers.lean`, `MeasuredQSet/Numbers.lean`, `Creature.lean` (definitions and statements). Nothing compiled. MEMORY = published, not read. "Report 8" = axioms-check-8.md, which was not read again. Notation of axioms-11: P(j) = 2^(k_j), w(j), C(j), T, K = K^delta, x_l; "K-good" = good as in axioms-11 2.2 (K escapes N). P_mu is the probability under mu.

## 0. Errors first

**Both rows stand, after repairs.** Several steps are wrong as printed; each has a repair below. Most serious first.

1. **9.3 step 2: "p decides the table at the nodes of length j + 1 by (S2)" is FALSE.** A table of level j is a function on 2^(h_j) strings, and h_j has no bound in terms of k_j. So the number of tables is not below C(j + 1), and (S2) does not apply. It applies to the value at *one* z. But then the thinned sets at a level depend on z and on decisions at later levels, so "the current tree p in N" and "the same nodes as C_i" need a new formulation. Repair: 2.3 (promised values, as in LEAN `Runs.lean`).
2. **9.3 steps 1 and 3, "probability >= 1 - eps at the end nodes"** does not survive the reading of values as in 2.3, where a promise has small probability. It is not needed: a small positive probability is enough (2.3, Claim).
3. **9.2, rounding.** eps_j = 2^(-j) w(j)^(-j) is too coarse. K_j has at least P(j)^(1/2) points, far more than w(j)^j, so an error eps_j at each point is not summable over K_j; the uniform weight on P(j) would be rounded to 0. Take **eps_j = 2^(-j) w(j)^(-j) / P(j)**. Then the error on all of P(j) is at most 2^(-j) w(j)^(-j). The number of rounded weights is at most (1/eps_j + 1)^(P(j)), a tower of fixed height over k_j, so below C(j + 1) for late j.
4. **9.2, fusion: "keep two bounds, each grows by at most the sum of the eps used"** does not follow. Fatou is applied to the *sum* Phi; one part may rise while the other falls. Repair: one bound (2.2).
5. **8.4, bracket: "properness and (E) hold for each countable N, since one may use a good N' containing N"** has no proof, and I see none: for x_l outside N the dense sets of N may only be met by conditions which fix x_l. It is true for K-good N (axioms-11 2.4). Consequence: (E) must be joined with K-goodness for **every** iterand. For MS this is written nowhere. Repair: 2.1 and 2.4.
6. **9.0.4 is itself wrong; 8.5 was right.** Q(T, Y) needs K-good models, not (I). So (T) has to be joined with K-goodness only, and the joint removal of labels for (T) and (I), named in 9.5 as a weakest point, is not needed.
7. 9.4 (ii) for MS joins two different choices of candidates (family F of 7.2, and the T^(M')) without saying how. Repair: 2.1 gives one choice for all.
8. *Values.* The list in 8.5 omits BE (b = c = aleph2), which the tool derives.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| 8.1, 9.0.2: a_delta, the invariant (I) | CORRECT |
| 8.2, 9.4 (ii): MS keeps (I), K-goodness, (T) | CORRECT AFTER REPAIR (2.1) |
| 8.3 as printed | WRONG (the author's 9.0.1) |
| 9.2: Laver forcing keeps (I) | CORRECT AFTER REPAIR (0.3, 0.4; 2.2) |
| 8.4, 9.3: Q(T, Y) keeps (I) | CORRECT AFTER REPAIR (2.3); step 4, the counting, is right |
| 8.4, (E) and properness for every N | NOT PROVED; for K-good N CORRECT, and enough (2.4) |
| 9.4 (i): (T) at a Laver real | CORRECT |
| 9.4 (ii): Silver, Laver, R | CORRECT |
| 9.4 (ii): Q(T, Y) | CORRECT, simpler than stated (2.5) |
| 9.4 (iii): Borel's conjecture | CORRECT |
| 8.5: Tr, ~E, b, d, s, cov(M), non(M), Souslin trees | CORRECT AFTER REPAIR (2.4) |
| 9.0.4 | WRONG, harmless (0.6) |

| Row of cell 6B | Tr |
|---|---|
| Q T | STANDS after repair |
| Q S | STANDS after repair |

## 2. Repairs (PROVED HERE)

### 2.1 MS: one choice of candidates for everything
Let N be countable, (T_u, mu_u) in N the part of the fusion condition above u, reading finitely many old names: tests C_m of measure <= 2^(-m), and weights psi. Let D in N be dense, a a point, K a slalom. *Bad* is the open event "a is in some C_m, m >= m_0, or a sum over j >= j_0 of w(j)^c psi_j(a)(K_j) exceeds theta".
For M' < omega choose in N a level L(M') whose nodes decide the terms with index < M', and let T^(M') be T_u with the part above each node t of that level replaced by a member of D with a nearly fair measure scaled to mu_u(t).
* The terms with index < M' have the same joint distribution under T^(M') as under T_u.
* phi_M'(z) = sum over m >= M' of P_{T^(M')}(z in C_m) has integral <= 2^(1-M'). The sum over M' is finite almost everywhere, and phi_M'(a) -> 0 as a is random over N.
* B_j(z) = sum over M' <= j of 2^(-M'-1) E_{T^(M')} psi_j(z) is a weight, a Borel function in N. As 2^M' <= w(j) for j >= M', the expected tail of the psi-sum from M' on under T^(M') is at most 2 times the tail of sum w(j)^(c+1) B_j(a)(K_j), which tends to 0 by (I).
So for late M' the bad event, with theta raised by eps, has probability at most P_{T_u}(bad) + eps, by Markov's inequality. This is all that the fusion of 7.2 needs. **Neither the Claim of 7.2 nor the pairs (J, sigma) of 8.2 are needed.** Without a it gives K-goodness; with a point t and the weights v(m) it gives (T) (2^M' <= v(m) for m >= M'). All these can be asked together. If P_{T_u}(bad) = 1 take any member of D. New names get late thresholds. At the end condition on the complement of the bad event (Conditioning Lemma).

*Souslin trees jointly.* The dense set for a node of height delta is in N[b], b its branch. The sequence (T^(M')) is an omega-sequence of members of N in N[b], hence in N, as in axioms-11 2.4 (c).

*(E) jointly.* Let (A, z) escape N, e' a name in N of a partial function, read continuously by T_u (use the step above once), k < omega. If P_{T_u}(bad) < 1, go up to a level at which the nodes t with P(bad | t) between eps' and 1 - eps' have mass < eps' (martingale convergence). At a node with P(bad | t) <= eps' there are infinitely many j in A with P_t(e'(j) = z(j)) <= 7/8. Otherwise g(j) = "the v with P_t(e'(j) = v) > 7/8" is a function in N which captures (A, z).
Take such a j >= k and condition T_t on the event that e'(j) is undefined or different from z(j), of probability >= 1/8. This is a condition of N, refutes z at j, and the bad event has probability at most 8 eps'. Any members may be used in the Fusion Lemma, so b_k stays small. QED

### 2.2 Laver forcing: one bound
Put Phi = C-part + psi-part and ask only Phi^t(a) < theta_t < theta* < 1. The psi-sums are taken from thresholds so late that they are small; the terms before the threshold are decided by the interpreting condition. New names (tests or weights) enter at a node t with a threshold depending on t, such that their part of Phi^t(a) is < eps_|t|. It exists because the limit functions at t are Borel functions in N, so the C-sum is finite at a and (I) applies.
Items 1-5 of 9.2 then give infinitely many successors t i with Phi^(t i)(a) <= Phi^t(a) + 2 eps_|t|. At the end the C-part is < 1, so it is 0 once decided, and the psi-sums are finite.
*Checked:* the counting N_j <= w(j): L_j is about 2^(2^B/(j+2)) with B >= 8 C(j) >= 8 P(j-1), far above j P(j-1). A pure extension keeps the limit functions, as it keeps infinitely many successors of each node; so passing to members of D at a front changes nothing. The limit functions are determined almost everywhere only; a avoids the null sets of N.

### 2.3 Q(T, Y) keeps (I): 9.3 written again
*Data.* C = C_i in N is the current tree, reading the first i names (tests from their thresholds on; tabled psi^e rounded as in 0.3). By (S1) the numbers h_j may be bounded in N. V_j is the number of possible values at one point z of all active psi_j together. The product over i < j of 4 V_i is at most C(j) for late j (LEAN `prod_le_of_tower`: towers of fixed height).

*Kept nodes and promises.* Let n be a level, u a node of length n, z a point, E_u(z) the closed event "z is in no active test, and all promises made below u hold", with P_u(E_u(z)) >= beta_n. Go up level by level. At a kept node s of length j with event E_s and P_s(E_s) = beta > 0:
 * keep the labels d with P_{sd}(E_s) >= beta/2. They have at least the part beta/2 of the label set, since the mean over d is beta;
 * at each of them promise the value v of the active psi_j(z) which has the greatest probability together with E_s. So P_{sd}(E_sd) >= beta/(2 V_j);
 * pass to an evenly rich subset.
As long as beta >= 1/(8 C(j)) this costs one unit of the norm (LEAN `Creature.thin`: a part 1/(16 C(j)) is enough). The losses up to j are at most the product of the 2 V_i, so the bound holds for late n. At levels outside T only the promise is made. Each choice at s depends on z, on s and on the promises below s, not on later levels. It is a Borel function of z in N. The kept tree has one promise for each kept node.
All branches of the kept tree lie in the closed event: every node on them has positive probability for the promises made so far, and the tests and values are decided at finite nodes. So subsets of the kept label sets do no harm.

*Fixed points.* For given z there are at most nodes(j) kept nodes at level j, each with at most j C(j) fixed points.

*Weights: no removal of labels is needed.* Let B_j(z) be the mean, over the starts n <= j and the kept nodes sd of length j + 1, of the promised values. It is a weight and a Borel function in N. There are at most (j+1) w(j) such pairs, so **every** promised value v satisfies v(K_j) <= (j+1) w(j) B_j(a)(K_j). By (I) the sums of w(j)^c times the largest promised v(K_j) converge, and the tails from n on tend to 0. So the choice of the kept nodes does not depend on K at all, and step 2 of 9.3 is superfluous.

**Claim (next tree).** *Let u be a node of length n of the kept part of C, beta > 0, D in N dense. For almost every z with P_u(E_u(z)) >= beta there is a pure p' <= C|u in N, below members of D at all nodes of some level, with P_{p'}(E_u(z)) >= beta/4.*
*Proof.* Fix the finitely many promises. If not, let A be a closed set of positive measure of exceptions and A_b = {z in A : E_u(z) holds at b}. b -> lambda(A_b) is upper semicontinuous with mean >= beta lambda(A), so the closed set Z = {b : lambda(A_b) >= (beta/2) lambda(A)} has measure >= beta/2. Thin C|u level by level, keeping the labels at which the measure of Z is at least half of that at the node; if beta >= 1/(8 C(n)) this costs one unit at each node, and all branches of the result are in Z. Extend purely into D by (S1).
By Fubini the mean over z in A of P_{p'}(E_u(z)) is at least beta/2, so it is >= beta/4 on a part of A of positive measure. By elementarity p' can be taken in N, against the choice of A. QED
This replaces steps 1 and 3 (there with 1 - eps). The factor 4 for each stage is absorbed by C(j).

*Candidates (step 4).* For each n in T and each z let C_i^(n)(z) consist of the kept nodes of C_i for z up to n and, above each of them, the p' of the Claim (the first one in an enumeration of the countable set N cap Q which is in the model for N). Before that, prescribe at all nodes beyond n: omit x_l(j) for the first i members l of delta minus Y, and x_l(j) in u_d where possible for the first i members of delta cap Y. All labels then have this property, so it passes to the kept subsets. Each C_i^(n)(z) is a member of N and depends on z in a Borel way in N.
Let Fix_j(z) be the union over n <= j of the points fixed at level j by the kept sets of C_i^(n)(z) formed from level n on. It has at most (j+1) nodes(j) j C(j) <= w(j)^2 points. The uniform measure on it is a weight, so by (I) Fix_j(a) misses K_j for j >= j_0. **So the counting at late n is right:** n <= j is the only range which matters at level j, and the union is taken in N, before a is inserted and before n_(i+1) is chosen.
Choose n_(i+1) >= j_0 so late that (1) 1/(8 C(n)) is below the probabilities reached; (2) the tails of the first i + 1 names are < 2^(-i); (3) each branch has a node in [n_i, n_(i+1)) at which x_l is possible, for the first i members of delta cap Y; (4) the thresholds of the new tests are such that the new tests add less than 1/8 of the probability kept (the sum of their probabilities is finite at a).
*Limit.* As in 9.3: (R0), (R1*) for l < delta by the prescriptions, for l >= delta since x_l(j) is in K_j and not fixed for late j; q is N-generic; all branches of q lie in all events E, so a is in no test from its threshold on, and the promised values are the true ones. So (I) holds for N[G]. The clause with interpretations is as in axioms-11 1.2, averaging over the index of the interpreting condition. QED

### 2.4 Two separate tracks, and Tr
(I) is used for one thing: V cap 2^omega is not null in the last model. For it take M in V, delta = M cap omega1, and the point a_delta; no other requirement is joined.
For **Tr** no point a occurs. T'' is applied with K-good models throughout. Needed for each iterand: from a K-good N, and (A, z) escaping N, an N-generic q forcing both to stay.
* Silver, Laver: every N-generic condition keeps K-goodness (Laver property: axioms-11 2.2 (a)); (E) by Report 8. R: no reals. Q(T, Y): axioms-11 2.4 (b), checked in Report 22. MS: 2.1.
* *The step at E2* (axioms-13, Case (A)) meets sets D(i, k) which are not in M, so plain (Meet) does not give a K-good M[x]. Do it as (E) in 2.1. For T_t reading e_i and a late level L, G' = {(n, l) : l >= L, P_t(e_i(n) = x(l)) > 7/8} is a function n -> l: two values l < l' would give P_t(x(l) = x(l')) > 3/4, but this is at most 1/2 + b_l'(mu_t). G' is in M.
  Use these G' in place of G_{T,i} in the definition of the g(T, i, T', i'). In Case (A) infinitely many l in a have P_t(e_i(h(l)) = x(l)) <= 7/8; condition on the complement for one of them. Case (B) is the same. So q' keeps M[x] K-good and makes the pair escape. The rest of the proof of T'' is unchanged.
* Properness, the aleph2-chain condition and CH at the stages: only K-good models are used (Report 22, 2.4).

### 2.5 Borel's conjecture
*(i).* Checked line by line. The convergence of the rho^(e,s,k) along the successors is obtained in M; x is outside M, so it is no atom of lambda^(e,s); the pieces of A_j are clopen and separate points. Only finitely many successors are removed at each node, so this can be joined with everything done for Laver forcing. The threshold v(m)^(-m) depends on s only. The rounding error is summable since r(m) >= w(r(m-1)+1)^m for almost all m.
*(ii).* The tail has to keep (T) and K-goodness. Silver, Laver: slaloms with m + 1 candidates. MS: 2.1. Q(T, Y): axioms-11 2.6 (ii), read in Report 22 with exactly this joining. It uses of the Mathias real T only that T dominates a model containing r, w and v; a Laver real does.
The removals for (T) are tiny parts, made in sets as in (F2); by (F3) they create no fixed point. Removals for (I) do not occur (0.6, and by 2.3 there are none).
*(iii).* The model M, the point x and the condition are chosen in the order required: M contains the names, x is in X minus M, q as in (i), then the tail. If X appears at a stage eta and r at a later stage eta', read V[G_eta'] for W. Correct.

## 3. The values
s and cov(M) are at most non(N) = aleph1 (Rothberger; s <= non(N)). b > aleph1 by Laver reals, so d, non(M) > aleph1, ~Pa, and b = c = aleph2, that is BE. t <= s = aleph1, so ~C, ~Co, ~TC. ~E by the coding, so 2^aleph1 = c. T row: MS and Q jointly with K-goodness (2.1; axioms-11 2.4 (c)), Silver and Laver as in the earlier rows. S row: R.

*Search for a contradiction.* The library's model of the same rows (Laver forcing with measured posets) satisfies localisation below one bound, and so ~Tr. No conflict: here LB fails, since a narrow slalom for x on long blocks would tie two late coordinates of an MS real. P-points of character aleph1 (PT) are destroyed by Silver and MS reals. Laver and MS stages do not disturb each other: MS is bounding and random reals stay random under both.

## 4. Entries
`tr-ms-cell6B-qset-tree` and `tr-ms-cell6B-qset-souslin`, `checked: true`, added to values-Tr-2.yaml in this folder. Tested before on a scratch copy of the tables: no conflict at the levels lean, ordinary, checked and paper; models 1382 to 1384 (checked), 1415 to 1417 (paper); 65728 combinations as before. Each entry lies in exactly one of the 101 rows, and neither row had a model of Tr. The copy under notes/ was not changed, so the repository's tables do not yet count them.

## 5. Not checked, and weakest points
2.3 and 2.4 have no further reader; they are the points to attack next. T' and T'' beyond Reports 16 and 24; (E) for Laver forcing (Report 8); the published limit theorems (MEMORY). Q(T, Y) is one-sided, with the place parameter i at the i-th level of T; the library's theorems are for the two-sided poset, so they support 2.3 by analogy only.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
