# Second reader's report on g4 (axioms-check-6.md, section 5), and the power rows without Souslin trees

Started 02:05:06 UTC, 23 December 2026. Labels: PROVED HERE, PUBLISHED (read / not read), LIBRARY (declaration named; statement read, not rebuilt).

## Correction notice (added later)

A second reader has checked sections 3 and 4a: axioms-check-10.md ("Report 10"). The wrong text below is kept and marked where it stands.

*Withdrawn.*
1. **Cells 2B and 6B (4a) are false.** S* at cofinally many stages makes every set of aleph1 reals null and of strong measure zero, so Borel's conjecture fails, and cov(M) > aleph1 if b > aleph1 (Report 10, Lemma X in 4.1; I agree). The four entries `tr-cell2B-*`, `tr-cell6B-*` are withdrawn.
2. **"S* is `FinitelyDecisive`" and "S* has the Laver or the Sacks property" are false** when |I_n| grows (Report 10, 2.3). They occur in Lemma 2 (iii), section 4, section 4a and section 6, and in axioms-check-6.md, section 5.
3. **The proof of the values of cell 9 (4a) is wrong**: non(N) = aleph1 fails, and Proposition N, correct as stated, does not apply to an iteration with S*. The result stands by a new proof: Report 10, section 5, read in axioms-check-13.md.

*Repaired.*
4. S* is *finitely meeting*: countably many sets dense in Q cap M are predense below some q <= p by finite pieces, with no bound 2^n (Report 10, 2.3; also A.3 below). This suffices for (E), properness, bounding, `RowPreserving` and Souslin trees. So Theorem T and cells 1, 3, 5, 7, 8 stand, and cells 11, 11P are not affected.
5. The start of 3.3 needs normalised names: Report 10, 2.1.
6. The entries of cells 11, 11P should contain ~Z (from ~Hu).
7. For Lean, the three library lemmas quoted in Claim 3 are about the universe and do not apply inside a model; use the proof in Report 10, section 7.

The current data are in `values-Tr-2.yaml`; the list in section 5 below is out of date.

## 0. Errors first

1. *Section 5.1, last sentence.* "q forces psi" and "some candidate N satisfies 'q forces psi'" are called equivalent. Only this is proved: if q forces psi, every candidate containing the codes says so; if some candidate says so, some q' <= q forces psi. The equivalence is unproved (a stronger r in V need not lie in the candidate). It is never used: in 5.4 and 5.5 only the weak form occurs. Delete it. The same applies to the Delta^1_2 claim of Farah and Shelah's Lemma 4.4 if one wants to quote it.
2. *Section 5.7.* "It has generic conditions over all candidates" for the poset with big families is asserted, not proved, for models which are not elementary. It is true (section 2, item 3), but needs the dichotomy applied inside N.
3. *Section 5.7.* The inaccessible cardinal is **not needed**. Neither is the Baire property for theta and theta', nor any definability of the iterands other than S*. Section 3 gives a different proof with elementary submodels only.
4. *Section 6.* The missing lemma (PR) on R at limits of cofinality omega is **not needed** either. Theorem T of section 3 allows R as an iterand. So the power rows without Souslin trees in cells 1, 3, 5, 7, 8 have models of Tr over L. **The gap is closed** (PROVED HERE, needs its own referee).
5. *Section 5.2 is not wrong*, but the dominating reals are used only there, and the new proof does not use them.

## 1. Verdicts

| Claim | Verdict |
|---|---|
| 5.1 Coding, (a), (b) | CORRECT, without the equivalence of its last sentence |
| 5.2 Baire property | CORRECT |
| 5.3 Reflection | CORRECT |
| 5.4 triv(Phi) is not meagre | CORRECT |
| 5.5 One function | CORRECT |
| 5.6 Cells 1, 5, power T, from ZFC | CORRECT |
| 5.7 Cells 3, 7, 8, power T, from an inaccessible | CORRECT AFTER REPAIR (error 2); the hypothesis can be dropped (section 3) |
| Section 6, reduction to (PR) | not checked further; superseded |
| New: Theorem T, Tr for all these iterations over any model of CH | PROVED HERE |
| New: power S rows of cells 1, 3, 5, 7, 8 with Tr | PROVED HERE |
| Beyond the question: power T and S rows of cells 2B, 6B, 9, 11, 11P with Tr | **[CORRECTION, see the head of this file: 2B and 6B withdrawn, 9 by another proof.]** PROVED HERE; cells 6B and 9 also use published preservation facts that I did not read |

## 2. Reconstruction of section 5 and the points of 5.8

W = V[G_xi], cf(xi) = omega1, throughout. CH holds in W and the tail is a countable-support iteration over W.

1. **(b), one step.** Let N be a countable transitive model.
   * S*: enumerate the dense sets of N from outside. At step n a condition f_n in N and free intervals J_0, ..., J_n are given. For each of the finitely many 0-1 assignments on them, one after another, extend inside N into the n-th dense set, changing only values off the J_i. Compatibility in S*_I ("the union is a function whose domain misses infinitely many I_n") is arithmetical, so the generic filter restricted to N is a filter of N.
   * Cohen, Hechler, narrow sets: a maximal antichain of a Suslin ccc poset in N is countable there, and its maximality is Pi^1_1, so it stays maximal.
   * Mathias: N has a Mathias real x since N is countable, and every infinite subset of a Mathias real over N is one. So (s, x minus s) works.
2. **(b), iterations.** Let e be the isomorphism of the order type alpha of w (alpha in N) with w. By induction on gamma <= alpha: if q in P_{e(beta)} forces x|e[beta] generic over N and p in P_gamma^N has p|beta in that filter, then q extends to stage e(gamma).
   Successors use item 1 for N[x|beta], again a countable transitive model. The stages of P outside w carry the trivial condition.
   At limits take gamma_n cofinal (gamma is countable) and p_n with p_{n+1} <= p_n, p_{n+1} in the n-th dense set, p_{n+1}|gamma_n in the generic filter. This includes the case that N thinks gamma has uncountable cofinality. The labels enter only through the choice of Q_beta. So the point (1) of 5.8 is harmless.
   Every choice is "the first in the enumeration of N[x|beta]", so it is a Borel function of x|beta. This gives (a) for the collapse of an elementary submodel.
3. **Big families over arbitrary candidates.** One run of the skeleton for the dense sets E_0, E_1, ... of N deals at a node of rank n with E_n. For one fixed E and one condition p of N, the statement "the nodes at which p has an extension with the same stem in E contain a condition with the stem of p" is proved inside N. So at each step the choices are made in N, and only the enumeration is outside.
4. **5.4.** The later coordinates of q_b are the same Borel functions; the first coordinate of q_b is stronger than that of q, so they are forced to be conditions. b -> q_b is continuous. D minus a contains infinitely many I_n, so q_b is a condition. theta(b, e) holds for e = Phi(b), and any e with theta(b, e) is almost equal to Phi(b), since both are in W and some q' <= q_b forces it.
5. **5.5, uniqueness.** The equations for h, h_a and h_v are applied to x cap a and x cap v, which are not in W. This is legitimate by elementarity of (H(omega1)^W, Phi_xi), which carries "h_a induces Phi on P(a)" to V[G]. The last step uses only that x is Cohen over W and that j is in W, not that q' decides anything. Correct.
6. **5.5, gluing.** Correct. a' need not be in triv when two values H(a_1)(i), H(a_2)(i) are compared. One should take i > |t| as well.
7. **5.2.** The parameter appears before xi, and both a Cohen and a dominating real appear between eta and xi for club many xi. The analytic pieces of the Shoenfield tree have codes in V[G_eta] because omega1 is preserved. Correct.
8. **5.7, the claim.** Correct for omega1 inaccessible in L[a] for every real a of V. L_mu[a] should be taken with mu a strong limit cardinal of L[a] below omega1, and P_alpha replaced by its dense set of coded conditions, of size at most 2^aleph0 in L[a].
9. **Souslin tree through the mixed iteration.** The library has the iteration theorem for some mixtures only. Proof for all of them: let S be a Souslin tree, A' a name of a maximal antichain, M countable elementary, delta = M cap omega1. Call q good if it is M-generic and forces every node of S of level delta to be above a member of A' in M[G], for every such name in M. Each iterand has good conditions (fusion; for sigma-centred posets directly; for Mathias forcing as in LIBRARY `mathias_souslinDecides`). At a limit, choose p_{n+1} in M[G_{gamma_n}] so that it also puts the n-th pair (node, name) above a member of the antichain. This is possible since S is Souslin in V[G_{gamma_n}] and the branch below the node meets every dense subset of S in M[G_{gamma_n}].
10. **d and other invariants.** Nothing in the method forces d = aleph1. S* is omega^omega-bounding, but Cohen reals are used at E2, so d >= cov(M) > aleph1 here.
11. **5.4 written out.** Suppose triv = triv(Phi) is meagre. By Talagrand's criterion there are an interval partition I and z such that each a in triv differs from z on almost all I_n. If a in triv contained infinitely many I_n, replace a by z on these intervals: this gives a subset of a, so a member of triv, which agrees with z on infinitely many I_n. So no a in triv contains infinitely many I_n. I appears before omega2; take xi in E1 in the club above that stage.
Then q = (I, f)^(rest), D, a, q_b, theta as in 5.4. For b in W, q_b forces x cap a = b, so y cap Phi(a) =* Phi(b). By 5.1 each candidate with the codes of q_b, a, Phi(a), Phi(b) knows it. So theta(b, Phi(b)). If theta(b, e), some q' <= q_b forces e =* y cap Phi(a) =* Phi(b), and e =* Phi(b) in W. theta(b, e) has the form "there is w with theta_0(b, e, w)", theta_0 coanalytic. Kondo's theorem uniformises theta_0 as a relation between b and (e, w). This gives a function b -> e for which preimages of open sets are Sigma^1_2, so it is Baire measurable by 5.2.
It is a lifting of Phi_xi on P(a). A partition of a into infinitely many pieces, each containing infinitely many I_n, has a piece in triv by the library lemmas. Contradiction.
12. **5.5 written out.** *theta'(a, h_a) for a in triv.* q forces y cap h_a[a] =* Phi(x cap a) =* h_a[x cap a], by reflection. *Uniqueness.* Let theta'(a, h), a in triv, U = {i in a : h(i) != h_a(i)} infinite. Take v0 with Phi(v0) =* h[U] and an infinite v inside v0 in triv. For almost all l in v: h_v(l) is in h[U], say h_v(l) = h(j(l)), j(l) in U, j one-to-one since h_v is, off a finite set.
Some q' <= q forces y cap h[a] =* h[x cap a]. It also forces y cap Phi(v) =* h_v[x cap v]. So it forces x(l) = x(j(l)) for almost all l in v. x is Cohen over W and j is in W, so j(l) = l for almost all l in v; if j(l) != l for infinitely many l, a Cohen real has x(l) != x(j(l)) for infinitely many of them. So h(l) = h_v(l) for almost all l in v, and such l are in U, a subset of a. On v cap a both h_v and h_a induce Phi, so they agree almost everywhere. So h(l) = h_a(l) for some l in U. Contradiction.
*Gluing and end*: as in 5.5, with item 6; the end is repeated in 3.4 below.
13. **Where the large cardinal was used.** Farah and Shelah use the measurable cardinal for the Baire property and uniformisation of Sigma^1_2 and Pi^1_2 sets in small extensions (their footnote 1). Section 5.7 needs only the Baire property of boldface Sigma^1_2 sets. Section 3 needs neither.

## 3. Theorem T: Tr without definability and without large cardinals (PROVED HERE)

### 3.1 Avoiding a pair

A *pair* is (A, z) with z a subset of A and A a subset of omega. It *escapes* a countable set M if there is no partial function e : omega -> 2 in M with A contained in dom e up to a finite set and e(j) = z(j) for almost all j in A (z also denotes its characteristic function). If M is closed under finite changes and M[G] contains a set y with y cap A =* z, then (A, z) does not escape M[G].

**Definition.** A proper poset Q has *(E)* if for large theta, all countable M < H(theta) with Q in M, all p in Q cap M and all pairs (A, z) in V which escape M, there is an M-generic q <= p forcing that (A, z) escapes M[G].

**Fact 1.** Let M be as above, let (A, z) escape M, let p in Q cap M, let e' in M be a name of a partial function, and k < omega. Then there are j in A, j >= k, and p' <= p in M such that p' forces "e'(j) is undefined or different from z(j)" ("p' refutes z at j").
*Proof.* Let e be the function with e(j) = v iff p forces e'(j) = v. It is in M. As (A, z) escapes, there is j in A, j >= k, with not e(j) = z(j). So some p' <= p refutes e'(j) = z(j); as j and z(j) are natural numbers, p' can be taken in M. QED

**Lemma 2.** The following have (E).
(i) Proper posets without new reals, in particular R = `treePoset`.
(ii) sigma-linked posets: Cohen, Hechler, narrow sets, random forcing.
(iii) `FinitelyDecisive` posets, in particular S*, Silver forcing and the promise poset of cell 12. **[CORRECTION, see the head of this file: S* is not `FinitelyDecisive`; it is finitely meeting, which suffices here.]**
(iv) Mathias forcing.
(v) The forcing with big families.
(vi) Countable-support iterations of proper posets with (E).
*Proof.* (i) If q is M-generic, a name of a real in M is decided by a member of M in G. So M[G] and M have the same reals.
(ii) Let Q be the union of linked C_n, the sequence in M, and q = p. It is M-generic by the countable chain condition. Suppose r <= p and r forces e'(j) = z(j) for all j in A, j >= k, with e' in M. Let r be in C_n. Let e(j) = v if v is the only element of {0, 1} such that no member of C_n forces "e'(j) is undefined or different from v". So e is in M. For j in A, j >= k: no member of C_n refutes z(j), being compatible with r; and r itself refutes 1 - z(j). So e(j) = z(j), and (A, z) does not escape M.
(iii) For a name e' in M and k let D(e', k) be the set of p' in M which refute z at some j >= k in A. By Fact 1 it is dense in Q cap M. `FinitelyDecisive` gives q <= p such that these countably many sets, and the dense sets of M intersected with M, are predense below q.
(iv) Mathias forcing is P(omega)/fin followed by the sigma-centred poset for the generic ultrafilter: (i), (ii) and (vi) for two steps.
(v) Use the general skeleton construction (LIBRARY `FilterMiller/Skeleton.lean` and its use in `Souslin.lean`). For each requirement n it needs sets D_n of conditions of V and R_n of conditions of M with two properties. *Density:* every condition of V below p has an extension in D_n. *Reflection:* if p' is in M and some member of D_n with stem t extends p' and p' has the stem t, then some member of R_n with stem t extends p'. It gives q <= p with the stem of p such that the members of R_n used are predense below q, for each n. The dense sets of M are treated as in the proof of properness.
For a name e' in M and k < omega let R be the set of conditions in M which refute z at some j >= k in A. Call p' in M with stem t *bad* if no extension of p' with stem t refutes z at a j >= k in A. (As j and z(j) are numbers, it does not matter whether the extension is sought in M or in V.) Let D be the set of conditions d of V, with stem t, such that no bad p' in M with stem t has the part of d above t as an extension. Reflection holds by definition.
*Density.* Suppose no extension of c, a condition with stem t, is in D. Let j >= k be in A. Every extension of c has an extension d deciding e'(j), and d extends some bad p' with the same stem. So d does not refute z at j, and it forces e'(j) = z(j). Hence c forces e'(j) = z(j) for all j >= k in A. Also c itself extends a bad p' in M with stem t. Let e(j) = v iff v is the only element of {0, 1} which no extension of p' with stem t refutes for e' at j. Then e is in M. For j >= k in A, z(j) is not refuted since p' is bad, and 1 - z(j) is refuted by c. So e(j) = z(j), and (A, z) does not escape M. Contradiction.
(vi) Prove by induction on gamma, as for properness: if beta < gamma are in M, p is a P_beta-name for a member of P_gamma cap M with p|beta in G_beta, and q in P_beta is M-generic and forces that (A, z) escapes M[G_beta], then there is q+ in P_gamma with q+|beta = q, M-generic, below p, forcing that (A, z) escapes M[G_gamma].
Successors: M[G_beta] is an elementary submodel of H(theta)[G_beta], so (E) applies there. Limits: let gamma_n be cofinal in sup(M cap gamma), and list the dense sets D_n and the names e_n in M of partial functions, each infinitely often. Given p_n in M with p_n|gamma_n in G_{gamma_n}, work in V[G_{gamma_n}] and in the quotient of P_gamma. By the induction hypothesis (A, z) escapes M[G_{gamma_n}]. So Fact 1, applied to M[G_{gamma_n}] and the quotient, gives p_{n+1} <= p_n in D_n cap M, with p_{n+1}|gamma_n in G_{gamma_n}, which refutes z for e_n at some j >= n in A. Extend q to gamma_{n+1} by the induction hypothesis. The union q+ forces all p_n into G. QED

### 3.2 The theorem

**Theorem T.** Let V satisfy CH, with 2^aleph1 arbitrary. Let P be a countable-support iteration of length omega2 of proper posets with (E), with the aleph2-chain condition, such that CH holds at all stages before omega2 and c = aleph2 in the end. Let E1, E2 be stationary subsets of S21 = {xi < omega2 : cf(xi) = omega1}. Suppose that the iterand is S* at the stages in E1, and Cohen forcing or random forcing at the stages in E2. Then V[G] satisfies Tr.

*Reflection.* As in 5.3: for club many xi in S21, Phi_xi = Phi restricted to W = V[G_xi] is in W, and (H(omega1)^W, Phi_xi) is an elementary submodel of (H(omega1)^{V[G]}, Phi). This uses only that reals appear before omega2, that W has aleph1 reals, and the aleph2-chain condition. The size of P_xi is not used: names for an enumeration of the reals of W and for their images use at most aleph1 antichains of size at most aleph1.

### 3.3 triv(Phi) is not meagre

Suppose it is. Let I be an interval partition such that no a in triv(Phi) contains infinitely many I_n. Take xi in E1 in the club with I in W, and suppose I is as described there. Work in W. Let q be a condition of the tail with first coordinate (I, f), and y' a name with q forcing y' = Phi(x), x = x_xi.
**[CORRECTION, see the head of this file: q exists for normalised names, Report 10, 2.1.]**
Let M < H(theta) be countable with q, y', I in M. Let f1, extending f, be an M-generic condition of S*_I.
(For a generic x and f' in M: f' is in the generic filter iff f' is contained in x. Indeed the conditions h which extend f', or differ from f' at a point of both domains, are dense: if the domain of h cup f' misses only finitely many I_n, then dom f' minus dom h is not empty, and h can be extended by a value different from that of f'. So the filter on M can be computed from M and x.) Let D = omega minus dom f1. Choose a, a union of infinitely many I_n inside D, such that infinitely many other I_n are inside D. Let A = Phi(a). For b inside a, b in W, let chi_b be its characteristic function on a.

**Claim 1.** For every b in W inside a, (I, f1 cup chi_b) forces that (A, Phi(b)) does not escape M[x].
*Proof.* Otherwise some extension f2 forces that it does. Let x in [f2] be generic over W. Then M[x] is an elementary submodel of H(theta)^{W[x]}. The rest of the iteration has (E) by Lemma 2 (vi). So some condition below the rest of q forces that (A, Phi(b)) escapes M[x][G']. But y = y'[x, G'] is in M[x][G'], and y cap A =* Phi(x) cap Phi(a) =* Phi(x cap a) = Phi(b). Contradiction. QED

**Claim 2.** Let M' < H(theta)^W be countable with M, f1, a, A in M', and N' its transitive collapse. If b in W is a subset of a which is Cohen (in P(a)) over N', then Phi(b) is almost equal to a member of N'[b].
*Proof.* Let c = D minus a. Consider in N'[b] the poset S(c) of all partial functions on c whose domain misses infinitely many I_n inside c. The conditions of S*_I extending f1 cup chi_b are the f1 cup chi_b cup h with h in S(c). The generic x is the union of f1, chi_b and the generic function on c. Suppose that no member of N'[b] is almost equal to Phi(b). As A is in N'[b], this says that (A, Phi(b)) escapes N'[b]. The fusion for S(c) over the countable transitive model N'[b], done in W, meets the dense sets of N'[b] and, by Fact 1 for N'[b], refutes Phi(b) for each name of N'[b] at arbitrarily large j in A. (Fact 1 uses only that the forcing relation is definable in N'[b]; elementarity is not needed.)
So we get h in S(c), h in W, such that every x which is generic over W and extends f1 cup chi_b cup h is generic over N'[b], and (A, Phi(b)) escapes N'[b][x]. The reals of M[x] are values at x of names in the collapse N of M. N is a member of N', so these reals are in N'[b][x]. Hence (I, f1 cup chi_b cup h) forces that (A, Phi(b)) escapes M[x], against Claim 1. QED

**Claim 3.** Some set in triv(Phi_xi) contains infinitely many I_n. *Proof.* Let tau_i, i < omega, be the names in N' for subsets of omega for Cohen forcing on P(a). They are Borel functions on a comeagre subset C of P(a) in W, and for b in C some tau_i(b) =* Phi(b). Write a as a disjoint union of a_n, n < omega, each containing infinitely many I_k. Then some a_n is in triv.
This is the lemma on sigma-Borel liftings (LIBRARY `mem_Jsigma_of_baireMeasurable`, `mem_Jcont_of_Jsigma_partition`, `Jcont_subset_Jca`; first pass from C to all of P(a) by the usual splitting a = a' cup a'' and fixed c', c'' with (b cap a') cup c'' and (b cap a'') cup c' in C, which makes pairs (i, k) of indices). A direct proof: suppose that for no n and no s there is a Borel g with g(u) =* Phi(u) for comeagre many u in P(a_n) cap [s]. Build b_n inside a_n one after another, with finite conditions t_n on the remaining part and countably many open dense requirements.
Let v = (b_0, ..., b_{n-1}). Suppose that for comeagre many u in P(a_n) cap [t_n], comeagre many r in the rest of [t_n] satisfy tau_n(v, u, r) cap Phi(a_n) =* Phi(u). By Kuratowski and Ulam, for the Borel relation tau_n(v, u, r) cap Phi(a_n) =* tau_n(v, u, r') cap Phi(a_n), there is one r_0 such that u -> tau_n(v, u, r_0) cap Phi(a_n) is a Borel lifting for comeagre many u. This was excluded.
So we can choose b_n with all earlier requirements still comeagre above it, and t_{n+1} such that comeagre many r in [t_{n+1}] violate the relation; add this comeagre set to the requirements. The union b is in C and Phi(b) =* tau_n(b) for no n. Contradiction. QED
Claim 3 contradicts the choice of I. So triv(Phi) is not meagre. QED

Remark. Claims 1 and 2 replace theta and the Baire property of 5.2. The key is that Phi(b) is a real of W, while the only information about it at the stage xi is one name in a countable model. The poset for x beyond a is the same Borel poset for all b.

### 3.4 One function

Take xi in E2 in the club; W as before, x = x_xi. Let q force y' = Phi(x) and y'' = Phi^{-1}(x). Let M < H(theta)^W be countable with q, y', y'' in M. Let e_i, i < omega, be the names in M, for the forcing at xi, of partial functions from omega to 2.
Let a be in triv(Phi_xi) and h_a : a -> omega one-to-one, inducing Phi on P(a). By elementarity it does this in V[G]. Let B = h_a[a], so B =* Phi(a).
The forcing at xi is ccc, so x is generic over M and M[x] is an elementary submodel of H(theta)^{W[x]}. In W[x] the pair (B, h_a[x cap a]) does not escape M[x]: otherwise (E) for the rest of the iteration gives a condition below the rest of q forcing that it escapes M[x][G'], which contains y with y cap B =* Phi(x cap a) =* h_a[x cap a]. In the same way the pair (a, h_a^{-1}[x cap B]) does not escape M[x], because of y''. So there are a condition s below q(xi) and i, i', m with

(1) s forces: e_i(h_a(l)) = x(l) and e_{i'}(l) = x(h_a(l)) for all l >= m in a.

*Cohen forcing.* There are countably many (s, i, i', m). So for one of them the set Z of all a in triv with (1) is not meagre. Let h be the set of pairs (l, j) with l, j >= |s| such that s forces e_i(j) = x(l) and e_{i'}(l) = x(j). It is in W.
h is a one-to-one function: if (l, j) and (l', j) are in h, then s forces x(l) = x(l'), so l = l'; if (l, j) and (l, j') are in h, then s forces x(j) = x(j'), so j = j'. For a in Z, h contains h_a up to finitely many points.
So dom h contains almost all of each a in Z, and is cofinite, since almost every set, in the sense of category, meets a given infinite set in an infinite set. If d is in triv, then h =* h_d on d: otherwise they differ on an infinite u inside d; some a in Z has infinite intersection with u, and h =* h_a =* h_d on a cap d.
*Random forcing.* Given a, there are i, i', m and a set of positive measure below q(xi) on which (1) holds. By Lebesgue's density theorem there is a finite sequence s such that (1) holds on more than 9/10 of [s]. Again there are countably many (s, i, i', m). Let h be the set of pairs (l, j) with l, j >= |s| such that e_i(j) = x(l) holds on more than 9/10 of [s], and the same for e_{i'}(l) = x(j). Two different l, l' for one j would give x(l) = x(l') on more than 8/10 of [s], while the measure is 1/2. The rest is the same.

*End.* h induces Phi_xi on P(d) for every d in triv. So h induces Phi_xi: the last paragraph of 5.5 applies, since every infinite set has an infinite subset in triv. (If Phi(c) minus h[c] is infinite, it almost contains Phi(d) =* h[d] with d in triv infinite and inside c. If h[c] minus Phi(c) is infinite, it contains h[d] with d in triv infinite and inside c, while h[d] =* Phi(d) is almost contained in Phi(c).) By reflection Phi is trivial. QED

The sets Z are indexed by a countable set, and this is why no Baire property is needed. Using both Phi and its inverse makes h a function at once; the uniqueness argument of 5.5 is not needed.

### 3.5 Attacks on this proof

* *Does (E) hold for all M-generic conditions?* No, and it is not claimed. For S* a condition of W outside M can code z. (E) only asks for one q below a given p in M. In 3.3 and 3.4 it is applied with p = the rest of q[x], which is in M[x].
* *Is b in W compatible with genericity over M?* Yes: f1 is M-generic, hence so is the stronger condition f1 cup chi_b; and a and b are chosen after f1. a and A are not in M, which (E) allows.
* *Does Phi(b) matter for b in V[G] outside W?* No. All b and all a in 3.3 and 3.4 are in W.
* *Consistency with known nontrivial automorphisms.* In the Cohen model there is no stage with S*, and triv may be meagre. In models of d = aleph1 obtained with localisation, neither Cohen nor random reals are added. No conflict with the entries of the tables was found.
* *R at limits.* Only the usual preservation theorem 3.1 (vi) is used. R adds no reals over each stage, but the iteration as a whole need not read reals from the real stages alone; the proof never needs this.
* *Uncountable names at R-stages.* q and y' are single objects of W and are put into M. No reading of q by a real is used. This is the difference from section 6 of the first report.

## 4. The rows

Ground model: V = L[Add(omega1, omega3)]: CH, 2^aleph1 = aleph3, and a Souslin tree. No large cardinals.
The stages in E1 have S*, those in E2 Cohen forcing (E1, E2 disjoint and stationary in S21). The other stages alternate between the forcings below, each cofinally often. For the rows without Souslin trees R = `treePoset` is one of them.

| Cell | other stages (besides Cohen forcing) | why the values hold |
|---|---|---|
| 1 | Mathias | dominating and unsplit reals, Cohen reals |
| 3 | big families | unsplit reals; b = aleph1 by `fmPoset_rowPreservingOn` |
| 5 | Hechler | dominating reals; s = aleph1 by the rows `tailRows` |
| 7 | narrow sets | non(M) > aleph1; b = s = aleph1 by `supplies_narrow_rowPreservingOn` |
| 8 | none | non(M) = aleph1, a nonmeagre set of the ground is kept |

* *S\** is `FinitelyDecisive`: **[CORRECTION, see the head of this file: false; finitely meeting, item 4. The conclusions of this paragraph stand.]** the largest condition chooses I, and then the fusion of section 2, item 1 frees a new interval only when 2^n allows its assignments. So it is `RowPreserving` (LIBRARY `rowPreserving_of_finitelyDecisive`), and this covers each of the preservation hypotheses in the table. R adds no countable sequences, so it is `RowPreserving` too; Cohen forcing is countable.
* *Chain condition.* All posets satisfy the isomorphism condition (`isPicIn_treePoset` for R; for posets of reals, isomorphic submodels contain the same reals under CH, and one generic condition serves both). So P has the aleph2-chain condition, CH holds at earlier stages, and 2^aleph1 = aleph3 > c = aleph2.
* *(E)*: Lemma 2.
* *Souslin tree kept* (T rows): section 2, item 9. *No Souslin trees* (S rows): a Souslin tree of V[G] is in some V[G_eta] and is Souslin there, so R destroys it at a later stage.
* c < 2^aleph1 gives X, E, t = aleph1, so ~TC, ~C and ~Co.

So Tr holds in models of the power T and power S rows of cells 1, 3, 5, 7, 8. 

**Proposition C (PROVED HERE).** If Tr and c = aleph2 hold and K is a poset in which decreasing sequences of length at most omega1 have lower bounds, then Tr holds after forcing with K. *Proof.* K adds no reals. Suppose k forces that Phi is a lifting of a nontrivial automorphism. List the reals as x_alpha and the bijections between cofinite sets as h_alpha, alpha < omega2. Build a decreasing sequence k_alpha below k such that k_{alpha+1} decides Phi(x_alpha) and Phi^{-1}(x_alpha), and Phi(u) for some u with Phi(u) not almost equal to h_alpha[u]. The decided values form a lifting of an automorphism in the ground model, since each finite set of values is decided by one k_alpha. By Tr some h_alpha induces it. Contradiction. QED
So by `PowerCollapse` each power row with Tr and c = aleph2 also gives the plain row with Tr, with the same other values (X becomes ~X). E is kept: an uncountable Q-set has an uncountable subset of size aleph1 which is a Q-set; it and its subsets are in the ground model, and so are the Borel codes, so 2^aleph1 = c would hold there. No new Souslin trees appear and none is lost, since no new sequences of length omega1 are added. This is a second proof, over L, of the ten plain entries of `values-Tr.yaml`; MF is not covered.

## 4a. Beyond the question: other power rows

**Cell 11, power T and power S, with Tr (PROVED HERE).** Take random forcing at the stages in E2, S* at those in E1, and the promise poset (with R for the S row) cofinally often elsewhere. Lemma 2 applies to all of them, so Theorem T gives Tr. S*, random forcing, the promise poset and R are omega^omega-bounding and proper, so d = aleph1, and s = b = cov(M) = aleph1. Random reals at cofinally many stages give non(M) >= cov(N) = aleph2.
~Pa: a partition into aleph1 closed sets lies in some V[G_eta], and by genericity the promise poset at a later stage adds a point in none of its members, as in `PartitionPromise`; that argument does not depend on the other iterands. Souslin tree: random forcing is Knaster, so it keeps Souslin trees with q = p in section 2, item 9. The plain rows follow by Proposition C.

**Cell 11P, power T and power S, with Tr, over L (PROVED HERE, given the library theorem).** Use S* at E1, random forcing at all other stages, and R cofinally often for the S row. As for cell 11, d = aleph1 < non(M). For the partition use LIBRARY `Lines.closedPartitionIn`: over a ground model with CH some partition of Cantor space into aleph1 closed sets survives each countable-support iteration of proper posets with `PreservesLines`.
R has this property (`supplies_treePoset_preservesLines`). By `preservesLines_of_fusing` it is enough that S* and random forcing satisfy `Fusing`: transitive reflexive relations <=_n finer than <=, limits of fusion sequences, and for each open dense D, p and n some q <=_n p with finitely many pieces in D predense below q, the pieces being given by countably many indices.
*S\*.* q <=_n p if they have the same I and the first n intervals free in p are free in q; everything is <=_n the largest condition. The pieces of q are its extensions by the finitely many assignments on the first n free intervals.
*Random forcing.* Take conditions (K, e), K compact of positive measure, e_0 < e_1 < ... positive numbers below the measure m(K); (K', e') <= (K, e) iff K' is inside K. Let (K', e') <=_n (K, e) if also e'_i = e_i for i <= n. This is transitive. For a fusion sequence (K_k, e^k) let K be the intersection and e_i = e^k_i for k >= i. Then e is increasing and m(K) >= sup e_i > e_i, so (K, e) is a condition.
Given D and n, take disjoint compact K_1, ..., K_r inside K with the K_j in D and the measure of their union K' above e_n; choose e'_i for i > n between e_n and m(K'). There are disjoint clopen c_j with K_j = K' cap c_j. So the pieces are the K' cap c with c clopen, with a sequence e chosen in a uniform way. QED
So the inaccessible cardinal in `axioms5-cell11P-power-tree-tr` and `axioms5-cell11P-plain-tree-tr` is not needed, and the S rows follow in the same way (plain rows by Proposition C, which adds no reals and so keeps the partition).

**[CORRECTION, see the head of this file: in this paragraph the proofs of the values s and cov(M) are wrong, item 3. (E) for Miller forcing and the values d, non(M) are right.]**
**Cell 9, power T and S, with Tr (PROVED HERE except for two published preservation facts).** Use S* at E1, random forcing at E2, Miller forcing cofinally often elsewhere, and R for the S row.
*(E) for Miller forcing.* In the usual fusion one replaces, at the n-th step, the tree above each immediate successor of the n-th splitting nodes by a member of M in the n-th dense set. These trees are in M although the whole tree is not. So q forces the generic filter to meet countably many given sets dense in Q cap M, and Fact 1 applies. So Tr holds.
*Values.* d > aleph1 by Miller reals, non(M) >= cov(N) > aleph1 by random reals. All posets keep Souslin trees (LIBRARY `Miller/Souslin.lean`).
b = aleph1: S*, random forcing and R are bounding, Miller forcing is almost bounding, and countable-support iterations of almost bounding posets keep the old functions unbounded (PUBLISHED, Shelah; from memory).
cov(M) = aleph1: Proposition N below; non(N) = aleph1 gives it too.
s <= non(N), and non(N) = aleph1: the ground reals stay non-null. Random forcing and Miller forcing preserve randomness over countable models in the sense needed for limits (PUBLISHED, Bartoszynski and Judah, sections 6.3 and 7.3; from memory). R adds no reals. For S* I prove the interpretation clause: let t be random over M, and let c_m be names in M of clopen sets of measure at most 4^{-m}, interpreted by p_j in M, where p_j decides c_m for m <= j.
**[CORRECTION, see the head of this file: S* does not have the Sacks property; the ground reals become null.]**
By the Sacks property of S* there are r_j <= p_j in M and C^j_m in M of measure at most (m+1)4^{-m} with r_j forcing c_m inside C^j_m for all m > j. The unions over j <= m of the C^j_m have summable measures. So for some j_0, t is in no C^j_m with j_0 <= j < m. Then r_j, for j >= j_0, forces t to be in c_m for no m > j, and any M-generic q <= r_j serves.

**[CORRECTION, see the head of this file: correct as stated, but S* does not have the Laver property, so it applies to none of the models of this report.]**
**Proposition N (PROVED HERE).** Let P be a countable-support iteration of length omega2 over a model of CH, with the aleph2-chain condition and CH at earlier stages. Let each iterand be proper and either have the Laver property or be random forcing. Then cov(M) = aleph1 in V[G].
*Proof.* For t in the product of the sets 2^m say that t *escapes* a countable model M if for all sequences (nu_m) in M of probability measures on 2^m and all c the sum S_c(nu, t) of (m+1)^c nu_m({t(m)}) is finite. If t is random over M it escapes M, since the mean of nu_m({t(m)}) is 2^{-m}. Rounding with small errors, we may consider only names nu such that nu_m has finitely many possible values, listed in M, and is decided by one condition.
*(T) Tails.* If nu^j, j < omega, is a sequence in M of such sequences, then the sum over m >= j of (m+1)^c nu^j_m({t(m)}) tends to 0 as j grows. Indeed the average of nu^0_m, ..., nu^m_m is in M, and nu^j_m is at most m+1 times this average for j <= m; use c+1.
*(N).* Q has (N) if: given M containing Q, t escaping M, finitely many names nu and numbers c in M, a decreasing sequence p_j in Q cap M such that p_j decides nu_m to be nu*_m for m <= j, eps > 0 and j_0, there are j >= j_0 and an M-generic q <= p_j forcing that t escapes M[G] and S_c(nu, t) <= S_c(nu*, t) + eps for the given names.
*One step.* Laver property: there are r_j <= p_j in M and sets C^j_m of at most m+1 measures in M such that r_j forces nu_m to be in C^j_m for m > j. So nu_m <= (m+1) times the average of C^j_m, and (T) bounds the sum over m > j by eps for large j. Any M-generic q <= r_j forces this, and for each name in M the sum is finite, for the same reason. R has the Laver property since it adds no reals.
Random forcing: let nu^j_m be the mean of nu_m on p_j. By (T) the mean on p_j of the sum over m > j tends to 0. By Markov's inequality some q <= p_j of positive measure forces it to be at most eps. For each name in M the mean of the whole sum is finite, so the sum is finite almost everywhere.
*Two steps.* Given p_j = (p_j(0), p_j(1)), let J be the supremum of the j with p_j(0) in G_0. In M[G_0] take the p_j(1) for j <= J and, if J is finite, go on below p_J(1) with a sequence deciding more and more of nu. This gives an interpretation nu+ of nu in M[G_0], and p_j(0) forces nu+_m = nu*_m for m <= j. Apply (N) for the first poset to nu+ with eps/2, and then (N) for the second poset over M[G_0] with j_0 at least the first j.
*Limits.* Let gamma_n be cofinal in sup(M cap gamma), D_n the dense sets and (nu^n, c_n) the names in M, the given ones first. At stage n we have in M[G_{gamma_n}] a condition p_n and a sequence below it which interprets nu^0, ..., nu^n with finite sums. Members d_j <= p_{n,j} of D_n and sequences below them give new interpretations which agree with the old ones up to j. By (T), for large j the sums grow by at most eps 2^{-n-2}.
Go on with one such j, decide the names up to n, and apply (N) for the part from gamma_n to gamma_{n+1} as in the case of two steps. So the interpreted sums of nu^i grow by at most eps 2^{-n-1} at stage n >= i. In the end each finite part of S_{c_i}(nu^i, t) is a part of an interpreted sum of a late stage, so S is finite, and at most S(nu*, t) + eps for the given names.
*End.* Let y in V[G] be in the product of the 2^m. Take M containing a name of y and a condition, t in V random over M, and q as in (N). For the point masses at y(m) the sum is finite, so y(m) = t(m) for only finitely many m. The sets {y : y(m) != t(m) for all m >= l}, t in V, l < omega, are closed and nowhere dense, there are aleph1 of them, and by genericity they cover the product. QED

**[CORRECTION, see the head of this file: FALSE, item 1. Borel's conjecture fails in these models and cov(M) > aleph1.]**
**Cells 2B and 6B, power T and S, with Tr (PROVED HERE, except non(N) in cell 6B).** As for cell 9 with Mathias forcing (2B) or Laver forcing (6B) in place of Miller forcing. (Cell 2, where Borel's conjecture fails, is not touched: the conjecture holds in these models.)
*(E) for Laver forcing.* Let p in M have the stem s, and let (e', k) be a requirement. For a node t above s let p^t, a member of M, be the part of p above t. Call t good of rank 0 if some extension of p^t with stem t refutes z at some j >= k in A. (It can be taken in M, since j and z(j) are numbers.) Call t good if it is good of rank 0 or infinitely many of its successors are good, in the sense of the usual ranks.
Suppose s is not good. Then a node which is not good has only finitely many good successors, so the nodes which are not good contain a condition c <= p with stem s. If d <= c decides e'(j), j >= k in A, and has the stem t, then t is not good of rank 0, so d does not refute z at j. Hence c forces e'(j) = z(j) for all j >= k in A. As in (v), with p for p' and c, the function e(j) = "the only value which no extension of p with stem s refutes" is in M and captures z. Contradiction.
So s is good, and p has an extension with stem s and a front of nodes t above which it is a member of M that refutes z at some j >= k. The fusion goes on inside these parts. For Mathias forcing see Lemma 2 (iv).
*Values.* b > aleph1, d > aleph1, non(M) > aleph1. cov(M) = aleph1 by Proposition N, since both forcings have the Laver property. Mathias reals are unsplit, so s > aleph1 in cell 2B. In cell 6B, s <= non(N) = aleph1, since Laver forcing also preserves randomness over countable models (PUBLISHED, Judah and Shelah; from memory). Souslin trees: section 2, item 9, and the library for Laver forcing.
*Borel's conjecture.* An uncountable set contains a set X of size aleph1, and X is in W = V[G_eta] for some stage eta with Mathias or Laver forcing. Let r be the increasing real added there. I claim: in V[G], if g(n) is in 2^{r(n)} for all n, then some x in X satisfies x|r(n) = g(n) for only finitely many n. Then X does not have strong measure zero. (Otherwise split the indices into infinitely many infinite sets and cover X along each of them. This gives a g with infinitely many equalities for every x in X.)
Let p force that g is a counterexample. Take M countable with p, X and a name of g in M, and x in X not in M. By Proposition N for the rest of the iteration, with the finite sets 2^{r(n)} in place of 2^m, it is enough to find an M-generic condition q at eta, below p(eta), forcing that S_c(nu, (x|r(n))_n) is finite for all c and all sequences (nu_n) in M[r] of probability measures on the sets 2^{r(n)}.
*Laver forcing.* Let nu be a name in M with finitely many possible values for nu_n once r(n) is known. If t is a node of length n beyond the stem, then by pure decision a pure extension above each successor t^k decides nu_n to be a measure nu^{t,k} on 2^k. After thinning out the successors in M, the measures nu^{t,k} converge to a measure mu on 2^omega: for each l the values on the sets {y : y|l = u} converge. The atoms of mu are definable from mu, which is in M, so they are in M. So mu({x}) = 0, and nu^{t,k}({x|k}) tends to 0 as k grows. Drop the finitely many successors for which it is more than 2^{-n}. Do this in the fusion for the first n names at each node of length n. The new trees above the nodes are still members of M. So q forces nu_n({x|r(n)}) <= 2^{-n} for almost all n, for each name.
*Mathias forcing.* The same for the finite sets s in place of the nodes: for each name some infinite set B in M is such that for all finite s in B with n = |s| large, (s with k added, the part of B above k) decides nu_n for k in B above s, and the decided measures converge as k grows in B. Take such sets B_i decreasing for the names nu^i. Choose an infinite set B, almost contained in each B_i and consisting of a Mathias real over M, such that each new element is so large that the bound 2^{-n} holds for all subsets s of the elements already chosen and the names with index at most |s|. Every infinite subset of B is generic over M. QED

**[CORRECTION, see the head of this file: the end of the withdrawn part on 2B and 6B. In the next paragraph, Proposition N would not suffice in any case, because of S*; see the lead in Report 10, 5.5.]**
**Cell 4 (OPEN here).** The forcing with big families has only the Laver property modulo P-points in the library (`hasUltraLaverProperty_fmPoset`), and random and Cohen reals destroy old P-points. So Proposition N does not apply as it stands. A direct proof of (N) for it by fusion meets this difficulty: the number of successors of a node in one member of the family is not bounded before the member is chosen, and only polynomial weights are available for the averages in (T).

**Cells 10, 12, 12P.** No method here (axioms-5.md 2.4 says that Tr is false in the rows of cells 12 and 12P; not checked): there non(M) = aleph1 = cov(M), so neither Cohen nor random reals may be added cofinally often, and 3.4 needs one of them. (It needs countably many "large" pieces of the forcing at xi, any two of which with the same index meet in a set separating all points.)

## 5. Proposed entries

**[CORRECTION, see the head of this file: out of date. 2B and 6B are withdrawn; see `values-Tr-2.yaml`.]**

The first five are the entries of axioms-check-6.md, section 5; section 3 removes the inaccessible cardinal. `checked: true` is proposed only for cells 1 and 5 power T, where two readers agree on a proof over L. The other entries rest on Theorem T, which one person has written and nobody has checked.

```yaml
- {id: tr-cell1-power-tree, values: '~BN, X, ~D, Hu, Me, R, M, ~C, ~Co, E, ~O, ~Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, checked: true, source: 'axioms-check-6.md 5 (Theorem P), confirmed in axioms-check-8.md 2; another proof in axioms-check-8.md 3'}
- {id: tr-cell5-power-tree, values: '~BN, X, D, Hu, Me, R, M, ~C, ~Co, E, ~O, ~Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, checked: true, source: 'axioms-check-6.md 5 (Theorem P), confirmed in axioms-check-8.md 2; another proof in axioms-check-8.md 3'}
- {id: tr-cell3-power-tree, values: '~BN, X, ~D, ~Hu, Me, R, M, ~C, ~Co, E, ~O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T), over L; from an inaccessible cardinal also axioms-check-6.md 5.7'}
- {id: tr-cell7-power-tree, values: '~BN, X, D, ~Hu, Me, R, M, ~C, ~Co, E, ~O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T), over L; from an inaccessible cardinal also axioms-check-6.md 5.7'}
- {id: tr-cell8-power-tree, values: '~BN, X, D, ~Hu, Me, R, ~M, ~C, ~Co, E, ~O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T), over L; from an inaccessible cardinal also axioms-check-6.md 5.7'}
- {id: tr-cell1-power-souslin, values: '~BN, X, ~D, Hu, Me, R, M, ~C, ~Co, E, O, ~Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T): S*, Cohen, Mathias and the tree poset R'}
- {id: tr-cell3-power-souslin, values: '~BN, X, ~D, ~Hu, Me, R, M, ~C, ~Co, E, O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T): S*, Cohen, big families and the tree poset R'}
- {id: tr-cell5-power-souslin, values: '~BN, X, D, Hu, Me, R, M, ~C, ~Co, E, O, ~Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T): S*, Cohen, Hechler and the tree poset R'}
- {id: tr-cell7-power-souslin, values: '~BN, X, D, ~Hu, Me, R, M, ~C, ~Co, E, O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T): S*, Cohen, narrow sets and the tree poset R'}
- {id: tr-cell11-power-tree, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, ~Pa, C2, ~TC, ~BE, Tr, ~PF, X, E, ~O', kind: paper, source: 'axioms-check-8.md 4a (Theorem T): S*, random forcing and the promise poset'}
- {id: tr-cell11-power-souslin, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, ~Pa, C2, ~TC, ~BE, Tr, ~PF, X, E, O', kind: paper, source: 'axioms-check-8.md 4a (Theorem T): S*, random forcing, the promise poset and the tree poset R'}
- {id: tr-cell11P-power-tree, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, Pa, C2, ~TC, ~BE, Tr, ~PF, X, E, ~O', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, preservesLines_of_fusing): S*, random forcing, over L'}
- {id: tr-cell11P-power-souslin, values: '~BN, D, ~Hu, ~Me, ~R, M, ~C, ~Co, Pa, C2, ~TC, ~BE, Tr, ~PF, X, E, O', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, preservesLines_of_fusing): S*, random forcing and the tree poset R, over L'}
- {id: tr-cell9-power-tree, values: '~BN, X, D, ~Hu, Me, ~R, M, ~C, ~Co, E, ~O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, Proposition N, published preservation facts not read): S*, random and Miller forcing'}
- {id: tr-cell9-power-souslin, values: '~BN, X, D, ~Hu, Me, ~R, M, ~C, ~Co, E, O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, Proposition N, published preservation facts not read): S*, random and Miller forcing and the tree poset R'}
- {id: tr-cell2B-power-tree, values: '~BN, X, ~D, Hu, Me, ~R, M, ~C, ~Co, E, ~O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, Proposition N): S*, random and Mathias forcing'}
- {id: tr-cell2B-power-souslin, values: '~BN, X, ~D, Hu, Me, ~R, M, ~C, ~Co, E, O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, Proposition N): S*, random and Mathias forcing and the tree poset R'}
- {id: tr-cell6B-power-tree, values: '~BN, X, D, Hu, Me, ~R, M, ~C, ~Co, E, ~O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, Proposition N, published preservation facts not read): S*, random and Laver forcing'}
- {id: tr-cell6B-power-souslin, values: '~BN, X, D, Hu, Me, ~R, M, ~C, ~Co, E, O, Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 4a (Theorem T, Proposition N, published preservation facts not read): S*, random and Laver forcing and the tree poset R'}
- {id: tr-cell8-power-souslin, values: '~BN, X, D, ~Hu, Me, R, ~M, ~C, ~Co, E, O, ~Z, ~Pa, C2, ~TC, ~BE, Tr, ~PF', kind: paper, source: 'axioms-check-8.md 3-4 (Theorem T): S*, Cohen and the tree poset R'}
```

I propose no entry for cells 2, 4, 6, 10, 12, 12P. MF, O1 and OC are not claimed anywhere.

*Consistency check.* I closed each of the 20 entries under the 302 rules of the form "A => B" in the project's notes and values files by unit propagation (scratch script, not kept). No conflict was found. This tests the bookkeeping, not the proofs.

## 6. Order of lemmas for Lean

1. `Escapes N A z` and (E) for a poset, in the form of `RowPreservingFor` (pairs of reals coded in V). Fact 1.
2. (E) for `FinitelyDecisive` posets (from `exists_meets`), for posets without new reals (`treePoset`), and for sigma-linked posets. For the forcing with big families use `Closed.skeleton` with the sets D and R of Lemma 2 (v).
3. The limit step (vi). `CSIterSpec` and the machinery of `ProperPreservation/ClosedFamily.lean` (`catchesRows_iterate_on`) are the model; every requirement is met by one finite decision.
4. S* as a poset on reals: `FinitelyDecisive`, `IsPicIn`. **[CORRECTION, see the head of this file: finitely meeting, not `FinitelyDecisive`.]**
5. 3.3, with `mem_Jsigma_of_baireMeasurable`, **[CORRECTION, see the head of this file: not usable inside a model, item 7.]** `mem_Jcont_of_Jsigma_partition`, `Jcont_subset_Jca`. All of it is about one countable model and reals of W.
6. 3.4 for Cohen forcing (the shortest part), and reflection.
7. The rows: the existing `realised_*_noTree_power` constructions with S* and Cohen forcing at two disjoint stationary sets of stages of cofinality omega1. Cells 8 and 5 first.

The caller may prefer to formalise Theorem T alone: it gives the T rows and the S rows by one proof, and 5.1, 5.2 and 5.7 are then not needed.

## 7. Dead ends

* *Removing the inaccessible cardinal by a prepared ground model* (Cohen reals over all L[a] added in advance): this gives the Baire property only for parameters in the ground model.
* *S\* alone without Cohen or random reals at E2*: one gets local triviality on a set which is not meagre, but no uniform h; 3.4 needs a real of which any two bits are independent.
* *"q decides y on A from x cap A" for the tail* fails for Hechler forcing. This is why 3.4 uses Phi and its inverse.
* *Choosing a in M in Claim 2*: no x generic over M satisfies x cap a = b for all b then. So a must be chosen after f1.

## 8. Sources

* Farah and Shelah, Rigidity of continuous quotients, arXiv 1112.3571: PUBLISHED, read with proofs. Section 3 uses only the ideas: S* and stationarily many stages.
* Talagrand's criterion for meagre hereditary families, Velickovic's theorem on Baire measurable liftings (LIBRARY), Kuratowski and Ulam: standard.
* Bartoszynski and Judah (sections 6.3, 7.3), Judah and Shelah (Laver forcing and outer measure), Shelah (almost bounding posets): from memory, not read; used only in cells 6B and 9.
* LIBRARY statements were read, not rebuilt. No lake, lint or pytest was run. No web search was made, so nothing is said here about what is known.
* No memory note was used.

## 9. Time log (UTC, 23 December 2026, from `date` and the session's time stamps)

* 02:05:05 to 02:19:25: reading, the referee's checks of section 5, and the search for a proof without the inaccessible cardinal. The idea that settles the rows without Souslin trees came at the end of this stretch; I did not record when I turned to the gap.
* 02:19:26 to 02:37:38: the gap: which iterands satisfy (E), library checks, writing and rereading of Theorem T, then the further cells in 4a. The write-up of section 2 (5.4, 5.5) also falls here.
* So the time surely spent after turning to the gap is that of the second stretch only, which is less than the 20 minutes asked for; with the unrecorded part of the first stretch it may be more. The gap was closed (subject to a second reader) well before its end.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## Appendix. Details added later

Added after the text above was given to a reader; nothing above was changed. All of it is PROVED HERE by the same author, so it is not an independent check. Notation as in section 3. "u refutes z at j (for e')" means: j is in A and u forces "e'(j) is undefined or e'(j) != z(j)". If u' <= u and u refutes z at j, so does u'.

### A.1 Lemma 2 (v), the forcing with big families

*Conditions* (LIBRARY `Skeleton.lean`). p = (Z, S) is a condition with stem o if Z is big, o is in S, all members of S end-extend o, and for s in S and z in Z above s there is a nonempty x inside z with s cup x in S. The stem is unique. q <= p if S_q is inside S_p and each member of Z_q contains a member of Z_p. For a node t of p let p^t be the part of p above t; it is a condition with stem t, and p^t <= p. If d <= p has the stem t, then d <= p^t as well.

*The tool* (LIBRARY `Closed.skeleton`). Given p in M with stem o, sets D_n of conditions of V, closed under d -> d^t, and sets R_n of conditions of M, suppose
(Refl) if p' in M has the stem t and some d in D_n with stem t has d <= p', then some d' in R_n with stem t has d' <= p';
(Dens) every condition below p has an extension, with any stem, in D_n.
Then there is q <= p with stem o such that for each node t != o of q of rank n there is d in R_n with stem t and q^t <= d.
*Predensity.* Each such q has {members of R_n} predense below it: let r <= q. By `exists_rank` some node of r, not its stem, has rank at least n in q; by `exists_rank_eq` it has a predecessor-or-equal t in q of rank n. Both facts are proved in the library. For n >= 1 we have t != o. Then r above the node is below q^t, so below some d in R_n. (Requirement 0 is left empty.)

*Requirements.* List for n >= 1 the dense sets E in M and the pairs (e', k), e' in M a name of a partial function.
For E: D_n = the d such that d^t is in E for its nodes t (E may be taken open), R_n = D_n cap M. (Refl) is elementarity, (Dens) is density.
For (e', k): R_n = the conditions in M which refute z at some j >= k. A condition p' in M with stem t is *bad* if no d <= p' with stem t refutes z at a j >= k.
*M or V.* Fix p' in M with stem t. If some d in V, d <= p', with stem t, refutes z at j >= k, then the statement "there is d <= p' with stem t forcing e'(j) undefined or different from i", i = z(j), has its parameters p', t, e', j, i in M. So there is such a d in M. A and z themselves are not used as parameters.
Let D_n be the set of d such that for its stem t there is no bad p' in M with stem t and d <= p', and the same holds for all d^u, u a node of d. It is in V, since M, A, z are in V.
(Refl): if d in D_n with stem t has d <= p' in M with stem t, then p' is not bad, so by the last paragraph R_n has a member below p' with stem t.
(Dens): call d with stem t *caught* if d <= p' for some bad p' in M with stem t. Suppose c <= p has no extension in D_n. Then each d <= c has a node u with d^u caught; that is, the caught conditions are dense below c. Let c' <= c be caught, with stem t and bad p'; also below c' the caught conditions are dense.
Let j >= k be in A and r <= c'. Choose r' <= r deciding e'(j), and a caught d <= r', with stem u and bad p'' . Then d <= p'' has the stem u of p'', so d does not refute z at j. As d decides e'(j), it forces e'(j) = z(j). So c' forces e'(j) = z(j) for all j >= k in A.
Define e in M: e(j) = i iff no extension of p' with stem t forces "e'(j) is undefined or != i", and some extension of p' with stem t forces it for 1 - i. For j >= k in A: the first clause holds for i = z(j), since p' is bad; the second holds, since c' <= p' has the stem t and forces e'(j) = z(j) != 1 - z(j). The first clause fails for i = 1 - z(j), by c' again. So e(j) = z(j) for all j >= k in A, and (A, z) does not escape M. Contradiction.

*Remark.* This (Dens) argument passes to a caught c' <= c, while the text above uses c itself. With D_n defined as here (closed under d -> d^u by definition) that step is needed.

*End.* Let G be generic, q in G. For each dense E in M, G meets E cap M, so q is M-generic. For each e' and k, G contains a member of M refuting z at some j >= k in A. So e'[G] does not capture z on A up to a finite set. Every partial function in M[G] is e'[G] for such a name. So (A, z) escapes M[G].

### A.2 Lemma 2 (vi), countable-support iterations

*Statement I(beta, gamma)*, for beta <= gamma in M: let q in P_beta be M-generic, forcing that (A, z) escapes M[G_beta], and let p be a P_beta-name such that q forces "p is in P_gamma cap M and p|beta is in G_beta". Then there is q+ in P_gamma with q+|beta = q which is M-generic and forces "p is in G_gamma and (A, z) escapes M[G_gamma]". (E) for P_gamma is I(0, gamma), since P_0 is trivial. The induction is on gamma.

*Successor*, gamma = delta + 1, beta <= delta. By I(beta, delta) for p|delta there is q' in P_delta. Let G_delta contain q'. Then M[G_delta] is a countable elementary submodel of H(theta)[G_delta], Q_delta and p(delta) are in it, and (A, z) escapes it. (E) for Q_delta gives an M[G_delta]-generic q(delta) <= p(delta) forcing that (A, z) escapes M[G_delta][g]. Take a name for it. M-genericity for P_gamma is the usual two-step fact, and M[G_delta][g] = M[G_gamma].

*Limit.* Let gamma_0 = beta < gamma_1 < ... be in M and cofinal in sup(M cap gamma). List the dense open sets D_n of P_gamma in M, and the P_gamma-names e_n in M of partial functions, each infinitely often. We build q_n in P_{gamma_n} and P_{gamma_n}-names p_n such that q_0 = q, p_0 = p, q_{n+1}|gamma_n = q_n, q_n is M-generic and forces: (A, z) escapes M[G_{gamma_n}], p_n is in P_gamma cap M, p_n|gamma_n is in G_{gamma_n}; and q_{n+1} forces p_{n+1} <= p_n, p_{n+1} in D_n, and p_{n+1} refutes z for e_n at some j >= n in A.
*Choice of p_{n+1}.* Let G = G_{gamma_n} contain q_n and N = M[G]. Let e(j) = i iff no r <= p_n in P_gamma with r|gamma_n in G forces "e_n(j) is undefined or != i" and some such r forces it for 1 - i. This is definable from p_n, e_n, G, so e is in N. As (A, z) escapes N, there is j >= n in A with not e(j) = z(j).
If the first clause fails for i = z(j), some r <= p_n with r|gamma_n in G refutes z at j. If the first clause holds for z(j) and the second fails, no r as described forces e_n(j) undefined or equal to z(j); but some r <= p_n with r|gamma_n in G decides e_n(j), and by the first clause it cannot refute z(j), so it forces e_n(j) = z(j), a contradiction. So the first case holds.
By elementarity of N such an r is in N; and N cap P_gamma = M cap P_gamma since q_n is M-generic. The set of r'|gamma_n, r' <= r in D_n, is dense below r|gamma_n and in M. So G contains r'|gamma_n for some r' <= r in D_n cap M. Let p_{n+1} be a name for r'.
*Choice of q_{n+1}.* Apply I(gamma_n, gamma_{n+1}) to q_n and the P_{gamma_n}-name p_{n+1}|gamma_{n+1}.
*End.* Let q+ be the union of the q_n. Its support is countable. For m >= n, q_m forces p_n|gamma_m to be in G_{gamma_m}, since p_m <= p_n. The support of a condition in M is a subset of M, so of sup(M cap gamma). So q+ forces each p_n to be in G_gamma. (Decide p_n by some r <= q+; then r|gamma_m is below p_n|gamma_m in the separative order for all large m, so r is below p_n in it.)
So q+ is M-generic. For each name e in M infinitely many n have e_n = e, and p_{n+1} in G_gamma makes e[G_gamma] fail at some j >= n in A. So (A, z) escapes M[G_gamma]. QED

*For quotients.* 3.3 and 3.4 use (E) for the rest of the iteration, from xi + 1 on, over W[x]. This is again a countable-support iteration of posets with (E), by the factor lemma, so I(0, .) applies in W[x] to the model M[x].

### A.3 Preparations for the Claims

*Fusion.* Let K be a countable transitive model or an elementary submodel, c a set in K containing infinitely many I_n, and S(c) the poset of partial functions from c to 2 whose domain misses infinitely many I_n inside c, ordered by extension. Let Delta_n, n < omega, be subsets of S(c) cap K, each dense in S(c) cap K; the sequence need not be in K. Then below each h_0 in S(c) cap K there is h in S(c) such that every x : c -> 2 which extends h contains a member of each Delta_n.
*Proof.* At step n we have h_n in K and different intervals J_0, ..., J_n inside c, disjoint from dom h_n. Let s_1, ..., s_r be the functions from J = J_0 cup ... cup J_n to 2. Given h^{i-1} in K with domain disjoint from J (h^0 = h_n), choose u in Delta_n extending h^{i-1} cup s_i, and let h^i = u restricted to the complement of J. Let h_{n+1} = h^r and J_{n+1} a new interval disjoint from dom h_{n+1}. Let h be the union of the h_n. It misses all J_n.
If x extends h and s_i = x|J, then x contains h^i cup s_i, which contains the chosen u in Delta_n. QED
So such an h is K-generic, and meets the extra sets as well.

*Genericity of a function.* For x : c -> 2 let F(x) = {u in S(c) cap K : u inside x}. If x is given by a generic filter over W containing an h as above for all dense sets of K, then F(x) is a K-generic filter, and equals the trace of the generic filter on K. Indeed the generic filter H over W has union x. If u in K is inside x, some member of H extends u or differs from u at a point of both domains, by the density shown in 3.3; the second is impossible; so u is in H. The converse is clear. So K[x] is computed from K and x.

### A.4 Claim 1

M contains q, y', I. As f is in M, f1 is obtained from A.3 with c = omega, K = M, h_0 = f. a is a union of I_n inside D = omega minus dom f1, and infinitely many I_n inside D are disjoint from a. So f1 cup chi_b is a condition below f for every b inside a, and it is M-generic since f1 is.
Suppose f2 <= f1 cup chi_b forces that (A, Phi(b)) escapes M[x]. Let x be generic over W and contain f2. In W[x] the model M[x] is elementary, and it contains the rest q' = q[x] of q and y'[x]. By A.2 there is q'' <= q', M[x]-generic, forcing that (A, Phi(b)) escapes M[x][G'].
Take a generic G' containing q''. Then (f, q') is in the generic filter of the tail, so y := y'[x, G'] is Phi(x). As x cap a = b and Phi is a lifting of an automorphism, Phi(x) cap Phi(a) =* Phi(x cap a) = Phi(b). Here Phi(a), Phi(b) are the values of Phi_xi, as a, b are in W. The characteristic function of y is a total function in M[x][G'], and it agrees with that of Phi(b) at almost all points of A = Phi(a). So the pair does not escape. Contradiction. (Replace Phi(b) by Phi(b) cap A, a finite change.) QED

### A.5 Claim 2

N is the collapse of M. It is a countable transitive set and is in M' (M is in M'), so it is in N' and is not moved by the collapse of M'. Also f1, a, A, I are in N', and c = D minus a.
Let b inside a be Cohen over N', and K = N'[b], a countable transitive model of enough of ZFC. Suppose Phi(b) is not almost equal to a member of K. If a partial function e in K captured Phi(b) on A, then {j in A : e(j) = 1} would be in K and almost equal to Phi(b). So (A, Phi(b)) escapes K. (Phi(b) is in W, and need not be in K.)
*Dense sets.* For a name e' in K for S(c)^K, and k < omega, let Delta(e', k) be the set of u in S(c)^K such that for some j >= k in A, K satisfies "u forces e'(j) undefined or != i", with i = z(j), z = Phi(b). It is dense in S(c)^K: given u, let e(j) = i iff K satisfies "u forces e'(j) = i". This e is in K, by definability of forcing in K. As (A, z) escapes K, some j >= k in A has not e(j) = z(j), and some u' <= u in K forces e'(j) undefined or != z(j). Note that Delta(e', k) is in W, not in K.
Apply A.3 to K, c, h_0 = empty and all dense sets of K together with all Delta(e', k). We get h in S(c), h in W.
*The condition.* f3 = f1 cup chi_b cup h misses infinitely many I_n inside c, so it is a condition of S*_I below f1 cup chi_b. Conversely an extension of f1 cup chi_b in S*_I misses infinitely many I_n; these are disjoint from dom f1 and from a, so they are inside c. So below f1 cup chi_b the poset S*_I is S(c).
Let x be generic over W, containing f3. By A.3, x|c is generic over K for S(c)^K, and for each e' and k some u in Delta(e', k) is inside x|c. By the forcing theorem over K, e'[x|c] fails to agree with z at some j >= k in A. So (A, z) escapes K[x|c].
*M[x] and K[x|c] have the reals of M[x] in common.* x = f1 cup chi_b cup (x|c) is in K[x|c]. As f1 is M-generic, the trace on M of the generic filter is F(x) = {u in M : u inside x}, and members of S*_I are not moved by the collapse of M. A real of M[x] is the value of a name in M, so it is the value of the collapsed name in N by the filter F(x) cap N. N is in K, so this value is in K[x|c].
So (A, z) escapes M[x] too. This holds for all x containing f3, so f3 forces it, and f3 <= f1 cup chi_b. This contradicts Claim 1. QED

### A.6 Claim 3

Let X_n be the product of P(a_m), m >= n, with the product topology; X_0 = P(a). A basic clopen t inside X_n is a product of clopen sets t_m, almost all equal to P(a_m).
C is the set of b in P(a) which are Cohen over N'; it is comeagre, since N' is countable. The names tau_i give Borel functions on C with values in P(omega). By Claim 2, b in C cap W implies tau_i(b) =* Phi(b) for some i. All sets here are in W, and "comeagre" is meant in W.

**(L)** If for some n and some clopen s in P(a_n) there is a Borel function g with g(u) =* Phi(u) for comeagre many u in s, then a_n is in triv.
*Proof.* Finite changes of u do not change Phi(u) mod finite, so we may assume s = P(a_n). Let G be a dense G_delta set on which g(u) =* Phi(u). There are a partition of a_n into two sets c0, c1 and v0 inside c0, v1 inside c1 such that u cap c0 cup v1 and u cap c1 cup v0 are in G for all u inside a_n (standard).
So Phi(u) =* (g((u cap c0) cup v1) cap Phi(c0)) cup (g((u cap c1) cup v0) cap Phi(c1)), a Borel lifting on all of P(a_n). By Velickovic's theorem (LIBRARY, see 3.3) a_n is in triv. QED

Suppose no a_n is in triv. We construct b_n inside a_n, clopen t^n inside X_n, and dense open subsets O_{n,i} (i < omega) of t^n such that, for v_n = (b_0, ..., b_{n-1}):
(1) if r is in all O_{n,i}, i < omega, then (v_n, r) is in C, and tau_m(v_n, r) cap Phi(a_m) is not =* Phi(b_m), for all m < n;
(2) b_n is in the first factor of t^n, and t^{n+1} is inside the product of the other factors;
(3) for m, i <= n the set {(b_m, ..., b_n)} x t^{n+1} is inside O_{m,i}; and for all m <= n and all i, the section of O_{m,i} at (b_m, ..., b_n) is dense in t^{n+1}.
*Start.* t^0 = X_0, and the O_{0,i} have intersection inside C.
*Step.* Write t^n = s x t', s clopen in P(a_n). For (u, r) in the intersection of the O_{n,i} let T(u, r) say that tau_n(v_n, u, r) cap Phi(a_n) =* Phi(u). For fixed u this is a Borel condition on r, because Phi(u) is one fixed real.
Let U be the set of u in s for which T(u, r) holds for comeagre many r in t'. *U is not comeagre in s.* Suppose it is. Let T' be the Borel set of (u, r, r') with tau_n(v_n, u, r) cap Phi(a_n) =* tau_n(v_n, u, r') cap Phi(a_n). For u in U the section of T' is comeagre in t' x t'. By Kuratowski and Ulam T' is comeagre, so there is r_0 in t' such that, for comeagre many u in s, comeagre many r have (u, r, r_0) in T'.
For such a u which is also in U take r with both (u, r, r_0) in T' and T(u, r). Then tau_n(v_n, u, r_0) cap Phi(a_n) =* Phi(u). So g(u) = tau_n(v_n, u, r_0) cap Phi(a_n) is as in (L), and a_n is in triv. Contradiction. (U itself need not be Borel; only T' is.)
By Kuratowski and Ulam, for comeagre many u in s the sections at u of the O_{n,i}, and at (b_m, ..., b_{n-1}, u) of the O_{m,i}, m < n, are dense in t' for all i. As U is not comeagre, one such u is not in U. Let b_n = u.
The set of r in t' for which T(b_n, r) fails is Borel and not meagre, so it is comeagre in some clopen t'' inside t'. Shrink t'' to t^{n+1} so that the first part of (3) holds; this is possible as finitely many dense open sections are to be entered. Let the O_{n+1,i} be dense open subsets of t^{n+1} whose intersection is inside the sections of all O_{n,i} and inside the set where T(b_n, r) fails. Then (1) holds for n + 1: for m < n it is inherited from the O_{n,i}.
*End.* Let b be the union of the b_n; b is in W. By (2), (b_{n+1}, b_{n+2}, ...) is in t^{n+1}. By (3), (b_m, b_{m+1}, ...) is in O_{m,i} for all m and i. For m = 0, b is in C. For n and m = n + 1, (1) gives that tau_n(b) cap Phi(a_n) is not =* Phi(b_n). But Phi(b) cap Phi(a_n) =* Phi(b cap a_n) = Phi(b_n). So tau_n(b) is not =* Phi(b), for each n. This contradicts Claim 2. So some a_n is in triv, and it contains infinitely many I_k. QED

This appendix was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
