# Property I, check 10: `i-goodness-lean-plan.md`, section 7 (one guess and one coin for all later stages)

Second reader, 23 December 2026, begun 04:54 UTC (`date`). Nothing was compiled. READ: the plan in full; property-I-8.md, section 1; property-I-check-8.md; property-I-2.md, 3.1-3.5; the four files of `Wip/GoodnessModels`;
from `Forcing/IndependentSplitting` the statements used here (`Level`, headers of `NewBranch` and `CohenStep`, `GenericBook.exists_generic_book`), and `SequenceFreeNodesIn`. PROVED HERE = mine, no second reader.

## 0. Errors first

1. **7.4 is false as written: "such a D_nu always exists" fails, also at a right guess with the right coin.** Claim A (b) says that the f_xi are exactly the proposals of M[G_nu]. But T_xi runs through *all* family codes in L, and nothing makes "Y misses w_H" true for the sets read from them. `exists_ultrafilter_treats` has this as hypothesis `hw`, for every step.
   *Counterexample.* Let W = {eta} with eta < delta and g_sigma(i(delta,eta)) = s_x(delta) (such eta exist, as g_sigma is Cohen); W is in M and does not hit delta. Let f_H = {(s,{W}) : s = {n}, n in omega} for all H. f has a code in M, so it is in F_delta. Each `req f H` is positive for every nonprincipal D, but `hits f` is empty. So no D treats f.
   Yet f does not spoil `Good`: a bundle with f in J has W in each member, so it does not cluster (take H = {eta}, eta in W cap delta). At a right guess with the right coin `Good` holds, and the condition on D_nu cannot be satisfied. The hypothesis of `exists_generic_book` then fails. **Repair R1: filter in step 2.**
2. **7.3 and the plan's Lemma 31 do not cover all branches.** The plan takes "cf(mu) = omega1, x in V_mu a branch not in an earlier stage". The target `SequenceFreeNodesIn` speaks of *all* pairs (s,r) of the last model.
   With the levels of the library (`IsLevel`: the least limit stage in which the pair lives), a branch of V, or one which is a new real followed by zeros, has *constant* level from some point on; there is no entry at sup(M cap mu). `CohenStep` treats this case separately, `NewBranch` does not cover it.
   With the entry stages of I-2, 3.1 the entries are always cofinal in some mu of cofinality omega1, but then x may lie in a much earlier stage, and "not in an earlier stage" is the wrong hypothesis (property-I-8.md has the right one). **Repair R2: a second entry case.**
3. **"t in a fixed countable set of finite data (H,u,s)" is false:** H runs through the finite subsets of omega1. As written the reading would admit data outside M. **Repair R3.**
4. **The book, p, mu, nu0 and the sequences must be in K, not only in L.** M = K cap L contains only what is in both. 7.1 puts only L, Z and the enumerations in K. Without the order of P_nu in M the antichain argument of Claim A fails. **Repair R4.**
5. **Parameters missing in "by one formula with the parameters (c),(b),(e),(A)":** the indexing i(delta,.), and what is needed to find g_sigma from G_nu. **Repair R5.** Void steps and the bit for infinity need a convention (**R6**).

None of these touches the idea. With R1-R6 one guess and one coin per delta do serve all later nu in M.

| Item | Verdict |
|---|---|
| Codes and readings (codes do not mention nu) | CORRECT |
| 7.1, what is guessed | CORRECT AFTER REPAIR (R3, R4) |
| M = K cap L is elementary, M cap omega1 = delta | CORRECT |
| Claim A (a) | CORRECT AFTER REPAIR (R4) |
| Claim A (b) | WRONG as stated; CORRECT AFTER REPAIR (R1, R3) |
| Claim A (c), the same mu, sigma, d for all nu | CORRECT AFTER REPAIR (R4, R5; for d only nu above the coin stage) |
| 7.3, order of the choices | CORRECT AFTER REPAIR (R2, R4, order written out in section 3) |
| One delta serves one point | CORRECT, and enough |
| 7.4, existence of D_nu | WRONG as stated; CORRECT AFTER REPAIR (R1, R6) |
| 7.4, no circle; earlier requirements lie in M[G_nu] | CORRECT |
| Plan's Lemma 31 | CORRECT for its hypothesis, GAP in coverage; closed by R2 |
| Lemmas 32, 33, Theorem 34 (with check 8), served by section 7 | CORRECT AFTER REPAIR (R1-R6; one more line for the stage Fn(omega1,2)) |

## 1. The repairs in full

**R1 (points and filter).** A *point* is a nonempty subset of omega1; "Y misses w_H" means that all W in Y are disjoint from H. In step 2 let f_xi,H be the set of those (u,s,Y) read from the guessed part of T_xi for which every trace in Y is nonempty and disjoint from H. For infinity: Y is a finite subset of omega without elements below k, k in place of H.
 * `hw` now holds at every step, for right and wrong guesses, so `exists_ultrafilter_treats` applies.
 * At a right guess the filtered families are exactly the proposals of M[G_nu]: filtering a member of M[G_nu] gives a member of M[G_nu], and proposals are not changed. For W in M[G_nu], W is nonempty iff W cap delta is, and for H inside delta disjointness from H is seen below delta.
 * "Nonempty" is needed too: the empty set is the point x itself and hits nothing, so with it `Good` would fail at right guesses.
 * It is not necessary to require that the W are *traces at x* (a formula at step delta could only say this for sigma). Lemma 31 uses only that Y is a finite set of nonempty sets missing H. Compactness in Lemmas 32, 33 holds for all subsets of omega1 that meet E and miss H, a closed set in 2^{omega1}, and hitting delta is seen on a finite set (`Hits.exists_finset`). The trace property is used once, at the end: a trace that hits delta contains delta.

**R2 (entry, PROVED HERE).** Use the levels of the library: at each limit stage a (0 included) a generic function h_a on omega1 x omega is added, and g_sigma(n) = h_a(delta,n) for sigma of length delta and level a. Let x be a branch of the last model. The level of x|gamma does not decrease with gamma; let mu be the supremum of the levels.
 All x|gamma are in V_mu, so x is in V_mu (sigma-centred quotients add no new branch; I-2, Lemma 6). Two cases.
 * *Case A, the supremum is not attained.* Then cf(mu) = omega1, and Lemma 31 of property-I-8.md holds as it stands: for M containing mu and a name of x, x|delta has level mu' = sup(M cap mu), and Good+(M[G_mu],x).
 * *Case B, the level of x|gamma is mu for all gamma >= gamma0.* Here cf(mu) is arbitrary (x in V: mu = 0). **Then Good+(M[G_{mu+1}],x) for each countable elementary M in V containing mu and a name of x, delta = M cap omega1.**
   *Proof.* gamma0 can be taken in M, so gamma0 < delta and sigma = x|delta has level mu. Let N = V_mu[h_mu restricted to delta x omega]. A condition of M at stage mu is a finite function with domain inside delta x omega. So every trace below delta of a set in M[G_{mu+1}], and every B^ in M[G_{mu+1}] restricted to M[G_{mu+1}], is computed in N; so are sigma, s_x(delta) and all labels.
   g_sigma = h_mu(delta,.) is Cohen over N. Let B^(a) cluster below delta, i = s_x(delta), and let a finite condition for g_sigma with domain inside m be given. H = {eta < delta : i(delta,eta) < m} is finite. Some Y in B^(a), Y in M[G_{mu+1}], misses w_H, so for each W in Y the least number of an element of W cap delta is >= m. These are finitely many numbers; give them the value 1-i. QED
 So let nu_x = mu in case A and mu+1 in case B. Good+ starts at M[G_{nu_x}], and the coin is added at a stage mu+k, k >= 1 fixed, before the first ultrafilter of the block. In case B s_x(delta) is still in V_mu, so it is decided by a condition in P_mu. If the entry stages of I-2 are used instead, only case A occurs, and the hypothesis must read "mu is the supremum of the entry stages of the x|gamma", not "x is not in an earlier stage".

**R3 (data).** Fix in V a bijection of the set of all finite data (H,u,s) (for infinity (u,s,Y)) with omega1, and let t be its value. This bijection is in L and K. Then a datum is in M iff its number is below delta, and in that case H is inside delta. The step uses only t < delta.

**R4 (what is in K).** Fix first the condition p, the stages mu and nu0, the code X, the codes of (W_j) and the parameters; then L containing all this and the book; then the enumerations and Z; then K containing L, the enumerations, Z **and every object just named**. All of them are in M = K cap L.

**R5 (parameters).** Add i(.,.), the block structure (which stages are limits, k), the coding c of finite partial functions by countable ordinals, and the set `nameSets` of the ground model. The level of sigma is defined from G_nu by `IsLevel`, with quantifiers over `nameSets`. All of them are in V and are chosen before the book, so there is still no circle. For sigma of level at most mu < nu, level and g_sigma are the same computed from any G_nu (they use G_{mu+1} only).

**R6 (convention).** If the guessed bit says "infinity", steps 3 and 4 are replaced by hit = {n : c_delta(n) = 0}, and mu* is not asked for. If it says "branch", the step is void unless there is exactly one candidate beta, beta is a limit, beta + k < nu, and sigma has a level <= beta. For a void step put F_delta empty. Then `earlier` in 7.4 is defined at all steps.

## 2. Claim A, repaired, with proof (PROVED HERE)

**M.** Let phi(y,a) have parameters a in M and a witness in L. L is in K and is a set, so satisfaction in L is definable in H(theta'), and K contains a witness that is in L. By Tarski-Vaught M is elementary in L, so in H(theta). omega1 is inside L, so M cap omega1 = K cap omega1 = delta. A subset of omega1 in M is some S_xi, and xi, the least index, is definable from it and the enumeration in K, so xi < delta; the converse is clear. The same for the T_xi. The enumerations need not be in L. CORRECT.

**Claim A'.** *Let the guess at delta be right, G_nu generic, nu in M.*
 (a) {s_xi : xi < delta} = {W cap delta : W in M[G_nu], W inside omega1}. (b) The filtered f_xi are the proposals of M[G_nu], restricted to M[G_nu], with W replaced by W cap delta. (c) If mu < nu, then mu\* = mu, sigma = x|delta for every G_nu in which X is read as x, and if mu + k < nu then d is the bit number delta of the coin stage of mu. *None of mu\*, sigma, d, g_sigma depends on nu.*
*Proof.* Since c_nu is in M and injective, c_nu(p) < delta iff p in M.
(a) Let S in M and eta < delta. The set E = {q : (c_nu(q),eta) in S} is in M. In M there is a maximal antichain A of P_nu each member of which is below a member of E or incompatible with all of E. P_nu is ccc, so A is inside M. If G_nu meets E, the q in A cap G_nu is below some member of E, by elementarity below some q' in E cap M, and q' is in G_nu. So the bounded reading is S[nu,G_nu] cap delta. Each W in M[G_nu] has a name in M, and the set of all (c_nu(q),eta) with q forcing eta into it is a code in M.
(b) The triples of T_xi with entries in M are those with alpha, t and all zeta\* below delta; this is what the guess codes. If such a triple is read by p in G_nu, the result is in M[G_nu]. Conversely let (t,Y) be a member of T_xi[nu,G_nu] in M[G_nu], with a name for Y in M. For the set E of those q which are below some p' with (c_nu(p'),t,S\*) in T_xi for some S\* with q forcing Y = {S\*_i[nu,G]}, use a maximal antichain in M as in (a): some q in E cap M cap G_nu exists, and elementarity gives p' and S\* in M.
Every proposal of M[G_nu] has a code in M. (A code may have aleph2 members; only its part in L enters Z, which is enough, since the argument uses only triples in M.) Different subsets of omega1 in M[G_nu] differ below delta, so nothing is lost. Then R1.
(c) beta in M cap nu iff beta < nu and b_nu(beta) < delta. For different beta, beta' in M the least element of the difference of e_beta and e_beta' is in M, so below delta. So mu is the only candidate, for each nu. X is read with c_mu, *not* with c_nu, and with G_mu; (a) for mu gives sigma = x|delta. The rest is R5. QED

**Different injections: the point attacked.** The same S has unrelated readings S[nu,G_nu] and S[nu',G_nu'], since c_nu and c_nu' need not agree on the common conditions. This is harmless. The proof uses only the *family* of all readings at one nu, never that s_xi is the same set at two stages. The one object that must be the same at all stages, x, is read with the fixed c_mu, and mu is recognised by e_mu, which does not depend on nu. CORRECT.

## 3. The order of the choices, repaired

1. Let p force that x is a branch and (W_j) a sequence of nonempty traces at x without an element in infinitely many W_j. Extend p so that it decides mu, the case A or B, gamma0, a stage nu0 > mu+k which contains the sequence, X and the codes of the W_j.
2. L, the enumerations, Z, K as in R4, with delta = K cap omega1 in the stationary set of right guesses (the traces of a continuous chain of such K contain a club). All this is in V. p is in M, so its support is inside M, and its value at the stage mu+k is an ordinal below delta, which codes a finite function with domain inside delta.
3. Choose q <= p|mu which decides s_x(delta) = i; q need not be in M. Let p' be q, then p on [mu,omega2), with the pair (delta,1-i) added at the stage mu+k. This is a condition below p.
4. For every generic G containing p': Good+(M[G_{nu_x}],x) by R2, since Lemma 31 is forced by every condition. For nu in M above mu+k the step delta of D_nu is read rightly with d = 1-i.
5. Induction over the nu in M, nu_x <= nu <= omega2. Limits: Lemma 32 (ii), which allows conditions outside M; alpha' is taken in M above supp(p'') cap M and above mu+k. M(D_nu): R1, `good_of_goodClass` and Lemma 33.
   *A stage with Fn(omega1,2)*, among them the coin stage, is neither countable nor a limit. For p'' in Fn(omega1,2) the restriction p''|delta is in M. If p'' forces that B^(a) clusters below delta, form B^\* in M from the conditions below p''|delta; B^\*(a) clusters, since conditions below p'' are below p''|delta. The hit and a condition q <= p''|delta that forces it are found in M, so the domain of q is inside delta and q is compatible with p''. This holds also for the condition with the fixed coin.
6. At nu0 the sequence is in M[G_nu0]; with B_m = {({},{W_j}) : j > m} infinitely many W_j hit delta, so they contain delta. Contradiction.

**Is the coin seen too early?** Good+ at M[G_nu] for nu <= mu+k does not involve d. For nu > mu+k the coin is in V_nu. No ultrafilter stage lies in (mu,mu+k]. CORRECT.

## 4. One delta, one point

A guess at delta contains one X. The claim is only that for *each* pair (x, sequence), and for each h in omega^omega in the case of infinity, *some* delta works; different pairs have their own L, Z, K and stationary set. Nothing has to hold for two points at one delta. CORRECT.
*Interference between steps.* For xi < delta the step xi may have served another point, or a wrong guess. Its F_xi and hit_xi are defined from A_xi, G_nu, nu and the parameters, with xi in M, so they are in M[G_nu]; the family of the f_xi' (xi' < xi) is countable, so its members are in M[G_nu] as well. This includes c_xi and the coins with number xi. The labels are arbitrary and enter only through finite parts, as in check 8. Later steps contain R_{delta+1} and cannot destroy what step delta gave.
The reason in the bracket at the end of 7.3 is right: requirements made from c_delta or g_sigma at the same delta are not given by sets in M[G_nu].

## 5. 7.4 against the Lean files

With R1 and R6 the condition is `Treats` under `Good B (earlier F hit delta)`, and `exists_ultrafilter_treats` gives D_nu from `Consistent B {}`. B must contain the cofinite sets (the plan's Risk 3). `Good` for a right guess follows from `good_of_goodClass`; its hypothesis on `bundleSet` holds, since for a fixed stem and a fixed Y in M[G_nu] the finite sets Z that witness membership can be found in M[G_nu].
"req f H" for the restricted f is the same as for the full f, by elementarity, as u, s, H are in M. So positivity for D_nu passes between them, as Lemma 33 needs. The parameters are elements of V, as `exists_generic_book` asks (one parameter c, a tuple).

**Changes in the plan:** the points in file 9 as in R1; a second case in file 8 (its Cohen part is easier than case A, and the condition is that of `CohenStep`); a lemma for Fn(omega1,2) in file 7.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
