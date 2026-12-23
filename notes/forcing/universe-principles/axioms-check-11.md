# Referee report on method 4 of axioms-6.md: finite supports with Shelah-Steprans towers

Subject: `axioms-6.md` section 4 (Theorem Z) and the nine rows claimed from it: cell 7 power T, plain T, plain S, Q T, Q S; cell 3 power T, plain T, Q T, Q S. Methods 1 to 3 are not treated.
Labels: PROVED HERE (in this report), LEAN (declaration named; statement read, nothing rebuilt), PUBLISHED (read / not read). Larger conditions are written as smaller: r <= q means that r is stronger.
Source read again for this report: Shelah-Steprans, arXiv math/0011166, section 2, complete (Definitions 2.1, 2.2, Lemmas 2.1 to 2.12, Theorem 2.1).

## 0. Errors first

1. **4.3 (c), cofinality omega: the last sentence "the rest is as in (b)" is wrong.** In (b) every condition has index at most theta, the largest element of C cap eta. In (c) the index of r may lie above theta', and then r need not be compatible with p_xi, although h_xi = h* below n'.
   Example: r = (a, f, alpha, E) with alpha > theta', h_xi an algebra contained in E, and F_alpha(B cap I) != F_theta'(B cap I) for a member B of h_xi and a block I of A_alpha above n'. A common extension would follow F_alpha on B (because of r) and F_theta' on B (because of p_xi) on a block containing I. That is impossible.
   *Repair:* use Lemma 4.1 with mu = theta', as in (d), and choose r in the dense set of 4.2. Section 2.3 below. All the claims of (c) survive.
2. **4.3 (d), cofinality omega1: "choose xi with support beyond supp(r) below eta" is not always possible.** The supports of the p_xi may be bounded in eta (for example all empty below eta), while r has coordinates above them. Lemma 4.1 as stated needs supp(r) < supp(p) and does not apply.
   *Repair:* Lemma 4.1 holds for supports that are only disjoint above mu (2.2 below). Only finitely many xi violate disjointness.
3. **4.2, the dense set P\*.** The definition refers to "a promise that lies in V[G_(g_i +)]", but a condition need not decide this, and the lemmas of the paper that are cited (2.5, 2.6) are for promises in V[G_xi], where the printed proof has the same defect in a milder form. *Repair:* the set D_alpha of `axioms-check-4.md` 6, with stated levels that belong to the support (2.1).
4. **4.5, Lemma 4.3: the wrong half is called "the direction needed".** Both are needed: (Pr) => `LabelledUnbounded` to apply `In.exists_preserving` at a stage after a tower, and the converse to go on. The half that is called obvious needs an argument, since N(l,M) speaks about all j <= l, small j included. *Repair:* 2.6.
5. **4.4, the first free coordinates.** "Added at the first free coordinates" is not enough: if members of C lie between them, the proof given for the base step does not apply. *Repair:* add all aleph1 Cohen reals at the coordinate 1, and let the least nonzero member of C be larger. Also take the starting stage beta of Theorem Z outside C.

None of these changes a value. **All nine rows stand after the repairs.** No error was found in 4.1, in Lemma 4.2, in (a), (b), or in the values.

## 1. Verdicts

| Item | Verdict |
|---|---|
| 4.1 tower, Phi is an automorphism of P(omega)/fin | CORRECT |
| 4.1 Phi is not trivial | CORRECT |
| 4.1 non(M) > aleph1 | CORRECT |
| 4.2 the dense set P* | CORRECT AFTER REPAIR (error 3) |
| 4.2 Lemma 4.1 (merging) | CORRECT; to be stated for disjoint supports (error 2) |
| 4.2 chain condition, all cofinalities | CORRECT AFTER REPAIR (only through P*) |
| 4.3 Theorem Z, (a) limits; (b) largest element | CORRECT |
| 4.3 Theorem Z, (c) cofinality omega | CORRECT AFTER REPAIR (error 1) |
| 4.3 Theorem Z, (d) cofinality omega1 | CORRECT AFTER REPAIR (error 2) |
| Lemma 4.2 (i), (ii), (iii) | CORRECT |
| 4.4 base step, s = aleph1, b = aleph1 | CORRECT AFTER REPAIR (error 5, a choice of C) |
| 4.4 cell 7 power T, plain T, Q T, Q S | CORRECT AFTER REPAIR (through Theorem Z) |
| 4.4 cell 7 plain S, no uncountable Q-set | CORRECT AFTER REPAIR (through Theorem Z) |
| 4.5 Lemma 4.3 | CORRECT AFTER REPAIR (error 4) |
| 4.5 ultrafilter posets as free iterands | CORRECT (LEAN, hypotheses compared) |
| 4.5 cell 3 power T, plain T, Q T, Q S | CORRECT AFTER REPAIR |
| Claim "not obtained": 7 and 3 power S, 3 plain S | agreed; the method does not give them |

## 2. Reconstruction

### 2.0 The automorphism
C is a club in omega2, 0 in C, xi+ the next member of C, B_xi = P(omega) cap V[G_(xi+)]. Q(S_eta) is the poset of Definition 2.1 for the tower (A_xi, F_xi, B_xi), xi in C cap eta. The order is transitive because the B_xi increase (their Lemma 2.1).

*How it extends, by the position of a stage.* There is no back and forth.
- *Between members of C.* For xi < alpha <= xi+ the restriction of Phi to V[G_alpha] is induced by the one permutation F_xi. So a free iterand needs no treatment, whatever it is.
- *At eta in C.* The generic F_eta satisfies F_eta[B] =* F_xi[B] for xi in C cap eta and B in B_xi: by density the index is raised beyond xi and B is promised. This needs the coherence of the earlier tower (almost all blocks), which is the induction hypothesis. F_eta is then *applied to* all reals of V[G_(eta+)].
- *At eta of cofinality omega.* V[G_eta] has reals that are in no earlier model. They are not promises at eta and there is nothing to respect. They are first moved by F_eta. So no closing-off argument is needed.
- *At eta of cofinality omega1.* Every real of V[G_eta] is in some B_xi, xi < eta. All of them are open to promises. Here the chain condition is the problem, not the coherence.
- *At omega2.* Every real is in some B_xi. Phi(B) = F_xi[B] does not depend on xi modulo finite sets. Phi respects unions and complements and has kernel fin since each F_xi is a permutation. *Onto:* y in B_xi is F_xi[F_xi^(-1)[y]], and F_xi^(-1)[y] is in B_xi as F_xi is in V[G_(xi+1)]. (With the printed B_xi = P(omega) cap V[G_xi] this fails; see `axioms-check-3.md`.)

*Not trivial.* `Tr` asks for a bijection e between cofinite sets A, B with S in h(U) iff e^(-1)[S] in U, for all S (LEAN `IsTrivialBetaNatAutohomeo`). For the homeomorphism dual to Phi this says that e or its inverse induces Phi or Phi^(-1). So suppose psi, a bijection between cofinite sets, induces Phi. Let 0 < xi in C with psi in V[G_xi].
Given a condition p of Q(S_xi) and k, two points i != j above k in one atom of the promised algebra and in one block between max(a^p) and some m in the set of the index can have their images under F_index exchanged. One of the two choices differs from psi at i or at j. So D = {n : F_xi(n) != psi(n)} is infinite.
Both functions are one-to-one, so an infinite Z inside D has F_xi[Z] cap psi[Z] empty (choose its points one at a time). Z is in V[G_(xi+1)], inside V[G_(xi+)], so Phi(Z) =* F_xi[Z], which is infinite. Contradiction. The proof uses nothing about the free iterands.

*non(M) > aleph1.* For xi < eta in C put M = {B : F_eta[B cap I] = F_xi[B cap I] for almost all blocks I of A_eta}. B_xi is inside M. By the last paragraph with psi = F_xi, infinitely many blocks I contain n with F_eta(n) != F_xi(n), and then B cap I = {n} violates the equation. So M is meagre. Any aleph1 reals lie in one B_xi.

### 2.1 The dense set
Let D_alpha be the set of p in P_alpha such that, with Gamma = supp(p) cap C: each p(gamma), gamma in Gamma, has a decided stem, all of one height k; its index is the largest element of Gamma cap gamma (0 if there is none); its promises are an explicit finite list, each with a stated level zeta in (Gamma cap gamma) cup {0} and given by a P_(zeta+)-name; and for gamma' < gamma in Gamma the promises of p(gamma) with stated level < gamma' are exactly those of p(gamma').
D_alpha is dense (`axioms-check-4.md` 6; the proof there is for zeta+1 in place of zeta+ and uses only zeta+ <= gamma for zeta < gamma in C). For mu in C not in Gamma the condition p<mu> adds to p the coordinate mu with stem ({k}, identity) and the promises of level < mu. It is in D_alpha and extends p; no promise of p has level mu.
In V' = V[G_(mu+)] the rest of the iteration is of the same kind, with (A_mu, F_mu, P(omega) cap V') as its first tower element, because conditions with index at least mu are dense in each Q(S_gamma). So D can be used there with mu in place of 0. A promise of level mu is a real of V'.

### 2.2 Merging, for disjoint supports (PROVED HERE)
**Lemma M.** Let eta in C be a limit of C, mu in C cap eta, and let r, p in D_(eta+1) over V' = V[G_(mu+)] both have eta in their support. Let k, n' be their heights, k <= n', k and n' in A_mu. Suppose
(1) the supports of r and p below eta are disjoint; (2) the stems of p(eta) and r(eta) agree up to k; (3) for the part (a', g) of the stem of r(eta) above k: a' is inside A_mu, and g[B cap I] = F_mu[B cap I] for its blocks I and all level-mu promises B of p.
Then r and p have a common extension.

*Proof.* *Lengthening.* Add (a', g) to every stem of p. At the first coordinate of p in C the index is mu, and all promises have level mu, so (3) says that this is an extension. At a later coordinate the index is the coordinate before it in p, whose set and permutation on [k, n') have just been fixed to be a' and g. So the new points are allowed and the equation is F(B cap I) = F(B cap I). The result is in D and has height n'.
*Merging.* Let mu = s_0 < s_1 < ... < s_N = eta be all coordinates of r and p in C, with mu. Define t: free coordinates are copied; t(s_i) has the stem it has in r or p (at eta they are equal), index s_(i-1), and as promises all promises of r and of p, at any coordinate, with stated level < s_i. They are reals of V[G_(zeta+)], zeta+ <= s_i, so t(s_i) is a condition.
*t extends p, and by symmetry r.* Induction on i. Let s_i be a coordinate of p, with index s_j there, j < i. Each promise B of p(s_i) has stated level at most s_j, because its level is in the support of p, or is mu, and is below s_i. So B is promised by t at each s_m with j < m <= i.
Since t(s_m) has height n' and index s_(m-1), t forces that A_(s_m) is inside A_(s_(m-1)) above n', and that F_(s_m) and F_(s_(m-1)) agree on B cap I for the blocks I of A_(s_m) above n'. Compose these for m = j+1, ..., i-1: A_(s_(i-1)) is inside A_(s_j) above n', and the two permutations agree on B cap I for the blocks of A_(s_(i-1)) above n'. The stem is unchanged. So the index of p(s_i) may be raised from s_j to s_(i-1). At a free coordinate the condition is copied and is forced to be a condition by the part of t below it, which is stronger than that part of p. QED

The order of the coordinates of r and p plays no part. That is the repair of error 2.

**Chain condition.** If C cap eta has a largest element or cofinality omega, countably many indices are enough, and conditions with one index and one stem are centred. At cofinality omega1 take aleph1 members of D_(eta+1); thin them to one height, one top stem, a Delta-system with root below some mu in C outside all the supports; add mu; by the chain condition of P_(mu+) some condition forces uncountably many of the lower parts into G; two of these merge by Lemma M with n' = k. Then (3) is empty. P_(eta+1) ccc implies that the iterand is forced to be ccc.

### 2.3 Theorem Z at a stage eta in C (PROVED HERE, one proof for (c) and (d))
Two remarks. If (Pr) holds for an unbounded subset of Y, it holds for Y. If Y is in a smaller model containing w, then (Pr) for Y has the same meaning there. So (Pr) passes down to earlier models that contain w.

Let eta be a limit of C, beta < eta (beta is not in C, see error 5). Let q force that Y' names an unbounded set, and choose p_xi <= q with p_xi forcing (e_xi, y_xi) in Y', e_xi strictly increasing, p_xi in D_(eta+1) with eta in its support.
*Choice of mu.* Thin to one height k and one top stem (a, f). In both cofinalities choose mu in C, beta < mu+ , and an uncountable set of xi such that above mu the supports below eta are pairwise disjoint, and add mu to the conditions. At cofinality omega1 this is a Delta-system. At cofinality omega take mu above the supports below eta of uncountably many p_xi; then above mu nothing is left but eta.
Go to V' = V[G_(mu+)] below a condition that forces uncountably many p_xi|mu+ into G. Let h_xi : omega -> n name the atoms of the algebra of the level-mu promises of p_xi, which by D are the same at all coordinates of p_xi above mu and are reals of V'. Thin to one n.
*The point.* (Pr) holds in V' (induction hypothesis). Apply it to {(e_xi, y_xi)}: this gives zeta and l. For a neighbourhood O of y_zeta, M and gamma let K(O,M,gamma) be the closure in n^omega of the set of h_xi with e_xi > gamma, y_xi in O and w at e_xi in N(l,M). The sets are nonempty by (Pr), compact, and directed downwards because N(l,M) decreases in M. Let h* be a common point. It is in V', so it may be promised at eta.
*The condition.* k is in A_mu, since p_xi|mu+ is in G and has the stem point k at mu. So q0 = ((a, f), index mu, promise h*) at eta, trivial elsewhere, is a condition. By Lemma M with n' = k, q0 and p_zeta have a common extension q*. It is below q and forces (e_zeta, y_zeta) in Y'.
*Density.* Let r <= q*, O, M, gamma be given. We may take r in D over V', of height n', with eta in its support. As r(eta) <= q0(eta), the part of its stem above k consists of points of A_mu, and its permutation agrees with F_mu on B cap I for every B in the algebra of h* and every new block I. In V' there are unboundedly many xi with e_xi > gamma, y_xi in O, w at e_xi in N(l,M) and h_xi = h* below n'. All but finitely many of them have support disjoint from that of r.
For such xi condition (3) of Lemma M holds, since B cap I depends only on h_xi below n'. So r and p_xi are compatible, and a common extension forces (e_xi, y_xi) in Y'. So q* forces (Pr) for Y' with the witness (e_zeta, y_zeta), l. QED

If C cap eta has a largest element theta, then eta = theta+, all promises are reals of V[G_eta], index theta is dense, and the same proof works in V[G_eta] without Lemma M: the draft's (b), which is correct.

### 2.4 Limits, and the free iterands
- *Cofinality omega.* Uncountably many p_xi lie in one P_(alpha_n), and the set of (e_xi, y_xi) with p_xi in G is an unbounded subset of Y in V[G_(alpha_n)]. The remark in 2.3 finishes. *Cofinality omega1.* A Delta-system with root below gamma_0; for r <= p_zeta all but finitely many p_xi have support disjoint from that of r above gamma_0, and the coordinatewise union is a condition. "Beyond the support of r" is not needed. Tower coordinates cause no problem here, since no coordinate is shared above gamma_0. *Cofinality omega2.* Y may be thinned to aleph1 pairs, so it is in an earlier model.
- *(i)* Correct. *(ii)* Correct: with one u and one pattern, r and p_xi are compatible iff no [s] of r inside U_n contains a point of p_xi forbidden for U_n. The [s] are clopen, and r <= p_zeta, so this holds for all z near z_zeta. The tuples must have one length, which is one more thinning. The labels are finite sequences from the *fixed* set X, so X must be in the model where Theorem Z starts.
- *(iii)* Correct. I checked the point that looks suspicious, "Y* is in the ground model": its definition uses only H, gamma_0, w and L, and H is a subset of a countable set of the ground model. This is where countability of the index set is used.
- A Souslin tree is ccc and adds no reals. So it is a legitimate free iterand, and (iii) applies to it.

### 2.5 Cell 7
*Base.* With all a_xi added at coordinate 1 over V and labels in V: one length l for the conditions at e_xi, a zeta such that y_zeta is a limit of uncountably many y_xi, q* = p_zeta. If r <= p_zeta, take xi with e_xi outside the root and the support of r, y_xi in O, e_xi > gamma, and extend a at e_xi by the value i on [l, M). Correct.
*s = aleph1, b = aleph1.* Recomputed; correct. In the second, only the value g(l') is used, so g need not be monotone. Uncountably many xi have the same m, so one application of (Pr) to a subset of omega1 is enough.
*A ground tree T0 (T rows).* By induction P_alpha is ccc in V[b0], hence T0 is Souslin in V[G_alpha], V[b0][G_alpha] has the reals of V[G_alpha], and Q(S_alpha), D_(alpha+1) and the levels are the same there. The proof of 2.2 uses only aleph1, a Delta-system and the chain condition below, all available in V[b0]. The free posets are countable or sigma-centred. Correct.
*Plain S.* The property is (Pr) without labels for w = (x_xi : xi in A), with N(l,M) the ball of radius 2^(-M) at x_l, l outside A. Theorem Z never uses that the index set is countable. *Cohen forcing:* (i). *Souslin trees:* the closure K of the tails of B is closed and coded in the ground model, {xi in A : x_xi in K} is there and uncountable, and (Pr) *of that stage* gives l outside A with x_l in K. Then x_l is a limit of each tail of B, as every tail beyond gamma_0 is dense in K. Correct; note that (Pr) of the stage has to be used, since K is not in V[G_beta].
A exists: list the closed sets of V[G_beta] that contain x_xi for uncountably many xi in type omega1 by CH, and at step alpha put one new index of the alpha-th set outside A and another new index into A.
*End:* a relatively closed set of X that contains uncountably many x_xi, xi in A, contains x_l, l not in A. So {x_xi : xi in A} is not a relative F_sigma set. Every uncountable Q-set has a subset of size aleph1 that is a Q-set. Correct.

### 2.6 Cell 3
Let c_xi, xi < omega1, be increasing mod finite and N(l,M) = {c : c(j) >= M for some j <= l}.
*(Pr) => `LabelledUnbounded` (PROVED HERE).* Suppose D refutes the latter: for each rho there are a label y_rho, at which the relation P of D is total, and m_rho such that c_rho(n) < v whenever n >= m_rho and P(n,v) at y_rho. Take uncountably many rho with one m and *one restriction t = c_rho|m*. Let (zeta, y), l be given by (Pr) for these (rho, y_rho).
For m <= j <= l choose v_j and a neighbourhood O_j of y with P(j, v_j) at all labels in O_j. Let O be the intersection of the O_j and M larger than all v_j and all values of t. (Pr) gives rho with y_rho in O and c_rho(j) >= M for some j <= l. By the choice of M, j >= m, so c_rho(j) >= v_j and P(j, v_j) at y_rho. Contradiction. QED
*`LabelledUnbounded` => (Pr).* The draft's proof is correct; it uses `Hits.up`, that is, that the family increases.
*Ultrafilter posets.* `In.exists_preserving` asks at the stage model for CH, a surjection of omega1 onto the labels, the data of `Frame.In` (absolute, apart from an enumeration of codes, which CH gives) and `LabelledUnbounded`. The stage models have CH: each stage has a dense set of size aleph1, including the tower posets, whose conditions are reals of the stage. `LabelledStage.keep` and `unbounded_succ` then give `LabelledUnbounded` one step later, with no assumption on how the stage model was obtained. So towers before and after do no harm. The poset is sigma-centred and adds a set not split by the stage.
*(Pr) gives b = aleph1.* If g bounds the family, uncountably many c_xi are below one g' everywhere; (Pr) with M > max of g'(j), j <= l, is a contradiction.
*Q rows.* The ground must be M_0[g], g a sequence of aleph1 Cohen reals, and X the reals of M_0. Here X must not be the set of all reals of the ground (the library's note gives the reason). The draft says this through its reference to `CanjarQSet/Ground.lean`.

## 3. The thirteen values

In all nine rows: CH holds at every stage before omega2 and each iterand has size at most aleph1, so c = aleph2 (~BN, C2). Cohen reals are added cofinally often, so cov(M) = aleph2, hence d = aleph2 (Me, R).
cov(M) > aleph1 also gives ~Z (every set of aleph1 reals is Rothberger) and ~Pa (in a partition of [0,1] into aleph1 closed sets take the union U of the interiors; the complement is nonempty since [0,1] is connected, one piece has interior in it, and near such a point each gap has its endpoints, hence itself, in that piece). Towers give non(M) = aleph2 (M). b = aleph1 gives ~Hu, t = aleph1 (~C), ~TC, ~Co, ~O1 (`O1 => Hu`), ~OC, ~PF.

| Row | D | X | E | O | Why |
|---|---|---|---|---|---|
| 7 power T | yes | yes | yes | no | ground CH, 2^aleph1 = aleph3, T0 (LEAN `exists_ctm_ch_large_power`); c < 2^aleph1 excludes Q-sets |
| 7 plain T | yes | no | yes | no | collapse of 2^aleph1 to aleph2 with conditions of size aleph1: no new omega1-sequences, so all other values stay (LEAN `realised_of_collapse`), and Tr stays false (Lemma A) |
| 7 plain S | yes | no | yes | yes | GCH, all Souslin trees; property A |
| 7 Q T | yes | no | no | no | GCH, T0, X the ground reals |
| 7 Q S | yes | no | no | yes | the same with all Souslin trees |
| 3 power T | no | yes | yes | no | as 7 power T with the ultrafilter posets, no labels |
| 3 plain T | no | no | yes | no | collapse |
| 3 Q T | no | no | no | no | M_0[g], ultrafilter posets; a ground tree is kept, all free posets are sigma-centred |
| 3 Q S | no | no | no | yes | the same with all Souslin trees |

*No Souslin tree at the end (S rows).* A Souslin tree of the last model has size aleph1, is in some stage and is Souslin there and later, so the bookkeeping meets it. GCH gives 2^aleph1 = aleph2 at each stage, so there are aleph2 tasks. In the power rows no task has to be listed: at each stage any one ultrafilter will do.
*Q rows.* 2^aleph1 = c follows from the Q-set. Every subset of X is in some stage, since |X| = aleph1.
The entries of `values-axioms.yaml` for the nine rows were compared with this section (the values common to all rows by a script, D, X, E, O by eye): they agree.

## 4. Does the method prove too much?

*Rules that give Tr.* The only one in `universe-theorems.yaml`, `universe-properties.yaml`, `universe-principles.yaml` and the `values-*.yaml` files is OC => Tr. In the nine rows b = aleph1, so OC fails. The rules BN, BL, LB => ~Tr are not involved: with cov(M) > aleph1 the hypothesis LB fails.

*OCA by the same kind of iteration.* The proof that Phi is nontrivial allows every ccc free iterand, so no such iteration can force OCA. One sees where the usual construction breaks. At lambda in C of cofinality omega1 the iterand is Q(S_lambda). After it, F_lambda induces Phi on all reals B of V[G_lambda]; so the pairs (B, Phi(B)) of that model are covered by the countably many sets "F_lambda[B] and Phi(B) agree above n". The colouring that would yield a trivialising function is therefore already countably homogeneous on V[G_lambda] at stage lambda+1. MA is possible, as in Shelah-Steprans. No conflict.

*Theorem A'' (`axioms-check-4.md`), Tr in the Q and plain rows of cells 3 and 7.* Its iterands are sigma-centred posets, Souslin trees or colour posets, and T_lambda at guessed stages. In our iteration T_lambda could only be used at a free coordinate. There Phi restricted to V[G_lambda] is induced by some F_theta, theta < lambda, so it is never a guess of a nontrivial automorphism.
At lambda in C of cofinality omega1 the restriction is nontrivial (the argument of 2.0 for lambda in place of omega2 works when C cap lambda is unbounded), but the iterand is Q(S_lambda), which is not in the list of A''. So the two theorems have disjoint hypotheses, exactly at the stages where A'' does its work.

*Theorem T (`axioms-check-8.md`, `values-Tr-2.yaml`), Tr in the power rows.* Countable supports, with S* at a stationary set of stages. No tower stage occurs, and towers with countable supports are not defined. No conflict: `tr-cell7-power-tree` and `tr-cell3-power-tree` and the rows here differ in Tr only, so Tr is independent of the 13 values there.

*Could Theorem Z keep non(M) = aleph1, against 2.0?* That would refute it. It cannot be expressed: in (Pr) the sets N(l,M) are fixed at the start and l depends on Y alone, so (Pr) speaks about cluster points and runs. To say that w is nonmeagre one needs, for each new pair (interval partition, z), a term of w that matches z infinitely often; new pairs are not indices.
*Could it keep b = aleph1 or s = aleph1 too often?* Hechler forcing adds a bound for the g_xi, so it does not keep (Pr) for runs; it is excluded by the hypothesis on free iterands, as it must be. The ultrafilter posets destroy (Pr) for N_0, N_1 (s becomes larger) and keep it for the c_xi. This is consistent with cell 3.
*Could it give the missing rows?* For the power S rows R is not ccc, so it cannot be an iterand. For cell 3 plain S the ultrafilter poset must keep property A, and nothing in section 4 says so. The draft claims neither.

*Do later iterands spoil a tower?* The tower needs from later stages only that A_xi, F_xi and the relations between them are absolute, and that omega1 is preserved. Its coherence is a statement about reals already present. The new reals in V[G_(xi+)] added after stage xi+1 are the only later objects that F_xi must handle, and it handles them as a permutation of omega; the next tower element promises them.

## 5. Entries of values-axioms.yaml

These nine may be marked `checked: true`, with the source extended by "as repaired in axioms-check-11.md 2":
`axioms6-cell7-power-tree-not-tr`, `axioms6-cell7-plain-tree-not-tr`, `axioms6-cell7-plain-souslin-not-tr`, `axioms6-cell7-qset-tree-not-tr`, `axioms6-cell7-qset-souslin-not-tr`,
`axioms6-cell3-power-tree-not-tr`, `axioms6-cell3-plain-tree-not-tr`, `axioms6-cell3-qset-tree-not-tr`, `axioms6-cell3-qset-souslin-not-tr`.
The other `axioms6-*` entries belong to methods 1 to 3 and were not examined. The repairs of errors 1, 2 and 4 are new proofs by this referee and have had no second reader.

## 6. Order of lemmas for Lean

Cheapest row: **cell 7 power T** (Cohen reals and towers only; no labels, no Q-set posets, no bookkeeping of names). Cell 7 plain T then costs one more lemma.

1. *ZFC, no forcing.* A coherent system (A_xi, F_xi, B_xi), xi < kappa, with the B_xi increasing, closed under F_xi^(±1), with union P(omega), gives a `LiftedAut`; if each candidate psi differs from some F_xi on an infinite set with a witness Z in B_xi, it is not induced. State it for a transitive model as the negation of `AutomorphismsInducedIn` (`UniverseProperties/TrivialAutomorphismsPrinciple.lean`).
   The file has `AutomorphismsInduced.tr` only. For ~Tr one needs the converse, Tr => `AutomorphismsInduced`: pass from a lifted automorphism to a homeomorphism of `BetaNatRemainder`, and use `RemainderCH.exists_map_of_isTrivial` (`Resolved/RemainderNontrivialUnderCH.lean`).
2. *The poset Q(S) in one model.* Finite partial permutations with blocks; transitivity; density of height, index and promises; the exchange of two values (2.0). Centred when the index set has a cofinal countable subset. Copy it to omega1 under CH in the way of `Forcing/RandomTreeIteration/Copy.lean`.
3. *non(M) > aleph1* from two members of a tower (2.0), then `not MeagreUniformityEqAleph1In`; compare `RandomTreeIteration/Reals.lean`.
4. *The iteration.* `fsIterPoset` with `fsIter_hasCCC` (`Forcing/Iteration/FiniteSupport.lean`) and the `Book` interface of `QSetIteration/Stage.lean`. The library wants each iterand to be ccc at its stage. At cofinality omega1 this comes from P_(eta+1), so the book has to be built by a recursion that carries the chain condition along.
5. *D_alpha and Lemma M.* The main cost. Explicit lists of promises with levels in the support, density by induction, merging for disjoint supports. State Lemma M once, over V[G_(mu+)], for both cofinalities; do not formalise the draft's cases (c) and (d) separately.
6. *Theorem Z.* `CatchesLabelled` (`RandomTreeIteration/Labels.lean`) already has the form of (Pr), with N(l,M) as a family E of sets of indices. Use the unlabelled `Catches` first. Limits and Cohen stages: `catches_extend_spined` and `Tempered` (`RandomTreeIteration/Step.lean`). New: one successor lemma for tower stages, whose hypothesis is `Catches` at mu+ and not at eta. The compactness of n^omega can follow `exists_clustered` and `IsUltra` (`Copy.lean`, `Narrow.lean`).
7. *b = s = aleph1.* `Catches.runs`, `HasRuns.boundingNumberEqAleph1In`, `HasRuns.splittingNumberEqAleph1In` (`RandomTreeIteration/Runs.lean`), with `segments` and `cones` of the first aleph1 Cohen reals (`SouslinFree/Catch.lean`). Nothing new.
8. *The tree.* `fsIter_sigmaCentred_preserves_binarySouslinTree` covers only sigma-centred iterands. At tower stages of cofinality omega1 run items 4 and 5 in V[b0]. This is the second new cost.
9. *Ground and row.* `exists_ctm_ch_large_power` (`LargePower/Ground.lean`), then the profile as in `LargePower/Models.lean`.
10. *Plain T.* `realised_withTree_of_power` (`PowerCollapse/Realised.lean`) and Lemma A in the form: `AutomorphismsInducedIn` is the same in both models, from `powersetIn_omega_eq` (`PowerCollapse/Sequences.lean`).
11. *Next rows.* Cell 7 Q T and Q S: labels, `catchesLabelled_extend`, `RandomTreeIteration/QSet.lean`. Cell 3 power T: `CanjarIteration` (`exists_preserving`, `exists_stage`). Cell 3 Q T and Q S: `CanjarQSet` with both halves of 2.6; `LabelledUnbounded.catches` and `of_catches` give them if (Pr) is stated as `CatchesLabelled` with the family `starts`, so Lemma 4.3 is then not needed. Cell 7 plain S last.

## 7. What was not checked
- Lean proofs: only statements and headers were read, and nothing was built.
- That D_alpha is dense was taken from `axioms-check-4.md` 6 after checking that zeta+ in place of zeta+1 changes nothing. It is the fact on which Lemma M rests, so it should be the first thing written out for Lean.
- The facts of ZFC used for ~C, ~TC, ~Co (t <= b, MA(aleph1) => b > aleph1) are the library's rules.
- No literature search was made. Nothing here is claimed to be new. No memory note was used.

Time (UTC, 23 December 2026, from `date`): reading and reconstruction from about 02:47; library comparison until 02:53:33; then writing.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
