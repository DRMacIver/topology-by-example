# Property I, tenth part: can I hold with s = c?

23 December 2026. Labels as in BRIEF.md. All stamps are `date` stamps (UTC). Nothing here has had a second reader.
"With s = c" always means s = c > aleph1 (under CH, I holds: BN).

## 1. Two theorems about the countable-support Mathias model

**The model.** V satisfies CH (nothing is assumed about 2^{aleph1}); W is the extension by the countable-support iteration of length omega2 of Mathias forcing; V_a (a < omega2) are the stages, m_a the Mathias real over V_a. Used, all PUBLISHED and recalled, not looked up: each V_a satisfies CH; c = aleph2;
subsets of omega1 appear at stages before omega2; the tail is again such an iteration and proper; m_a is almost contained in or almost disjoint from each subset of omega in V_a; Mathias forcing is P(omega)/fin (sigma-closed, generic ultrafilter U_a) followed by Mathias forcing with U_a.

**Setting.** X is a closed subset of 2^{omega2}, infinite; X^g = X|g. Let Z_g = {z in X^g : z^0 and z^1 are both in X^{g+1}}, the closed set of points *doubled* at step g. At limits X^g is the inverse limit. For a sequence (a_n) of distinct points of X and a of cofinality omega1 in a suitable club, X^a (its finite patterns) and (a_n|a)_n are in V_a.
Then (a_n|a : n in m_a) converges to a point p_a of X^a, p_a = U_a-lim a_n|a. *For each countable D in V_a, D inside a, p_a|D is in V_a*, since U_a adds no new countable sets.

**Theorem 42 (PROVED HERE).** *In W let X be such that Z_g is a G_delta set of X^g for all g above some g0. Then X has a nontrivial convergent sequence or contains beta N.*
*Proof.* Suppose no sequence converges. Fix (a_n) and a > g0 in the club. As (a_n : n in m_a) does not converge in X, p_a has more than one lift to X. Let g = g(a) >= a be the first step at which the unique lift p'' of p_a to X^g is doubled. So p'' is in Z_g.
A closed G_delta set of the compactum X^g depends on countably many coordinates: there is a countable C inside g such that every z in X^g with z|C = p''|C is in Z_g. For each b in C minus a the lift of p_a to X^{b+1} is unique, so by compactness some finite part s_b of p_a forces the value p''(b) for all z in X^g extending s_b.
Let D' be C cap a together with the domains of the s_b. D' is countable, and every z in X^g with z|D' = p_a|D' is in Z_g. By properness of the tail, D' lies in a countable set D_a in V_a, D_a inside a. The pair n_a = (D_a, p_a|D_a) is in V_a. By CH in V_a there are only aleph1 such pairs in V_a, and those in V_a are the union of those in V_b, b < a, as cf(a) = omega1.
By Fodor's lemma there are one pair (D,s) and a stationary set S' with n_a = (D,s) for a in S'; thin S' out so that a < a' in S' implies g(a) < a'.
*Independence of the clopen sets {x : x(g(a)) = 1}, a in S'.* Let a_1 < ... < a_k in S' and values e_1, ..., e_k be given. p_{a_1} is a point of X^{a_1} extending s. Its lift to X^{g(a_1)} is in Z, so it has a lift with value e_1 at g(a_1). Extend it to a point of X^{g(a_2)}. It extends s, so it is in Z_{g(a_2)} and has a lift with value e_2. And so on.
So X carries aleph2 = c independent clopen sets, maps onto 2^c, and contains beta N. QED
*Remarks.* (a) This is "uniform splitting" (property-I-2.md, A8) for all systems that double G_delta cells, the constructions of property-I-4.md, C2-C4. It covers the spaces X_Gamma, with a proof different from Corollary 2 of 7b. (b) It depends on the model: the space of Theorem A is a system of this kind with s = c. The proof uses that p_a|D is old.
(c) The Dow-Shelah space from b = c exists in W and is not covered: there Z_g is one point, of uncountable character in X^g.

**Lemma 43 (threads, PROVED HERE).** *Let the clopen algebra of X^a consist of regular open sets of 2^{omega1} and contain Clop(2^{omega1}); let s_n (n < omega) be points of X^a, and suppose X^a has weight aleph1. There are distinct i_d (d < omega1) and points t^d_n of X^a with t^d_n -> s_n (d -> omega1) for each n, and t^d_n(i_d) = 1 - s_n(i_d) for all n and d.*
*In V_a there are, for each d, aleph2 pairwise disjoint sequences (t^d_n)_n that can serve; the choices for different d are independent of each other.*
*Proof.* Let (U^n_x : x < omega1) be a clopen base at s_n. The sets U^n_x, x < d, n < omega, have countable supports in 2^{omega1}. Take i_d outside all of them and different from the earlier ones. Every finite intersection of the U^n_x, x < d, is a nonempty open set not depending on i_d, so it meets {x(i_d) = 1 - s_n(i_d)}.
By compactness the closed G_delta set H^d_n, the intersection of all U^n_x (x < d) with {x(i_d) = 1 - s_n(i_d)}, is nonempty. Any choice in the H^d_n gives convergence. X^a has no G_delta points (F1 of property-I-6.md), so by Cech and Pospisil H^d_n has at least 2^{aleph1} >= aleph2 points, in V_a. QED

**Theorem 44 (PROVED HERE).** *In W let X be as in the setting, with coordinates arranged so that the clopen algebra of X lies between Clop(2^{omega1}) and RO(2^{omega1}), and suppose that above some g0 each Z_g has at most one point. Suppose X has no nontrivial convergent sequence. Then for a in a club (cofinality omega1), each sequence s = (s_n) in V_a of distinct points of X^a and all lifts: before (s_n : n in m_a) stops converging, some s_n is itself doubled.*
*Precisely: let E_g be the set of images in X^a of the points doubled at steps in [a,g), and g(s) the first g such that the lifts of (s_n : n in m_a) do not converge in X^{g+1}. No s in V_a satisfies: no s_n is in E_{g(s)+1}.*
*Proof.* Let C be the class of the s in V_a that do satisfy it, and suppose s in C has the least g = g(s). |E_{g+1}| <= aleph1. By Lemma 43 choose, for each d, (t^d_n)_n in V_a with range disjoint from E_{g+1} (one of aleph2 disjoint candidates). If t^d stopped converging along m_a at a step before g, it would be in C with a smaller value.
So (t^d_n : n in m_a) converges in X^g to a point p^d, and (s_n : n in m_a) to p, the point doubled at g. As p^d(i_d) = 1 - p(i_d), p^d is not p. Let X^g minus {p} = O u O' be the partition into open sets given by step g. For each d there is f(d) such that all t^d_n, n in m_a, n >= f(d), are on one side. For uncountably many d we have f(d) = k and the same side, say O.
s_n is not in E_g, so its lift to X^g is unique, its neighbourhoods there are generated by those in X^a, and t^d_n -> s_n in X^g. So for n in m_a, n >= k, s_n is in cl(O) minus {p} = O. (s_n is not p, as it is not doubled at g.) Then all these s_n lie on one side, and they still converge in X^{g+1}. Contradiction. QED
*Remarks.* (a) Points of countable character have no threads, so the theorem says nothing about the Dow-Shelah space; there every point has countable pi-character in some subspace, and the algebra does not contain Clop(2^{omega1}). (b) Theorem C (property-I-3.md) shows that point doubling excludes beta N; so Theorem 44 is the other half of a dichotomy for this class, with one gap.
(c) **Gap.** A chain which first doubles infinitely many members s_n of each old sequence, and only then separates the sequence. If y = s_n is doubled into the sides O, O', the threads to the chosen lift of y must run in O. The choice of sides n -> O_n need not be in V_a, and then no thread (t^d_n)_n with old members is available. *Missing lemma:* old sequences whose members stay undoubled until they are separated, or threads for doubled members.

**What the two theorems say about a counterexample to I in the Mathias model.** In a system that doubles only G_delta sets or single points, for almost every a the first doubling of p_a must be a doubling of a point (Theorem 42), and the gap (c) must be used. Not covered: Z_g neither a G_delta set nor a point.

**Corollary 45 (PROVED HERE): the gap closes when 2^{aleph1} >= aleph3 in the ground model.** *Let CH and 2^{aleph1} >= aleph3 hold in V, and let X in W be as in Theorem 44 (steps doubling at most one point, over a base of weight aleph1, clopen algebra between Clop(2^{omega1}) and RO(2^{omega1})). Then X has a nontrivial convergent sequence.*
*Proof.* Fix a in the club. At most aleph2 points are doubled in all, so the set E of their images in X^a has at most aleph2 points. In V_a every nonempty closed G_delta set of X^a has at least 2^{aleph1} >= aleph3 points, hence (as in Lemma 43) contains aleph3 pairwise disjoint candidates for a sequence. So there is an injective s in V_a without members in E. If X had no convergent sequence, g(s) would exist, and s would contradict Theorem 44. QED
*So in this power model neither cell doubling (Theorem 42) nor point doubling (Corollary 45) refutes I.* It is one of the models of cell 2 or 2B, power; its Souslin trees were not examined.

## 2. Further attempts to realise I

**Mixed chains** (each step doubles a G_delta set or one point). In the model of Corollary 45, take a, and s in V_a without members in E, separated at the least step g. Threads can be lifted through the G_delta steps: if the lift of s_n is in a doubled G_delta cell, so are almost all points of its thread, and they are given the same value. So the proof of Theorem 44 shows that step g doubles a G_delta set.
To apply the Fodor argument of Theorem 42 the lift of p_a to X^g has to be determined near p_a by old countable information. *Point of failure:* p_a may have been doubled as a point at a step in [a,g); its lift then lies on the side O, and no countable part of p_a forces the side.

**General closed Z_g.** Take a thread argument with arbitrary old t in the product of G_delta sets G_n around s_n: it shows that the doubled set Z_g contains L = the set of all limits along m_a of old sequences z_n in G_n. By Fodor the sequence (G_n) may be taken constant for stationarily many a. *Point of failure:* L is not a G_delta set, and the split may depend on n only, through a map n -> E into a space without convergent sequences and without beta N (a Dow-Shelah space).
Then the split sets for different a are nested, as in E, and not independent. This is the structure "cell with fibre E"; excluding it for infinitely many cells at once is the negation of Lemma Pi.

## 3. Attempts to refute I from s = c in ZFC

**(R1) Constructions excluded by section 1.** A ZFC proof from s = c, also with b = c, with cov(M) = aleph1, or with 2^{aleph1} > c added, has to work in the Mathias models of section 1, where all of these hold (h = b = s = c, cov(M) = aleph1). So it can use neither doubling of G_delta cells (Theorem 42), nor X_Gamma (Corollary 2 of 7b), nor doubling of single points over a base of weight aleph1 (Corollary 45, for the power version).
Guessing principles that follow from cov(M) = aleph1 in such iterations (parametrised diamonds; Moore, Hrusak, Dzamonja, PUBLISHED, recalled) do not help either, because they hold in this model too.

**(R2) One factor of T-algebra type.** Try to kill all sequences of a space Y that maps onto 2^{omega1}, without beta N, by adding one factor E without closed subspaces mapping onto 2^{omega1}: X inside Y x E. *Observation (PROVED HERE):* if X has no convergent sequence, no fibre X_e = {y : (y,e) in X} has one.
Hence, *if* the following is right: (Sh) when a closed subspace of a compactum X maps onto [0,1]^{omega1} and f : X -> E, then a closed subspace of E or of a fibre does so: some X_e, a subspace of Y, is already without convergent sequences and maps, on a closed subspace, onto [0,1]^{omega1}. (Sh) is recalled as a theorem of Shapirovskii; I searched for it and could not confirm it, so it is a GUESS here.
Under (Sh) also countably many such factors do not suffice, since aleph1 independent clopen sets with finite supports live on finitely many of countably many factors. *Point of failure:* aleph1 factors are needed, hence limits of cofinality omega, that is Lemma Pi.

**(R3) h = aleph1 and s = c: base tree and tower.** (By (R1) one more hypothesis is needed, and h = aleph1 is the necessary one for X_Gamma.) Let (e_d : d < omega1) be coherent finite-to-one maps d -> omega, and let g_sigma(y) = 1 iff min{e_d(x) : x < d, y(x) != sigma(x)} is in S_sigma, for sigma in 2^d.
**(BT)** *there are sets S_sigma inside omega (sigma in 2^{<omega1}) such that for no z in 2^{omega1} and no infinite J is J, for all d, almost contained in S_{z|d} (if z(d) = 1) or almost disjoint from it (if z(d) = 0); the same above every node.*
For y_n -> z put r_d(n) = min e_d[{x < d : y_n(x) != z(x)}]. By coherence r_{d'} <= r_d mod finite for d < d'. *PROVED HERE:* if r_d is eventually constant mod finite on an infinite set, say equal to r, and J is a set on which (y_n) converges in the space of the g_sigma, then r[J] contradicts (BT) above that node. So (BT) kills all such sequences.
*Two points of failure.* (i) (BT) implies h = aleph1; I could not prove the converse. A base tree has nodes with c successors, and no countable tree of binary splits decides the member of a maximal almost disjoint family that contains J: a decreasing sequence B_n always has infinite pseudointersections which are in no member.
(ii) Sequences with r_d strictly decreasing mod finite for omega1 many d. A tower does not treat them, and the choice of S_sigma has to guess them. With t = aleph1 alone, a tower T_d used as S_sigma kills the constant r on the branch z = 1, but the complements T_d have to be refined in turn, which leads back to (BT).

## 4. P-points of character c in place of Mathias reals

Call an ultrafilter U on omega *aleph2-good* if any aleph1 members of U have a pseudointersection in U. If p = c > aleph1 there is one (standard recursion of length c, choosing at each step a pseudointersection inside or outside the next set).

**Theorem 46 (PROVED HERE, ZFC).** *Let U be aleph2-good and X compact without nontrivial convergent sequences. Then for every injective sequence (a_n) in X the point U-lim a_n has character at least aleph2.* So X has points of character >= aleph2 in every infinite closed subspace, and no X_Gamma refutes I.
*Proof.* Let p = U-lim a_n have a neighbourhood base (V_x : x < omega1). The sets {n : a_n in V_x} are in U; a pseudointersection J in U is infinite and (a_n : n in J) converges to p, nontrivially. QED

**Theorem 47 (PROVED HERE, ZFC).** *Let c = aleph2 and let there be an aleph2-good ultrafilter (for instance p = c = aleph2, so MA(aleph1) with c = aleph2). Let X be an infinite closed subset of 2^{omega2} such that Z_g is a G_delta set of X^g for all g above some g0. Then X has a nontrivial convergent sequence or contains beta N.*
*Proof.* Suppose there is no convergent sequence, and let p = U-lim a_n for an injective sequence. For a > g0 of cofinality omega1 there is a first g(a) >= a with p|g(a) in Z_{g(a)}: otherwise p is the only point of X extending p|a, and has character <= aleph1, against Theorem 46.
As in Theorem 42 there is a countable D_a inside a such that all z in X^{g(a)} with z|D_a = p|D_a are in Z_{g(a)}. D_a is bounded in a. For each b < omega2 there is a cofinal family of aleph1 countable subsets of b; fix one for each b and enlarge D_a to a member of such a family. By Fodor D_a = D for all a in a stationary set.
Now p|D_a = p|D is the same for all these a, since p is one point. Independence follows as in Theorem 42. QED
*Consequences.* This is "uniform splitting" for all systems that double G_delta cells, under p = c = aleph2. So the approaches C2-C4 of property-I-4.md (diamond with G_delta cells under MA) cannot succeed when c = aleph2. In the model of Theorem A there is no aleph2-good ultrafilter (Theorem 46).
*For (R3):* an aleph2-good ultrafilter also contradicts (BT): U decides a branch z, and a pseudointersection in U of the aleph1 sets on it is an unsplit J. So the missing step in (R3)(i) can only be proved with a hypothesis that excludes such ultrafilters.
*What it does not give.* It does not treat doubling of points: at each step U takes one side, and the thread argument of Theorem 44 needs a sequence that is separated while its threads still converge along both halves.

## 5. (R4) Refuting I from b = c: cells centred at points of T^omega

T is a Dow-Shelah space (from b = c); its points are paths u of length at most c in a binary tree, and the neighbourhoods of u are generated by its sides a_x(u), x < length. One wants a space Z without convergent sequences and without beta N that maps onto T^omega (Lemma Pi for T).
*One point p = (u_k) is possible in outline (sketch, not checked in detail).* Take cells W(p) = {q : q_k agrees with u_k up to x_k, for all k}, x in c^omega; give the first cell a fibre E without convergent sequences, then a smaller cell over a G_delta point of E, and so on along a tree of length c. All sequences converging to p are killed, and a point q different from p lies in fewer than c of the cells.
For all p at once one needs an assignment p -> x(p) such that each q lies in W(p) = W(p,x(p)) for fewer than c points p.

**Proposition 48 (PROVED HERE).** *Let p = c = aleph2 and T a Dow-Shelah space. Let P be the set of the points of T^omega all of whose coordinates have length omega2. For every assignment p -> x(p) in omega2^omega, p in P, some q in P lies in W(p) for aleph2 many p in P.*
*Proof.* *No path of length < c of T (after the first omega steps, on the side of the cofinite filter) is maximal, and both sides are allowed at every later step.* T comes from an algebra of subsets of omega (Dow and Shelah, *An Efimov space from Martin's Axiom*, sections 2-4, PUBLISHED, read). The filter of such a path t is generated by fewer than p sets with infinite finite intersections, so some infinite D inside omega is almost contained in all of them.
The points n in D then converge to u_t, so t is not maximal by definition, and the strategy gives two sides, each generating a proper filter with t. So all these paths of length < omega2 extend, also at limits, and P is not empty.
Now suppose each q lies in W(p) for at most aleph1 points p. Let d(p) < omega2 be the supremum of the x_k(p). Build q by recursion on its length. When q|d is known, A_d = {p in P : d(p) <= d, p_k|d = q_k|d for all k} is contained in {p : q' in W(p)} for each q' in P extending q|d, so |A_d| <= aleph1.
List the members of the A_d, d < omega2, with bookkeeping in type omega2; when p is listed and p_0 still extends the path q_0 built so far, let q_0 take the other side at the next step. So q is in no A_d. But q is in A_{d(q)}. Contradiction. QED
*The same argument in 2^{omega1}* (ZFC): for every d : 2^{omega1} -> omega1 there is a node s such that at least aleph2 points y have d(y) = |s| and y|d(y) = s. (Bad sets of size at most aleph1 are avoided one member at a time in omega1 steps.)
*Point of failure of (R4):* some q lies in c many cells with different centres. To keep out beta N the split sets of these cells must depend on one another over q, and no rule for that is known to me; Theorem 47 excludes it when all steps are G_delta cells.

## 6. Log

| Interval (23 December, UTC) | Side | Approach | Point of failure |
|---|---|---|---|
| 04:37:43-04:48:55 | realise | reading, literature search; the next Mathias real and first splits; chains of simple extensions over a base mapping onto 2^{omega1} | simple extensions need limits of small character |
| 04:48:55-04:50:19 | realise | reading the Dow-Shelah paper and earlier files | (reading) |
| 04:50:19-04:55:04 | realise | Theorem 42 (G_delta cells); threads | doubled sets that are not G_delta |
| 04:55:04-04:58:01 | realise | Theorem 44, writing | old points that are doubled first |
| 04:58:01-05:00:12 | both | Corollary 45, mixed chains, general Z_g; (R2) | sides at p_a not forced by old countable information; Lemma Pi |
| 05:00:12-05:02:08 | refute | (R1), (R3), writing | (BT), and decreasing r_d |
| 05:02:08-05:03:13 | both | Theorems 46, 47 (found while testing (BT)) | point doubling |
| 05:03:30-05:04:35 | refute | a paper that turned out irrelevant; (R4) | centres overlap (Proposition 48) |

**Shortfall.** The two sides did not reach 30 minutes each. Realise: 20 min 18 s (04:37:43-04:58:01, of which about 12 minutes are reading and search), plus parts of two mixed intervals (3 min 16 s in all). Refute: 1 min 56 s + 1 min 5 s, plus parts of the same mixed intervals. I stopped before the required time, not because an obstacle was shown to be final.
Several thoughts on one side fell into an interval opened for the other; the mixed intervals are marked and not divided.

## 7. The question, in the form of a list entry

**Question.** *Is it consistent that s = c > aleph1 and every infinite compact Hausdorff space contains a copy of beta N, a point of countable pi-character, or a nontrivial convergent sequence?* (For s < c and s < aleph_omega the answer is no, by the rule SL => not I; under CH the statement holds.)
Rows concerned: the 20 rows with s > aleph1 without a value of I, namely cell 1 power S; cell 2 all six; 2B Q T, Q S, power T, power S; cell 3 Q S, plain S, power S; cell 4 all six. A positive answer settles only the row of the model used.
Recorded time for this question: realise 20 minutes, refute 3 minutes, both together 3 more; earlier files: table in property-I-7b.md, section 10, and the logs of property-I-8.md and property-I-9.md. **This is below 30 minutes per side, so the entry does not yet meet the condition for being listed.**
*Realise:* spaces obtained by doubling G_delta sets satisfy I under p = c = aleph2 (Theorem 47) and in the countable-support Mathias model (Theorem 42); doubling of single points gives convergent sequences in the Mathias model over 2^{aleph1} >= aleph3 (Corollary 45). It stops at doubled closed sets which are neither, and at chains mixing both kinds.
*Refute:* a ZFC construction from s = c, even with b = c, cov(M) = aleph1 and 2^{aleph1} > c, cannot use G_delta cells or single points alone (R1); one, or conditionally countably many, factors of Dow-Shelah type do not suffice (R2); from h = aleph1 the principle (BT) is missing (R3); cells centred at all points of T^omega overlap c times (R4). All four end at Lemma Pi of property-I-2.md or at (BT).

*Places to check first:* the use of "p_a|D is old" and Fodor in Theorem 42; the choice of candidates outside E_{g+1} and the minimality of g in Theorem 44; the enlargement of D_a in Theorem 47; that no path of T of length < c is maximal (Proposition 48).

This file was written by Claude (Anthropic's AI model).
