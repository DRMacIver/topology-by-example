# Referee report on the changed iteration for Theorem A (property-I-lean-notebook.md, "Plan for stages 3, 4")

Material: the notebook, property-I-2.md (sections 2, 3), property-I-check.md, property-I-check-2.md (sections 5, 6), and the Lean files Basic, Traces, Branches
(Theorems/IndependentSplitting), Universe, and Forcing/IndependentSplitting/Internal. All proofs below are on paper; nothing here was checked in Lean.
V_a is the model before stage a. "Limit" includes 0, as in the notebook.

## 1. Verdicts

| Step | Verdict |
|---|---|
| **Lemma 7, first case, with one real c_a for all nodes with rho = a** | **FALSE** (section 2: the resulting space can contain a convergent sequence). Repair: one real for each length, g_sigma = c_a^{abs(sigma)}. These are omega1 of the coordinates of Fn(omega1,2) which the stage adds anyway |
| The iteration exactly as written in the notebook | **FALSE** as a general claim (it fails for a suitable enumeration e; the plan puts no condition on e) |
| **The iteration with the repair** | **CORRECT AFTER REPAIR**; full proof in section 3 |
| Lemma 7, second case (cofinality omega1) | **CORRECT**, also with one real for each stage. rho(x restricted to gamma) is now only nondecreasing, which is enough |
| Split into the two cases by Lemma 6 | **CORRECT**; one point to add: if the supremum of the rho's is below a, it lies in E, and x is a new branch over that model |
| Lemma 4, Lemma 5 (Cohen step, limits) | **CORRECT**; shorter in terms of traces |
| Lemma 6 | **CORRECT**; needed only for tails of length < omega2, and one argument covers all limit stages (3.3) |
| Lemma 8 for x in V_a only | **CORRECT AFTER REPAIR**: with the repaired data the order inside block delta must be: c^delta, then d, then the coin. Diamond is then needed in V_a only |
| Lemmas 9, 9', Corollary | **CORRECT**; the Corollary has a direct proof with traces, without convergence |
| Limit stages; nodes first appearing at limits of cofinality omega or omega1 | **CORRECT** (section 4) |
| Every node of the last model is treated, by a real generic over a model containing the node | **CORRECT** (section 4) |
| Stationary sets that appear later | **CORRECT** (section 4) |
| s = b = cov(M) = c = aleph2 | **CORRECT** |
| Rows power/tree, plain/tree, Q-set/tree | **CORRECT**. Hechler stages are not needed for the cardinals; they only fill the stages b+2 in the first two rows |
| Internal form: trace built by greedy recursion | **CORRECT**, but a limit along an ultrafilter of the model is shorter (3.1, T3) |
| Iterand L(D_a) as a name with a first-order property, as in the library | **GAP** in the plan (not a mathematical one): the property needs the data of the nodes of V_a as a parameter that depends on the generic filter. The library's `FSBook.Always` and `AlwaysPrikry` allow only parameters of the ground model. Repair in section 5 |
| "Simplification" | **Yes**, with the repair (section 5) |

## 2. One real for each stage is not enough

**Where the refereed proof breaks.** There each delta has its own real, so a condition q met later has nothing to say about the real of delta if delta is above the support of q. With one real c for all delta, a condition q extending p has fixed c
on [0,N') with N' > |p|. The set F was read off from p. A trace whose first number at delta lies in [|p|,N') is then on the side fixed by q, for all delta at once. Making F larger does not help, since F must be chosen before q.

**Counterexample.** Take the injections i_gamma : gamma -> omega as follows: i_gamma(k) = k for finite gamma; for infinite gamma, i_gamma(k) = 2k for k < omega, and i_gamma is any injection of [omega,gamma) into the odd numbers.
(With bijections in place of injections: use 2k for even k only, and even k below. `NodeSystem` and `IsIndexing` allow injections.) Let x = (s,r) with s = r = 0. All its nodes are in V_0, so rho = 0 and g = c = c_0 at all of them, and h(gamma) = {n : c(n) = 1}.
By genericity there are infinitely many k < omega with c(k) = c(2k) = 0. For such k the set W = {k} hits no gamma: for gamma > k the least number of an element of W below gamma is k or 2k. So {k} is a trace.
Given a finite F, take such a k outside F: the trace {k} contains k, misses F and hits nothing. So cov(F,S) fails for every S, and ScP_x fails in V_1 and, by absoluteness, in all later models.
In the space: the points y_k = (0, characteristic function of {k}) have trace {k}, so they lie in w_gamma for gamma = k only, and they converge to x. The space has a nontrivial convergent sequence, and the node system does not witness IS. QED

(A small finite script agrees with the computation of the hits.) No later stage can mend this, since the data at the nodes of x are never changed. I did not look for an enumeration e for which one real per stage would do; the repair is free.

**Repair.** At stage a let the generic function be read as (c_a^gamma, d_a^gamma, t_a^gamma), gamma < omega1: a data real, a real for the construction of D_a, and a coin. Put g_sigma = c_{rho(sigma)}^{gamma}, gamma the length of sigma. Different nodes of the same length and the same rho share a real; this does no harm, since Lemma 7 is about one branch.

## 3. The complete proof

### 3.1 Traces (ZFC)
Fix injections i_gamma : gamma -> omega (gamma < omega1), and h : omega1 -> P(omega). W, a subset of omega1, *hits* gamma if W has an element below gamma and the least i_gamma-number of such elements is in h(gamma). A *trace* is a W that contains every gamma it hits. For F, T in omega1:
**cov(F,T,beta)**: each trace containing beta meets F or hits a member of T. **cov(F,S)**: for every beta there is a finite T in S with cov(F,T,beta). **ScP(h)**: for every stationary S there is a finite F with cov(F,S).
* **T1.** (Lean) cov(F,T,beta) has a finite certificate, so it is absolute; a finite T in S exists as soon as cov(F,S,beta) holds.
* **T2.** (Lean) If U is an ultrafilter on I and W_j (j in I) are traces, then W = {gamma : gamma in W_j for U-most j} is a trace, and if W hits gamma then U-most W_j hit gamma.
* **T3.** If cov(F,S) fails, there is a nonempty trace that misses F and hits no member of S. *Proof.* Let beta be such that no finite T works, W_T a trace containing beta, missing F and hitting no member of T. Take an ultrafilter U on the finite subsets of S containing all {T : gamma in T}, and the limit W of the W_T.
  beta is in W, W misses F. If W hit some gamma in S, then U-most W_T with gamma in T would hit gamma. QED
  (Inside a transitive model M: take U in M and T |-> W_T in M. The limit is in M, and T2 can be applied outside to any ultrafilter extending U, which gives the same limit.)
* **T4 (Lemma 2).** Assume ScP(h), and let W_j (j in D, D infinite) be nonempty traces. Then some b lies in W_j for infinitely many j in D. *Proof.* Otherwise E_gamma = {j in D : W_j hits gamma} is finite for all gamma, because a trace contains what it hits. E_gamma = E for gamma in a stationary S. Take F with cov(F,S).
  Each j in D is in E or in one of the finite sets {j : b in W_j}, b in F. Contradiction. QED
* **T5 (Lemma 4).** Assume ScP(h) and S stationary. There is one finite F with cov(F, S minus gamma) for all gamma. *Proof.* Let cov(F0,S). For limit gamma let cov(F_gamma, S minus gamma), and let G_gamma in S be finite such that every trace meeting F_gamma meets F0 or hits a member of G_gamma.
  On a stationary set G_gamma cap gamma = G. Put F = F0 u G. For such gamma a trace containing beta meets F_gamma or hits a member of S minus gamma. In the first case it meets F0, or hits a member of G (and then contains it), or hits a member of G_gamma minus gamma. Such gamma are cofinal. Finite subsets of S minus gamma suffice by T1. QED
* **T6 (local step).** Let beta < delta, N = i_delta(beta), psi a finite partial function from omega to 2, F containing all eta < delta with i_delta(eta) in dom psi, and suppose h(delta) = {n : g(n) != i} where g extends psi and g(n) = 1-i for all n <= N outside dom psi. Then cov(F,{delta},beta).
  *Proof.* The least number n of an element of W below delta is <= N. If n is in dom psi, W meets F. Otherwise n is in h(delta). QED

IS holds iff there are injections i_gamma and g_sigma : omega -> 2 for all nodes sigma = (s,r), such that ScP(h^x) holds for every x = (s_x,r_x), where h^x(gamma) = {n : g_{x|gamma}(n) != s_x(gamma)} (Lean: `exists_nodeSystem_iff`). In 2^{<omega1} terms a pair of functions is one function, so "a branch" means a pair x.

### 3.2 The iteration
Ground V with diamond; i_gamma fixed in V. Finite-support iteration of length omega2. Every ordinal b < omega2 is a limit, or a+1 with a limit, or b'+2 for a unique b'.
* *Stage a, a limit:* Q_a = Fn(omega1,2), read as a finite-support product of blocks, block gamma giving c_a^gamma in 2^omega, d_a^gamma (a Cohen real in omega^omega) and t_a^gamma in 2. The *block support* of a condition is the finite set of gamma it mentions.
* *Stage a+1:* L(D_a), D_a in V_{a+1} an ultrafilter as in 3.6.
* *Stage b'+2:* L(F) for a filter F in the current model with property (P): F contains the cofinite sets, and every F-positive J contains an infinite set almost contained in every member of F. (Avoiding posets; Hechler forcing is the case F = cofinite sets.)

For a node sigma let rho(sigma) be the least limit a with sigma in V_a, and g_sigma = c_{rho(sigma)}^{|sigma|}. L(F) has as conditions (s,phi), s in omega^{<omega}, phi assigning to each finite sequence the complement of a member of F; extensions of s avoid the assigned values.

*Basic facts.* All iterands are sigma-centred (for Q_a use omega1 <= c), so the iteration is ccc. For a < omega2, P_a has a dense set of size <= aleph1 (CH at each stage), so diamond and CH hold in V_a: guess names, which are subsets of omega1; for club many delta the first delta entries of a name decide the set below delta.
Ccc posets preserve stationary sets, and a club of the extension contains a club of the ground.

**Claim(b)**, 1 <= b < omega2: *for every limit a < b and every branch x in V_a, ScP(h^x) holds in V_b.* Here h^x is in V_{a+1}, since rho(x|gamma) <= a for all gamma.

### 3.3 No new branches (Lemma 6)
**Lemma 6.** Let a* <= b < omega2, x a branch in V_b with x|gamma in V_{a*} for all gamma < omega1. Then x is in V_{a*}.
*Proof.* Otherwise take b least with x in V_b; b > a*.
*b = c+1.* In V_c the iterand is a union of centred sets Q_n. Let p force x. to be a branch not in V_c with all restrictions in V_{a*}. If uncountably many gamma have a member of Q_n below p deciding x.|gamma, the decisions cohere to a branch x_n in V_c. By ccc there is one xi < omega1 with p forcing x.|xi != x_n|xi for all these n.
For gamma >= xi take p_gamma <= p deciding x.|gamma. Uncountably many lie in one Q_n and decide x.|xi = x_n|xi, contradiction.
*b limit (any cofinality).* Let p force the situation. For gamma < omega1 take p_gamma <= p in P_b deciding a P_{a*}-name of x.|gamma. Thin to a stationary set S2 (in V) on which the supports form a Delta-system with root inside mu, where a* <= mu < b and supp p is inside mu. Some r <= p|mu forces S4 = {gamma in S2 : p_gamma|mu in G_mu} to be stationary: otherwise a club
of V is disjoint from S4, which p_gamma|mu refutes for gamma in it. In V_mu any two p_gamma (gamma in S4) are compatible modulo G_mu, so the decided values cohere to a branch x' in V_mu. By ccc some condition forces p_gamma in G for uncountably many gamma in S4; it forces x. = x' in V_mu. This contradicts the choice of b. QED

### 3.4 New branches (Lemma 7)
Let a be a limit, x a branch in V_a, and x not in V_{a'} for any limit a' < a. rho(x|gamma) is nondecreasing in gamma and <= a. **Exactly one of the following holds.**
1. rho(x|gamma) = a for all gamma >= some gamma0.
2. rho(x|gamma) < a for all gamma, and sup rho(x|gamma) = a. Then cf(a) = omega1.
Indeed, suppose all rho(x|gamma) < a and let a* be their supremum. It is a supremum of limits, so a limit. If a* < a, all x|gamma are in V_{a*}, so x is in V_{a*} by Lemma 6, against the choice of a. So a* = a, not attained, and the map gamma -> rho(x|gamma) shows cf(a) = omega1.

**Lemma 7.** In both cases ScP(h^x) holds in V_{a+1}.
*Case 1.* Work over V_a, which contains x and all i_gamma. Let p0 in Q_a force S. to be stationary. S1 = {delta > gamma0 : some p <= p0 forces delta in S.} is stationary; choose p_delta. By pressing down there are a stationary S2 and p*, i, psi, F with: p_delta restricted to the blocks below delta is p*; s_x(delta) = i; the part of p_delta for c^delta is psi; and
F = {eta < delta : i_delta(eta) in dom psi}, for all delta in S2. (First press down a bound zeta for the finite set of blocks below delta; there are countably many conditions with blocks below zeta. F is a finite subset of delta.) We may take delta above the block support of p0, so p* <= p0. *p* forces cov(F,S.).* Let q <= p* and beta < omega1. Take delta in S2 above beta and above the block support of q.
Then q and p_delta are compatible, and their union says nothing on c^delta outside dom psi. Extend it by c^delta(n) = 1-i for all n <= i_delta(beta) outside dom psi. Since rho(x|delta) = a, g_{x|delta} = c_a^delta, and T6 gives cov(F,{delta},beta), with delta forced into S.
*Case 2.* It suffices to prove ScP(h^x) in V_a (h^x is in V_a here), because Lemma 5(a) below then gives it in V_{a+1}. Let mu_i (i < omega1) be in V a continuous increasing sequence of limits cofinal in a. Let x. be a name for x, and p0 in P_a force that x. is as in case 2 and S. is stationary.
By ccc and cf(a) = omega1 there is a club C in V such that for delta in C: x.|delta is a P_{mu_delta}-name (countable antichains decide each x.(gamma), and their supports are bounded in a), and p0 forces sup_{gamma<delta} rho(x|gamma) = mu_delta. So rho(x|delta) <= mu_delta by the first, and >= by monotonicity: **rho(x|delta) = mu_delta**, and g_{x|delta} = c_{mu_delta}^delta is Cohen over V_{mu_delta}, which contains x|delta.
For delta in a stationary S1 in C choose p_delta <= p0 with mu_delta in its support, p_delta(mu_delta) an actual finite function, forcing delta in S. and s_x(delta) = i_delta. Let psi_delta be its part for c^delta. Pressing down gives a stationary S2, zeta < omega1 with supp p_delta cap mu_delta inside mu_zeta and supp p0 inside mu_zeta, and fixed i, psi, F as before.
Some r <= p0|mu_zeta in P_{mu_zeta} forces S3 = {delta in S2 : p_delta|mu_zeta in G} to be stationary. *r forces cov(F,S.).* Let q <= r and beta < omega1. Extending q|mu_zeta, find delta in S3 above beta with supp q inside mu_delta and q|mu_zeta <= p_delta|mu_zeta. Then q on mu_delta and p_delta from mu_delta on form a condition below both. Extend it at stage mu_delta by c^delta(n) = 1-i for n <= i_delta(beta) outside dom psi, and use T6. QED

### 3.5 Preservation (Lemma 5)
**Lemma 5.** (a) Fn(omega1,2) preserves ScP(h), h in the ground model. (b) Let b be a limit, a0 < b, h in V_{a0}, and ScP(h) true in V_c for all c in [a0,b). Then it is true in V_b.
*Proof.* (a) Let p0 force S. stationary. Choose p_xi <= p0 forcing xi in S., for xi in a stationary S1. Press down so that p_xi restricted to xi is p* for xi in S2, and thin by a club so that dom p_xi is inside xi' for xi < xi' in S2, and dom p0 is inside all xi. Let F be as in T5 for S2. p* forces cov(F,S.): given q <= p* and beta, take gamma above dom q and a finite T in S2 minus gamma with cov(F,T,beta).
q and the p_xi, xi in T, have a common extension, which forces T into S.
(b) Let p0 in P_b force S. stationary; p_xi <= p0 force xi in S. (xi in S1). Thin to S2 with the supports a Delta-system with root inside mu, a0 <= mu < b, supp p0 inside mu. Some r <= p0|mu forces S4 = {xi in S2 : p_xi|mu in G_mu} to be stationary, and, by ScP(h) in V_mu and T5, decides F with cov(F, S4 minus gamma) for all gamma.
r forces cov(F,S.): let q <= r, beta < omega1. The sets supp p_xi minus mu (xi in S2) are disjoint, so for some gamma none of those with xi >= gamma meets supp q. Extending q|mu we find a finite T in S4 minus gamma with cov(F,T,beta) and q|mu below all p_xi|mu, xi in T. The tails of q and the p_xi have disjoint supports, so there is a common extension; it forces T into S. (Cofinality plays no role.) QED

### 3.6 The ultrafilter (Lemma 8)
**Lemma 8.** Let a be a limit and assume Claim(a+1). In V_{a+1} there is a nonprincipal ultrafilter D_a such that for every branch x in V_a and all nonempty traces W_j (j < omega) for h^x in V_{a+1} there is b with {j : b in W_j} in D_a.
*Construction.* Work in V_a. Let G|delta be the part of the generic on the blocks below delta. List names Y_delta (delta < omega1) for all subsets of omega in V_{a+1}, Y_delta a name for the blocks below delta. Diamond gives M_delta such that for every branch x in V_a and every sequence of nice names W_j of nonempty subsets of omega1,
A = {delta : M_delta = (x|delta, (W_j cap delta)_j), all W_j cap delta forced nonempty and named by the blocks below delta} is stationary.
Build infinite D_delta in V_a[G|(delta+1)], decreasing modulo finite sets. R_delta is the countable poset of pairs (u,H), u in [omega]^{<omega}, H in [delta]^{<omega}; (u',H') <= (u,H) iff u' end-extends u, H' contains H, and u' minus u is inside every D_xi, xi in H. It is in V_a[G|delta]. In V_a[G|delta] the reals c^delta, d^delta, t^delta are independent Cohen generics;
over V_a[G|delta][c^delta] turn d^delta into a generic filter for R_delta: list R_delta in order type omega, start with the largest element, and at step n move to the d^delta(n)-th element if it is below the current one. Let d be the union of the first coordinates: an infinite set, almost contained in all D_xi, xi < delta. If M_delta = (sigma,(W_j)) with sigma a node of length delta, let n_j be the least number at delta of an element of W_j, and Z_e = {j in d : g_sigma(n_j) = e}.
g_sigma is in V_a if rho(sigma) < a, and g_sigma = c^delta if rho(sigma) = a; in both cases it is available before d^delta. If Z_0 and Z_1 are infinite let d' = Z_t, t = t^delta; otherwise d' = d. D_delta is d' cap Y_delta if this is infinite, else d' minus Y_delta. D_a is generated by all D_delta and the cofinite sets; it is an ultrafilter.
*Verification.* Suppose p forces that {j : b in W_j} is not in D_a, for all b, with x in V_a, W_j names of nonempty traces for h^x. Let A be as above, only delta above the block support of p. For delta in A let i = s_x(delta), known in V_a. W_j hits delta iff g_{x|delta}(n_j) = 1-i.
 (i) *p forces that Z_0 or Z_1 is finite.* Otherwise some p' <= p forces both infinite. This does not depend on t^delta, so changing or adding t^delta = 1-i keeps this and stays below p. Then D_delta is inside Z_{1-i}, so W_j hits delta, hence contains delta, for all j in D_delta. Contradiction.
 (ii) *Z_{1-i} is finite.* Otherwise Z_i is finite, d' = d is almost contained in Z_{1-i}, and we have the same contradiction.
 (iii) So some (u,H) in the generic filter and some m force that all j > m in d have g(n_j) = i. Then *every* j > max(u), m in the intersection of the D_xi, xi in H, has g(n_j) = i, since (u with j added, H) is a condition. So W_j does not hit delta for all j > m_delta in the intersection of the D_xi, xi in H_delta, a finite subset of delta.
In V_{a+1}, A is stationary; press down to a stationary S with fixed H and m. Let Q be the intersection of the D_xi, xi in H, above m; Q is in D_a. By Claim(a+1) there is F with cov(F,S). For j in Q, W_j is nonempty and hits no member of S, so it meets F. So {j : b in W_j} is in D_a for some b in F. Contradiction. QED

### 3.7 Laver-Prikry steps (Lemmas 9, 9', Corollary)
**Lemma 9'.** Let F0 be a filter containing the cofinite sets, ScP(h) true, and suppose: (*) for every F0-positive J and nonempty traces W_j (j in J) there are an ultrafilter U containing F0 and J, and b, with {j : b in W_j} in U. Then L(F0) forces ScP(h).
*Proof.* Let (s,phi) force S. stationary. For t extending s and allowed by phi let S_t = {gamma : some (t,phi') <= (t,phi) forces gamma in S.}. S. is forced into the countable union of the S_t, so some S_{t0} is stationary. Take F with cov(F,S_{t0}) and let H be the set of allowed t extending t0 with cov(F,S_t).
*If for every t in H the set of j with t^j not in H is dual to F0 (small)*, let phi'(t) be phi(t) with these j added (t in H). (t0,phi') forces cov(F,S.): given a stronger (t,phi'') and beta, t is in H; take a finite T in S_t with cov(F,T,beta), and unite phi'' with the finitely many functions witnessing T in S_t.
*Otherwise* some t in H has an F0-positive set J of allowed j with cov(F,S_{t^j}) false. By T3 choose nonempty traces W_j (j in J) missing F and hitting no member of S_{t^j}. Take U, b from (*), and let W be the U-limit. By T2 it is a trace; it contains b and misses F. As cov(F,S_t), it hits some gamma in S_t, so U-most W_j hit gamma. If (t,phi') forces gamma in S.,
then gamma is in S_{t^j} for all j outside phi'(t), a set in F0. So some j in J has W_j hitting gamma in S_{t^j}. Contradiction. QED
**Lemma 9.** For x in V_a, L(D_a) preserves ScP(h^x): U = D_a, J is in D_a, and (*) is Lemma 8.
**Corollary.** If F0 has property (P) and ScP(h) holds, L(F0) forces ScP(h). *Proof of (*).* Let D in J be infinite and almost contained in all members of F0. By T4 some b lies in W_j for infinitely many j in D; let D' be the set of these j, and U a nonprincipal ultrafilter containing D'. It contains F0 and J. QED
**Avoiding posets have (P).** Let b_xi (xi < omega1) be infinite subsets of omega and A in omega1. c is small if every infinite subset of c meets some b_xi, xi in A, in an infinite set. The small sets form an ideal containing the finite sets, F0 is its dual. If J is not small, it has an infinite subset D with all D cap b_xi (xi in A) finite; then D cap c is finite for all small c.

### 3.8 Proof of Claim(b), by induction on b
* b = a+1, a limit; x in V_{a'}, a' <= a limit; take a' least. If a' < a, use Claim(a) and Lemma 5(a). If a' = a, use Lemma 7.
* b = a+2, a limit: the x concerned are in V_a. Claim(a+1) and Lemmas 8, 9.
* b = b'+3: the x concerned are in V_a with a < b'+3 limit, so a <= b' and Claim(b'+2) applies to them. Use the Corollary.
* b limit: x in V_a, a < b, h^x in V_{a+1}; Claim(c) for a < c < b; Lemma 5(b) with a0 = a+1. QED

Claim(b) says nothing about branches that appear between a and a+omega. They are first considered at stage a+omega, and their first requirement is in V_{a+omega+1}. No stage in between needs them, because D_a is asked to work only for x in V_a.

### 3.9 The last model
Let N = V_{omega2}. Every countable sequence of ordinals below omega1, every branch and every subset of omega1 in N lies in some V_a, a < omega2 (ccc, cf(omega2) > omega1). So every node has a value rho and data g_sigma, and the function sigma -> g_sigma is in N.
Let x be a branch in N and S in N stationary in N. Take a limit a with x in V_a and b > a with S in V_b. S is stationary in V_b (clubs of V_b are clubs of N), so by Claim(b) there is F with cov(F,S) in V_b, hence in N by T1. **So IS holds in N.** Lemma 5 is not needed at omega2.

*Cardinals.* c = aleph2: P_{omega2} has a dense set of size aleph2 and is ccc, CH holds in V. Any aleph1 reals are in some V_a, a limit. The generic function f of L(D_a) dominates V_{a+1} (phi(t) can forbid all values <= g(|t|)), so b = aleph2. Its range is infinite and almost contained in every member of D_a, so no real of V_{a+1} splits it: s = aleph2.
c_a^0 is Cohen over V_a, so cov(M) = aleph2. By `IS_imp_not_I`, I fails in N.
*Souslin tree.* Diamond gives a Souslin tree T in V. Finite-support iterations of sigma-centred posets keep it (Lean: `fsIter_sigmaCentred_preserves_binarySouslinTree`).

### 3.10 The three rows
* **Power, tree.** Ground: diamond and 2^{aleph1} = aleph3 (add aleph3 subsets of omega1 with countable conditions to a model of GCH; this forces diamond). Hechler forcing at the stages b'+2. In N, 2^{aleph1} >= aleph3 > c, so there is no uncountable Q-set.
* **Plain, tree.** Collapse 2^{aleph1} to aleph2 over the previous N with partial functions of size <= aleph1. No new subsets of omega1, hence no new reals, nodes, branches, sets h, stationary sets or finite certificates, and the same clubs. So IS, the cardinals, T and the absence of uncountable Q-sets persist; 2^{aleph1} = aleph2 = c.
  (A new Q-set of size aleph1 would be an old set, and the codes for its F_sigma subsets are old.)
* **Q-set, tree.** Ground: GCH and diamond. Let b_xi (xi < omega1) be the sets of initial segments of distinct r_xi in 2^omega. A bookkeeping of length omega2 gives sets A_{b'} in V_{b'+2} listing all subsets of omega1 of all V_b, b < omega2 (2^{aleph1} = aleph2 there). At stage b'+2 use the avoiding poset for A = A_{b'}.
  The ideal is proper: an infinite antichain of 2^{<omega} meets each b_xi in at most one point. For xi in A, b_xi is small, so ran(f) cap b_xi is finite. For xi not in A, b_xi is almost disjoint from all b_eta, eta in A, so it is not small, and ran(f) cap b_xi is infinite by genericity. So {r_xi : xi in A} is the union over n of the sets {r_xi : ran(f) cap b_xi inside n}, which are relatively closed.
  Every subset of omega1 in N is some A_{b'}, so {r_xi} is a Q-set. 2^{aleph1} = aleph2 = c in N.

QED (with this, all claims of the task are proved for the repaired iteration)

## 4. The special questions
* **Nodes first appearing at a limit of cofinality omega.** They are in V_a but in no earlier V_{a'}, so rho = a, and the reals c_a^gamma are generic over V_a. A branch with such a node falls under case 1.
* **Limits of cofinality omega1.** No new nodes: a node is a countable object. New branches do appear; they fall under case 2, and only there.
* **Nodes appearing at a successor stage** (after L(D), Hechler, avoiding or the Cohen stage itself) wait for the next limit. In V_b with b between the limits their data are undefined. This is harmless, because Claim(b) and Lemma 8 speak only of branches in V_a. This is why D_a may ignore x in V_{a+1} minus V_a.
* **Real Cohen over the right model.** g_sigma = c_{rho(sigma)}^{|sigma|} is Cohen over V_{rho(sigma)}, which contains sigma. For a branch, the reals at different lengths with the same rho are mutually generic; this is the point of the repair.
* **Later stationary sets.** Claim(b) is about all stationary S in V_b. Lemmas 5, 9, 9' start from a *name* S., so new sets are treated at each step. F may depend on S; nothing uniform is used.
* **D_a is chosen once.** Traces appearing after stage a+1 are not covered by Lemma 8 for D_a, and need not be: ScP for x is carried on by Lemma 5 and by the later D's, and Lemma 8 for D_{a'} covers all traces in V_{a'+1}, for all x in V_{a'}.

## 5. Is it simpler for Lean?
**Yes, with the repair.** It removes: partial node sets Gamma and their closure under restriction, short points, truncations, the absoluteness of inclusions between truncations (Lemma 1), the rule by which a node enters, and long points of intermediate systems. The invariant speaks of h^x, a subset of omega1 x omega in one model. Blocks have length omega instead of omega1 + 1, and the omega1 Cohen stages before L(D) become one iterand.
It costs: two cases in Lemma 7 (they share T6 and the pressing-down argument), and the function rho. The repair costs one index.

**Point to settle before writing the iteration.** D_a depends on the map sigma -> g_sigma on the nodes of V_a, hence on the generic filter. The iterands of the library are names with a property Psi(N; R, omega1, p), p in the ground model. Two ways:
1. *Preferred.* Allow the generic filter of stage a (or its evaluated part) as a further parameter of Psi. In M there is the sequence of the sets of nice names of nodes for P_{a'}, a' < omega2 limit. From it and G_a, V_a's nodes, rho and the data are definable in V_a by a formula with bounded quantifiers over these sets. So one Psi serves all stages:
   "R is a copy of L(D) for an ultrafilter D as in Lemma 8 for the data computed from (p,G), if there is one; otherwise for the cofinite filter" (as `Property.lean` does with `Good`). Then the claim shows by induction that the first alternative holds.
2. Build by recursion in M, along with the bookkeeping, a name K_a for the data at the nodes of V_a, and use K_a as a name parameter.
I found no way to avoid the parameter: a single D for all h with ScP(h) would have to know h(delta) at step delta, and diamond guesses only h|delta.

**Order of lemmas**
1. *Traces, ZFC:* T1, T2 (done), T4, T5, T6 for `Hits`, `Covers`. T6 and the last step of T5 are a few lines.
2. *Traces in a model:* T3 with an ultrafilter of M (extend it outside and apply `isTrace_limitSet`, `eventually_hits_of_limitSet`); T4, T5 for `StationaryCoveringIn` (pressing down in M).
3. *Preservation for a name of h in the ground model:* Lemma 5(a); Lemma 9' for `TowerQSet/Poset.lean` (compare `TowerQSet/Step.lean`, S_t in place of F(t)); the Corollary with (P); (P) for `HechlerQSet/Poset.lean`.
4. *Limits:* a common lemma "some r forces {xi : p_xi|mu in G_mu} to be stationary", then Lemma 5(b) (compare `TowerQSet/Narrow.lean`) and the limit case of Lemma 6. Then the successor case of Lemma 6.
5. *One Cohen stage over a model N with diamond, data for the nodes of N given by an arbitrary K in N and by c^delta where K is undefined:* Lemma 7 case 1, then Lemma 8. Neither mentions the iteration, if ScP in N[G] for the x concerned is a hypothesis of Lemma 8. **This is the main new part and can be written and checked first.**
6. *The iteration:* extension of the book by a generic parameter (above); rho; the data; diamond at the stages; Lemma 7 case 2.
7. *Claim(b)*, then IS in the last model (`IndependentSplittingIn`), with `IsBranchSet` for the total data.
8. *Cardinals, tree, rows:* existing modules `TowerQSet/{Splitting,Model}`, `HechlerQSet/Separate`, `PowerCollapse`. Still needed: diamond in the large-power ground (`LargePower/Ground.lean` states only CH, a tree and the power), and persistence of `IndependentSplittingIn` under the collapse (`PowerCollapse/Sequences.lean`: no new subsets of aleph1).

**Corrections to make in the notebook:** "Stage a: ... the data real c_a and omega1 coins", "g_sigma = c_{rho(sigma)}" and claim 1 ("one Cohen real over V_a containing x") must be replaced by the version with one data real for each length; "certificate / greedy recursion" may be replaced by T3; and the parameter of the property for L(D_a) must be added to the plan.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
