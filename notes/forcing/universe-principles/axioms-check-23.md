# Second reader's report on axioms-12.md: Theorems V and V+ (Tr in cell 6 without a Q-set)

First `date` 04:15:31 UTC, written 04:19:46 UTC, 23 December 2026. Labels: PROVED (here), READ (where), MEMORY. "Report 8" = `axioms-check-8.md`. No Lean was built. Taken as given: Theorem S and Lemma M'' of `axioms-4.md` (checked in `axioms-check-7.md`), and Report 8.

## 0. Errors first

1. **1.5 (iii), "the same for intersections": GAP, repaired (section 4).** The formula Psi(u) =* (R_i(u_i;y)) is known for almost all u for the uniform measure. But u cap u' has density 1/4 and lies in a null set of such u. The order of the argument must be changed; nothing else.
2. **1.4 (c), "measure 0 or 1": reason incomplete.** H^n_y need not vanish on finite sets for the exceptional y, so the set need not be closed under finite changes. A shorter argument needs no such closure (section 3).
3. **1.4 (a), (b), the errors:** "0.99" and "0.98" must not enter the exceptional sets of y. Take the majority over the good b only (section 3). Wording.
4. **4.3:** the set p0 must lie inside E (the condition which forces the assumptions on Theta). The text says so only in brackets.
5. **S\* in 1.3 is not the poset of Report 8:** its functions take values in finite sets given in the ground model, not in 2. The proofs of finitely meeting, proper, bounding, and keeping Souslin trees are the same (finitely many values on each block).

**No theorem is false, and no gap remains. Theorems V and V+ are CORRECT AFTER these REPAIRS, and the four entries stand.** The repairs 1 and 2 are mine and have no other reader.

| Step | Verdict |
|---|---|
| 1.1 reduction to (0) | CORRECT |
| Fact 1_mu; (E_mu) for S*, no new reals, limits | CORRECT |
| **(E_mu) for sigma-centred posets** | **CORRECT** |
| 1.3 reflection, step (1), step (2) | CORRECT |
| 1.4 (a), **(b)** | CORRECT (wording, item 3) |
| **1.4 (c)** | CORRECT AFTER REPAIR (item 2) |
| 1.5 (i), **(ii)** | CORRECT |
| 1.5 (iii) | CORRECT AFTER REPAIR (item 1) |
| 1.6 | CORRECT |
| 4.1 tower | CORRECT (argument in section 5) |
| **4.2 Freezing Lemma, Consequence** | **CORRECT** |
| **4.3 Case 1, Case 2**, diamond | CORRECT (item 4) |
| All values of the four rows | CORRECT |

## 1. (E_mu), sigma-centred

I checked the two inequalities. w^n(E')(B) >= 0.9 mu(B), because the Boolean value of "mu(E' cap B) > 0.9 mu(B)" is above r, which is in C_n. The density w is at most 1 and zero outside N, so w > 1/2 on a positive part of B cap N. Where j is in A_y, E' is contained in {e'_y(j) = z_y(j)} and disjoint from {e'_y(j) = 1 - z_y(j)}; so the densities are >= w and <= 1 - w.
Centred (not only linked) is used, for finite additivity of w^n. Countable additivity follows from w^n <= mu. The densities w_j^v are computed in M from U_n and the name; E' and N are not in M, and are not needed there. So e_y is in M[y] for almost all y. There are countably many names and k, so the captured set is null. Correct.
Limits: Fact 1_mu is applied to M[G_(gamma_n)] and quotient names, and "escapes on N" is a statement on a Borel set of y with code in the stage. Correct.

## 2. 1.3

*Reflection.* The restriction of the name of Theta to the names of V_xi is, for a club of xi of cofinality omega1, evaluated in V_xi. A condition of P has bounded support, so for large xi the block partition and the first condition of the iterand at xi are free. The tail then forces that Theta extends Theta|W, on E.
*(1).* y' is in M[x][H][G|M], and y' cap A =* Theta(x_x) cap A =* Theta(x_b), as A is in U. N is chosen in U[x], inside E. Correct.
*(2).* As A is in N', "not almost equal to a member of N'[b][y]" is "escapes". M[x] is computed in N'[b][x|c]. Correct.

## 3. 1.4

*(a)* For b in the good set (measure > 0.99 of t) the relation fails only for y in a set of measure 2 eps. So for y outside a set of measure 10 eps it fails for less than 1/5 of the good b, and the majority over all b in t is right. The same in (b).
*(b)* If the choice fails at m, then for each u_m with a section of positive measure the set of bad r is null: otherwise it contains a closed set of positive measure, which is a legal R_(m+1). The limit u is in each {(u_0,...,u_m)} x R_(m+1), as these sets are closed and nested. So L_m is wrong at u on a_m for each m, against (a), since Psi(u) cap A_(a_m) =* Psi(u_m). Z = {u_m : the section is not null} is Borel and not null by Fubini. Psi enters only through single sets Psi(u_m). Correct.
*(c), repaired (PROVED).* Additivity for most pairs gives a homomorphism H_y: for each u, L'_y(b) + L'_y(b+u) is the same mod finite for most b (write b' = b + c and use additivity three times). For the comparison: K_y = {u : H^n_y(u) = H^(n+1)_y(u)} is a measurable subgroup. If K_y is not the whole group, its measure is at most 1/2. The measure of {(u,y) : u not in K_y} is O(sqrt eps_n), so K_y is the whole group for all y outside a set of measure O(sqrt eps_n). These are summable. So almost every y has H^n_y constant from some n on, and Psi(u)_y =* H_y(u) for almost all y, by Borel-Cantelli in n. QED

## 4. 1.5

*(ii).* T_(i_(n+1)) depends on coordinates up to i_(n+1), and Q has only i_0, ..., i_(n+1) among them; so the probability for "agree on Q" is r_(i_(n+1))({i_0,...,i_n}). If it is >= eta for all n, infinitely many disagreements have probability >= eta. But both sides are Psi(u|Q) mod finite, as Theta fixes the ground set belonging to Q. Correct. The negation used is: some finite F has r_i(F) < eta for almost all i. The error of the most frequent value is at most r_i(empty). Correct.
*(iii), repaired (PROVED).* First only sums: u, u', u + u' are each uniform, so almost surely all three are represented by R_i for almost all i. For fixed y the events R_i(u_i + u'_i) != R_i(u_i) + R_i(u'_i) are independent, so their probabilities p_i(y) are summable. By the stability theorem for homomorphisms between finite groups (Blum, Luby, Rubinfeld; MEMORY; error O(p_i), independent of the size of the target) there are homomorphisms h_i(.;y) equal to R_i outside probability O(p_i(y)).
 So Psi(b)_y =* (h_i(b_i;y)) for almost all b. For *every* u write u = b + (b+u) with b random; as h_i is additive, Psi(u)_y =* (h_i(u_i;y)) for every u, for almost all y. *Now* intersections may be used: for random u, u' the k-th coordinate is the parity on C_k. If |C_k| >= 2, then parity(u cap u') + parity(u) parity(u') is a nonzero polynomial of degree 2 in independent bits, so it is 1 with probability >= 1/4. This can happen for finitely many blocks only. Theta(omega) = omega excludes C_k empty. QED
*The member of C_k lies in 2^g(k):* otherwise a random union of the sets 2^g(k') moves mod finite, against Theta fixing the sets of U. Correct.

## 5. Section 4

*4.1.* D_x is countably directed: let f force that (a_n) is in D_x. In the fusion a_n and x|a_n are decided above finitely many functions on the reserved blocks. If a condition f' decides x|a_n, no block free in f' is in a_n. So a_n is contained in the domain of the fusion f mod finite, and this domain is in D_x. CH holds in U[x]. Correct.
*4.2.* (1) "b does not conflict with some term of F_xi minus R with probability >= e": b conflicts with all smaller terms of F_eta with probability >= 1/2 + e, and with all smaller terms of the union with probability <= 1/2. Correct. The ultrafilter gives uncountably many xi and *one* measure nu.
 (2) nu(graph of C_xi over B) >= integral of h_xi over B: C_xi is an intersection of a decreasing sequence of sets depending on finitely many digits, and each contains z_(b_eta)(y) whenever there is no conflict. So nu_y(C_xi(y)) >= h_xi(y). Correct.
 (3) The unions over xi > beta in the measure algebra are constant from some beta on, of measure >= delta^2/4. So the generic (y,z) in F lies in the xi-th set for unboundedly many xi. As the z_i cohere and the tower increases, z is a filler. The projection of F to y is a positive part of p0. y is in 2^omega1, but each set used has countable support. Correct. All of this is in U[x], where the hypothesis on p0 is made.
 *Consequence.* In p0 each i in T conflicts with all smaller members with probability >= 1/2; uncountably many events of probability >= 1/2 happen uncountably often on a positive p1. A set Z in *any* later model gives one n and one pair (A_i cap n, z_i cap n) for uncountably many i, so two of them do not conflict. Correct, and this is why no property of the tail is needed.
*4.3, the diamond.* What is guessed is a P-name in L of a subset of omega2: the code of the B(S*)-name of Theta, S* identified with omega2 in V0. This is an object of V0, not of V0[G]. So diamond on {xi < omega2 : cf xi = omega1} in L is used for P only (aleph2-c.c., P of size aleph2), and the last random forcing plays no role. Below a condition of the measure algebra the algebra is isomorphic to itself. The sequence guesses at stationarily many xi, and the closure conditions hold on a club. Correct.
*Case 1.* Theta is forced by E, and p1 is a part of p0, so of E; a generic set containing p1 gives the contradiction. Correct.
*Case 2.* No f forces a p0, so S* forces that each positive part of E has a positive part with a filler; a maximal antichain gives one filler Z on E. f1 cup b forces a in D_x, so Z cap A_a =* Theta(x_b). In step (2) nothing after x is used but the random y, s. Removing s: some name works for a positive set of s, so for most s in an interval; the majority is in N'[b][y]. Correct. 1.4 to 1.6 use Theta|W, U and the Claim, not the iteration. Correct.
*Does it prove too much?* It shows that over a CH model U every Theta other than the identity which fixes the sets of U is destroyed by S* followed by a ccc poset. This says nothing on the random model over CH, where neither is used; that question is open in the literature (Brian and Dow, as quoted in `axioms-4.md`). It says nothing on MA(aleph1) alone, where nontrivial automorphisms are consistent. No conflict.

## 6. The values

| | Theorem V (T rows) | Theorem V+ (S rows) |
|---|---|---|
| b, d > aleph1; ~Pa | Hechler reals; random forcing is bounding | MA(aleph1) below; bounding |
| cov(M) = s = aleph1, so ~C, ~Co, ~TC | aleph1 random reals are not null | the same (LEAN `randomPoset_martinProfile`, READ) |
| non(M) > aleph1 | >= cov(N) = c | LEAN |
| ~Z: uncountable strong measure zero set | cov(M) = aleph2 in V0 by the Cohen reals of the Hechler stages; lengths are bounded by ground lengths | LEAN |
| E: no uncountable Q-set | bits r_i(0), r_i outside the support of X; the code of F has countable support | LEAN |
| Souslin tree | kept by S*, sigma-centred and random forcing | none: LEAN |
| c, ~C2 | aleph3 | aleph3, or aleph_(omega1) |
| X | 2^aleph1 >= aleph4 in the ground | Koenig: cf(kappa) = omega1. kappa^omega = kappa by GCH above aleph1 |
| ~X | 2^aleph1 = aleph3 | aleph3^aleph1 = aleph3 |

The Lean theorem covers every kappa >= aleph2 over every model of MA(aleph1); X, ~X and c are the paper part. 1.1 needs c(V0) = aleph2 < kappa, which holds in all four rows.
In the power row of Theorem V the ground L[Add(omega1, omega4)] has CH and a Souslin tree, and the iterands have size aleph1.

Entries added to `values-axioms.yaml`: `tr-random-cell6-power-tree`, `-plain-tree`, `-power-souslin`, `-plain-souslin`, `checked: true`.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
