# Report on Theorem A' (axioms-check-3.md), with a proof for the plain rows

Scope: Theorem A' and sections 4-6 of `axioms-check-3.md`; Theorems A and B of `axioms-2.md`; the gaps g3 and g4. The author of this
report wrote neither manuscript. "The first report" is `axioms-check-3.md`.
Labels: PROVED HERE = full proof below; LIBRARY = statement read in the Lean sources (nothing was built or run); PUBLISHED = read in the source named.

## 0. Errors first

1. **No error in Theorem A' changes its statement or its rows.** Three steps are too short to count as proofs as printed; section 3 has the repairs:
   * *Killing.* "No condition of T forces Y to be a filler" was shown only for the conditions of T_{delta+1}. Conditions added later need an extra sealing step (3.4, last paragraph).
   * *Reals form of the kept properties.* When the parameter is found at a stage of cofinality omega1 (the sets X, A of property (A)), it must lie in an *earlier* stage for 6.4 to apply. Choose A one stage later.
   * *"One may work inside D"* (case of an infinite D with no infinite subset in triv). T_lambda then has to be built for the ideal {a : a cap D in triv}, not for triv. Section 3.1 does this once for both cases.
2. **ADF is sigma-centred, not only Knaster** (3.2). So every free iterand of the T rows is sigma-centred.
3. **Theorem B repair: the condition p<mu> is misdescribed.** The first report uses "p<mu> of their Lemma 2.7" unchanged. The printed promises at mu, the union over the coordinates *below* mu, miss those whose
   level is the last coordinate below mu. The promises at mu must be those of level < mu in the coordinates *above* mu. Section 6 has the full step. (`axioms-check-5.md`, items 4 and 5, says the same for Theorem E.)
4. **MF and ~O1 in the plain rows.** The ground injection of 6.4 is kept by the posets of Theorem A', but the specialising posets needed for the plain S rows require a stronger choice (an entangled set, 5.5).
5. **g3 is closed** by a different last step: force with a Souslin tree and guess names for that forcing too (Theorem A'', section 5). The objection "one tower must work for all branches" is met because the tree is ccc.
6. **g4 stays a gap.** Section 7 says why the same device cannot work for a ccc poset replaced by Add(omega1, omega3).

## 1. Verdicts

| Claim | Verdict |
|---|---|
| Theorem A' (6.1): Tr, c = 2^aleph1 = cov(M) = aleph2 | CORRECT AFTER REPAIR (item 1; sections 2, 3) |
| T_lambda is ccc, sealing | CORRECT (3.3) |
| Killing step | CORRECT AFTER REPAIR (3.4) |
| Unfilled towers stay unfilled; the two cohering principles | CORRECT (3.2, 3.5) |
| Key lemma 6.4: every real added by T_lambda is in V[G_mu][c], c Cohen | CORRECT (3.6) |
| Limits (6.5) | CORRECT (3.6) |
| G2: t > aleph1, no Souslin tree, not MA(aleph1), Tr | CORRECT |
| G1: the same with a Souslin tree | CORRECT |
| Q T and Q S rows of cells 1, 3, 5, 7, 8 | CORRECT |
| Plain T and plain S rows of cells 7, 8 | CORRECT AFTER REPAIR (item 1); second proof in section 5 |
| g3: plain T and plain S rows of cells 3, 5 (and 1) | PROVED HERE (section 5) |
| g4: power rows | GAP (section 7) |
| Theorem B with B_eta = P(N) cap V^{P_{eta+1}} | CORRECT AFTER REPAIR (section 6) |
| Its corollaries (cell 1 plain T, plain S, power T, not Tr) | CORRECT |
| Dow, Lemma 2.14 (1), repair by bookkeeping | CORRECT (section 6) |

## 2. The theorem

Notation. Reals are subsets of omega. An automorphism Phi of P(omega)/fin is identified with a lifting; triv(Phi) = {a : Phi|P(a) is induced by a function}, an ideal containing the finite sets.
A *tower* is (B_a, h_a), a < omega1, with B_a almost increasing and h_a : B_a -> omega coherent mod finite. A *filler* is h : omega -> omega with h|B_a =* h_a for all a. S21 is the set of lambda < omega2 of cofinality omega1.

**Theorem A''.** Let V satisfy CH, 2^aleph1 = aleph2 and diamond on S21 (for example V = L), and let S in V be either the one-point poset or a Souslin tree. Let P be a finite-support iteration of length omega2 whose iterands have
size at most aleph1 and such that P_alpha x S is ccc for all alpha. Let each iterand be, over V[G_alpha],
 (a) sigma-centred; or (b) a Souslin tree, allowed only if S is one point; or (c) a *colour poset* (5.4), allowed only if S is a tree;
 or (d) at lambda in S21, a poset T_lambda of 3.3/5.2 for the S x P_lambda-name guessed by diamond, if that name is as in 3.1.
Suppose Cohen forcing and ADF occur cofinally often. Let G be P-generic and b be S-generic over V[G]. Then V[G][b] satisfies Tr, C2, and 2^aleph1 = c = cov(M) = aleph2; its reals are those of V[G].

Theorem A' is the case of the one-point S. "Knaster" in place of "sigma-centred" in (a) is also correct, by the same proofs.

## 3. Proof for the one-point S (Theorem A')

### 3.1 The ideal
Let Phi be a nontrivial automorphism in V[G]. If some infinite D has no infinite subset in triv(Phi), fix such a D; otherwise let D = omega. Put I = {a : a cap D in triv(Phi)}. Then:
* (S+) every C not in I contains uncountably many pairwise almost disjoint sets not in I;
* (L) if (a_n) is almost increasing and no omega \ a_n is in I, then some b not in I is almost disjoint from every a_n.

In the first case the members of I are the sets with finite intersection with D and both are immediate. In the second case triv(Phi) is dense, and (S+), (L) are Lemmas 2.9 and 2.4 of Dow (arXiv 2207.10557), from the
principles omega^omega-cohere and P-cohere. I checked both proofs line by line. Details that should be written out: in 2.4 pass first to a subsequence with infinite differences, thin the finite sets so that the images do not
interfere, and pick the exceptional points one after another; in 2.9, omega \ (b_0 cup a_n) is not in triv, since otherwise omega \ b_0 would be in triv, and it contains almost all of each a_m.

By the maximal principle there is a P-name forced by 1 to be such a pair (Phi, D) if one exists. The name is a subset of H(omega2), hence is coded by a subset of omega2. For stationarily many lambda in S21 diamond gives its restriction to P_lambda-names, and,
for club many lambda in S21, Phi_lambda = Phi|V[G_lambda] is in V[G_lambda], is a nontrivial automorphism there with (S+) and (L) for I_lambda = I cap V[G_lambda]. The poset (d) is used at the lambda where the guess is a name for such a pair.

### 3.2 Unfilled towers stay unfilled
Let (B_a, h_a) be a tower in W with no filler in W.
* *Knaster posets.* If p_a forces f|B_a and h_a to agree above m_a, take an uncountable A with m_a = m and the p_a, a in A, pairwise compatible. Then the h_a, a in A, agree above m pairwise, and their union fills the tower in W.
* *Posets without new reals*: a filler is a real.
* *Finite-support limits of ccc posets.* At length of uncountable cofinality a filler is earlier (cofinality omega1 included, since the filler is a real). At cofinality omega choose p_a, m_a as above; uncountably many p_a are in one P_{alpha_n}, have one value m, and by ccc of
  P_{alpha_n} some condition forces uncountably many of them into G. The union of these h_a above m is a filler in V[G_{alpha_n}].
* *T_mu.* By 3.6 a filler lies in V[G_nu][c] with nu < mu as large as we like and c Cohen over V[G_nu]; Cohen forcing is Knaster.
* *ADF*, the poset of finite approximations to an almost disjoint family (a(i))_{i < omega1}, is sigma-centred. Fix distinct x_i in 2^omega. A condition is a finite set K of indices, a height n and a function K x n -> 2, and each pair from K stays disjoint above n. Attach to it
  disjoint basic open sets separating the x_i, i in K, with the row of each. There are countably many such codes, and finitely many conditions of one code agree on common indices and have a common extension.

### 3.3 The poset T_lambda
Work in V[G_lambda]. Choose in V an increasing sequence lambda_delta (delta < omega1) with supremum lambda, of ordinals of cofinality omega1 to which Phi, I, (S+), (L) reflect, with Cohen stages between them. Write N_delta = V[G_{lambda_delta}].
Fix in V a well-order of nice names; all choices are the least possible, so that initial segments of the construction are in the right models. CH holds in each N_delta.

We build B_delta, A_delta (A_delta inside B_delta, both in N_{delta+1}, B_delta in N_delta) with B_a almost inside B_delta, A_delta cap B_a =* A_a for a < delta, and omega \ B_delta not in I. Let T_delta be the set of functions p into 2 with dom p =* B_a and p =* chi_{A_a}|dom p for
some a < delta, or p finite; order it by extension. T = union of the T_delta. Two conditions are compatible iff their union is a function: if a <= b, the union of p (at a) and q (at b) has domain =* B_b and is almost equal to chi_{A_b} there. T_delta is countable and in N_delta.
* *Limit delta.* By (L) in N_delta take c not in I almost disjoint from all B_a, a < delta, and by (S+) split it into two sets not in I. Let B_delta be the complement of one of them.
* *delta = gamma + 1.* By (S+) take E disjoint from B_gamma, not in I, with omega \ (B_gamma cup E) not in I. Let B_delta = B_gamma cup E.
* In both cases let X (a function omega -> 2, also regarded as a set) be T_delta-generic over N_delta, in N_{delta+1}, and A_delta = X cap B_delta. T_delta is countable and atomless, so X comes from a Cohen real. By genericity X cap B_a =* A_a for a < delta.
  At a successor X is further chosen as in 3.4.

*Sealing.* If D in N_delta is dense in T_delta, then D is predense in T. By induction on eta it is predense in T_eta for eta >= delta. Limits are clear. Let q in T_{eta+1} with dom q =* B_eta. The set D' of members of T_eta below a member of D is dense in T_eta and in N_eta. A finite change X' of X_eta extends q,
because dom q \ B_eta is finite and q =* X_eta on dom q. Finite changes are automorphisms of T_eta, so X' is generic and extends some p in D'. Then p cup q is a function.

*ccc.* Let A be a maximal antichain of T, with a P_lambda-name in V. Since P_lambda is ccc, for each delta the set A cap T_delta is decided by countably many conditions; so for club many delta < omega1, A cap T_delta is in N_delta and is maximal in T_delta. (T_delta has a fixed enumeration in V by names, so this is a closing-off argument for
functions omega1 -> omega1 in V.) The set of conditions below a member of A cap T_delta is dense in T_delta and in N_delta, hence predense in T. So A = A cap T_delta is countable.

### 3.4 Killing
Claim. Let delta = gamma + 1, E as above, and let Y in N_delta be a T_delta-name of a real. Then X can be chosen so that no p in T_{delta+1} with dom p containing almost all of B_delta forces Phi(X cap E) =* Y cap Phi(E), where X cap E is A_delta cap E.

For a finite change rho and a set Z let phi_rho(Z) = {j in Phi(E) : some s in T_delta compatible with the change by rho of Z|B_delta forces j in Y}. This is an F_sigma condition on Z with code in N_delta. Suppose a condition p =* X|B_delta, a change of X by rho, decides almost all of Y cap Phi(E) correctly.
Then Phi(X cap E) =* phi_rho(X). Suppose this happens, for some rho, for each generic X available in N_{delta+1}. Let Delta be a subset of E in N_delta. The map X -> X symdiff Delta is an automorphism of T_delta, because s in T_delta has dom s cap E finite.
So for one X there are u, v with Phi(Delta) =* phi_u(X) symdiff phi_v(X symdiff Delta). All parameters are in N_delta, so some p in T_delta and m force this equality above m. Put
Psi_{p,u,v}(Delta) = {n : p forces n in phi_u(X) symdiff phi_v(X symdiff Delta)}. This is a Borel function with code in N_delta, and Psi_{p,u,v}(Delta) =* Phi(Delta). So countably many Borel functions lift Phi on P(E) cap N_delta, and E is in triv(Phi_delta), hence in I. Contradiction.
For the last step: Velickovic's lemma, stated as Lemma 1.1 in Shelah-Steprans, math/9308214 (read there; its proof is in another paper). LIBRARY instead: by (S+) split E into infinitely many sets not in triv; `mem_Jsigma_of_baireMeasurable` and `mem_Jcont_of_Jsigma_partition` make all but finitely many of them trivial.

*Later conditions.* Choose X as in the claim. For m < omega let D_m be the set of s in T_{delta+1} which force, for some j > m in Phi(E), the wrong answer to "j in Y", that is j in Y iff j not in Phi(A_delta cap E). Then D_m is dense in T_{delta+1}: extend s to have dom s containing almost all of B_delta. If no extension of s in T_delta-with-A_delta decided some j > m wrongly, then
phi_rho(X) for the corresponding rho would equal Phi(X cap E) above m: the change of X by rho is generic, so for each j some member of T_delta inside it, compatible with s, decides "j in Y". Its union with s is in T_{delta+1}, so by assumption the decision is right. D_m is in N_{delta+1}, so it is predense in T. Hence T forces that Y does not almost agree with Phi(A_delta) on Phi(E).

*Bookkeeping.* By ccc and sealing every T-name of a real is equivalent to a T_delta-name in N_delta for some delta. There are aleph1 of them in V[G_lambda] by CH, and each is treated at a successor step. So T forces that the tower (Phi(B_a), chi of Phi(A_a)) has no filler, whereas the generic X_T of T satisfies X_T cap B_a =* A_a.

### 3.5 The cohering principles in V[G], and the end
*omega^omega-cohere.* Let (h_f) be a coherent family, h_f defined on f-below = {(n, m) : m < f(n)}, without a common extension mod finite. For club many lambda in S21 the restriction to V[G_lambda] is in V[G_lambda] and has none there. CH holds there; let (f_xi), xi < omega1, be increasing and cofinal mod finite. The tower (h_{f_xi}) has no filler, and by 3.2 has none
up to the next Cohen real c : omega -> omega. In V[G_nu][c] the tower (h_{f_xi}|c-below) has no filler on c-below: otherwise there are a condition p and m and uncountably many xi for which p forces agreement above m; as c(n) is free for n >= |p|, those h_{f_xi} agree above max(m, |p|), and their union fills the tower in V[G_nu]. By 3.2 it has none in V[G]. But h_c fills it. Contradiction.
*P-cohere.* Let the domains of (h_a) form a P-ideal J that is ccc over fin (no uncountable almost disjoint family of sets outside J). At a suitable stage a tower cofinal in J has no filler. Take the next family (a(i)) from ADF. By ccc over fin, a(i) is in J for all but countably many i, and i can be chosen in V[G_nu] by ccc. The restrictions of the tower to a(i) have no filler:
otherwise uncountably many xi have conditions which form a Delta-system with the same code and height n, and force agreement above m; a point above n can still be put into a(i), so the functions agree above max(m, n). Again h_{a(i)} fills the restriction. Contradiction.
*End.* Let Phi be nontrivial, lambda a stage where it was guessed, and X_T the generic of T_lambda. In V[G], Phi(X_T) cap Phi(B_a) =* Phi(X_T cap B_a) =* Phi(A_a). So the tower of 3.4 has a filler in V[G], against 3.4 and 3.2. Hence Tr. The iteration is ccc of length omega2 over CH and 2^aleph1 = aleph2 with iterands of size at most aleph1, so c = 2^aleph1 = aleph2; cov(M) = aleph2 by the Cohen reals. QED

### 3.6 Reals added by T_lambda, and kept properties
**Key lemma.** Let H be T_lambda-generic. Each real of V[G_lambda][H] is in N_delta[c] for some delta, with c = H cap T_delta Cohen over N_delta. Indeed a name consists of countably many maximal antichains; by the ccc argument they are subsets of one T_delta, maximal there and in N_delta. By sealing, H cap T_delta meets each dense subset of T_delta which is in N_delta. QED
The same holds for ADF with the completely embedded countable posets ADF_K.

So a property "for every real z, psi(z)", psi absolute, with parameters in V[G_mu], mu < lambda, passes through T_lambda and ADF as soon as Cohen forcing keeps it. For the rows (LIBRARY: definitions read):

| Property kept | Used for | Definition |
|---|---|---|
| a tower of V is without pseudointersection, `Narrow` | t = aleph1; cell 1 Q | `Iteration/FiniteSupport/Narrow.lean` |
| an increasing unbounded family, `LabelledUnbounded` | b = aleph1; cell 3 | `CanjarQSet/Labelled.lean`, `CanjarIteration/Bounding.lean` |
| `EventuallySplits` | s = aleph1; cell 5 | `HechlerQSet/Preserve.lean` |
| `CatchesLabelled` | b = s = aleph1 with non(M) > aleph1; cell 7 Q | `RandomTreeIteration/Labels.lean` |
| `Escapes` | non(M) = aleph1; cell 8 Q | `QSetIteration/Escape.lean` |
| the filling function: for h in the product of the n and all m, {xi : f_xi(n) != h(n) for all n >= m} is countable | not MA(aleph1); G2 | 6.4 of the first report |
| an injection e of V has no uncountable monotone restriction (a monotone set has a weakly monotone closure, coded by a real) | MF, hence ~O1, ~OC, ~PF | `axioms.md` 2.9 |

*Limits.* At cofinality at least omega1 nothing happens to a single real. At cofinality omega, for a name z and n take in V[G_{alpha_n}] the set of values allowed by the quotient: g_n(k) = the least value of z(k) allowed; E_n = {j : some condition forces j in z}; for a closed nowhere dense K the union of the basic sets some condition puts outside K;
for z in the product of the n a branch h_n no initial segment of which is refuted (compactness). In each case a member of the family that is good for all the approximations is good for z, and countably many countable sets of exceptions are countable. For MF: a monotone uncountable set gives uncountably many conditions p_xi forcing points into it, uncountably many in one P_{alpha_n}, and
uncountably many of those in G. The same argument (pairwise compatible conditions) handles Knaster posets. Souslin trees add no reals. All checked.

*A ground Souslin tree S0* survives: argue in V[b0], b0 a branch. V[b0] satisfies CH and has the same reals and countable subsets of V[G_nu] at each stage, by induction, since S0 is Souslin in V[G_nu]. So the proofs of sealing and ccc work in V[b0], sigma-centred posets stay so, and P is ccc in V[b0].

### 3.7 Values of the rows
The free posets are those of the library's model of the row; they are all sigma-centred, together with all Souslin trees in the S rows. T_lambda and ADF keep the property of the row by 3.6.
* Always: c = 2^aleph1 = cov(M) = aleph2, so d > aleph1, no partition of [0,1] into aleph1 closed sets (~Pa), and the Borel conjecture fails (~Z), since cov(M) > aleph1 makes every set X of aleph1 reals strong measure zero: given lengths e_n, those sequences of basic intervals of length e_n which cover a fixed x contain a dense open set of sequences, and aleph1 such sets have a common point.
* G2: sigma-centred posets give t = c = aleph2; the filling function refutes MA(aleph1); all Souslin trees are destroyed. G1: a ground tree is kept, which also refutes MA(aleph1).
* Cells: 1 (s, b, non(M) > aleph1, t = aleph1); 3 (b = aleph1, s > aleph1); 5 (s = aleph1, b > aleph1); 7 (b = s = aleph1, non(M) > aleph1); 8 (non(M) = aleph1). In the Q rows an uncountable Q-set exists. t = aleph1 in all of them, so t < c.
* b = c in cells 1, 5, G1, G2, so the two-column principle fails there (`BE => ~CT`); b < c in cells 3, 7, 8.

## 4. Remarks on the plain rows of cells 7 and 8 in the first report
Property (A) works as described when A is chosen one stage after X (item 1), and refutes the Q-set because {x_xi : xi in A} is then not a relative F_sigma. Theorem A'' gives the same rows without it.

## 5. Gap g3: the proof of Theorem A'' for a Souslin tree S. PROVED HERE

### 5.1 Setting
Let b be S-generic over V[G]. By hypothesis S is Souslin in every V[G_nu], so V[b][G_nu] has the reals of V[G_nu], and countable subsets of V[G_nu] in V[b][G_nu] are in V[G_nu]. V[b] satisfies CH and 2^aleph1 = aleph2. P is, up to a dense subset, the finite-support iteration of the same iterands over V[b], and it is ccc there. We run section 3 with ground V[b].
Diamond is used in V: it guesses S x P_lambda-names for (Phi, D). Sections 3.1 and 3.5 are unchanged, once 3.2 is known over V[b] for all iterands. Sigma-centred posets stay so. T_lambda is treated in 5.2, 5.3 and the colour posets in 5.4.

### 5.2 One tower for all branches
In V[G_lambda] we have an S-name for (Phi_lambda, I_lambda). We build B_delta, A_delta and T as in 3.3 *in V[G_lambda]*, with "omega \ B_delta not in I" replaced by "1_S forces omega \ B_delta not in I". Let N = N_delta.

*Successor.* Let R = omega \ B_gamma, so 1 forces R not in I, and let s in S. We find s' <= s in the forcing order and E inside R in N with s' forcing E not in I, and 1_S forcing R \ E not in I.
 Iterating (S+) below s in N[b] gives F_sigma, sigma in 2^{<omega}, with F_empty = R, F_sigma the disjoint union of F_{sigma0}, F_{sigma1}, and no F_sigma in I. This system is a real, so it is in N and some s_1 below s decides it. For any branch b' (also one not through s_1) put
 Z(b') = {sigma : R \ F_sigma in I^{b'}}. Two incomparable members sigma, tau would give R = (R \ F_sigma) cup (R \ F_tau) in I. So Z(b') is a chain, closed under initial segments, with union z(b') in 2^{<=omega}. This is an S-name of a real; as S is ccc and adds no reals, it has only countably many possible values.
 Choose z in 2^omega different from all of them. By (L) in N[b'], b' through s_1, there is F not in I almost inside every F_{z|k}; some s' below s_1 decides F. Let E = F cap R. For every b' some k has z|k not in Z(b'), and R \ E contains R \ F_{z|k} up to a finite set. So R \ E is not in I^{b'}.
*Limit.* For each branch, (L) gives C not in I almost disjoint from all B_a, a < delta. Take a maximal antichain (r_n) of S, countable, with r_n forcing a fixed C_n in N to be such a set. Choose C containing almost all of each C_n and almost disjoint from each B_a (countably many against countably many), and B_delta = omega \ C.
*Sealing, ccc, key lemma*: these do not mention Phi, and hold in V[G_lambda]. They hold in V[b][G_lambda] as well: an antichain A of T there has A cap T_delta in N_delta[b], and this is a countable subset of N_delta, so it is in N_delta. Hence T x S is ccc over V[G_lambda].

### 5.3 Killing
List in V[G_lambda] all pairs (s, Y), s in S and Y a T-name of a real; by CH there are aleph1. (Every real of V[G_lambda][b][H] is given by such a Y, because S is Souslin in V[G_{lambda+1}].) Treat (s, Y) at a successor delta = gamma + 1 with Y in N_delta, with s' and E from 5.2 for this s. In N_{delta+1}[b], b through s', the argument of 3.4 applies: Phi(Delta) is in N_delta for Delta in N_delta, so the forcing statement about
X has parameters in N_delta. A failure for the generic X and all X symdiff Delta would put E into triv(Phi) in N_delta[b]. So one of these generics satisfies the claim of 3.4 in N_{delta+1}[b]. Some s'' below s' decides which one, and also decides Phi(E), Phi(X cap E). Use it for A_delta. The sets D_m of 3.4, computed with the decided values, are in N_{delta+1}, are dense in T_{delta+1} and are sealed.
So (s'', 1_T) forces that Y does not fill the tower (Phi(B_a), Phi(A_a)). Consequently no (s, t) forces that some Y fills it. By 3.2 over V[b], no later stage fills it, and 3.5 ends the proof of Tr in V[b][G] = V[G][b]. QED

### 5.4 Colour posets
Let W = V[b][G_nu]. Let (X, <) be a strict order in V[G_nu][b] with |X| = aleph1, countable linearly ordered sets of predecessors, and no uncountable chain. The colour poset consists of the finite partial functions X -> omega giving comparable elements different values. LIBRARY (`HechlerSouslin/Colour.lean`, `Trees.lean`, `CoherentTree/Specialise.lean`): it is ccc for such orders; it has countable traces; and if S is coherent and
filters for aleph1 dense sets exist for the colour posets whose order lies in V[G_nu] and is of this kind in every extension by S, then V[G][b] has no Souslin tree.

**Lemma.** A colour poset Q fills no unfilled tower of W.
*Proof.* Suppose q forces f to fill (B_a, h_a). Choose p_a <= q and m_a such that p_a forces f and h_a to agree above m_a, and an uncountable A with m_a = m for a in A. Say that a, a' *conflict* if h_a(j) != h_{a'}(j) for some j >= m in both domains. If a, a' conflict then p_a, p_{a'} are incompatible. Let K be the poset of finite pairwise conflicting subsets of A.
(i) *All finite powers of K are ccc.* Take uncountably many finite tuples of conditions. By a Delta-system argument assume that they are disjoint (a root causes no new requirement after the next thinning, applied to the parts outside the root and to pairs within one condition). In the xi-th tuple let a_xi be the least index occurring. Thin so that for one l >= m, all indices a in the tuple satisfy B_{a_xi} \ l inside B_a and h_a = h_{a_xi} on B_{a_xi} \ l.
 If for all xi, eta in the thinned uncountable set h_{a_xi} and h_{a_eta} agreed above l, their union would fill the tower. So some pair conflicts at a point j >= l, and then every index of the xi-th tuple conflicts with every index of the eta-th one at j. Coordinatewise unions are conditions. For roots: an index r of the root and an index a of the eta-th tuple in one coordinate already conflict, being in one condition.
(ii) *K adds no uncountable chain to (X, <).* Suppose k_0 forces C to be an uncountable chain, without loss closed downwards. Below any k <= k_0 there are two extensions forcing incomparable points into C; otherwise the points which some extension of k puts into C form an uncountable chain in W. Construct k_xi, k'_xi, x_xi, x'_xi, xi < omega1: given the earlier ones, some k <= k_0 forces into C a point y which is not below or equal to any
 earlier x_i, x'_i (these have countably many predecessors). Below k take k_xi, k'_xi forcing incomparable x_xi, x'_xi into C. If (k_i, k'_i) and (k_xi, k'_xi) were compatible in K x K, i < xi, then x_i, y are both in one chain, so x_i < y, and likewise x'_i < y. So x_i, x'_i are comparable, a contradiction. This gives an uncountable antichain of K x K, against (i).
(iii) By (i), K is ccc, so some condition of K forces the generic clique to be uncountable. By (ii), (X, <) has no uncountable chain after K, so Q is still ccc there. But the p_a for a in the clique are pairwise incompatible. Contradiction. QED

Countable traces keep the properties of the plain rows (LIBRARY for eventually splitting, `eventuallySplits_of_countableTraces`; the same argument for the others): if x is a real of the extension, countably many supersets E_n of x in the earlier model separate x from each set of that model disjoint from x.
* Increasing unbounded (f_xi) with f_xi <= g mod finite: apply it to x = {(n, k) : k > g(n)}, finitely changed. One E_n is disjoint from uncountably many of the graphs, and h(n) = the largest k with (n, k) not in E bounds uncountably many f_xi in the earlier model. Contradiction.
* A sequence (c_xi) with only countably many terms in each closed nowhere dense set: let K be closed nowhere dense in the extension, choose for each finite string u an extension t(u) with [t(u)] disjoint from K, and let x be the set of pairs (u, t(u)). If c_xi is in K, then x is disjoint from {(u, v) : v an initial segment of c_xi}. So one E_n, containing x, is disjoint from these sets for
  uncountably many xi. The union of the [v] with (u, v) in E_n, v extending u, is open dense and coded in the earlier model, and misses uncountably many c_xi. Contradiction.

### 5.5 MF in the plain rows
By CH choose in V[b] an uncountable *entangled* set {(x_xi, y_xi) : xi < omega1}: with M_xi an increasing continuous chain of countable elementary submodels, (x_xi, y_xi) is Cohen over M_xi and is in M_{xi+1}. Then for every n, every uncountable family F of disjoint n-tuples of indices, and every prescription tau, for each i < n, of the orders of the two first coordinates and of the two second coordinates, some two members of F have type tau. Indeed
let F_0 be a countable subset of F whose set of 2n-tuples of reals is dense in that of F; it is in some M_xi. A member f of F with all indices above xi is generic over M_xi (tuple by tuple), so the closure of F_0, coded in M_xi, contains a neighbourhood U of f. The type tau is realised by f and a nonempty open part of U, which meets F_0.
This property is kept by all iterands and limits:
* sigma-centred posets and limits: uncountably many pairwise compatible conditions p_xi forcing f_xi into F; two f_xi in type tau, and a common extension;
* T_lambda and ADF: "no pair of type tau" passes to closures as tau is open. So the property says that for each closed set C of 2n-tuples without a pair of type tau, a maximal disjoint family of index tuples from C is countable. This is in real form, and Cohen forcing is sigma-centred;
* colour posets: as in 5.4, with conflict of f_xi, f_eta meaning type tau. For the ccc of the powers of K, thin a family of finite sets {f^xi_1, ..., f^xi_k} so that the members of different index i != i' lie in fixed boxes which decide their type, and apply the property to the kn-tuples for the pairs with equal index.
So x_xi -> y_xi has no uncountable monotone restriction in V[b][G], that is MF, and O1, OC, PF fail.

### 5.6 The rows
S adds no reals, so s, b, d, cov(M), non(M) and c are those of V[G]; 2^aleph1 = aleph2; after forcing with a Souslin tree t = aleph1 and there is no uncountable Q-set (LIBRARY: `souslinTree_not_existsQSetIn`; t = aleph1 as in the existing plain rows).
* *Plain T.* Take in L two trees S, S0 whose product is Souslin (LIBRARY: `exists_ctm_gch_souslinPair`). Use no colour posets. By 3.6 applied to S x S0, P x S x S0 is ccc, so S0 is a Souslin tree in V[G][b].
* *Plain S.* Take S coherent and add all colour posets of 5.4 by bookkeeping. Then no Souslin tree is left.
* *Free posets.* Cell 1: Hechler forcing and Mathias-Prikry posets MP(U). Cell 3: MP(U) for the ultrafilters of `CanjarIteration` (`exists_preserving` needs at the stage only CH and the unbounded family, which holds in V[G_nu] by 3.6 and 5.4; the poset is sigma-centred and adds a real not split by V[G_nu]). Cell 5: Hechler forcing, which keeps `EventuallySplits`. Cell 7: the posets with narrow sets. Cell 8: countable posets (Cohen).
So the plain T and plain S rows of cells 1, 3, 5, 7, 8 all have models of Tr over L.

*A remark, not used for the values.* For cell 5 plain T there is also an approach without a final tree: the part of the iteration in a countable elementary submodel is coded by a real, which should give the closed-set property (A) for sets definable over H(omega1). I did not write this out.

## 6. Theorem B and Dow's Lemma 2.14 (1)

Read: Shelah-Steprans, arXiv math/0011166, section 2 complete. With the printed B_eta = P(N) cap V^{P_eta} the map Psi is not onto; the first report's argument is correct. Let B_eta = P(N) cap V^{P_{eta+1}}.
* *Automorphism.* Each F_xi is a permutation of N, F_eta(A) =* F_xi(A) for A in B_xi, xi < eta, and F_xi^{-1}(Y) is in V^{P_{xi+1}} = the level of B_xi for Y there. So Psi is well defined, one-to-one and onto. B_eta is contained in V^{P_xi} for eta < xi, so the posets Q(S_xi) make sense.
* *Nowhere trivial.* Given psi and A in V^{P_xi}, xi in C, their Lemma 2.11 gives infinitely many a in A with psi(a) != F_xi(a), hence an infinite Z inside A in V^{P_{xi+1}} with psi[Z] cap F_xi[Z] empty. Z is in B_xi. So Lemma 2.12 is not needed.
* *Chain condition.* Let D_alpha be the set of p with: Gamma = dom p cap C finite; all a^{p(gamma)}, gamma in Gamma, with the same maximum k; stem, bounding index in Gamma and an explicit finite list of promises of p(gamma), each a P_{zeta+1}-name with a stated level zeta in Gamma cap gamma; and for gamma' < gamma in Gamma the promises of p(gamma) of stated level < gamma' are exactly those of p(gamma').
  - *Dense*, by induction at beta + 1, beta in C: decide the data of p(beta), put its bounding index and levels into the support, take p'' in D_beta below this, and add to each p''(gamma') all promises of p(beta) of level < gamma'. The result is still in D_beta. Give p(beta) also all promises of the p''(gamma'), and extend its stem to k by F of the bounding index.
  - *p^+*: replace each bounding index by the predecessor in Gamma. Then p^+ >= p (their Lemma 2.6): along Gamma, each coordinate follows its predecessor from k on for all promises of level at most the predecessor, by the last clause.
  - *p<mu>*, mu in C not in dom p: at mu the stem {k} with the identity, bounding index max(Gamma cap mu), and the promises of level < mu of the coordinates above mu (all of them have the same ones). Then p<mu> is in D and extends p. No promise of p has level mu.
  - *Amalgamation*, cf(C cap alpha) = omega1 with top coordinate alpha: take aleph1 conditions of D, a Delta-system with root below mu, equal k and equal stems at alpha, and supports in [mu, alpha) of p before those of q. By induction choose r extending p<mu>^+ and q<mu>^+ up to mu + 1. Let mu < gamma_1 < ... < gamma_m < delta_1 < ... < delta_n < alpha be the coordinates in C.
    Keep the stems and bind each coordinate to its predecessor in this list. Add to gamma_i the promises of q of level < mu; to each delta_i *all* promises of p(alpha), including those of level gamma_m; and to alpha the promises of both. Then a promise of p(gamma_i) or p(alpha) of level zeta is obeyed at every coordinate of the list above max(zeta, mu); so F at the new bounding index and F at the old one agree on it from k on. The same for q. So this extends p and q.
    Coordinates off C above mu are disjoint, and are copied.
  - Other cofinalities: their Lemma 2.9. Successors of beta not in C: by the choice of the iterand.
* *A kept tree.* In V[b] the posets, names of reals and dense sets are the same (compare 3.6), so the proof applies there. So P x T is ccc.
* *Corollaries.* Forcing with T afterwards adds no reals, so Psi stays a nontrivial automorphism; the rest is as in the first report. The variants `axioms2-ss-souslin-tree-not-tr` and `axioms2-cell1-*-not-tr` can be marked checked.

**Dow, arXiv 2207.10557.** Condition (1) of Lemma 2.14 asks that each P_lambda-name of a sigma-centred poset occur before lambda + lambda. This is impossible at lambda = omega1, as the first report says (aleph2 names, aleph1 stages). I went through the whole paper for its uses of (1): the ADF posets and dominating reals in 2.14; a countable poset P_a and the dominating poset
between mu and mu_1 in the lemma on sealing extensions; Cohen posets, and Q(I) with I of size < kappa, in the main lemma. Each time the poset is sigma-centred of size < kappa and is needed between two members of C(F), or cofinally in kappa. So a bookkeeping in which every name of a sigma-centred poset of size < kappa occurs cofinally often below kappa, off the guessing stages, is enough, because C(F) may be
taken closed under the function giving the next occurrence. The repair is CORRECT. The long chain of claims in the main lemma of section 4 I read but did not reconstruct; for it `axioms2-dow-large-continuum` rests on the published proof and the first report. Theorems A' and A'' do not use that lemma, only Dow's 2.4 and 2.9.

## 7. Gap g4 (power rows): not closed

*Correct in the first report*: diamond on S21 implies 2^aleph1 = aleph2, and the iteration keeps this.
*Attempts here.*
1. *P x Add(omega1, omega3)^L.* Same reals as V[G], c = aleph2, 2^aleph1 = aleph3, and Phi has a name for P x Add(omega1, J), |J| = aleph2, so after re-indexing diamond in L guesses its restrictions. Section 5 used that S is ccc in two places: only countably many values z(b') in the successor step, and countable antichains (r_n) in the limit step. For Add(omega1, J) there are aleph1 possibilities at each of the countable steps, and neither step goes through.
   Choosing instead conditions q_a (a < omega1), q_a deciding that omega \ B_a is not in I, does not help: their union has size aleph1 and is contained in no condition.
2. *A generic tower from Add(omega1, 1).* If triv(Phi) is dense, genericity puts some omega \ B_a into triv(Phi).
3. *What would suffice.* A poset Q in L without new reals, with 2^aleph1 = aleph3 after it, whose restriction to elementary submodels of size aleph1 is, below a dense set of conditions *of Q*, a Souslin tree that depends only on the collapse of the submodel. Then section 5 applies at the guessed lambda. I have not constructed such a Q, and do not know that one exists.
4. *Uniform posets.* Farah-Shelah (arXiv 1112.3571; abstract, Theorem 1 and the plan in 1.1 read) get Tr with 2^aleph0 < 2^aleph1 from a measurable cardinal by one definable poset which treats all automorphisms, so no guessing is needed. Their iteration has d = aleph1 and uses bounding posets, so it does not give the rows with cov(M) > aleph1.
*Missing, precisely*: a model of Tr with cov(M) > aleph1 and 2^aleph1 > c. No implication excluding it was found either. GAP.

## 8. Lean order
The order of 6.8 of the first report is right. For Theorem A'' add: (1) the splitting lemma of 5.2 (a chain in 2^{<omega}, countably many values); (2) the lemma of 5.4, whose parts (i), (ii) are general facts on ccc posets and trees; (3) the entangled set of 5.5, needed only for ~O1 in cells 1 and 5. The shortest new targets are plain T of cell 5 and of cell 3, which need neither colour posets nor Q-sets.

## 9. Values and sources
`values-Tr.yaml` has 22 variants. The 16 marked checked (G1, G2, the ten Q rows, plain T and S of cells 7, 8) are established by the first report and here. The six for the plain rows of cells 1, 3, 5 rest on section 5 only and need a second reader. A copy of the tracked values files with this file added passes `python -m topology_by_example.universes models --level paper` without contradiction.

Read: math/0011166 (section 2 complete, last section); 2207.10557 (complete; 2.4, 2.9 and 2.14 checked line by line, the main lemma of section 4 read but not reconstructed); math/9308214 (section 1); 1112.3571 (as stated in section 7). Not read: the original proof of Velickovic's lemma (the library's statements replace it), Solovay's and Jensen's papers on Souslin algebras.
No information from the memory notes was used.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
