# Referee report on perfect-normality.md

Each proof below was reconstructed from scratch. Verdicts: CORRECT, CORRECT AFTER REPAIR, GAP, FALSE.
**No model value is wrong and no claimed theorem is false.** Nothing here has been checked in Lean by me beyond reading statements.

## Errors and required repairs, most serious first

1. **Section 7, forcing with S: the citation does not say what is claimed.** Tall (arXiv 1607.04370, p. 2) says only that in
   PFA(S)[S] "one obtains most" of the Souslin-type consequences; it does not there assert the one about first countable L-spaces.
   Also L, N, K are not shown for *every* model of MA_{aleph1}(S)[S], as candidate 4 of section 11 suggests, but for a particular one.
   Repair: use Theorem 4.1 of the same paper (one model of MA_{aleph1}(S)[S], no large cardinal, with all its listed propositions):
   * HL there (first countable HL spaces are HS) gives L, as compact perfectly normal spaces are HL and first countable.
   * Number 8.6 there (a non-Lindelöf subspace of a countably tight compactum has an uncountable discrete subspace) gives K:
     a compact HS space is countably tight and has no such subspace, so it is HL. P^- in the list works too.
   * PPI' there (a countably compact, noncompact, first countable space contains a copy of omega1) gives N: perfect normality is
     hereditary, and the limit ordinals are a closed non-G_delta set in omega1. Points are G_delta, so the space is first countable.
   For PFA(S)[S] itself, N is Theorem 2.1 of Dow-Tall, arXiv 1607.04368 (read, with proof from their Theorem 1.1).
   Caution to record: Theorem 4.1 is a survey statement, proved by "an amalgamation" of other papers, some unpublished, and 8.6
   without large cardinals is reported as an assertion of Todorčević. Label: PUBLISHED (statement read), weak for K.
   The value "none of L, N, K implies MA(aleph1)" rests on this. For N alone it also follows from Eisworth's CH model.
2. **Section 6, wrong ground for some models.** "That ground", L[Add(w1,aleph3)], is the ground of 5b, 7b and 9e. Models 9a, 9c and
   A1 (and 11a, 13a, B1) start from `exists_ctm_ch_large_power`, which is 5a, that is L[Add(w1,aleph_{w+1})].
   Repair: replace aleph3 by any L-cardinal kappa > aleph2. The proof is unchanged.
3. **Section 4, nontriviality is assumed, not checked.** It holds: `b3_exists_sigmaCentred_book` (7a and 6b) hits each
   admissible name at stages above any given alpha0. Apply it to the canonical name of the countable Cohen poset, padded to w1. In 7b every
   iterand has a Hechler factor. So unboundedly many stages, known in the ground, are nontrivial.
4. **Section 5, the values w_s(e_l).** One tree cannot carry values for all l at once without a further fusion. Repair below.
5. **Introduction: "L fails iff there is a compact L-space"** needs a line. Proof: let X be compact HL and not HS, with a left-separated {y_a : a<w1}.
   Put F_a = cl{y_b : b<a}, so y_a is not in F_a. X is first countable, so Z = union of the F_a is closed. A countable dense subset
   of Z would lie in some F_a, giving Z = F_a, which is false. So Z is a nonseparable perfectly normal compactum.
6. **Section 9, last sentence contradicts itself.** The examples it gives settle both cases: neither L => O nor K => Hu reverses.
7. **Section 1 and Lean.** Mathlib's `PerfectlyNormalSpace` has no T0 or T1 axiom. See "The Lean statements".

## Verdicts

| Result | Verdict |
|---|---|
| 1. t > aleph1 => N | CORRECT (state T1; reduce the Lean form to it) |
| 2. diamond(s^omega) => not N, not K; Cohen, random and countable-support models | CORRECT |
| 3. Property K keeps sub-Ostaszewski spaces | CORRECT |
| 4. FS iterations of sigma-centred posets: not K, so 6b, 7a, 7b | CORRECT AFTER REPAIR (item 3) |
| 5. s^omega = aleph1 in 11, 11a | CORRECT AFTER REPAIR (item 4); also PUBLISHED |
| 6. Accumulation lemma | CORRECT |
| 6. Theorem G | CORRECT |
| 6. Model 7b, dependence on aleph2 coordinates | CORRECT |
| 6. 5b, 9a, 9c, 9e, A1 by the same argument | CORRECT AFTER REPAIR (item 2) |
| 6. Model A | CORRECT AFTER REPAIR (details supplied below) |
| 7. CH does not refute N; CH + SH + not N | CORRECT, both supported |
| 7. MA_{aleph1}(S)[S] has L, N, K | CORRECT AFTER REPAIR for one model (item 1); GAP for all such models |
| 8. cof(N) = aleph1 => not L | CORRECT, supported |
| K => O | GAP, as the manuscript says: an unpublished result known only by report |
| 9, 10. Rules and rows | CORRECT AFTER REPAIR (item 6) |

## Section 1
(a) A relatively discrete D is closed in the union U of open sets each meeting D in one point (T1). U is a union of closed F_n, and each D∩F_n is
closed and discrete in X, so finite. (b) Thin a non-separable subspace of a right-separated w1-sequence so that the left and right orders agree;
it is then discrete. Hence Y is HS. (c) as written. (d) V infinite and D dense give V∩D infinite, by Hausdorffness. Z\U_a is a closed G_delta in a normal space, so the
V_{a,n} exist. There are aleph1 sets V_{a,n}∩D with infinite finite intersections, which is p > aleph1.
Only "p = aleph1 iff t = aleph1" is needed. This is classical, and is in the library as
`content/theorems/pseudo-intersection-and-tower-at-aleph-one.md`; the Malliaris-Shelah theorem is not needed.
No local compactness or first countability is used. A limit point of A lies in every cl V_{a,n}, so in no U_a.

## Section 2
* MHD Theorem 5.2, Proposition 5.1 and Theorems 6.1, 6.2 and 6.6 were read with their proofs, apart from the lemmas for 6.6. They state what is used. 5.2 shows that
  closed sets are compact or co-countable, and the paper itself says that the space is HS. A Borel Tukey reduction transfers diamond downwards, so
  diamond(non(M)) or diamond(non(N)) gives diamond(s^omega).
* HS: if D is uncountable and discrete, split it into uncountable halves. The closure of one is unbounded, so not compact, so co-countable, and
  it meets the other half. A right-separated space with countable spread is HS.
* X* is compact Hausdorff as X is locally compact Hausdorff; it is HS as X is; it is not HL since X is open and not Lindelöf. So X* is not
  perfectly normal. This refutes K, and X refutes N.
* 6.1 has no hypothesis on the ground. Add(w,kappa) and the measure algebra on kappa >= w1 both factor with w1 coordinates last, the
  second as a two-step iteration with the measure algebra of the intermediate model. This covers 2, 3, 5b, 9, 9a-9e.
* 6.6 has no hypothesis on the ground. It needs a proper countable-support iteration of length w2 of Borel posets, each equivalent to
  P(2)^+ x Q. The Lean stages for Sacks, Miller and Laver forcing are these posets, evaluated in the intermediate model (stated
  for Laver in `laverIterStageQ_eval`). non(M) = aleph1 in 13, 13a, B, B1 is recorded in the notes and Lean, and MHD 7.12 says it for Miller.

## Section 3
A countable compact Hausdorff space is homeomorphic to a countable successor ordinal, so stays compact. Property K
implies ccc, so w1 is kept. For a,b in I a common extension forces y_b in Y and K_a∩Y empty, so y_b is not in K_a, including a = b. Then {y_b} is
uncountable in the ground, and each of the uncountably many x_a has a neighbourhood missing it. Correct.
The hypothesis is used in the model where the space is sub-Ostaszewski, so property K must hold there.

## Section 4
Let a have cofinality w1 and be a limit of stages a_i with Cohen reals in between. In V[G_a] let F be Borel on 2^{<w1}, with F restricted to 2^i coded by r_i.
Choose j(i) >= i with r_i in V[G_{a_j(i)}], and let g(i) be Cohen over that model. (The manuscript leaves out j(i); it is the function f in MHD's proof.)
For f in 2^{w1}, ccc gives a club of i with f|i in V[G_{a_i}], and then g(i) avoids the meagre set F(f|i). So diamond(non(M)) holds in V[G_a].
**Later posets.** The iterand at stage b is sigma-centred in V[G_b], which is all that is needed. It need not remain so or be so in V[G_a].
The quotient is a finite-support iteration, in V[G_a], of names forced to be sigma-centred. Two-step iterations and finite-support limits preserve property K:
for (p_i,q_i), some p forces uncountably many p_i into G; in the extension choose an uncountable set of these with q_i linked; decide members by r_i <= p_i and
link the r_i. At limits use a Delta-system. So section 3 applies over V[G_a]. The ground is arbitrary, so the NSV step of 6b is harmless.

## Section 5
Literature: Judah-Shelah's abstract says that one Laver real keeps the old reals of outer measure one, and that this holds for the iteration of length w2. Judah-Shelah,
"Killing Luzin and Sierpinski sets" (arXiv math/9401215), Remark 14, states non(N) = aleph1 in the Laver model (read). With MHD 5.1 this settles s^omega = aleph1.

Direct proof, with the repair. Each active node s of the fusion carries a Laver tree T_s in M with stem s.
* For a name e in M of an integer, some direct extension T' (same stem) in M of T_s has a front of nodes deciding e, by the usual rank argument. Define w backwards
  from the front, thinning successor sets so that w_{s⌢c} converges in w∪{infinity}. Further thinning does not change w.
* Given (E,i,l), choose in M a *sequence* T^m <=_0 T_s, one tree for each e_m, and let w_m be the value at s computed in T^m. If w_m is finite, some extension forces
  e_m = w_m, so w_m > m.
* If infinitely many w_m are finite, they form an infinite set in M. As f hits M, there is m with k = w_m > l and f(k) = i. Continue in T^m only, along the
  almost all successors with value k. At the front e_m = k is decided.
* Otherwise some m > l has w_m = infinity. Continue in T^m only. Keep the successors with value infinity if there are infinitely many. If not, the finite
  values form an infinite set in M, and we keep the infinitely many c with f(value) = i. The front is well-founded, so each branch reaches a decided k > m with f(k) = i.
* When the task ends at t, the part of the current tree above t is in M; the next task starts from it. Dense sets of M are met in the same way.
The nodes visited form a Laver tree q, not in M in general. The trees carried decrease, and q_s <= T_s, so q is (M,Laver)-generic and forces that f hits M[G].
Limits: in V[G_n] the set of k forced into E by an extension of the current condition is in M[G_n] and infinite, so contains k > l with f(k) = i. This
uses only the inductive hypothesis at n. It covers cofinality w1 too, through sup(M∩alpha). Successors use the one-step claim over V[G_b].
CH in the ground (true for 11 and 11a) gives aleph1 partitions. Each piece misses infinitely much of E because the others meet it. Correct.

## Section 6
*Order.* It is transitive. At countable limits blocks keep noncompact closure, because the closure is cofinal and the initial segments are open. In
X_{d+w} the new block is closed, discrete and infinite. Sets d+i ∪ (tail of K_n, n in a_i) are compact open, disjoint for distinct i. n(B_x) is infinite, or the closure of B_x
would be compact. The order is atomless, countably closed and of size aleph1 under CH, so has a dense set isomorphic to one of Add(w1,1).

*Accumulation lemma.* If p forces no accumulation point in X_d, then A meets each K_n in a finite set and n(A) is infinite. Two different z cannot both almost contain n(A), as b_z∩b_z' is
finite. So by ccc only countably many z are possible. For another z, p itself forces that A meets K_n for infinitely many n in a_0 = w\b_z. a_0 meets each n(B_x) infinitely
often because it almost contains another b_{z'}. Every basic neighbourhood of d+0 then meets A in an infinite set. Correct, with q = p.

*Theorem G.* P is ccc in V (property K), so each countable set of ordinals has a countable name; X adds no countable sequences, so that name is in V'. For each name A and p the
conditions deciding some q <= p with an accumulation point are dense, so countable compactness follows. For an uncountable name E take d = sup d_n and add {n : K_n meets {e_k}} to the
countably many sets to be hit. It is infinite as compact sets are bounded. All d+i are limits of E, and all later points are limits of B_d. Section 3 needs property K in V only.
Closed sets are countable, hence compact, or co-countable, and perfect normality follows as written.

*Model 7b.* In Lean the conditions are finite partial functions from w2 to w1, and the iterands are functions from w1 x w1 to countable sets of conditions. So P is a
poset on aleph2 points and is coded by a subset of w2 in M1 = L[H]. Add(w1,aleph3) has the aleph2-cc under CH, so a nice name for it uses at most aleph2 antichains of size aleph1 with
countable conditions, hence a set S in L of at most aleph2 coordinates. Take eta outside S and V' = L[H without eta]. V' has CH, contains P, and P is ccc there since
it is ccc in V'[X]. Add(w1,1) is the same in L and V', and H_eta is generic for it over V'. In V the poset is a finite-support iteration of sigma-centred posets, so has property K.
Correct, and independent of the ultrafilters. It agrees with t = aleph1 in 7b, so there is no conflict with section 1.

*Models 9a, 9c, 9e, A1.* Random forcing is sigma-linked at its own stage, measure algebras have property K, and all the posets have a dense set of size aleph2.

*Model A.* Correct with these details. A name for a countable subset of w1, or a condition, involves countably many names for Borel codes, each a countable
object naming earlier codes; closing off gives a countable S. P_S is completely embedded because random forcing is Suslin ccc and codes are absolute. The collapse of S to otp(S) fixes
names of ordinals. Under CH there are aleph1 pairs (p',A') in the iterations of countable length. A q' <= p' that forces an accumulation point pulls back to q <= p. At
limits of limits, diamond gives A_delta. If it is unbounded, add n(A_delta) to the sets to be hit at the same step.

## Citations
| Source | Found | Supports the use? |
|---|---|---|
| Moore-Hrušák-Džamonja, 5.1, 5.2, 6.1, 6.2, 6.6 | arXiv, read | Yes |
| Eisworth, Topology Appl. 109 (2001) | abstract only, in a search result | Yes; it says explicitly that CH does not give a perfectly normal, countably compact, noncompact space |
| Judah-Shelah, Kunen-Miller chart | abstract only, in a search result | Yes; confirmed by arXiv math/9401215, Remark 14 |
| Tall, arXiv 1607.04370 | read | N yes; L and K only through Theorem 4.1 (item 1) |
| Dow, PFA(S) and countable tightness | read, introduction | Yes: PFA(S)[S] has no compact S-spaces; Souslin tree to compact S-space only as a report |
| Plebanek, arXiv 2012.01849, Theorem 1.2 | statement read | Yes: a Corson compact L-space from cof(N) = aleph1, credited to Kunen-van Mill |
| Todorčević, Random set-mappings (1996) | bibliographic record only | Not decided; the manuscript claims nothing from it |

## The Lean statements
* 4829: `PerfectlyNormalSpace X`, compact, not separable. 4864: `PerfectlyNormalSpace X`, countably compact, not compact. 4997: compact, T2, HS, not perfectly normal. All for `X : Type`.
* `PerfectlyNormalSpace` is "normal and closed sets are G_delta", with no T0. Such a space is R0 (Mathlib instance), so its T0 quotient is T1, hence T6. The quotient map induces a
  bijection of open sets, so compactness, countable compactness and separability pass both ways. So L and N mean the Hausdorff statements.
* `CountablyCompactSpace` is by countably generated filters, which is the usual notion.
* For compact Hausdorff X, perfectly normal is equivalent to HL. If open sets are F_sigma, they are sigma-compact, so Lindelöf. Conversely an open Lindelöf set in a regular space is F_sigma.
* The restriction to `Type` is harmless: the witnesses are of size at most c, and counterexamples to L or N can be cut down to such a size (compact first countable spaces; the space Z of section 1).
* `not_perfectlyNormal_of_boundingNumber_eq` states b = aleph1 => not K. 5a has diamond (`exists_ctm_model5a_full`).

## Models, rules and rows
I enumerated the assignments from the implications in universe-properties.md and obtained 101. The rules C => N; Co => L, N, K; L => O; K => Hu; K => O (reported); BN => not L leave at least one
value of (L,N,K) in each. All 27 model rows satisfy them. The models with b > aleph1 and no MA(aleph1) are 6b, 7a, 7b, 9d, 9e, 11, 11a, exactly those where not K is not from b = aleph1.
Among the library models N holds exactly when t > aleph1, and every model without MA(aleph1) has a Souslin tree. The table is confirmed.
Rows left undecided by proved rules: N in 98 (all but the three with C), L in 49, K in 38, or 19 if K => O is granted. The table of section 10 agrees.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
