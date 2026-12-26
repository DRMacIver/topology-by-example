# Trivial automorphisms in the rows with 2^aleph1 > c

Tr says that every automorphism of P(omega)/fin is induced by a map of omega. The method of [axioms-8.md](../axioms-8.md) and [axioms-check-10.md](../axioms-check-10.md) gives it in Lean in many rows, in [`AutomorphismModels/Silver`](../../../../lean/TopologyByExample/OpenProblems/Resolved/AutomorphismModels/Silver). Sections 1 and 2 give the proofs in the form used there. Section 3 is the plan for cell 4, which is not finished.

## 1. The iteration

There are four kinds of iterands. At the limit stages in a set T, which is a reaching set with reaching complement, the iterand A is separable; at the other limit stages it is Silver forcing; the other even stages have B and the odd stages C. Here C keeps a Souslin tree or destroys them all. The theorem `automorphismsInducedIn_silverMix` needs from B and C only the isomorphism condition and `KeepsEscape`. Silver forcing at limit stages and Cohen forcing at successor stages would not suffice: the separable iterand must stand at a reflecting stage, of cofinality aleph1, and so must Silver forcing for the density.

*(E) is row preservation.* Take the rows {c0 j, c1 j}, j in omega, and H = {c_{z(j)}(j) : j in A}. Then (A, z) escapes N if and only if H meets every W in N which meets all rows. So (E) follows from `RowPreservingFor`, and holds for master conditions from any stage on by `RowHitting.At.conditionalExtension_of_rows`. No quotient poset is needed: keep one iteration over M and take generic filters of the last stage which extend the given one.

*The plain rows.* `automorphismsInducedIn_collapse` collapses 2^aleph1 to aleph2. A chain of omega2 conditions decides F(t), an almost preimage of t, and for each relation with finite rows a failure. The decided values are a lifted automorphism in the ground model. (New automorphisms may appear, so it does not suffice that there are no new reals.)

*With A = Cohen forcing* cov(M) > aleph1. This covers cells 1, 3, 5, 7 and 8, with B Mathias forcing, the posets of big families, Hechler forcing, the poset for narrow sets, or trivial. For Mathias forcing and for the posets of big families, (E) has a short proof: the set W of all i such that some extension with the same stem forces i into the named set is in N and meets all rows, so it meets H.
*With A random* one has cells with cov(M) = aleph1. Then a property (N*) must be kept which gives cov(M) = aleph1.

## 2. Two arguments

- **Elementary proof of Lemma D** (no omega*, works inside a ctm). F lifts an automorphism, triv dense, (h_k) countable family of partial injections capturing all h_a.
  (2') There is n such that every infinite A has an infinite B in triv inside A with h_k inducing F on P(B) for some k <= n. If not: infinite A_n in triv with e_n = h_{A_n},
  h_k(l) != e_n(l) for almost all l in A_n, all k <= n. Choose A'_n inside A_n infinite as in axioms-8 (2), so that with U_k = union_{n>=k} A'_n, E_k = union_{n>=k} e_n[A'_n]:
  E_k and h_k[U_k] are disjoint. The sets U_k cap F^{-1}(E_k) decrease and are infinite (they almost contain A'_k); let c be an infinite pseudo-intersection, in triv by density,
  captured by h_k. Then F(c) =* h_k[c] is almost inside E_k and inside h_k[U_k] up to a finite set: contradiction.
  (3') Colour omega with finitely many colours so that on each class C and for k, j <= n: C inside dom h_k or disjoint from it; h_k = h_j on C, or h_k[C], h_j[C] disjoint
  (3 colours per pair: the graph h_k(l) = h_j(l') has degree <= 2). On C let g_1..g_m be the different functions, C_i = C cap F^{-1}(g_i[C]): almost disjoint, and they cover C mod finite by (2').
  g_i induces F on P(C_i): if F(b) \ g_i[b] or g_i[b] \ F(b) is infinite, pull it back to an infinite b' inside b and take B inside b' from (2'); B is almost inside C_i, so its
  function is g_i; contradiction. So omega is a finite union of members of triv.

**The local step for Silver forcing.** W is the model of the stage and F lifts an automorphism of its reals. Each infinite A in W has an infinite B inside A such that a relation in W with finite rows induces F on P(B) cap W.
(L1) Forcing. N' in W countable, f1 Silver, reads each real name of N' continuously: E_k(x) for x containing f1 (finite parts decide; from FinitelyDecisive: if a finite A is predense
  below q then each x containing q has a finite part u with q cup u below a member of A). D = omega minus dom f1 inside A, a inside D, c = D minus a infinite. Claim 1 (Escape.lean): for b inside a,
  each generic H containing f1 cup chi_b has k with E_k(x) cap F(a) = F(b). Then there are k and a finite t on c with: E_k(b cup r) cap F(a) = F(b) for ALL r extending t.
  Otherwise build a Silver condition on c by finite pieces refuting all k (cube lemma). So F on P(a) is covered by countably many continuous functions Phi_i in W.
(CUBE) U_k dense open sets of finite conditions on c, given in W: there are Z inside c infinite and g inside c minus Z in W such that g cup d meets all U_k for all d inside Z.
(L2) Trace. Apply CUBE to pairs (b, b') and the closed relations "Phi_i2(b cap b') = Phi_i0(b) cap Phi_i1(b') and Phi_i3(b cup b') = union, from m on, on F(a)". Get B, g, g' with
  (g cup d, g') good for all d inside B; const_or_eval gives countably many (V_n, H_n): for each d inside B some n has F(d) =* (V_n cup H_n[d]) cap F(B); H_n is a function of the value.
(L3) Diagonal. If F is induced on no infinite B' inside B, then for finite-step data (p, R) and n there are p' = p cup d', d' inside R, R' inside R infinite, such that no p' cup e, e inside R', satisfies n.
  Split R = R0 cup R1 cup R2. On F(R0): if V cup H[p] is infinite there, d' = empty. Else if Z = H[R0] cap F(R0) is infinite, take u with F(u) not =* H[u] cap Z, d' = u.
  Else almost all j in F(R0) are undefined, or go to p (no), or to R1, or elsewhere: choose an infinite S in F(R0) avoiding H[R1] or avoiding H[R2]; d' = F^{-1}(S), R' = the avoided one.
  Dependent choice in W, union d of the p_n: contradiction. Uses F only through the Boolean operations, F^{-1}, and F in W.

## 3. Cell 4: random reals and big families

Here s > aleph1 = b = cov(M). Take A random and B the poset of big families (`fmPoset`). The files are in `lean/TopologyByExample/Wip/TrivialInPowerRows`.

The property that points stay random is of no use, since it gives s = aleph1. The property used instead is combinatorial. It is a system of tests for a function y : omega -> omega.
- A set Y of pairs is *slim* if for some c almost all columns satisfy |Y_j| <= 2^(c j).
- A test of rate c at index m is a set in the column m with at most 2^(c m) elements. It is bad if it meets the graph of y. So each slim Y in N meets the graph of y in a finite set.
- Catching: for h in N there are infinitely many n with y j >= h(y|n) for n <= j <= h(y|n).
- Under CH there are y_delta which grow faster than all functions of y|j in N. This gives cov(M) = aleph1, since y is eventually different from the reals of N, and b = aleph1, since y is not dominated.

A single rate is not enough for `fmPoset`. For K(m) = W_m cap {j <= next generic element}, with W_m infinite and thin of order m, the limits W_m are not slim, and y may meet every W_m. With all rates (`Forcing/SuppliedRates`) the notion is closed under limits, under finite and diagonal unions (rate c+1) and under heavy sets of random names (rate c+2).
- Merging: J_m = {(i,m) : i <= m}, from rate c to c+1.
- Silver forcing: a name K of rate c is covered by some K' in N of rate c+1 below some condition.
- Random forcing: the sets of values of probability at least 4^-j are tests of a larger rate; h names are bounded.
- `fmPoset`: a single name = downward closed D ⊆ P×ω, A_i = Dense D i, B_i = no extension in D. state (p, a, D): for nodes t ⊆ a of p, y avoids D at t (all codes (j, y j) in Late B). Step 1: pure extension above each t ⊆ a (p[t,a] = far part), stable for the new name and with "for each k the nodes far from t meet the dense set D_k". Step 2: arithmetical in N: windows N(u), B(u), L(u), H(u), pick n by catch, u = y|n. Final q: Z = members of Z_{i+1} inside [a_i, a_{i+1}), S = {s : all s ∩ a_i in S_i}.

In Lean: the tests, slim sets, the functions y under CH, totally proper posets, the iteration theorem and cov(M) = b = aleph1.

What is missing: the one-step property for random forcing, for finitely decisive posets (Silver) and for `fmPoset`; then the assembly with a general A in place of Cohen forcing (it needs the isomorphism condition, `KeepsEscape`, `Separable`, `AddsReal`, `PreservesSouslin`), and the rows.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
