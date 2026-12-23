# Property I, eighth part: the 22 remaining rows

23 December 2026. Labels as in BRIEF.md. Continues property-I-7b.md (7b), property-I-7c.md (7c), property-I-2.md (I-2). Notation X_Gamma, long points, a_delta, w_F, n_sigma as there. T / S = with / without a Souslin tree.

## 1. Approach (a): cell 3, Q-set, Souslin tree

The hypothesis (\*\*) of 7c, Lemma 30, is not used in that form. The right notion speaks of finite *sets* of points and allows finite tuples of coded reals as labels.

**Setting.** V = L (used: diamond, GCH). Let (r_z : z < omega1) be different elements of 2^omega in V, and E_z (z < omega1) the independent family of subsets of a countable set (identified with omega) given by: phi in E_z iff phi(r_z|j) = 1, for phi : 2^j -> 2, j < omega.
E_z cap N is determined by a finite part of r_z. A *label* is a finite sequence a of ordinals below omega1; r_a is the sequence of the r_z. Write u < r_a if u is a sequence of finite initial parts.

**Definition.** Let x be long. A family B of finite sets Y of points different from x *clusters* at x if for each finite H some Y in B misses w_H. For a set B^ of pairs (u,Y) let B^(a) = {Y : (u,Y) in B^ for some u < r_a}.
**Good+(M,x)**, for M countable elementary containing x, Gamma, the r_z, and delta = M cap omega1: for each B^ in M and **each** label a (in M or not) such that B^(a) clusters at x, some Y in B^(a) is contained in a_delta.
Also for the point "infinity" of omega with a sequence of reals c_delta (delta < omega1): the Y are finite subsets of omega, w_H is replaced by finite initial parts, and a_delta by {n : c_delta(n) = 0}. All statements below include this case.
*Remarks.* (1) Good+ implies Good of 7b, so no sequence in M converges to x (7b, Lemma 3). (2) If Good+(M,infinity) holds and h in omega^omega is in M, then c_delta is 0 on [N,h(N)) for infinitely many N. So if this happens for each h of the last model with some delta, then **b = aleph1**.
(3) In B^(a) one may take Y in M: given H inside delta and (u,Y) in B^, u is in M, so by elementarity there is (u,Y') in B^ cap M with Y' missing w_H.

**Lemma 31, entry (PROVED HERE).** Let P_mu be a finite-support ccc iteration over V, cf(mu) = omega1, x in V_mu long for Gamma_mu with entry stages cofinal in mu, each g_sigma Cohen over a model containing sigma and all stages before the entry of sigma. If M0 in V is countable elementary containing the names, then Good+(M0[G_mu],x).
*Proof.* As 7b, Lemma 4: sigma = x|delta and the traces below delta of all Y in M = M0[G_mu] are in V_mu', mu' = sup(M0 cap mu); so are the r_z. Let i = s_x(delta), B^ in M and a a label with B^(a) clustering. Given a finite condition for g_sigma with domain inside N, let H = e_delta[N]; by (3) there is Y in B^(a) cap M missing w_H, so n_sigma(y) >= N for all y in Y (each y in Y lies in some w_gamma with gamma < delta, by elementarity).
Y is finite, so some extension of the condition is 1-i on the finite set {n_sigma(y) : y in Y}. (s_x(delta) is in V_mu; the condition can decide it at the end: both values occur by genericity.) So Y is inside a_delta. QED
The same holds for infinity if the c_delta are Cohen reals added first and M0 is in V.

**Lemma 32 (PROVED HERE).** Say that a ccc Q in M *keeps* Good+(M,x) if every condition forces Good+(M[G],x). (i) Countable posets keep it. (ii) If P is a finite-support ccc iteration of limit length lambda in M, and P_alpha keeps Good+(M,x) for all alpha in M cap lambda, so does P_lambda.
*Proof.* Let B^ in M be a name, Q the poset (in (ii) the quotient after some alpha' in M). Let B^\* be the set of (u,Y), x not in Y, such that for each clopen c containing Y some condition forces that (u,Y') is in B^ for some Y' inside c. If some condition p forces that B^(a) clusters, B^\*(a) clusters:
given H, some p' <= p forces (u,Y') in B^, u < r_a, Y' missing w_H, Y' inside w_E, Y' having n elements; if no n-tuple of w_E minus w_H were in B^\* with u, finitely many boxes avoided by all conditions would cover (w_E minus w_H)^n. So Good+ gives (u,Y) in B^\*(a), Y inside a_delta, a clopen c in M with Y inside c inside a_delta, and a condition q in M which forces a member of B^(a) inside c.
(i) Apply this to the conditions below p, as every p is in M. (ii) Let p in P_lambda; choose alpha' in M cap lambda above supp(p) cap M, and G_{alpha'} containing p|alpha'. Apply the argument in M[G_{alpha'}]. q has support in M, p has none in M above alpha', so q and p are compatible. QED

**Requirements.** Fix A inside omega1, and let E_b^A (b a label) be the intersection of the E_z, z in b cap A, and the complements of the E_z, z in b minus A. A *requirement* is a set S of finite subsets of omega. A set R of requirements is *consistent* if for all b, all finite r inside R and all k:
each partition of E_b^A minus k into k pieces has a piece that contains a member of each S in r. By compactness this is seen on a finite part of omega, with finitely many members of each S. If R is consistent, there is an ultrafilter D containing all E_b^A in which all S in R are *positive* (each member of D contains a member of S above each k). Conversely the positive sets of such a D are consistent.
The empty set is consistent as the family is independent.

**Lemma 33, the ultrafilter (PROVED HERE).** Let P be the iteration described below and nu a stage with an ultrafilter. *Let M0 in V be one of the models guessed at delta = M0 cap omega1 (below), with nu in M0, x in V_mu, mu <= nu, and Good+(M0[G_nu],x), and let the coin c_mu(delta) be 1 - s_x(delta). Then M(D_nu) keeps Good+(M0[G_nu],x).*
*Construction.* In V fix for each nu < omega2 an enumeration of (a dense set of size aleph1 of) P_nu by omega1 and a bijection of nu with omega1. Diamond in V gives for each delta a countable transitive structure N_delta with a distinguished name for a long point, its birth stage, and so on, such that for each continuous chain of countable elementary submodels M_delta containing a given name x, N_delta is the collapse of (M_delta,x) for stationarily many delta: *M_delta is guessed at delta*.
In V_nu one can compute from N_delta, for club many delta, the ordinal corresponding to nu, the filter G_nu cap M_delta seen in N_delta, the stage mu, and so the model N_delta[G], which is M_delta[G_nu] up to isomorphism if the guess is right.
Build consistent sets R_delta of requirements, increasing and continuous. *Step delta.* An f^ is a function H -> f^_H, H finite inside omega1, f^_H a set of triples (u,s,Y), s a finite subset of omega, Y a finite set of points different from x that misses w_H. Put S(f^,H,a) = {s : (u,s,Y) in f^_H for some u < r_a and Y}.
Let Phi be a maximal set of pairs (f^,a), f^ in M = M_delta[G_nu], a any label, such that R_delta together with all S(f^,H,a), H inside delta, (f^,a) in Phi, is consistent. For e in 2 let S_e(f^,a) be the set of the s for which there are H inside delta and (u,s,Y) in f^_H cap M, u < r_a, with g_sigma(n_sigma(y)) = e for all y in Y, sigma = x|delta.
Let R'_e be R_delta with all S(f^,H,a) and all S_e(f^,a), (f^,a) in Phi. If exactly one R'_e is consistent, take it as R_{delta+1}; if both are, take e = c_mu(delta), the coin, a Cohen bit added at stage mu; if none, R_{delta+1} = R_delta. (For infinity: only e = 0, no coin.) D_nu is an ultrafilter for the union of the R_delta, chosen by a fixed well-order.
*Proof.* Claim 1: *R'_e is consistent for e = 1 - s_x(delta).* Let b, k and finite parts of R_delta and of Phi be given. The requirements in R_delta come from steps below delta; each is given by a set in M and a label. Let a be the sequence of all labels occurring, including b with the pattern of A on it.
Let B^ be the set of (u,Y) such that for some finite Z, consisting of a finite set Z_j of triples from f^j_{H_j} for each of the given (f^j,a_j), Y is the union of the sets of points in Z, and u is so long that it decides that the triples and the requirements in R_delta apply and what the E_z are on a finite interval [k,n), and shows: each partition of E_b^A cap [k,n) into k pieces has a piece that contains members of all the given old requirements and of each Z_j.
B^ is in M: the old requirements depend on their labels through finite parts of the reals only. B^(a) clusters: given H, use f^j_H for all j; the sets S(f^j,H,a_j) are consistent with R_delta by the choice of Phi (for H not inside delta by elementarity, as the statement for fixed u is one about M). So Good+ gives Y in B^(a), Y inside a_delta, that is, g_sigma(n_sigma(y)) = e on Y. This is what is needed for b, k. QED(1)
(The finitely many given requirements S(f^,H1,a) without colour are treated like old ones: they too come from sets in M and labels.)
So with the given coin the requirements S_e(f^,a), whose points lie in a_delta, are in R_{delta+1}, for all (f^,a) in Phi.
Claim 2: *if f^ in M and all S(f^,H,a) are positive for D_nu, then S_e(f^,a) is positive.* D_nu shows that R_{delta+1} with all S(f^,H,a) is consistent, so (f^,a) is in Phi by maximality.
*Now M(D_nu).* It is ccc, so all conditions are generic for M. Let B^ be a name in M, and let (t,B) force that B^(a) clusters. Let f^_H be the set of the (u,s,Y), Y missing w_H, x not in Y, such that for each clopen c containing Y no (t u s,B') forces that no (u,Y') in B^ has Y' inside c. f^ is in M.
S(f^,H,a) is positive: given B1 in D_nu, some (t u s,B') <= (t, B cap B1) forces (u,Y') in B^, u < r_a, Y' missing w_H; compactness gives Y as in Lemma 32. By Claim 2 there are s inside B and (u,s,Y) in some f^_H, u < r_a, Y inside a_delta. Take c clopen, Y inside c inside a_delta. (t u s, B minus (max s + 1)) does not force that no member of B^(a) is inside c. So some extension of (t,B) forces a member inside a_delta. QED

**Theorem 34 (PROVED HERE, no second reader).** *There is a generic extension of L with s = cov(M) = c = 2^{aleph1} = aleph2, b = aleph1, t = aleph1, an uncountable Q-set and a Souslin tree, in which I fails.* This is the row **cell 3, Q, T**. No large cardinal is used.
*Proof.* Finite supports, length omega2. First aleph1 Cohen reals c_delta. Block nu: a Cohen real g for the nodes entering at this stage (as in I-2, 3.1), aleph1 Cohen reals, the coins c_nu(delta), then M(D_nu) for A_nu; the A_nu list all subsets of omega1 of all V_nu. All posets are sigma-centred.
*Cardinals:* as in I-2, 3.4; CH holds at the intermediate stages. s = aleph2, as the generic set m_nu is almost inside a member of each pair of D_nu. cov(M) = aleph2.
*Q-set:* m_nu is almost inside E_z for z in A_nu and almost disjoint from E_z otherwise. So {r_z : z in A_nu} is relatively F_sigma (and G_delta) in {r_z : z < omega1}.
*Souslin tree:* sigma-centred posets keep one of L.
*Long points:* new ones appear only at stages mu of cofinality omega1, with cofinal entry stages (I-2, Lemmas 6, 7). Given such x in V_mu, a set Y of the last model and a condition p, take a chain of models containing names for these and p, and delta with M_delta guessed. Good+(M_delta[G_mu],x) by Lemma 31. Extend p|mu to decide s_x(delta) and add the coin c_mu(delta) = 1 - s_x(delta); its coordinate is not in M_delta, so p says nothing about it.
By Lemmas 32 and 33 Good+(M_delta[G_alpha],x) holds for all alpha in M_delta, mu <= alpha <= omega2: **all later stages nu use the same guess and the same coin**, so only one bit has to be fixed. So no sequence of the last model converges to x. X_Gamma refutes I as in I-2, 3.4.
*b:* the same for infinity, starting with stage 0, where Good+ is Lemma 31; no coin is needed. By remark (2) b = aleph1. t <= b. QED

*Places to check first.* (1) The coin: at a stage nu the birth stage mu is read off from the guess. (2) Maximality of Phi in Claim 2. (3) B^ in M in Claim 1, though the labels are not in M. (4) R_delta may contain requirements promised for wrong guesses; they are still given by sets in M, since the sequence (R_xi : xi < delta) is defined from D_nu's construction, which is in M; the sets Phi at earlier steps are uncountable, but only finitely many labels are used at a time.

**Cell 3 without a Souslin tree (Q S, plain S), attempt.** One adds at some stages the poset of finite specialising functions of a Souslin tree. Its finite powers, and those of the whole iteration, are ccc (Aronszajn trees, by induction on the length for all finite powers), so no new branch appears in the trees Gamma_mu; this part works.
*It stops at Lemma 32 for this poset:* a condition p outside M has nodes t_1..t_n above level delta. The hits found in M are compatible with uncountably many conditions of the type of p, but the finite part of the hit in M may take, at a node below t_j, the value p(t_j). The restrictions of t_j below delta are in M one by one, but the branch is not. The branch would have to be a label for Good+; at the entry of x only labels in V_mu' are covered, and the tree may be a later one.

**Times of (a):** start 04:15:59, end of thought and writing 04:22:34.

## 2. Approach (b): rows with a Souslin tree (2B plain T, Q T, power T; cell 2)

Proposition 26(i) of 7c says that sealing all Gamma_mu kills all Souslin trees. It must be read as: sealing *by a function in the model*. A function which is only a T-name does not do this.

**Proposition 35, sealing by T-names (PROVED HERE).** Let T be a Souslin tree in W, Gamma in W a tree of height omega1. Suppose that in an extension W1 of W, in which T is Souslin, there is a T-name f such that T forces: f is a strictly increasing function to the reals on Gamma minus disjoint segments of its uncountable branches in W[b], b the generic branch.
Then in no further extension W' in which T is Souslin has Gamma a new uncountable branch.
*Proof.* Let x be a branch in W', and b generic for T over W'. omega1 is preserved in W'[b], and f_b is there, so x meets one of the removed segments uncountably often (a strictly increasing real function has no uncountable chain in its domain), and so x is in W[b]. By the product lemma for (W'/W) x T, W' cap W[b] = W. So x is in W. QED
Also needed: *Gamma_mu has at most aleph1 branches in W[b]*. This holds with the block of 7b, 8.1: let V1 be the model after step (2). The poset of step (3) is sigma-closed in V1[b] too, since T adds no countable sequences; the levels of Gamma_mu have size less than c, so it adds no branch over V1[b] (Lemma 17); and it collapses (2^{aleph1})^{V1[b]} = (2^{aleph1})^{V1}. PROVED HERE.

**The poset Q^T (outline, NOT a complete proof).** Conditions: T-names, decided at a countable level of T, of conditions of the sealing poset Q of W[b], with one domain index d for all branches; q <= p if T forces it. One needs: proper, no new reals, keeps T, strongly preserves long x of W.
 * *Control.* In (k4) use pairs (t',v), t' in T_delta, v a node of Gamma^delta, in place of nodes v; there are countably many, and a real dominating the model of Gamma and T gives the finite sets F_m.
 * *Promises* are sets Z of tuples ((t_i,v_i))_i with uncountably many members controlled along t_i. They live in W and not in W[b], because in (k3) one index has to serve several branches at the same time. The proof of (k3) by adding the counterexamples as a promise is unchanged.
 * *Keeping T.* For a name of a maximal antichain, t in T_delta and p_m in N one needs p' <= p_m in N, controlled on F_m, and s < t such that p' forces s into (the upward closure of) the antichain. If this fails for uncountably many t^a, these are dense above some r in T. Add the promise that T_r forces "uncountably many a with t^a in b are controlled". Then p' below the new condition, with s >= r, leaves a controlled t^a above s with a large index: contradiction.
 * *Lower bounds for this second kind of promise.* Let N be in N', delta' = N' cap omega1, with (delta_m) and h in N'. For s in T_{delta'} the number n such that uncountably many controlled a with t^a in b have exceptions at most n is a T-name in N', so s decides it. So there are countably many tasks (s,Z), each with finite data.
 * *Theorem P.* Its proof uses (k1)-(k4) and compactness of X in W, where x and X live. I expect it to go through with obstacles that are tuples of pairs (t,v). **Not written out: P1, P2, P0 with these tuples, and (k1) for both kinds of promises together.**
**If this is completed** (and with Miyamoto's theorem on countable supports, PUBLISHED, not read; Sacks products, sigma-closed and sigma-centred steps keep T), one gets b = s = c = aleph2, cov(M) = aleph1 with a Souslin tree and not I. Borel's conjecture holds by Proposition 24, which does not use the sealing. So I would fail in 2B plain T or 2B Q T.
Proposition 27 (no Q-set) does not carry over at once: the tasks (s,Z), s in T_{delta'}, are not given by the collapse of M.
*Power rows* are not reached: at most aleph1 branches in W[b] for all subtrees of size aleph1 again gives 2^{aleph1} = c (Prop. 26(ii)).

**Times of (b):** start 04:22:34, end 04:24:20.

## 3. Approach (c): power rows (cell 1 S; cells 2, 2B, 4 T and S; cell 3 S)

(c1) *Raising 2^{aleph1} at the end* by countable partial functions of the last model: these collapse c to aleph1, so CH holds in the end. Useless.
(c2) *Over the ground (PROVED HERE: impossible with sealing).* Let V satisfy CH, H be generic for the countable partial functions Fn(lambda x omega1, 2, aleph1) of V, and G for an iteration P in V which seals the tree 2^{<omega1} of V in the sense of 7b (a function f as in Proposition 35, or without T). Then omega1 is collapsed in V[G][H].
*Proof.* H gives a new subset of omega1 all of whose countable initial parts are in V, that is a new uncountable branch of that tree. After the sealing there is none in any extension preserving omega1. QED
Moreover sealing gives 2^{aleph1} = c inside the model (7c, Prop. 26(ii)). **So in power rows some tree Gamma_mu gets new branches at late stages, and their goodness (statement (F) of 7b) has to be proved.** For finite-support iterations of sigma-centred posets there are no such branches at late stages; that is why cells 1 T and 3 T are reached.
(c3) *Finite supports for cells 1 and 3, S.* The trick of property-I-7.md, section 8 raises 2^{aleph1}. But each Cohen real adds a Souslin tree, and there are 2^{aleph1} > c names of trees against c steps; the ccc product which specialises all trees of V_nu at once has 2^{aleph1} factors and adds that many reals. Same stop as in property-I-7.md, section 4.
(c4) *Countable supports with posets killing all trees of V_nu without new reals* (as in the library, for other rows). At limits of cofinality omega new branches of Gamma_mu appear (7b, Lemma 9), so (F) is needed. I tried to use the guessing with one coin of section 1 for such x: at x|delta = sigma the real g_sigma is in V_{mu+1}, and the choice of sigma among the nodes of V_mu may depend on later reals and on g_sigma. The coin has to be added after s_x(delta) is known, but g_sigma was fixed before. *Stops there.*

**Times of (c):** start 04:24:20, end 04:25:03.

## 4. Approach (d): cell 4 (b = cov(M) = aleph1)

Let Good-fin(M,x) be Good+ of section 1 without labels. It is the right notion here, since by remark (2) it gives b = aleph1. The next two lemmas show that it does not need Cohen reals.

**Lemma 36 (PROVED HERE).** *Miller forcing and Silver forcing strongly preserve Good-fin (as in 7b, with Good-fin in place of Good).*
*Proof.* By Lemma 32's first part (without labels), each condition in M that forces a name B to cluster has an extension in M that forces a member of B inside a_delta. Miller forcing: build a fusion below p in M; at each node of the n-th front, for each of its infinitely many successors, replace the part above by an extension in M which lies in the n-th dense set and forces the n-th hit (or forces that the n-th name does not cluster).
The fusion is a condition; every branch passes the n-th front, so it is generic for M and forces all hits. Silver forcing: as in 7b, Corollary 14, with these hits. QED
**Lemma 37, entry without Cohen reals (PROVED HERE).** *Let l be an increasing sequence in omega^omega such that the function "next element of l" is not dominated by V', and let e in 2^omega split all infinite sets of V'[l]. Let g be e(k) on [l_k,l_{k+1}). Then for each B in V' of finite subsets of omega containing members with arbitrarily large minimum, and each i, g is constantly i on some member of B.*
*Proof.* Let h(N) be least such that a member of B lies in [N,h(N)). For infinitely many k, h(l_k) <= l_{k+1}; these k form an infinite set in V'[l], and e takes the value i on it. QED
So with a Miller real followed by a Silver real in place of the Cohen real, Lemma 31 holds without labels, with the same proof.
**What remains for cell 4** (the two gaps of 7c, section 8, now with an exact target): (1) a proper poset adding a real unsplit by the old model, without Cohen reals, that strongly preserves Good-fin for the old long points. M(D) is excluded: with D Ramsey it dominates, and Good-fin fails; otherwise it adds Cohen reals.
Fusion posets with infinitely many nodes, as in Lemma 36, preserve Good-fin automatically, if every node of the tree can be treated inside M. For the creature posets of Blass-Shelah type (PUBLISHED, not read) a step has to serve finitely many stems at once with one creature of large norm, and the hits must lie inside the creature; this is the analogue of "Z is k-large" in Lemma 33, and I have not found the substitute for the guess.
(2) new branches at limits. The sealing poset needs a real dominating the tree's model at all but finitely many steps; Good-fin forbids it. So (F) or another sealing is needed, as in the power rows.

**Times of (d), section 5 included:** start 04:25:04, end 04:25:40.

## 5. The proof side: which implications to I are left

Hypotheses which **do not** imply I, by the models so far (no second reader for the starred ones):
s = c with a Souslin tree (Theorem A); s = c with 2^{aleph1} > c (Theorem A over a larger 2^{aleph1}); s = c with b = aleph1 (Theorem 34\*); s = c with cov(M) = aleph1 (sealed model); s = c with Borel's conjecture (the same). So a proof of I in one of the remaining rows must use one of these **pairs**:
 * cov(M) = aleph1 and b = aleph1 (cell 4); cov(M) = aleph1, b > aleph1 and an uncountable strong measure zero set (cell 2); cov(M) = aleph1 and a Souslin tree (2B); cov(M) = aleph1 and 2^{aleph1} > c (2B); Borel's conjecture and a Q-set (2B);
 * no Souslin tree and 2^{aleph1} > c (cells 1, 3); no Souslin tree and b = aleph1 (cell 3).
*Attempt.* Let X refute I. By Shapirovskii X has a closed subspace mapping irreducibly onto 2^{omega1}, and by s > aleph1 every sequence has a subsequence converging in each image of weight aleph1. The only step I know from there to a convergent sequence is to bound the number of splitting sets needed near one point by aleph1, and then use s > aleph1.
In all models above aleph1 many sets a_delta near x split each sequence, although s > aleph1: the splitting sets depend on x, and x on the sequence. b = aleph1, cov(M) = aleph1 or a Souslin tree do not enter this step anywhere, and I found no way to use them. **No positive result; no obstruction proved for the pairs either.**

## 6. State and log

| Rows | State after this file |
|---|---|
| cell 3, Q, T | not I: Theorem 34, one reader (me) |
| 2B, plain T or Q T (one of the two) | outline only: Q^T of section 2 has to be written out |
| all other rows (19) | nothing |

So 21 of the 22 rows remain without a value. Recorded time: (a) 04:15:59-04:22:34; (b) 04:22:34-04:24:20; (c) 04:24:20-04:25:03; (d) and the proof side together 04:25:04-04:25:40. **The standard of 30 minutes on each side is not met for any remaining row**, and the proof side got well under a minute. None of them can be listed as open on this basis.
The statement in 7c, Prop. 26(i), "no Souslin tree can be kept", holds for sealing functions in the model; section 2 shows how T-names avoid it.

This file was written by Claude (Anthropic's AI model).
