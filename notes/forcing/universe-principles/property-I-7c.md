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

## 9. No uncountable Q-set in the sealed model (the question left open in section 7)

**Start 04:05:09.** (Section 8 was already used for cell 4; new sections start here.)

**Proposition 27 (PROVED HERE, no second reader).** *The model has no uncountable Q-set. So I fails in the row 2B, plain, no Souslin tree.*

*What section 7 did wrong:* it compared two generics for posets that differ in a value of a Cohen set. Now the subset Y is taken from the intermediate model, the iteration is one fixed poset P, and only the pair (condition, name) depends on Y.

*Setting.* Let X = {x_d : d < omega1} be in the final model, a set of different reals. Take a block mu with X in V_mu, and V* = V_mu after step (1), so V* satisfies CH. P is the rest of the iteration, in V*. Suppose that for each Y inside omega1, Y in V*, some p_Y and a name r_Y have
p_Y forces: for all d, x_d is in F(r_Y) iff d is in Y (F(r) is the F_sigma set coded by r). By CH the weak diamond holds in V* (Devlin-Shelah, PUBLISHED, recalled).
Let M^Y_d be a continuous chain of countable elementary submodels containing Y, p_Y, r_Y, X, P. Its union has size aleph1 and is coded by a function H_Y from omega1 to 2 such that for club many d, H_Y|d codes the transitive collapse N of M^Y_d together with an enumeration of N in type omega, and M^Y_d cap omega1 = d.

*Main Lemma. For each such code N and d there is a colour c(N,d) in {0,1} such that for each countable elementary M with M cap omega1 = d and collapse N, some q <= p in P forces "x_d in F(r)" (colour 1), or some q <= p forces the negation (colour 0), according to c(N,d).*

*The Lemma suffices.* The weak diamond gives g with: for each Y the set of d with c(H_Y|d) = g(d) is stationary. Let Y = {d : g(d) = 0}. For some d in the club, some q <= p_Y forces x_d in F(r_Y) iff g(d) = 1, that is iff d is not in Y. Contradiction.

*Proof of the Lemma.* The *trace* of G is the filter on the collapse of P in N induced by G cap M. It is a sequence over the coordinates in N of: countably many Sacks reals; a filter for the Col-part and the P(omega)/fin-part; the real m; a filter on the collapse of Q_T. The value of r depends only on the trace.
I define traces from N alone, without using M.

(a) *Steps without new reals, Col and P(omega)/fin.* From the trace before the step take, by a fixed function (N is enumerated), a filter generic over N[trace]. For each M it has a lower bound in the poset.
For P(omega)/fin choose also a pseudo-intersection A of the filter D^N such that each infinite subset of A, with the right stem s, is M(D^N)-generic over N[trace] (diagonal intersection, D^N Ramsey in N[trace]). On the side of M the condition A is put into D.

(b) *Sacks products and M(D).* A condition is a perfect product, or (s,A), all of whose elements are generic over N[trace]; it is a fixed function of the trace before.

(c) *Q_T.* A generic filter for the collapse of Q_T is built as in (k4), by a fixed function Phi_xi of the trace, where xi < omega1 is a parameter. For the lower bound two things are needed: control at t|d for each node t of T outside T^d, from some step on; and for each promise Z in M uncountably many u in Z that are controlled at **all** steps after Z is entered.
In (k4) the second is obtained by thinning Z outside M, which depends on M. Replace this as follows. First, in N, thin Z to Z' such that some coordinates are constant and each node is a nonconstant coordinate of only countably many members; when Z is entered, put the constant nodes into the domain by (k2).
Let h be the function "next element of m". It dominates W0. For a node t outside T^d let g_t(m') be the number of v^{d_m'}(t) in the enumeration. Then g_t <= h + n for some n, so for each Z in M there is n(Z) such that uncountably many u in Z' have g <= h + n(Z) at all nonconstant coordinates and all steps.
So it suffices that at step m' the finite set F contains, for every promise Z_j entered so far, the nodes with number at most h(m') + B(j), where B is a function computed from the trace with B(j) >= n(Z_j) for all j. By (k3) such a finite set F outside N_m' can be controlled, and this is a statement about N. The increments are chosen summable within the margins of the promises entered.

(d) *The function B.* **Claim.** *Let W1 be the model before M(D), xi < omega1, e in V* an enumeration of xi. There is a function B_xi computed from m, e such that for each name a in W1 for a function from omega to omega there is xi_a < omega1 such that for xi >= xi_a each condition (s,A) has a pure extension forcing a(j) <= B_xi(j) for all j.*
Proof. By pure decision and a diagonal intersection there is A' such that for each j the set of t in A' for which (s u t, A') decides a(j) contains an initial part of each infinite subset of A' (*a front*). The t before the front form a well-founded tree; let rho_j(t) be its rank, xi_a a countable bound for all of them.
W1 contains a function k -> (maximum of the e-numbers of rho_j(t), and of the values a(j) decided by t, over all j <= k and t inside k+1). Shrink A' so that each element is larger than this function at the element before, and that the (j+1)-st element m_{|s|+j} is larger than the e-number of rho_j(empty).
Now consider all descending sequences of ordinals below xi whose l-th member has e-number at most m_{|s|+j+l+1}: they form a finitely branching tree without infinite branches, so by Koenig they have a largest length L, computed from m and e. Along m the ranks rho_j, read from the element with number |s|+j on, form such a sequence. So a(j) is decided at the latest by the first |s|+j+L+2 elements, and a(j) is at most the next element of m. Let this be B_xi(j). QED(Claim)
Used with a = "Z_j -> n(Z_j)", for a fixed enumeration of the collapse of the promises in N[trace]; it is a function in W1[m], so it has a name in W1 (which contains M and its generic part). The Claim only shrinks A, which is allowed in (b).
In all coordinates of M together one xi works: the ordinals xi_a are names for countably many countable ordinals, and P is proper, so q can force them below one xi in V*.

(e) *Homogeneity.* Fix xi. In V* let P* be the countable-support iteration of countable length, over the coordinates in N, of the steps (a)-(c) read from N: at (b) force with the products of countably many Sacks trees, and with Mathias forcing, below the given conditions; at (a) and (c) nothing is forced, since Phi_xi is a function. At limits N-genericity is kept by the usual bookkeeping, by fixed functions.
P* is proper. So there are a colour c_xi and a condition q* which forces it. Let K be a countable elementary submodel containing P*, x_d, q*. By fusion there is a K-generic condition q** <= q*, whose coordinates are functions of the trace before, such that **every** sequence, in any extension, which obeys q** at each coordinate is P*-generic over K, and so has colour c_xi. This stays true for stronger choices at each coordinate, in particular for smaller Sacks products and smaller sets A.
Let c(N,d) be a colour with c_xi = c(N,d) for uncountably many xi.

(f) *Conclusion.* Given M with collapse N, choose xi as in (d), larger if necessary, with c_xi = c(N,d). Define q along M cap kappa: at each coordinate the condition q** read through M, shrunk at M(D) as in the Claim; at steps (a), (c) the lower bound of the given filter. q is a condition below p, and forces the trace to obey q**. So q forces the colour c(N,d). QED

*The places to check first:* (c), that nothing in Phi_xi uses M; (d), the Claim; (e), that q** can be made stronger at each coordinate by names of the larger model V*[G] (a perfect subproduct in V*[G] of a perfect product of K[trace]-generics still consists of such generics; the same for infinite subsets of A).
*Remark.* The same proof allows Cohen steps in the blocks: a real which is Cohen over V*[G_i] is Cohen over each countable model K[trace] inside it.

**End of 9: 04:10:01.**

## 10. The row 2B, Q, no Souslin tree: attempts, no proof

**Start 04:10:01.** One needs steps coding each subset A of a fixed uncountable set, with the Laver property, which strongly preserve long points.
(q1) *Creature coding (Forcing/MeasuredQSet).* The gap of section 7 remains. I tried an argument like Theorem P0 (call a clopen c free if it can be hit without fixing a value of the coded points outside N). In Q_T, countably many nodes of T^d describe all nodes outside T^d, so a finite set F_m controls almost everything.
Here the coded points outside N have no such finite description at a step: an extension fixing the values on a long interval of levels excludes, at each of these levels, a whole cone of 2^omega. **The argument stops there.** Strong preservation is neither proved nor refuted.
(q2) *Coding with M(D).* Let (E_z : z < omega1) be independent. If D contains E_z for z in A and the complement of E_z for z not in A, then A = {z : m is almost inside E_z}, and by Lemma 7 nothing more is needed if D is Ramsey with (\*). So this row follows from:
 **(R)** *for each A in V_mu the filter generated by these sets extends, in a suitable model before the step M(D_mu), to a Ramsey ultrafilter with (\*).*
With a dominating real at each of omega1 steps I expect the P-point part (sketch, not checked: finite families of functions which realise all patterns on k points off a small exceptional set). *Stops at the Q-point part:* choosing one element from each given finite piece, so that every finite part of A is still realised infinitely often, asks for a guessing real, and the Laver property limits these. (R) is not refuted.

## 11. Cohen reals and codings in the blocks (question 2)

**Lemma 28 (PROVED HERE, no second reader).** (i) Every countable poset strongly preserves every long x.
(ii) Let F be a filter on omega containing the cofinite sets such that each F-positive set has an infinite subset almost contained in all members of F. Then L(F) (Laver forcing with F, as in property-I-2.md 3.5) strongly preserves every long x.
*Proof.* (i) If Q is in M and countable, all its conditions are in M and are generic for M. By the paragraph on hits in 7b, each has an extension forcing a given hit.
(ii) L(F) is sigma-centred, so each condition is generic for M. Let T0 in M force x in cl(A), and suppose T <= T0 with stem t forces that no point of A outside the cell of x|delta is in a_delta.
Let A' be the set of z different from x such that for no clopen c containing z some tree with stem t forces A cap c empty; A' is in M.
*Claim: x is in cl(A').* Let G be finite and A_G = A minus w_G. For s in T0 above t let K_s be the set of z such that for no clopen c containing z a tree with stem s forces A_G cap c empty. By compactness, and since finitely many trees with stem s have a common extension with stem s, K_s is nonempty; it is closed and misses w_G. Members of K_t different from x are in A'. Suppose K_t = {x}.
 *If K_s = {x}, then K_{s^j} = {x} for F-many j.* Otherwise the set J of the other j (with s^j in T0) is F-positive. Choose y_j in K_{s^j} different from x, and an infinite D in J almost contained in all members of F. By Good(M,x), elementarity and Lemma 3 no sequence of points different from x converges to x, so for some neighbourhood U of x the set D' = {j in D : y_j not in U} is infinite.
 Let z be an accumulation point of (y_j : j in D') along an ultrafilter containing D' and the cofinite sets; z is not x. If c contains z and T' with stem s forces A_G cap c empty, then for some j in D' we have y_j in c and s^j in T', and the part of T' at s^j contradicts y_j in K_{s^j}. So z is in K_s, a contradiction.
 So some T* <= T0 with stem t has K_s = {x} for all its nodes s above t. Some T' <= T*, with stem s, forces for one gamma a point of A_G into w_gamma. But w_gamma is compact and does not contain x, so finitely many trees with stem s have an extension with stem s forcing A_G cap w_gamma empty. Contradiction. This proves the claim.
Good(M,x) gives z in A' cap a_delta outside the cell and a clopen c containing z, inside a_delta minus the cell. T forces A cap c empty. Contradiction. QED

**Theorem 29 (PROVED HERE from the sealed iteration, no second reader).** *From an inaccessible cardinal there is a model of b = s = cov(M) = c = 2^{aleph1} = aleph2, t = aleph1, with an uncountable Q-set and no Souslin tree, in which I fails.*
*Proof.* Take distinct branches r_z (z < omega1) of 2^{<omega} in V, b_z the set of initial parts of r_z. Add to each block, after Q_T, a Cohen step and the avoiding poset L(F_A) for one A inside omega1, A listed by bookkeeping of length kappa. (By the kappa-c.c. each subset of omega1 of the last model is in some V_mu, and V_mu has fewer than kappa of them.)
F_A has the property in Lemma 28(ii), and the range of its generic real shows that {r_z : z in A} is relatively F_sigma (both proved in property-I-2.md 3.5). Lemma 28 and Lemma 6 of 7b keep all long points good. The proof of Theorem C is otherwise unchanged: Lemma 16 concerns only the real m_mu and the steps before the sealing; no new branch appears after Q_T.
Cohen reals appear cofinally, so cov(M) = aleph2. Proposition 25 uses only the sealing, so there is no Souslin tree. t = aleph1 as X_Gamma refutes I (property-I-2.md, remark at the end of 3.4). QED
Without the coding the same steps give cell 1, plain, no tree (section 9, last remark), which was known.

**Which cells the Cohen steps reach.** Only cell 1. The sealing and the reals m_mu dominate, so b = aleph2: cell 3 is not reached. The sealing gives 2^{aleph1} = c (Prop. 26(ii)), so cell 1, power, no tree is not reached. Cell 5 of the table has s = aleph1 and not CH, so I is already false there (property-I-7.md, section 5).

**Rows with s > aleph1 in which I is not refuted, after sections 9 and 11** (computed from the yaml files at level `paper`, my values-I.yaml included; T = Souslin tree, S = none):

| Cell | Rows left | Number | What stops |
|---|---|--:|---|
| 1 | power S | 1 | sealing forces 2^{aleph1} = c |
| 2 | Q, plain, power, each T and S | 6 | with M(D) and the Laver property afterwards Borel's conjecture holds (Prop. 24) |
| 2B | Q T, Q S, plain T, power T, power S | 5 | sealing kills trees and forces 2^{aleph1} = c; Q S: section 10 |
| 3 | Q T, Q S, plain S, power S | 4 | b = aleph1, section 12 |
| 4 | all | 6 | b = aleph1, sections 8, 12 |

## 12. b = aleph1 (cells 3 and 4): one step further

Cells 3 and 4 need an unsplit real without a dominating real, so M(D) with D not Ramsey (cell 3; by Lemma 13 it adds Cohen reals), or another poset (cell 4). Lemma 7 of 7b used that D is Ramsey. That can be avoided:

**Lemma 30 (PROVED HERE, no second reader).** Let D be a nonprincipal ultrafilter. Call a set S of finite subsets of omega *positive* if each B in D contains a member of S above each n. Suppose
 (\*\*) *for each long x, each positive S and all y_s different from x (s in S), some neighbourhood U of x makes {s in S : y_s not in U} positive.*
Then M(D) strongly preserves every long x.
*Proof.* As for Lemma 28(ii), with K_t defined by the conditions (t,B). It has to be shown that K_t is not {x}. Suppose it is, and let S be the set of finite s above t such that K_{t u s} contains some y_s different from x. S is positive: below (t,B) some (t u s,B') forces a point of A_G into some w_gamma, and then K_{t u s} meets w_gamma by compactness.
Take U clopen from (\*\*). Since K_t = {x}, compactness of X minus U gives (t,B) forcing A_G inside U. Some s inside B in S has y_s outside U, and (t u s, B minus (max s + 1)) forces A_G inside U, against y_s in K_{t u s}. QED

*What is missing for cell 3:* an ultrafilter D with (\*\*) such that M(D) keeps an unbounded family of size aleph1. I tried the construction of Lemma 8 of property-I-2.md. It makes D_delta choose, among the j, those with y_j in a_delta. For finite sets s one would need D_delta such that all s in S inside D_delta have y_s in a_delta; this is a Ramsey property of D_delta,
which M(D) without dominating reals cannot have for all S. Or one keeps "{s : y_s in a_delta} is positive" as a promise for all later steps; then I do not know how to decide a set Y without breaking one of countably many promises. **This is the exact gap for the row 3, Q T** (there no sealing is needed: finite supports, as in Theorem A_Q). The rows S of cell 3 need a sealing without dominating reals as well.
*For cell 4* nothing new: M(D) is excluded (Corollary 14 of 7b), and both gaps of section 8 remain.

**End of 10-12: 04:14:30.** Times: section 9 about 5 minutes; sections 10, 11, 12 together about 4.5 minutes, not stamped one by one as asked. **The 30-minute standard is not met for 2B Q, cell 3 or cell 4.**

## 13. Corrections to earlier sections of this file

* Section 7, "Q-sets: not decided", and "at least one of the two rows": replaced by Proposition 27, once it has a second reader.
* The repairs of Propositions 24 and 25 in property-I-check-7c.md (items 1 to 3) are right and needed.
* values-I.yaml: two entries added, `sealed-laver-property-plain` and `sealed-cohen-qset`, both `checked: false`. The table tool then shows no conflict and 22 rows with s > aleph1 without a value of I.

## 14. Repair of Proposition 27 (from property-I-check-7d.md, R1-R3; second reading by me)

**Two steps of section 9 are wrong as written.** (d)/(f): one ordinal xi for all blocks is chosen after q, but q depends on xi. (c): a node t of type 2 can have one uncontrolled step, for which no node of T^d can stand in. The Claim in (d) is correct but no longer used. The proof is to be read with these replacements:
* **R1, instead of the thinning in (c).** For an uncountable set Z of k-tuples in N there is an uncountable Z' inside Z in N such that each nonconstant coordinate i has (1) countably many values v^a(u_i), u in Z', for every a, or (2) some a_i with u -> v^{a_i}(u_i) injective on Z'.
 When Z is activated, first pass to the members with a margin and thin them so; then extend the domain to contain T^{a_i} and T^{d(Z')} and the constant nodes, and add the promise for Z'. In case (2) all but countably many u have their part inside T^d already in T^{a_i}, so nothing changes at u_i later. In case (1) u_i is of type 1, and g_{u_i} <= h + n for some n.
* **R2, instead of B_xi.** Each block has one more parameter, an increasing x in omega^omega. Phi(trace,x) takes up each promise at infinitely many numbers j; from the j-th activation on, F contains the nodes with number at most h(m') + x(j). What happens before the j-th activation uses x|j only. The result is generic over N[trace] for every x.
 For M, a suitable x is found in the model after M(D) by recursion, with values in any given infinite set and any given finite initial part: x(j) is at least the number n_j of an uncountable W_j inside the j-th thinned set.
* **R3, instead of (e), (f).** In P\* the real x is added by Mathias forcing. q\*, c(N,d) and the system q\*\* are fixed before M. For M, q is defined coordinate by coordinate, x being a name as in R2 inside the set (stem, A) which q\*\* gives at this coordinate.

*Second reading: R1, R2, R3 are CORRECT.* What I tried to break:
(i) *R1 (2).* If s < u_i is in T^d and not in T^{a_i}, then v^{a_i}(u_i) <= s is in T^d, as T^d is closed under restriction; this happens for countably many u only, by injectivity. Correct. The new promise is a condition because Z' consists of tuples with a margin and the domain has been extended beyond d(Z').
(ii) *R1 (1).* The countable sets of values are in N, hence inside M, so g_{u_i} is defined on all of d and lies in W0 (u_i is a node of T); n is constant on an uncountable set, for all coordinates together.
(iii) *R2, circularity.* n_j depends on the j-th thinned set, on the final sets W_{j'} (j' < j) and on the finite set of new nodes to be avoided, which is listed from the W_{j'}, j' < j. All are fixed by x|j. Correct. The finitely many j below the length of the stem are harmless as each promise returns.
(iv) *R2: is x allowed to be a non-generic real for M?* x is not part of G; it only selects one of the filters. Later coordinates of q\*\* depend on x, which is a name in the iteration at that point. Correct.
(v) *R3: absoluteness.* The statements concern a countable K and codes, and are at most Pi^1_2. Correct. At limits the conditions of K are chosen by functions of the trace, so an obeying trace meets the dense sets of K.
**So Proposition 27 holds, with two readers for the repaired proof.**

This file was written by Claude (Anthropic's AI model).
