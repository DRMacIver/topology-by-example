# Property I, part 7c: the statement (P) of property-I-7b.md, rows, and cell 4

Notation and labels as in `property-I-7b.md`. (P): the sealing poset Q = Q_T, T = Gamma_mu, strongly preserves every long x of X_Gamma, for all sets A of points.
W is the model before the step Q. All items marked PROVED HERE are without a second reader. Times are `date` stamps, UTC, 2026-12-23.

## 0. Errors and limits first

* **(P) was not settled by me.** Sections 1-5 are my failed attempts, kept as a record. The reader a31f proved it (Theorem P, `property-I-check-7b.md`); section 6 is my second reading, which confirms the proof.
* Lemma 21 of `property-I-7b.md` had a gap (margins tending to 0); it is superseded by Theorem P.
* **No start stamp was taken** for the first interval. The last stamp of the previous file is 03:41:02; the first one here is 03:48:57. Approaches (a), (b), (c) were thought out together in one stretch and
  written from 03:51:16, so they have a common interval and no separate times.
* The goodness of long points obtained in property-I-7b.md (Lemma 16) is for models M0[G] with M0 in V. It must not be read as "for club many M" (remark after Lemma 22).

## 1. What (P) says

**Lemma 22 (PROVED HERE).** In any model, for a long x: ScP_x holds iff for each set A of points different from x with x in cl(A), club many delta satisfy
(+) some y in A does not extend x|delta and lies in a_delta.
*Proof.* Let ScP_x hold and let (+) fail for A on a stationary S. By Lemma 4 of property-I-2.md there is a finite F with cov(F, S minus eta) for all eta. Take y in A outside w_F and beta with y in w_beta. Then y is in a_delta for some delta in S above beta, and y does not extend x|delta. Contradiction.
Conversely let S be stationary without a finite F satisfying cov(F,S). By compactness there is for each finite F a point z_F different from x outside w_F and outside all a_delta, delta in S. For A = {z_F : F finite}, x is in cl(A) and (+) fails on S. QED
*Remark.* Lemma 16 gives (+) for delta = M0 cap omega1, M0 in V, below a generic condition. This shows that the set of delta with (+) is stationary, not that it contains a club. After countable-support products over V_mu I expect ScP_x to fail (GUESS: conditions q_delta that know g_{x|delta} can be met on a stationary set).

**Observation 23 (partial; assumes ScP_x in W, which I expect to fail there; only the second case is proved; superseded by Theorem P).** Suppose Q does not preserve ScP_x. Then, in the second case below, this is already seen on a set of the form S_f = {beta in S : sup_f(u_i^beta) < e_i for all i}, where S is a stationary set in W, u^beta a finite tuple of nodes outside T^beta (beta in S), e rational, and f the generic function.
*Proof.* Use promises indexed by stationary sets instead of uncountable ones; (k1)-(k4) go through, since only countable completeness was used. Let M_beta be a continuous chain of countable elementary submodels containing p and the name A, with p forcing x in cl(A) and (+) to fail on a stationary set. *Either* for club many beta and all finite F outside M_beta there is p' <= p in M_beta,
controlled on F, which forces A cap c nonempty for some c inside a_beta; *or* there are a stationary S in W and tuples u^beta (beta in S) for which no such p' exists. In the second case add the promise (u^beta : beta in S) with bound e to p. Then S_f is stationary. If some G had cov(G, S_f minus eta) for all eta in W[f], take y in A outside w_G and beta in S_f large, with y in a_beta, y in M_beta[f] and
f generic over M_beta (club many beta). Some p' in the generic filter and in M_beta forces A cap c nonempty with y in c inside a_beta, and p' is controlled on u^beta since beta is in S_f. Contradiction. So ScP_x fails for S_f. The first case gives hits by conditions in M controlled on each finite set of nodes outside M; that the construction (k4) can use these is not proved (see (a)). This ends the second case;
**the first case is not proved.**

## 2. Approach (a): decisions along a tree or chain of models

Let delta = M cap omega1, sigma = x|delta. In (k4) the condition p_m lives in N_m and is controlled on a finite set F_m of nodes outside N_m. A hit for A needs c inside a_delta, and c is decided by indices e_delta(0),...,e_delta(n), so one needs p' in an N containing these.
(a1) *The order of choice.* Given c one can choose N containing c, but then the control set F of N may block all p' in N that force A cap c nonempty. Given N and F, (k3) gives controlled p' in N forcing A to meet w_gamma minus w_G for each finite G in N. But whether such a point is in a_delta depends on the finitely many e_delta(k), k <= n, outside N.
(a2) *Successive control is allowed*: (k4) needs control of p_{m+1} only relative to p_m. So one may first force y in w_gamma minus w_G in N_m, then pass to N_{m+1} containing the missing e_delta(k), and decide there whether y is in a_delta. *It fails* if the possible decisions, given the control sets, are all "y is not in a_delta".
(a3) *The nodes that can cause this.* For a node t outside T^delta let R_t be the set of values n_sigma(y) which are possible for members y of A when t is controlled. R_t is computed from the collapse of M and t. If it is in a model over which g_sigma splits infinite sets, some value has the right parity and the hit exists. The dangerous nodes t are those that code information on g_sigma: they entered Gamma_mu later than sigma.
Such nodes exist for every x that is older than T, since T contains all nodes of earlier models.
(a4) *A test (PROVED HERE up to the last sentence).* Let y_gamma (gamma < omega1) agree with x below gamma, y_gamma in w_gamma. Put t_beta(gamma) = 1 iff y_gamma is in a_beta (gamma < beta). As n_{x|beta}(y_gamma) is nondecreasing in gamma, t_beta has only finitely many changes below each gamma < beta, so {t_beta|gamma : beta} is countable. Pair t_beta with a coherent sequence to get nodes t'_beta on no uncountable branch, and let
A_j be the set of y_gamma such that f(s) >= j for all s = t'_beta|(gamma+1) with t_beta(gamma) = 1. If sup_f(t'_delta) < j then no member of A_j with index below delta is in a_delta. As sup_f(t'_delta) is finite, (+) for all A_j at once is impossible at delta. This looks like a refutation of (P). It is not one: a promise with bound at most j on the nodes "constant 1 paired with the coherent sequence" is a condition, so by genericity
A_j is bounded for large j, and x is not in its closure. So the poset repairs this example by a promise on *other* nodes than the dangerous ones. I did not find the general rule behind this repair.
**Exact point of failure of (a):** given a stationary family of dangerous tuples u^beta, find a promise on nodes that do not know g_{x|beta} which makes the set A harmless.

## 3. Approach (b): promises that contain the points

New promises (x, G, (u^beta : beta in S), e): in every extension r the set S(r) = {beta in S : sup_{f_r}(u^beta) < e} has cov(G,S(r)). Observation 23 suggests that this is what is needed by design.
(b1) *What works (PROVED HERE):* for gamma in M the finite set E in S with w_gamma minus w_G inside a_E can be secured inside (k4): choose E in M and extend the domain to contain the nodes u^beta, beta in E, with values below e; this is never lost.
(b2) *What fails:* for gamma >= delta the sets E_gamma lie outside M. In (k4) each tuple is controlled except at finitely many steps, but these finite sets differ; one can thin to a stationary class W with one exceptional set, and there are countably many classes. cov(G,S(r)) does not give cov(G,W): **cov is not inherited by stationary subsets with the same G.** (Example: for the subset of all delta with g_{x|delta}(n) = s_x(delta) for all n <= k, points y with
n_{x|delta}(y) <= k are never in a_delta, so G must grow with k.) One gets another G for each class, and the promise with a fixed G is lost at the limit. A promise "for some G" says nothing at later limits.
**Exact point of failure of (b):** a limit lemma that keeps one G for uncountably many gamma, although control is only modulo finite.

## 4. Approach (c): fewer sets A

In the end only *countable* sets matter (members of a sequence), and Q preserves Good for countable sets (Lemma 21). So (P) could be avoided if the other steps preserved Good for countable sets.
(c1) *Where uncountable sets arise.* From a name Y of a sequence one passes to the set Y\* of traces; to have x in cl(Y\*) one uses for each finite G in omega1 its own condition and its own point z_G.
(c2) *M(D), first half (PROVED HERE).* Let p = (t0,B0) force Y -> x, Y = (y_j), and let z^t(y_j) be as in Lemma 7. The *countable* set {z^t(y_j) : t extends t0 inside B0, j >= n} has x in its closure: given G some t, j have y_j outside w_G forced by (t,B). So if this set is in M, Good for countable sets gives t, j with z^t(y_j) in a_delta and a condition (t,B) forcing y_j in a_delta.
*It fails* for conditions (t0,B0) not in M, which is what is needed because all conditions are generic for the ccc poset M(D): the t given by M need not be inside B0. With pure extensions only, one is back at z^{t0}(y_J) for names J of integers, one name for each G, and aleph1 many of them have no common countable set of representatives.
(c3) *S(omega2) and H'.* The same count: for G not contained in a countable N the points chosen in N need not avoid w_G. Fusion bounds the number n(G) from which on y_j is outside w_G, but by a condition depending on G.
(c4) *Scheduling.* Diamond at stages of cofinality omega1 can list the aleph1-sized sets A of the intermediate models. It does not help: the g_sigma for the nodes of an old x are fixed, so a set A that is spoiled by some Q_T cannot be treated afterwards.
**Exact point of failure of (c):** (c2) for conditions outside M; that is, a countable set of traces that serves D-many extensions at once.

**End of (a), (b), (c): 03:51:16.**

## 5. Approach (d): no sealing at all, a definable iteration (thought after 03:51:16, interrupted at 03:54:02 by the news of Theorem P)

Countable supports, length omega2 over CH; block = countable-support Sacks product, then Mathias forcing. If the new long points (F) of 7b were good here, no inaccessible cardinal would be needed.
*Works:* for a new long x at a limit alpha the node x|delta can be decided inside V_{mu'} (as in Lemma 16), because "a Borel set of generic sequences is positive" is a Sigma^1_1 or Pi^1_1 statement on codes for such iterations (PUBLISHED: Zapletal, *Forcing Idealized*; recalled, not read), so the needed statement is Sigma^1_2.
*Fails:* hits at a Mathias step nu < alpha. The "next element" functions of the sets R_A are no longer bounded in V_{mu'}, and the conditions must be compatible with x|delta = sigma, where sigma is not in M; the values n_sigma(y) may tend to infinity along the generic ultrafilter and depend on several further elements of the stem, so the choice of J in Lemma 19 does not suffice. **This is the open lead for removing the inaccessible cardinal.**

## 6. Second reading of Theorem P (property-I-check-7b.md, section 3)

**Start 03:54:02.** **Verdict: CORRECT.** I reconstructed each step. My own attempts (sections 2-4) did not give a proof, so there is nothing to compare except the idea I missed: to use different conditions p'_i for different i and let compactness of X choose the points z_i.
* *P1.* If f' has index below b in N, then "f' belongs to some p' <= p forcing A to meet c" reflects to N, so the tuple F itself is a witness at each b in N: at some v_i, sup_{f'}(v_i) > sup_f(v_i) + eps > e_i + 3 eps/4. For l not in dom f, control at a node of the segment above l is control at l. If k = 0 no promise is needed.
* *P2 (one N for all c_j).* P1 ends with "for every N as above", so the finite sets F_j belong to the same N, and one application of (k3) in N to p' with the dense set "j is decided" suffices. eps/4 + eps/4 = eps/2. Correct.
* *Uniform margin in P0.* w_beta minus w_G is covered by finitely many clopen sets that are not eps-free; their union is not eps/4-free by P2, for any number of them, and freeness is monotone in c. So eta = eps/4 for all beta. Correct.
* *Step (a).* p_{i+1} extends p_i and not p'_i, so the increments of the p_i are summable and each p'_i is a single departure of size eta/16. Type 1 and type 2 as in (k4).
* *Step (b).* beta may be above delta and L_beta may have members outside T^delta. Such l are covered by the first statement of (a) (nodes outside T^delta), and l is not in dom f'_i. Correct. The pigeonhole is over b, with finitely many coordinates each.
* *Step (c), r is a condition.* f_r has values from (k2); its old promises are kept by (k2); for the new ones all of Z_beta satisfies the bound (increase at most eta/4, allowed eta/2), and d >= d(Z_beta) excludes killing sets outside T^d. That some u in Z_beta have members inside T^d does no harm. Contradiction with (O): correct, with L_beta in the domain and increments at most eta/4 there.
* *Step (d).* The family of closed sets K_i minus w_beta (i_beta <= i) has the finite intersection property by (c). z_i is not x, and (z_i) is in W. Correct.
* *Theorem P.* The absence of convergent sequences in W follows from Good(M,x) by elementarity and Lemma 3. N_m is chosen after c, and F_m after N_m, which the definition of eps-free permits. The exceptional sets of the W_j are finite subsets of delta fixed at activation, so only finitely many steps are exceptional for each j. Correct.
The two repairs of (k4) in that file are needed and correct.

**Hence, with both files: Corollary.** From an inaccessible cardinal there is a model of b = s = c = 2^{aleph1} = aleph2, cov(M) = aleph1 in which I fails. Two readers.

## 7. The exact rows (one reader so far: me)

**Proposition 24, Borel's conjecture holds in the model (PROVED HERE).** *Proof.* Let X be a set of aleph1 reals in the final model; X is in some V_mu. Let V' be the model before the step M(D_mu), m its generic real. Suppose sigma_n in 2^{m_n} are such that each x in X extends sigma_n for infinitely many n (strong measure zero gives this by splitting the sequence of lengths).
All steps after m have the Laver property, and sigma_n is one of 2^{m_n} objects, so some S = (S_n) in V'[m] has sigma_n in S_n, S_n a set of at most n+1 elements of 2^{m_n}. For a stem t with n elements and k above t, S_n has finitely many possible values once m_n = k, so pure decision (D Ramsey) gives (t u {k},B_k) forcing S_n = S^{t,k}. Let A_t be the finite set of limits of the elements of S^{t,k}, k -> D: at most n+1 reals.
The union of the A_t is countable. Let x be in X outside it. For each t there is l with x|l different from a|l for all a in A_t, so for D-many k no element of S^{t,k} is an initial part of x. By a diagonal intersection each condition (t0,B) has a pure extension forcing that x extends no member of S_n, n >= |t0|. So x extends sigma_n for finitely many n only. Contradiction. So no uncountable set has strong measure zero. QED
So the model lies in **cell 2B**. No Laver steps are needed.
**Proposition 25, there are no Souslin trees (PROVED HERE).** *Proof.* A Souslin tree may be taken as a subset S of 2^{<omega1} with countable levels, closed under restriction. It lies in some V_nu, so in Gamma_mu for some later limit mu, and Q_T gives a strictly increasing f from T0 to the reals. S has no uncountable branch, so it meets each removed segment (of a branch of T) in a countable set.
If S cap T0 is uncountable, the successors in it are the union of countably many antichains (choose a rational between the supremum of f below s and f(s), or between f at the last T0-node below s and f(s)), one of them uncountable. If it is countable, uncountably many s in S lie in segments with least elements r not in S; but r <= s and S is closed under restriction, so r is in S. So then countably many segments, each meeting S in a countable set, cover S up to a countable set: impossible.
So S has an uncountable antichain. QED
**Proposition 26, limits of the method (PROVED HERE).** (i) *No Souslin tree can be kept:* the proof of 25 applies to every tree of the intermediate models. A Souslin tree would have to be added after all blocks; a final Cohen real does this, but it adds nodes outside Gamma, over which X_Gamma contains cubes and so convergent sequences.
(ii) *No power row:* if c = aleph2 and each subtree of 2^{<omega1} of size aleph1 has at most aleph1 uncountable branches, then 2^{aleph1} = aleph2. (2^{<omega1} is an increasing union of aleph2 subtrees of size aleph1; each branch, of length omega1, lies in one of them.) The sealing gives exactly this hypothesis. So 2^{aleph1} > c is excluded for every version that seals all Gamma_mu.
(iii) *No cell 2 (Borel's conjecture false):* 24 uses only the steps M(D) and the Laver property afterwards. Dropping the Laver property without adding Cohen reals would need another kind of step; none was found.
**Q-sets: not decided.** *In the model itself:* I tried to show that there is no uncountable Q-set by changing one value of a Cohen subset of omega1 added in step (3) and comparing the two generics. It fails at later blocks: the enumeration of the branches of T, hence T0, may change, and the two posets Q_T cannot be coupled.
*With coding added:* the measured creature posets for cell 2B (j-and-t.md 3, j-and-t-2.md 3; Forcing/MeasuredQSet) have the Laver property and could code every subset of a fixed set of aleph1 reals, and Proposition 24 still applies. What is missing is that they strongly preserve long points. Their fusion takes the steps from a function *in* N, so that the points fixed along the whole run lie in a slalom of N;
hits for a_delta have to be chosen from outside N. A dominating real over V bounds, for each of countably many options, the level from which on it is harmless, but the option needed at a node depends on the node and the level. **This is the exact gap for the row 2B, Q, no Souslin tree.**
So I fails in **at least one of the two rows** (2B, plain, no Souslin tree), (2B, Q, no Souslin tree), and I cannot say in which.

**End of 6 and 7: 04:00:06.**

## 8. Cell 4 (b = cov(M) = aleph1, s = c = aleph2), as its own question

**Start 04:00:06, written from 04:02:33** (interrupted by the test of the yaml file).
Two ingredients of the sealed iteration must be replaced: the reals of M(D), and the use of a dominating real in (k4).
(c4-1) *The sealing construction seems to need a dominating real (conditional argument, not a proof).* In (k4) one needs, for a suitable delta >= omega, an infinite set I in delta of order type omega (the delta_m) and finite sets F_a in T^delta (a in I) such that for each t of type 1 the node v^a(t) is in F_a for almost all a in I. Suppose W0 contains all nodes in W0, so T is the full tree 2^{<omega1} of W0,
and the enumerations of T by omega1 and of T^delta by omega. The functions "a -> number of v^a(t)", t of type 1, are then dominated on I by one function of W. If these functions, for t in T, include for each phi in omega^omega of W0 one which is at least phi along delta, then W has a real dominating W0 on an infinite set, and for increasing functions on a set I cofinal in delta this gives a dominating real.
*What is not proved:* that the nodes of T do give such large functions for a given enumeration. So this is a proof under the stated condition, and otherwise only a strong indication.
(c4-2) *No way around by a clever choice of W0.* If b = aleph1 at the end, an unbounded family of size aleph1 appears at some stage mu, and all later models are not dominated over V_mu, while every later tree Gamma contains all nodes of V_mu. So the difficulty occurs in all late blocks, not only in one.
(c4-3) *Bounding variant.* If the steps after V_mu kept each function of V_{nu+1} below one of V_nu, (k4) could use a function h in W0; but then d = aleph1, against s <= d. If only "not dominating" is kept, h exists for unboundedly many a for each t, not for almost all, and sup_f(t) may be infinite, since the uncontrolled steps are infinitely many.
(c4-4) *Finitely many uncontrolled steps replaced by summable ones?* If at uncontrolled steps the increase at t were also summable, h would not be needed. By (k2) this holds for the extension steps. For steps into dense sets it is false: the dense set "f(r) > n for some r below ..." forces large increases above any given node, so for each m some nodes t increase by at least 1.
(c4-5) *The unsplit real.* A block needs a proper poset adding a real unsplit by the old model, with neither dominating nor Cohen reals (Blass-Shelah type, PUBLISHED, not read; almost omega^omega-bounding, as search results say), which strongly preserves long points. Here Lemma 7 has no analogue: its proof uses pure decision and the limit points z^t(y) for a Ramsey ultrafilter, and a Ramsey ultrafilter gives a dominating real (Lemma 13).
**Exact points of failure for cell 4:** (1) sealing T over a model that does not dominate the model of T, by a proper poset without Cohen or dominating reals; (2) strong preservation of long points by an unsplit-real poset of Blass-Shelah type. Neither was refuted. The route of section 5 (no sealing) would make (1) unnecessary and leave (2).

**End of 8: 04:02:33.** Together with sections D, E, J of part 7b this is well below 30 minutes for cell 4 alone: **the standard is not met for cell 4.**

This file was written by Claude (Anthropic's AI model).
