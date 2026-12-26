# Referee's report on tr-cell6-lean-plan.md, sections 1 to 3: Theorem V' (Tr after a finite support iteration and kappa >= aleph3 random reals)

Written 23 December 2026, begun about 04:56 UTC. Labels: PROVED (here), READ (where), MEMORY, SKETCH. No Lean was built. In `ApproximateHom.lean` I read only the statement of `exists_points_near`, not its proof.

## 0. Errors first

**I found no false step. Theorem V' is CORRECT AFTER REPAIR.** One repair is a real omission in the text (1); the others are missing sentences. The repairs are mine and have no other reader.

1. **Section 2, Reflection: too weak as stated.** The text gives only "Z^b in U for all b in U". Lemma 4 chooses sequences (b^i), (K_i) *inside U* by means of Z, and so do the choice of j_n and Lemma 5. So the **function** (J, l, b) -> Z^b, restricted to U, must be an element of U. Pointwise closure does not give this. Repair in section 3.
2. **Section 1, steps 3 and 4: Phi(C) might depend on r.** e_n(C) -> 0 needs a set A not depending on r with F(r) + F(r+C) =* A for almost all r. Repair in section 2.
3. **Size of the iterands.** "Reals appear before omega2, CH at each stage, c = aleph2" needs small iterands, and nothing is said. It is automatic after passing to separative quotients (section 3).
4. **Section 1, step 5, last sentence:** "e induces Phi" gives Phi(C) =* e^(-1)[C]. That e is almost a permutation needs one more line (section 2).
5. **Section 3, step 1:** after "pass to infinitely many j" the blocks no longer cover omega. This is harmless (section 5).
6. **Premise of the commission.** For the plain *Cohen* model nontrivial automorphisms are a theorem. For the plain *random* model over CH this is, as far as I know, an open question, not a theorem (section 6).

| Step | Verdict |
|---|---|
| Criterion "p forces S =* T iff w(S, T differ beyond m) -> 0" | CORRECT |
| Prop. 1, steps 1, 2 (supports, invariance) | CORRECT |
| Prop. 1, step 3 (one function, translation) | CORRECT |
| Prop. 1, step 4 (Baire category, characters) | CORRECT AFTER REPAIR (item 2) |
| Prop. 1, step 5 (points) | CORRECT AFTER REPAIR (item 4) |
| Section 2, Reflection | **GAP as written; CORRECT AFTER REPAIR** (items 1, 3) |
| Lemma 2 (countable cover) | CORRECT |
| Lemma 3 (sigma-linked tails) | CORRECT for alpha < omega2 = c^+; false for length c^+ itself |
| Lemma 4 (one lifting) | CORRECT, given item 1 |
| Lemma 5 (points) | CORRECT, given item 1 |
| Section 3, steps 1 to 6 (local Theorem L) | CORRECT (wording, item 5) |
| kappa >= aleph3 | needed by the proof (c(V0) < kappa); not shown necessary for the result |
| Conflict with known theorems | none found; the Cohen analogue breaks exactly at section 3, steps 5 and 6 |

## 1. The measure criterion

The events D_m = "S and T differ at some k >= m" decrease with m, and p forces S =* T iff mu(p meet the intersection of the D_m) = 0. By continuity from above this is w(D_m) -> 0. Each w(D_m) is the supremum of measures of clopen sets relative to p, so the criterion is absolute between transitive models which contain p, S and T. For p coded in U, w of a clopen set is a real of U. CORRECT.

## 2. Proposition 1

*Steps 1, 2.* p has support in S, so p is in the generic filter of pi(g). Phi^ evaluated at g and at pi(g) gives two automorphisms in the same model V0[g] = V0[pi(g)], with equal values on V0. Their quotient fixes V0, so it is the identity by (R) in V0[g]. CORRECT. pi must be coded in V0; for a translation by C this holds, since the *name* of C is a Borel function coded in V0.

*Step 3.* H(r,v,u) =* H(r,v,u') for almost all (u,u'). So for almost all (r,v) there is a set A with H(r,v,u) =* A for almost all u, hence mu_u(H(r,v,.) and A agree beyond m) -> 1, and F(r) =* A. For the translation, r(pi(g)) = r + C and v is unchanged. So Phi(r + C) =* F(r + C), and Phi is additive mod finite. A permutation exchanging two blocks shows that F is the same function for every fresh block. CORRECT.

*Step 4, repair (PROVED).* Let r, r' be disjoint blocks, both fresh for C. By step 3 for each, p forces F(r) + F(r+C) =* Phi(C) =* F(r') + F(r'+C). This is forced for every such pair, so over W0[C] it holds for almost all (r,r') in the product. By Fubini fix a good r'. Then A = F(r') + F(r'+C) satisfies F(r) + F(r+C) =* A for almost all r, so the measure of {r : F_n(r) + F_n(r+C) != A(n)} tends to 0. Hence e_n(C) -> 0, and the minimising c is A(n) for almost all n, where A =* Phi(C). QED

 The rest: the clopen F_n differ from F(r)(n) on measure 2^(-n), and r + C is uniform when r is, so Borel-Cantelli covers both terms. e_n(C) depends on finitely many digits of C, so the sets in the category argument are closed; W0 satisfies the Baire theorem for its own reals. Subadditivity uses the substitution r -> r + C. The bounds are 1/50 on [0^|s|] and 1/50 + 1/100 < 1/20 in general. "e_n <= 1/20 for all C and all n >= N'" is arithmetical in the code of (F_n), so it passes from W0 to V0[G]. The minimiser is unique since 1/20 < 1/2. It is additive since 3/20 < 1, which is enough (the text says 1/2). CORRECT.

*Step 5, repair (PROVED).* Singletons give: each m lies in finitely many c_n. So e is finite-to-one, and one can choose pairwise disjoint c_n among those with two elements or more. The argument with C and D is right, and gives c_n = {e(n)} for almost all n and Phi(C) =* e^(-1)[C]. If the range of e missed an infinite set C, then Phi(C) would be finite, against injectivity. If e(n) = e(n') for infinitely many pairs n != n', take infinitely many pairwise disjoint such pairs (e is finite-to-one) and let E contain one point of each. No e^(-1)[C] is almost equal to E, against surjectivity. So e is a bijection between cofinite sets. QED

*Why kappa >= aleph3.* S must contain the supports of Phi(c) for all c in V0, up to c(V0) = aleph2 coordinates. Step 3 needs a fresh block r and a fresh copy u' outside S. So the proof needs exactly kappa > c(V0), that is kappa >= aleph3. For kappa = aleph2, S can be all of kappa, there is no homogeneity left, and the proof says nothing. That Tr fails there is not shown, and the plan does not claim it.

## 3. The reflection (repair in full, PROVED)

*Small iterands.* Replace each iterand by its separative quotient, which is forcing equivalent. Let Q be separative and the union of linked sets C_n; the upward closure of a linked set is linked, so let the C_n be upward closed. If p is not below q, some r <= p is incompatible with q; let r be in C_n. Then p is in C_n and q is not. So p -> {n : p in C_n} is injective and |Q| <= c. By induction on alpha < omega2, P_alpha has a dense subset of size at most aleph1 and forces CH: it is ccc, and there are at most aleph1^omega = aleph1 nice names. So each real of V0, and each countable set of ordinals of V0, appears before stage omega2, and c = aleph2 in V0 by the Cohen stages. The value of 2^aleph1 in M plays no part.

*One function.* In V0 let Z assign to each triple t = (J, l, b) one name Z^t of Theta(x_b): a sequence of clopen functions, so a countable object built from finite subsets of kappa. Let (t_eta : eta < omega2) enumerate all triples in V0. The union N of the supports of all Z^t has size at most aleph2. By ccc, N is contained in some N' in M with |N'| <= aleph2; fix in M an injection of N' into omega2. With a pairing function in M, code the sequence of all (t_eta, Z^(t_eta)) by one set E contained in omega2. For gamma < omega2 the statement "gamma in E" is decided by a countable antichain, which lies in P_f(gamma) for some f(gamma) < omega2. The set of xi with the following properties contains a club in omega2, restricted to cofinality omega1:
 (a) xi is closed under f and under the pairing function;
 (b) for eta < xi the code of (t_eta, Z^(t_eta)) is a bounded subset of xi (it is countable);
 (c) each triple in M^(P_zeta), zeta < xi, is some t_eta with eta < xi (there are at most aleph1 of them, by CH).
 Take such a xi of cofinality omega1, above the stages where p, D, c, g, q appear, and U = M^(P_xi). By (a), E meet xi is in U. By (b), it computes (t_eta, Z^(t_eta)) for eta < xi, so these are in U. By (c) and cofinality omega1 these are all triples of U. So **the restriction of Z to the triples of U is an element of U.** QED

 One xi serves all (J,l) in U at once, as section 3 needs. xi is a limit, so the iterand at xi is Cohen forcing. The partition J of section 3 is chosen in V0 first and xi afterwards. "The automorphism restricted to a stage lies in the stage's random extension" is used only in the form Z^b in U; no Theta|U[G] is needed. Regularity: ccc of P, and cofinality omega1 of xi. No chain condition of the random forcing over U is used, beyond names being countable.

## 4. Lemmas 2 to 5

**Lemma 3.** *Correct for alpha < omega2.* Density of the conditions p for which p|beta decides the index of p(beta), for each beta in the support: induction on alpha; at a successor first extend p|beta to decide the index, then into the dense set. The functions h_n exist (Engelking, Karlowicz) since |alpha| <= aleph1 <= 2^omega. If p, q have indices given by one h_n, a common extension r is built by recursion on the union of the supports: r|beta forces p(beta), q(beta) into one linked set. For the tail, start with a common extension of p|(xi+1), q|(xi+1) in the generic filter. r itself need not be in C_n, and this is not needed. The union of the C_n is dense in the quotient, since the dense set of P_alpha meets every quotient condition.
 For length c^+ the statement is false: with Cohen reals at cofinally many stages the poset has more than c inequivalent conditions, against the bound of section 3. Lemma 2 rightly uses only P_alpha with alpha < omega2 containing the *one* name T.

**Lemma 2.** *Correct.* Points attacked:
* *Theta fixes all of V0.* a = union of the J_j with x_j = b_j lies in U[x], so in V0, and Theta fixes its class. x_x meet a = x_b meet a. So p forces T_j = Z^b_j for almost all j with x_j = b_j. If Theta fixed only the sets of U, this would fail: a is not in U.
* *T is in V0,* since Theta has a name in V0 and names of reals are countable objects. x is in V0, not only in V0[G]. This is where it matters that the random forcing comes last.
* *The linked argument.* F^n_j is chosen in U[x] from the name of T alone, not from b. r depends on b and m, but lies in one of countably many C_n. For j >= m with x_j = b_j, z = Z^b_j is itself a candidate, so F^n_j is defined. Its witness r' and r have a common extension, which forces w(F^n_j != Z^b_j) <= eps. This is a statement about objects of U[x], so it is true. Only two conditions are ever amalgamated, so linked suffices and centred is not used.
* *Removing x.* s, n, m depend on b; (s,n) ranges over a countable set, and m enters only through "almost all j". For j >= m outside dom s, the extension of s with x_j = b_j decides F^n_j to be F_(s,n)(j,b_j), and it forces the inequality. The sequence is in U, since the name of T for the tail is in U.
* *"Countably many coordinatewise liftings at once":* yes, the F_(s,n). They come from the Cohen real and the countable cover, not from Theta fixing V0 alone.

**Lemma 4.** *Correct, with Z|U in U.* On K_i, Z^b_j and Z^(b^i)_j differ with measure tending to 0, because the union of the J_j, j in K_i, is a set of U. So F_i fails for b with error > 2 eps - o(1) > eps at infinitely many j, for each i. The comparison constant is at most 2/n + 2/n' <= 4/n <= 5/n. Gluing gives error at most 7/n for almost all j, for each n.

**Lemma 5.** *Correct, with Z|U in U.* d_j is a maximum over *all* pairs b, b', which is the hypothesis of `exists_points_near` (READ: sums, products, the whole set; conclusion 32 delta for every u; finite weighted set of points). The finite weighted set is the set of atoms of a clopen partition on which F(j,.) is constant. If theta_k is over k' != k, a random K separates k and k' with probability 1/2; so some K_j detects half of the bad measure, and the sequence (K_j) is in U.

## 5. Section 3

*Set-up.* "Theta moves c" means that c + Theta(c) is infinite on a positive part of p; replace p by that part. This is allowed: Lemmas 2 to 5 hold for each smaller p, if xi is chosen after p.
*Step 1.* If k in J_j lies in c + Theta(c) and the trace of Theta(c) on J_j is {k : theta_k in q}, exactly one of y|g(k), theta_k is in q_k. So they differ. *Item 5:* give the blocks that are dropped the empty value in every b; J' may be any interval partition of omega whose n-th interval contains the n-th group.
*Step 2.* Uses only that Theta fixes the finite and the cofinite sets. Correct.
*Step 3.* Take the G_i increasing. The wrong value for i has length g(k(i)) <= G_i and differs from y; each later wrong value extends y|G_i. So they are incomparable. Correct.
*Step 4.* For each b in U the sets x_b for (J,g) and x_(b') for (J',l) are equal, so the two liftings agree on J_j with error tending to 0. A random b separates two different points over k with probability 1/2. So the measure delta_j of a difference tends to 0. The expected fraction of bad i in the n-th group is at most the maximum of these delta_j, so by Markov more than half are bad only on measure tending to 0. The strings theta'_k for the remaining i extend pairwise incomparable strings, so they are different. Correct.
*Step 5.* The number 4 * 4^n is right, and (1 - 2^(-n))^(4*4^n) <= e^(-4 * 2^n) <= e^(-4). Let Q be the set of measure > 0.6. The expected measure of the points of Q missed by A_n is at most e^(-4) < 0.02, so it exceeds 0.1 with probability < 0.2. The first condition fails with probability at most 1/4. So a good A_n exists; it is hit with measure at least 0.5. The expectation of w(y|l(n) in A_n) is 2^(-n) for *every* distribution of y. Correct.
*Step 6.* The sum of 4 * 2^(-n) converges, so x_b is finite almost surely. But the trace of Theta(x_b) on J'_n is not empty with measure > 0.4 for all large n, hence for infinitely many n on a positive set. Contradiction. b is in U, since theta', w and J' are.
The remark "Attack" is right: one level g does not suffice.

## 6. Does it prove too much?

*Known.* (i) Adding aleph2 Cohen reals to a model of CH gives a nontrivial automorphism (Shelah-Steprans); Brian-Dow, arXiv 2603.07214, extend this to every kappa < aleph_omega (READ: abstract). (ii) For the random model over CH the existence of nontrivial automorphisms is Question 3.4 of the same paper, as quoted in `axioms-4.md` 1.5; I read the abstract, not the question. I know of no theorem of the kind mentioned in the commission.

*Random reals over a model of CH.* Proposition 1 applies for kappa >= aleph2, so Tr there is equivalent to (R) over a CH model. The proof of (R) needs a real x in V0 Cohen over U, with *all* b of U named in U, and V0 above U[x] made of sigma-linked pieces. With V0 a model of CH and U = V0 there is no such x. So V' says nothing on the open question.

*Cohen reals instead of random reals at the end: the decisive test.* By (i) the analogue of V' is **false**: let V0 = M[aleph2 Cohen reals] and add aleph3 Cohen reals. So some step must use measure in an essential way. I went through the steps (SKETCH):
* Reduction: a category version works. For kappa > c(V0) one gets a Borel lifting, and Velickovic's theorem applies.
* Lemma 2 works, with "some condition forces equality" for "w <= eps". Lemmas 4 and 5 also seem to go through, since ground reals meet a Cohen real's infinite partial functions infinitely often. Steps 1 to 4 of section 3 survive.
* **Steps 5 and 6 fail.** If a condition q forces that y|l(n) is in A_n for only finitely many n, then A_n has no member extending q for large n. But the theta'_k converge to y, so they extend q from some k on and miss A_n too. Sets A_n which y avoids and nearby points hit exist for random y, not for Cohen y.
 So the proof breaks for Cohen reals at the one place where it must, and Theorem L is where measure is used. This agrees with the theorem of Brian and Dow.

*Plain Cohen iteration below, random reals above.* V' does claim Tr for M[aleph2 Cohen reals][aleph3 random reals]. V0 itself has nontrivial automorphisms; V' implies that none of them extends to V0[G]. Indeed an extension would be trivial, induced by some e in V0[G] with values on V0 in V0; I found no theorem which contradicts this. The last forcing makes non(N) = aleph1 and cov(N) = kappa, so V0[G] is not a Cohen model in the sense of (i).

*MA(aleph1)* is consistent with nontrivial automorphisms (Velickovic, MEMORY). V' speaks only of the model after the random reals. No conflict.

## 7. For the formalisation

* File 5 onwards should take "the function b -> Z^b is in U" as an explicit hypothesis, and file 10 must prove it in the form of section 3. This is stronger than reflecting single names.
* File 8: state Lemma 3 for alpha < omega2 only.
* File 12: add the two-block Fubini argument of section 2, and the last line of step 5.
* In step 1.4 the condition for additivity is 3/20 < 1.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
