# Joint values 4: Tr with not J, and B with not J

Labels: PROVED HERE = full proof below, one author, no second reader; SKETCH = all steps named, some only outlined; MEMORY = published, recalled, not read here; READ = read in this folder. "tower" = increasing omega1-tower A = (A_a), a < omega1, strictly increasing mod finite; gamma(A) = omega cup omega1 with neighbourhoods (b,a] cup (A_a \ A_b) \ finite. READ (compact-convergence.md 5.1): not J iff gamma(A) is completely normal for some tower A.

Division of work: at 06:31 (UTC) another author took over "Tr => J" (joint-values-11.md). Sections 1 to 3 are what I had then and are not continued here. Section 4 ff. is B.

## 1. Tr: adding tasks to the known models cannot give not J; J holds in them

For a partial function e : omega -> 2 and a limit b < omega1 say that e *decides* b as v if, for some a < b, e is defined and equal to v at almost all points of A_b \ A_a. This stays true for larger a < b. D(e) is the set of the b decided by e.

**Lemma 1 (PROVED HERE, ZFC).** If D(e) is stationary, there are v and t < omega1 such that every b > t in D(e) is decided as v.
*Proof.* For one v the set of b decided as v is stationary; by pressing down there is one a and a stationary S such that e = v at almost all points of A_b \ A_a for b in S. Let c > a+1 be in D(e), decided as w by a' < c; we may take a' >= a. Take b >= c in S. A_c \ A_a' is infinite and almost inside A_b \ A_a. So w = v. QED

**Lemma 2 (PROVED HERE, CH).** For every tower A there is a club C of limit ordinals such that, with E0 (E1) the set of the c(x+1), x even (odd), C = {c(x)}: (a) E0 and E1 are separated in omega1, so in gamma(A); (b) if (e_i), i < omega1, lists all partial functions from omega to 2, then no e_i decides a point of E0 above i as 0 and a point of E1 above i as 1.
*Proof.* If D(e_i) is stationary let t_i be as in Lemma 1; otherwise let C_i be a club missing D(e_i) and t_i = 0. Let C be the set of limit b such that, for all i < b, t_i < b, and b in C_i when C_i is defined. For i < b in C: b in D(e_i) only if D(e_i) is stationary, and then b is decided as the value v_i. This is (b). The closures of E0 and E1 lie in C, and all points of E0 and E1 are isolated in C. As omega is open, closures in gamma(A) of subsets of omega1 stay in omega1. QED

If U0, U1 are disjoint open sets around E0, E1, then the characteristic function of (the complement of) U0 cap omega decides all points of E0 as 0 and all points of E1 as 1.

**Proposition 3 (PROVED HERE).** Let W satisfy CH, A a tower of W, Q a proper poset with (E) (axioms-check-8.md 3.1). Then gamma(A) is not completely normal in W^Q.
*Proof.* Let f be a Q-name of a function deciding E0 as 0 and E1 as 1 (sets of Lemma 2), forced by p. Take M countable, elementary, containing Q, p, f, A, the list (e_i), C; d = M cap omega1. The partial functions in M are the e_i, i < d. Let b in E0, b' in E1 be above d.
*Claim: there is an infinite D_b, almost inside A_b \ A_a for each a < b, such that each e in M with e = 0 at almost all points of D_b decides b as 0.* Let a_n increase to b. For each e in M that does not decide b as 0 each set (A_b \ A_a_n) has infinitely many points at which e is undefined or 1. M is countable, so a sequence of points can be chosen, the n-th outside A_a_n (mod the finite errors), which has infinitely many such points for each such e.
Take D_b' likewise for the value 1, D = D_b cup D_b' (they are almost disjoint; remove a finite set), z = 0 on D_b, 1 on D_b'. If e in M is almost equal to z on D, then e decides b as 0 and b' as 1, against Lemma 2 (b). So (D,z) escapes M. But f decides b as 0 and D_b is almost inside each A_b \ A_a, so f = z at almost all points of D, and f is in M[G]. So (D,z) does not escape M[G] below p, against (E). QED

**Corollary 4 (PROVED HERE, given that tails of the iterations have (E), as used in T' and T'').** J holds in every model of Tr obtained by T' or T'' whose iterands all have (E). *Proof.* A tower of the last model is in some V[G_x], x < omega2, where CH holds; the tail has (E). QED
This covers the Q rows of cells 11, 11P, 12, 12P (axioms-9, -13), 10, 6B (axioms-14), 9, 4, 2B (axioms-11; there (E) is for "good" M, which is enough, since one M suffices in Proposition 3). *So the plan "add the tasks (C,h) of j-and-t.md, Lemma 7, to those iterations" fails for every such task poset, whatever tower is used*, and not J in those cells needs another proof of Tr.

**Proposition 5 (PROVED HERE).** J holds in the models of Theorem A'' of axioms-check-4.md with S one point (sigma-centred posets, Souslin trees and the T_lambda over CH).
*Proof.* Let A be a tower of the last model; it is in V[G_x] for some successor x < omega2, where CH holds. Take E0, E1 there and let (b_i, b'_i), i < omega1, be disjoint pairs in E0 x E1. Property (U): every partial function decides b_i as 0 and b'_i as 1 for only countably many i. In V[G_x] this is Lemma 2 (b). It is kept as unfilled towers are in axioms-check-4.md 3.2:
*Knaster posets.* If p_i forces that f decides (b_i,b'_i), with a_i, a'_i, m_i decided, take uncountably many i with one m and p_i pairwise compatible; the function that is 0 on the A_{b_i} \ A_{a_i} and 1 on the A_{b'_i} \ A_{a'_i} above m is then well defined, and refutes (U) in the ground. *No new reals:* clear. *Limits of cofinality omega:* uncountably many p_i in one P_n; by ccc uncountably many in G_n; the same union in V[G_n]. *T_lambda, lambda > x:* each real is in N_d[c], c Cohen over N_d, with d so large that A, E0, E1 are in N_d (3.6 there). So (U) holds at the end and E0, E1 are not separated in gamma(A). QED
This covers the Q rows T and S of cells 1, 3, 5, 7, 8 and tr-g1, tr-g2.
*Where the known models of not J escape:* j-and-t.md N3 starts from c = aleph2, and N4 uses the posets Q_C, which are ccc and not Knaster.

## 2. An attempt with c = aleph2 (stops)

Theorem A'' over M2 of j-and-t.md, section 5 (N4), with the posets Q_C (C a club of M0) as further iterands. Then not J at the end if all Q_C stay ccc.
* T_lambda x Q_C is ccc: X_d is Cohen over N_d and Q_C is a set of N_0, so X_d is generic over N_d[H]; the sealing argument runs in V[G_lambda][H]. PROVED HERE.
* For a *fixed* club C the killing step 3.4 works against (T x Q_C)-names Y: if (p,q) forces the right answer for the generic X, then Phi(X cap E) is in N_{d+1} and in N_d[X][H], so in N_d[X]; q decides the Borel function on a basic open set; by ccc of Q_C countably many Borel functions of N_d suffice for all X, and 3.4 goes on as before. PROVED HERE in outline.
* **Where it stops:** there are aleph2 clubs and only aleph1 steps. Names are countable objects that do not mention C, but the later part of the condition q ranges over all clubs, and the ccc bound "countably many Borel functions" is lost for the union over the clubs. Also open there: that freezing a gap keeps Q_C ccc, or else that Q_C fills no unfilled tower.

## 3. Lead: Tr and not J with c = aleph3 (SKETCH; if right, Tr does not imply J)

*Idea.* Let the ground already have what is needed for not J, and let the killing towers have length omega2.
**Ground.** V0 = model 6 or 6b over L: a sigma-centred NSV tower A, MA(sigma-centred), c = 2^aleph1 = aleph2. A stays a sigma-centred NSV tower in every ccc extension (compact-convergence.md 5.5), and the posets Q(A,C,S0,S1) are sigma-centred.
**Iteration.** Finite supports, length omega3, ccc: (i) all sigma-centred posets of size <= aleph2; (ii) at l in a stationary subset S_a of {cf = omega2}, with the rest S_b also stationary, a killing poset T_l as in axioms-check-4.md 3.3, *with a tower of length omega2*; (iii) at stages m of cofinality omega1 the initial segment of length omega1 of such a poset. At the end MA(sigma-centred), t = c = aleph3, and the tasks Q(A,C,S0,S1) are treated: NM, so **not J**.

*3.1 Capture replaces "unfilled towers stay unfilled".* (\*) *For each real f of the extension there are countably many functions g_i of the ground such that each function h_b of the ground almost contained in f is almost contained in some g_i.* Sigma-centred posets: pieces (k, m) of the conditions forcing "h_b inside f above m"; members of one piece agree. Limits of cofinality omega: g = union of the h_b above m forced by a condition in G_n; then induction. T_l: reals lie in N_d[H cap T_d], and T_d is sigma-centred in N_d for d < omega2 (3.4). So towers of length omega1 or omega2 without filler get none, since for a sigma-directed family one g_i does.
*3.2 Cohering.* Let J be the ideal of the sets almost disjoint from all a_x, x < omega1 (a_x increasing), and (h_b), b in J, coherent; then one h fills it. Reflect to a stage l in S_b, take c generic for the Mathias-Prikry poset of the filter of the complements F_x; by (\*) and the countably many stems, sort the b by (i, stem s, m) with (s, F_x(b)) forcing "g_i = h_b on c cap b above m" **and b \ m inside F_x(b)**. Two b, b' in one piece agree above m, because a common point is in F_x(b) cap F_x(b') and can be put into c. So countably many functions fill the family, and J is sigma-directed (b > aleph1). omega^omega-cohere and P-cohere are the same with Cohen and ADF.
*3.3 The new limit step (L1).* *If no F_x, x < omega1, is in triv(Phi), some b not in triv(Phi) is almost disjoint from every a_x.* PROVED HERE from 3.2, p > omega1, cov(M) > omega1. If an infinite D has no infinite subset in triv, use the ideal of axioms-check-4.md 3.1 and p > omega1. So let triv be dense and suppose J inside triv; let h fill (h_b), b in J. By p > omega1 (an infinite set of pairs almost inside all F_x) h is one-to-one on some F_x.
 (1) For each Y there is x with (h[Y] sym.diff Phi(Y)) almost disjoint from h[F_x] and from Phi(F_x). Otherwise p > omega1 gives an infinite b in J with h[b] =* Phi(b) inside h[Y] sym.diff Phi(Y), b inside Y or disjoint from Y; both are impossible. In the same way Phi(F_x) is almost inside ran h for large x.
 (2) h does not induce Phi on F_x. So there are infinite almost disjoint Z_x, V_x with Phi(V_x) =* h[Z_x], this set being inside h[F_x] or inside Phi(F_x). Shrink so that V_x is in triv; then Phi on V_x is a function, and V_x = s_x[Z_x] with a bijection s_x without fixed points.
 (3) Let S be Cohen over a model containing (s_x), x < omega1. For every x the set Z' of the z in Z_x cap S with s_x(z) not in S is infinite. h[Z'] is inside h[S], and Phi(S) is almost disjoint from Phi(s_x[Z']) =* h[Z']. So (1) fails for Y = S at every x. QED
*3.4 T_d for d < omega2.* T_{d+1} is T_d and countably many finite changes; at cofinality omega a countable union. At cofinality omega1, T_d is ccc in V[G_m], m the supremum of the stages used so far, by sealing. If a set X' fills (B_a, A_a), a < d, then T_d is sigma-centred: after flipping by X' a condition is 0 except on a finite set F, and conditions with the same F are compatible. So T_d itself has to be forced at stage m. For this **at each m only one tower may arrive**: use a square sequence on omega3 with built-in diamond (MEMORY; true in L), so that the guess and the construction below m depend on m alone. Afterwards T_d is sigma-centred, a generic X_d over N_d is supplied by (i), and T_l is ccc: a maximal antichain lies in some T_d.
*3.5 Killing.* As 3.4 of the report. "Some p in T_d forces the equality" now has aleph1 many p; replace them by the countably many centred pieces. The functions obtained are aleph1-unions of Borel conditions, so they have the property of Baire (add(M) > aleph1 in N_d), which is what the library lemmas `mem_Jsigma_of_baireMeasurable`, `mem_Jcont_of_Jsigma_partition` ask.
*Not checked:* Lemmas 2.4 and 2.9 of Dow once more in this setting; the exact form of the square with diamond, with the guessed closure clubs; that N_d is taken at stages of cofinality omega2 between consecutive limit points; model 6 or 6b over L with 2^aleph2 = aleph3. *No obstacle is known to me.*
*Values, if right:* ~BN, ~X, C, ~Co or Co according to the ground, ~C2, TC, Tr, ~J, ~E.

## Log of sections 1 to 3 (UTC, 23 December 2026)

06:16:52 - 06:21:20 reading; 06:21:20 - 06:31:15 realising side and, inside it, Propositions 3 and 5 (about 10 minutes together). A separate refuting attempt ("a coherent sequence from UT gives an automorphism") took a few minutes of the reading period: UT fills the pieces u_x only and not the limits, so no automorphism results. **The 30 minutes per side were not reached**; the question was handed over.

## 4. B with not J: undecided

**4.1 The witness of not J is no counterexample to B (PROVED HERE).** Let gamma(A) be completely normal and Y its one-point compactification. Y is sequentially compact. *Proof.* A sequence in omega1 has a subsequence that is constant or increasing, hence convergent. Let b be an infinite subset of omega. If some b cap A_a is infinite, take the least such a; then b cap A_a is almost disjoint from A_c for c < a, so it converges to a. Otherwise b is almost disjoint from every A_a, so it leaves every compact set and converges to the added point. QED

**4.2 A criterion that kills a compactum (PROVED HERE).** *Let K be a compactum, d = (d_n) a sequence of isolated points, U an ultrafilter on omega generated by a sequence (T_a), a < omega1, decreasing mod finite, x the U-limit of d. Suppose there are points x_a, a < omega1, with x_a in the closure of {d_n : n in T_a} and not in the closure of {x_c : c != a}. Then K is not T5.*
*Proof.* (x_a) is a discrete set, so E0 and E1 (x_a for even and odd a) are separated. Let O0, O1 be disjoint open sets around them and e = {n : d_n in O0}. If e is in U it almost contains some T_a. For odd b > a the open set O1 around x_b meets {d_n : n in T_b} in an infinite set or in the point x_b itself; discard the countably many b with x_b in d. So O1 meets e. Contradiction. If the complement of e is in U, use even b and O0. QED
With d without convergent subsequence such points exist unless, at some stage, the limit points of T_b all lie in the closure of the countably many x_c chosen before. That case is not excluded.

**4.3 The plan it suggests, and the stop.** Ground CH and diamond; the iteration for UT over cell 12 Q (joint-values-1.md, section 4), all iterands keeping P-points. At a guessed compactum K_l without convergent subsequences of d add, without new reals, U and the x_a of 4.2; later reals are constant on members of U, so K never becomes T5. The coding posets for the tower A do not harm this if for each g : omega -> omega some A_a is in g(U), which a generic U should have. This would give B with UT, so B with not J.
Unproved: (a) the totally proper poset for the x_a when K is not countably tight. A countable part N of the sequence and T may satisfy "all limit points of T are in cl N"; thinning N at each limit stage repairs one stage, and I do not see that uncountably many points survive all of them. For countably tight K see property-B-proof-side-3.md and -4.md; I had not yet checked whether those posets use tightness. (b) That the coding posets of j-and-t.md, Lemma 7, keep such U, and the limit theorem for P-points.

**4.4 Refuting side** (a T5 compactum without convergent subsequence from not J): not worked on, apart from 4.1.

State: neither direction of "B => J" is settled, and the time asked was not reached. It is unfinished work, not a candidate for a list of open problems.

## Log of section 4 (UTC, 23 December 2026)

06:33:07 start; realising side only, until the coordinator closed the search for the pull request; reading of `date` after stopping: 06:37:26. Refuting side: no separate time. Below 30 minutes per side.

## What to check first

1. Lemma 1 and the set D_b in Proposition 3. 2. In Corollary 4, (E) for tails when the iterands have it only for good M (cells 9, 4, 2B). 3. Section 3 is a sketch; nothing is entered from it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
