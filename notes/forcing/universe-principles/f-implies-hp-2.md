# Does F imply Hp? Second file: compact G_delta sets around the tips

Labels as in `normality.md` ("N1"), `normality-2.md` ("N2") and `f-implies-hp.md` ("P1"); LU is the ladder-bounding principle of P1, section 5. Proofs are PROVED HERE, with no second reader. **The question F => Hp is not settled here.**

## 1. Setting

K is a Corson compactum in the Sigma-product of [0,1]^omega1, X is open in K and normal, F0 = K \ X, D = {d_b : b < omega1} is closed discrete in X and not separated. (By P1, section 1, a failure of Hp gives this, with K completely normal; here only normality of X is used.) (M_e), r_e, K_e as in P1, section 1. By P1, Lemma 3 (i), there is a club C of e = M_e n omega1 with

(1) r_e(d_b) is in F0 for all e in C and b >= e.

Let Delta be the set of functions delta : omega1 -> C with delta(b) > b and supp d_b contained in delta(b). If delta is in Delta and delta <= delta', delta' with values in C, then delta' is in Delta. For delta in Delta let

  A_b^delta = {z in K : z|delta(b) = d_b|delta(b)}.

It is a compact G_delta subset of K which contains d_b, and it shrinks when delta(b) grows. Every neighbourhood of d_b contains A_b^delta if delta(b) is large, since a box restricts finitely many coordinates.

**Definition.** e is *active for delta* if there are a tip d_c with c >= e, ordinals c_n < e strictly increasing with supremum e, and points w_n in A_{c_n}^delta n X converging to d_c. Act(delta) is the set of active e.

## 2. The main lemma

**Lemma 1 (ZFC).** Assume F. Let S be contained in omega1 and let A'_b (b in S) be compact G_delta subsets of X, pairwise disjoint, with d_b in A'_b. Suppose that no d_c, c in S, is an accumulation point of the family (that is, each d_c has a neighbourhood meeting only finitely many A'_b). Then {d_b : b in S} is separated.
*Proof.* Let H be the set of points of X at which the family is not locally finite. It is closed, and disjoint from D_S = {d_b : b in S}. Let f : X -> [0,1] be continuous, 1 on D_S and 0 on a neighbourhood of H. The sets A''_b = A'_b n {f >= 1/2} are compact G_delta sets containing d_b. The family is locally finite at points outside H, and points of H have a neighbourhood missing all of it. So it is a discrete family of compact sets.
In a locally compact space a compact G_delta set has a countable base (W_k(b))_k of open neighbourhoods, which we take decreasing. The sets N(b,k) = W_k(b) form an omega-system. It is normalised: for T contained in S the unions of the A''_b over T and over S \ T are disjoint closed sets, and separating open sets contain some W_k(b) for each b, by compactness. By F it is separated (N1, section 2), and so is D_S. QED

**Theorem 2 (ZFC).** Assume F. Then **Act(delta) is stationary for every delta in Delta**.
*Proof.* Suppose that a club C' misses Act(delta). Shrink C' so that it consists of limit points of C, contains 0 (as a formal first element), and is closed under delta: delta(b) < g for b < g in C'. For g in C' let g' be the next element. The set of tips d_b, g <= b < g', is countable, closed and discrete, so by normality there are compact neighbourhoods B_b of d_b in X, g <= b < g', forming a discrete family.
Let D^n consist of the n-th tip in each block [g,g'), in fixed enumerations. If each D^n is separated then so is D, since the D^n are countably many disjoint closed sets with discrete union. So fix n with D^n not separated, let S be its index set, and A'_b = A_b^delta n B_b, b in S. (Take B_b to be a zero set, so that A'_b is a compact G_delta.)
*Disjointness.* Let b < b* be in S. They are in different blocks, so delta(b) is an element of C below or equal to b*. If z is in both sets, then r_{delta(b)}(z) = r_{delta(b)}(d_b) = d_b is in X; but delta(b) <= b* < delta(b*), so r_{delta(b)}(z) = r_{delta(b)}(d_{b*}) is in F0 by (1). Contradiction.
*No accumulation at tips.* Suppose that every neighbourhood of d_c, c in S, meets infinitely many A'_b. As K is Frechet-Urysohn, and d_c is in the closure of the union of the A'_b, b =/= c, and each A'_b is closed, there are different c_n in S and w_n in A'_{c_n} converging to d_c. We may assume that c_n is strictly increasing. Let e be its supremum. It is a limit of elements of C', because S has one point in each block, so e is in C'.
For g in C below e we have g <= c_n for almost all n, so r_g(w_n) = r_g(d_{c_n}) is in F0. By continuity r_g(d_c) is in F0. The elements of C below e are cofinal in e, so r_e(d_c) is in F0 too. If c < e, then delta(c) < e and r_{delta(c)}(d_c) = d_c would be in F0. So c >= e, and e is in Act(delta) n C', a contradiction.
So Lemma 1 applies, and D^n is separated, a contradiction. QED

**Theorem 3 (ZFC).** Assume F.
(i) The sets Act(delta), delta in Delta, together with the clubs, generate a **normal filter** G on omega1 (proper, and containing all clubs).
(ii) For each T contained in omega1 there is delta_T in Delta such that for all e in Act(delta_T): every witness (c,(c_n),(w_n)) has: c_n is in T for almost all n if c is in T, and c_n is not in T for almost all n if not.
*Proof.* (i) If delta(b) <= delta'(b) for all b >= g, then Act(delta') \ (g+1) is contained in Act(delta), since A_b^{delta'} is contained in A_b^delta for b >= g. Given delta_x, x < omega1, let delta(b) be the least element of C which is at least delta_x(b) for all x < b. If e is in Act(delta) and x < e, then almost all c_n are above x, so e is in Act(delta_x). So the diagonal intersection of the Act(delta_x) contains Act(delta) up to a countable set. With clubs one argues in the same way. By Theorem 2 the filter is proper.
(ii) Let W, W' be disjoint open sets containing {d_b : b in T}, {d_b : b not in T}. Choose delta_T(b) so large that A_b^{delta_T} is contained in W or W' respectively. If c is in T, then w_n is in W for almost all n, so c_n is in T. Likewise for c not in T. QED

So a failure of Hp under F yields a structure on omega1 alone: a directed system of ladder systems such that each T is respected from some delta on. Note that the ladders depend on delta, and cannot be fixed before T is given.

## 3. A sufficient condition

A *ladder system with tops* is a triple (E,c,(c_n)): E stationary, c : E -> omega1 injective with c(e) >= e, and (c_n(e))_n strictly increasing with supremum e. T *splits* it if for stationarily many e in E it is not true that for almost all n: c_n(e) in T iff c(e) in T.
Let **s1** be the least size of a family of subsets of omega1 such that each ladder system with tops is split by a member. (P(omega1) is such a family: define T recursively, so that c(e) is in T iff not almost all c_n(e) are in T.) Let b(omega1) be the least size of a family of functions omega1 -> omega1 which is not bounded modulo countable sets.

**Theorem 4 (ZFC).** If F holds and s1 < b(omega1), then Hp holds.
*Proof.* Suppose not, and let J be a splitting family of size s1. Let delta in Delta dominate all delta_T, T in J, modulo countable sets. By Theorem 2 choose for each e in Act(delta) a witness; as c(e) >= e, c is injective on a stationary subset E. Some T in J splits (c(e),(c_n(e))), e in E. But for e in E above the countable set where delta < delta_T, the witness is one for delta_T too, so T is respected at e by Theorem 3 (ii). Contradiction. QED

*What this condition needs.* **s1 >= aleph2**: given T_x, x < omega1, let (M_e) be a chain of countable elementary submodels containing the sequence. For e = M_e n omega1 and finitely many x < e the set of b with the same position as e with respect to these T_x is in M_e and contains e, so it is unbounded in e. Hence there is a ladder c_n(e) which has almost everywhere the same position as c(e) = e for all T_x, x < e. So Theorem 4 needs b(omega1) >= aleph3 and 2^aleph1 >= aleph3. It says nothing under 2^aleph1 = aleph2. I did not check that the hypothesis is consistent with F, nor whether UC already fails under it (N2 then gives Hp without F).

## 4. What a witness looks like, and a class without witnesses

**Lemma 5 (ZFC).** Let (c,(c_n),(w_n)) be a witness for delta at e, with e in C and delta(c_n) <= e for all n (both hold for all e in a club). Then d_{c_n} converges to r_e(d_c), which is in F0. So supp d_c is not contained in e, and w_n is d_{c_n} together with a part supported in [delta(c_n),omega1) which converges to d_c - r_e(d_c), not 0.
*Proof.* For x < e we have x < delta(c_n) for almost all n, so d_{c_n}(x) = w_n(x), which converges to d_c(x). For x >= e, d_{c_n}(x) = 0. By (1), r_e(d_c) is in F0, and d_c is not. QED

**Theorem 6 (ZFC).** Assume F. Let K be a compact subset of the Sigma-product of [0,1]^omega1 such that for all x < omega1 and t > 0 the set {z|x : z in K, z(x) >= t} is **finite**. Then every normal open subspace X of K is paracompact. In particular Hp holds for all completely normal compacta of this kind.
*Proof.* Suppose not; use sections 1 and 2 with any delta in Delta. (K has weight at most aleph1 already.) Let e in Act(delta) be as in Lemma 5, with a witness. Choose x >= e with d_c(x) > 0 and 0 < t < d_c(x). For almost all n, w_n(x) >= t. The w_n|x lie in a finite set and converge to d_c|x, so w_n|x = d_c|x for almost all n.
As delta(c_n) <= e <= x, d_{c_n} = w_n|delta(c_n) = r_{delta(c_n)}(d_c), and this is in F0 by (1), since delta(c_n) is in C and c >= e >= delta(c_n). But d_{c_n} is in X. Contradiction. QED

**Corollary 7 (path spaces of trees).** Let T be a tree without uncountable chains and K a closed subspace of the path space of T (the set of all chains closed under predecessors, in 2^T). If F holds and K is completely normal, then K is hereditarily paracompact.
*Proof.* If not, take N as in N2, Theorem 1, Step 1. The traces on N of the paths are paths of the tree T n N, which has size at most aleph1 and countable sets of predecessors. Enumerate it in type at most omega1 so that predecessors come first. If z is a path and x is in z, then the members of z with smaller index than x are exactly the predecessors of x: those above x come later. So the set in Theorem 6 has at most one element. QED
There is no restriction on the height or the branching of T.

**Proposition 8 (ZFC; no axiom, only normality of X).** Let E be stationary, c injective on E, and let y(e,m) in V_e converge to d_{c(e)}, V_e as in P1, section 1. Let L_m be the set of q in X each neighbourhood of which contains y(e,m) for stationarily many e in E, and Q the closure of the union of the L_m in X. Then d_{c(e)} is in Q for almost all e in E.
*Proof.* Otherwise E' = {e in E : d_{c(e)} not in Q} is stationary. By normality there is an open U containing d_{c(e)} for e in E', with cl U disjoint from Q. For e in E' let y(e,m) be in U for m >= p(e). On a stationary set p(e) = p, and by Fodor, y(e,p) is in one compact set C(a,n) for e in a stationary E''. The nonstationary ideal is countably complete, so by compactness some q in C(a,n) has y(e,p) in each of its neighbourhoods for stationarily many e in E''. Then q is in L_p and in cl U. Contradiction. QED

## 5. The ideas proposed, one by one

**(i) b = aleph1, K without hereditarily paracompact open part.** The chain is (K_e), closed metrizable subsets with union K. The ladder structure on it is Section 2: tips d_c above e, approximated from A_{c_n}, c_n -> e.
*Stops:* the proof for scattered K (P1, Theorem 12) applies F to functions k_b on B_b \ {d_b} which are bounded on compact sets. Here the natural function is the distance k_b from A_b^delta. It is unbounded on compact sets which meet A_b^delta \ {d_b}, and these sets do accumulate at other tips by Theorem 2. A scale handles countably many functions for each tip; it does not replace the aleph1 many values of delta(b).

**(ii) CH, or 2^omega < 2^aleph1.** *Weak diamond.* Whether e is active for delta, and which T n e are respected there, depends only on delta|e, T n e and the space. Let R(T n e, delta|e) = 1 if there is a witness at e and almost all its c_n are in T. Suppose that Phi holds modulo the filter G of Theorem 3: for each R there is h : omega1 -> 2 such that for each g the set {e : R(g|e) = h(e)} is G-positive.
Take this h, and T = {b : h(b) = 0}, g = (T,delta_T). At a G-positive set of e, so at some e in Act(delta_T), h(e) = R(g|e). **If the tops satisfy c(e) = e**, then e is in T iff R(g|e) = 1 iff h(e) = 1 iff e is not in T, a contradiction. (In general put h(e) for the top c(e), which is possible if c(e) can be chosen independently of delta.)
*Stops:* 2^omega < 2^aleph1 gives the weak diamond on omega1, that is, modulo the club filter. For a normal filter G it need not follow: if G is the club filter restricted to a stationary S, one needs Phi(S), and CH does not give Phi(S) for each stationary S (Devlin and Shelah, recalled, not checked here).
In the usual proof one decodes h from countably many g_n at the points of the intersection Y of countably many sets of the filter, going from each point of Y to the next. At a limit of points of Y one has to decode again, so Y must be closed. The sets Act(delta) are not closed.
*Second attempt under CH:* a chain (delta_x : x < omega2), increasing modulo countable sets, where delta_{x+1} is chosen so that a chosen ladder at each e in Act(delta_x) is no longer a witness. Each e has aleph1 ladders under CH, so the sets of witnesses at e would become constant below omega2, a contradiction, if they were decreasing for all e above one countable ordinal. *Stops:* the exceptional countable set depends on the pair x < y, and it cannot be uniformly bounded on a cofinal set of x: otherwise the values delta_x(b) would be nondecreasing omega2-sequences of countable ordinals, so constant from some x on.

**(iii) F+.** **F+ => Hp is proved in full** (N1, Corollary 2; the reduction to weight aleph1 is N2, Theorem 1, Step 1; the last step is Gruenhage-Koszmider, Main Result (a)): X has weight at most aleph1, so its points have character at most aleph1, F+ separates D, and X is paracompact.
*When does F give F+?* Not in ZFC: P1, Proposition 6 (iv), by the example of Dow and Tall. For a normal space of character aleph1 the sets A_b^delta have an analogue, the closed G_delta sets Z_b^delta, intersections of countably many basic neighbourhoods. Lemma 1 **fails at one step**: Z_b^delta need not have a countable base of neighbourhoods, unless the space is locally compact and Z_b^delta is compact. So the system N(b,k) = W_k(b) need not be normalised.
In the space of Dow and Tall each tip has a countable neighbourhood, so {d_b} is a G_delta set, but it has no countable base. So a proof of F => Hp has to use local compactness, and Theorem 2 is a place where it does. By Lemma 1, F does separate each closed discrete D in a normal locally compact space whose points d_b lie in pairwise disjoint compact G_delta sets A'_b which do not accumulate at D.

**(iv) A first countable witness.** By Lemma 1 and its converse (trivial): collapsing compact G_delta sets around the tips turns an unseparated part of D into a first countable (at the tips) normal example iff that part has a discrete expansion by compact G_delta sets. So F excludes this, and Theorem 2 says how the sets A_b^delta then accumulate.
*Resolutions.* Let p : Y -> X be perfect and onto, Y first countable. The fibre of d_b is not a G_delta in Y if d_b has uncountable character: a compact G_delta fibre has a countable base of neighbourhoods, and a perfect map sends it to one at d_b. If Y is normal, F separates each set {y_b : b < omega1} of points y_b in the fibres. *Stops:* what is needed is a separation of the fibres, and no single point of a fibre represents it.
*Pixley-Roy type spaces.* Points are finite sets of tips, and neighbourhoods [s,U], U open in X. *Stops:* the character of s is that of the tips in it, so aleph1. Replacing the neighbourhoods U by W_k(A_b^delta) makes the space first countable, but then normality fails for the reason in (iii): W_k(b) is not contained in a given neighbourhood of d_b.

**(v) Countable in place of finite in Theorem 6** (not among the ideas proposed). *Stops:* if {z|x : z(x) >= t} is countable and infinite, the w_n|x can converge nontrivially to d_c|x, and the Cantor-Bendixson rank of d_c|x gives no regressive function which could be made constant, since x >= e.
**(vi) Killing the active points one at a time.** For each e the countable set {d_b : b < e} has a discrete open expansion in X, so there are ordinals delta^e(b), b < e, for which the sets A_b, b < e, do not accumulate at any tip. *Stops:* one delta would have to be at least delta^e on almost all of the c_n, for a set of e which is positive for G. By Theorem 2 this is impossible under F, so for G-almost all e the values delta^e(b) lie above every delta(b) fixed in advance. I found no contradiction with F in this.

## 6. What is known now, and log

* F => Hp is proved in ZFC for the classes of P1 and for the compacta of Theorem 6, among them all path spaces of trees. It is proved for all compacta if s1 < b(omega1).
* If F holds and Hp fails, Theorems 2 and 3 and Lemma 5 describe the counterexample. A model-side attempt has to produce, for every delta, stationarily many active e, while each T is respected from some delta_T on.

*Log (UTC, `date`, 23 December 2026).* Work on this file began after the first report was handed in; the last stamp before it is 01:20:15.
* 01:20:15 - 01:26:29: one stretch, without separate stamps: general nonscattered K and b = aleph1 (idea (i)), countable character and collapsing (idea (iv)), which led to Theorem 2; the invariants of section 3; the weak diamond and the chain of length omega2 (idea (ii)); idea (iii).
* 01:26:29 - 01:27:22: check of F+ => Hp in N1; writing of sections 1 to 3 and of the list of ideas.
* 01:27:22 - 01:28:46: correction of the remarks on Dow and Tall; Lemma 5, Theorem 6, Corollary 7, Proposition 8.
* from 01:28:46: attempts (v) and (vi); the closing stamp is in the last line.

**The 30 minutes asked for were not reached.** Nothing here may be listed as open on the strength of this search. No literature search was made for this file.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*

Closing stamp: Wed Dec 23 01:29:19 UTC 2026.
