# Referee report on g3 (axioms-check-4.md, section 5), on the four repairs, and on g4

Scope: section 5 (g3), the four repairs at the head, and gap g4 of `axioms-check-4.md`; the six unchecked entries of `values-Tr.yaml`. I wrote none of these. Notation of that report; "4: 5.2" means its section 5.2.
Labels: PROVED HERE; LIBRARY (statement read in the Lean sources, nothing was run); PUBLISHED (read).
Tr is read from Lean: `IsTrivialBetaNatAutohomeo h` says that some bijection between two cofinite sets induces h, and Tr says this for every autohomeomorphism h of beta N \ N. It contains no other coherence or tower statement. Inducing by a function instead of a bijection is equivalent for automorphisms (`exists_perm_of_addMap`).

## 0. Errors first

1. **The end of the proofs of Theorems A' and A'' uses towers that may be too late (4: 3.5; the same in 6.3 of `axioms-check-3.md`).** For omega^omega-cohere and P-cohere a tower cofinal in V[G_lambda], lambda in S21, is chosen. It lies in no V[G_nu], nu < lambda.
   The lemmas 3.2 and 3.6 protect only towers of V[G_nu] with nu < mu against T_mu. If the iterand at lambda is T_lambda itself, nothing shows that T_lambda leaves this tower unfilled: its reals are Cohen over N_delta, not over V[G_lambda].
   *Repair (complete), 2.6 below:* use only those lambda at which the diamond sequence does not guess a suitable name, for instance guesses the empty set. They form a stationary set. There the iterand is prescribed to be Cohen forcing.
2. **The library's preservation theorem for colour posets needs one more hypothesis than 4: 5.4 states.** Countable linearly ordered sets of predecessors and no uncountable chain do *not* give countable traces.
   *Counterexample:* 2^{<omega} together with aleph1 branches, ordered by extension. In the colour poset the traces on the countable set 2^{<omega} are uncountably many. `hasCountableTraces_colourPoset` has the hypothesis `hanti`: pairwise incomparable sets are countable.
   *Repair:* put this into clause (c) of Theorem A''. `exists_thinOrder_antichain` gives orders with this property for all Souslin trees of an extension, so still every Souslin tree is destroyed. The tower lemma of 4: 5.4 is right without it.
3. **The maximal principle is used for a statement that may fail on some branches (4: 5.1, 5.2).** The S-name of (Phi, I) can only be required to be a nontrivial automorphism with an ideal having (S+), (L) below some s0 in S. But 5.2 needs "1_S forces omega \ B_delta not in I".
   *Repair:* let the name I denote the ideal of finite sets on the branches not through s0. This ideal has (S+) and (L). All steps of 5.2 use only (S+), (L), so they hold for 1_S. In 5.3 treat only pairs (s, Y) with s below s0.
4. **g4 is not a gap for the power rows with a Souslin tree, by a proof that needs no guessing (section 5; PROVED HERE, no second reader yet).** Cells 1 and 5 need no large cardinal. Cells 3, 7, 8 use one inaccessible cardinal. The power rows *without* Souslin trees stay a GAP; section 6 reduces them to one lemma.
   So the sentence "*Missing, precisely*: a model of Tr with cov(M) > aleph1 and 2^aleph1 > c" of 4: section 7 is out of date if section 5 is confirmed.
5. Smaller points. (a) The iterand of clause (d) must state that lambda is a limit of the ordinals lambda_delta at which the guess was reflected. (b) In plain T, "3.6 applied to S x S0" uses that S0 is still Souslin, hence adds no reals, over V[G_nu][b]; this is part of the joint induction in 2.1. (c) The condition on the orders of the colour posets must hold in V[G_nu] *for every S-generic branch*, not only for one.

I tried to refute each remaining claim and did not succeed.

## 1. Verdicts

| Claim | Verdict |
|---|---|
| Theorem A' (`axioms-check-3.md` 6.1) with the first three head repairs | CORRECT AFTER REPAIR (item 1) |
| Head repair 1: killing step for X and all finite changes X symdiff Delta | CORRECT |
| Head repair 2: "choose A one stage later" | CORRECT |
| Head repair 3 (Theorem B): p<mu> takes the promises of level < mu from coordinates above mu | CORRECT |
| Head repair 4: MF and ~O1 through the entangled set | CORRECT |
| g3, chain condition with S Souslin throughout | CORRECT (2.1) |
| g3, bookkeeping of S-names in length omega2 | CORRECT AFTER REPAIR (item 3) |
| g3, one tower for all branches | CORRECT (2.3) |
| g3, killing below S | CORRECT AFTER REPAIR (item 3) |
| g3, colour posets fill no unfilled tower | CORRECT (2.5) |
| g3, colour posets keep the rows | CORRECT AFTER REPAIR (item 2) |
| g3, limits of cofinality omega and omega1 | CORRECT (2.2) |
| g3, all 13 values and 2^aleph1 = c | CORRECT (3) |
| Tr after the final forcing with S | CORRECT AFTER REPAIR (item 1). It is proved in V[G][b]; it is not deduced from Tr in V[G] |
| Six entries `tr-cell{1,3,5}-plain-{tree,souslin}` | CORRECT; `checked: true` is justified (section 4) |
| g4, power T, cells 1 and 5 | PROVED HERE, over ZFC (section 5) |
| g4, power T, cells 3, 7, 8 | PROVED HERE from an inaccessible cardinal (5.7) |
| g4, power S, all five cells | GAP (section 6) |

## 2. Reconstruction of g3

V satisfies CH, 2^aleph1 = aleph2 and diamond on S21. S is a Souslin tree of V, b a generic branch. P is the finite-support iteration of length omega2. V_nu = V[G_nu].

### 2.1 Chain condition; S stays Souslin
By induction on nu: P_nu x S is ccc. Then S is Souslin in V_nu, so it adds no countable subset of V_nu, and V_nu[b] = V[b][G_nu] has the reals of V_nu. Hence each iterand is the same poset, with the same countable subsets, over V[b], and P_nu is the finite-support iteration of the same iterands over V[b].
It remains to see that each iterand Q is ccc in V_nu[b].
* Sigma-centred: the decomposition in V_nu still works.
* T_lambda: let A be a maximal antichain in V_lambda[b]. For club many delta the set A cap T_delta is maximal in T_delta and in N_delta[b]. It is a countable subset of N_delta, so it is in N_delta. It was sealed at delta. So A is contained in T_delta.
* Colour posets: the order is thin in every extension by S, so the poset is ccc in V_nu[b].
At limits the finite-support theorem is applied in V[b]. This proves the induction step. In plain T the same is done with S x S0 for S. So S0 is Souslin in V_nu[b] for every nu.

### 2.2 Limits and towers
A tower of V_nu[b] without filler: suppose q in the iterand (or a limit) forces f to fill it. For aleph1 many a choose p_a below q and m_a = m deciding "agreement above m".
* If uncountably many p_a are pairwise compatible, the corresponding h_a agree above m and their union is a filler. This handles sigma-centred posets (one centred piece).
* Cofinality omega1: f is in an earlier model.
* Cofinality omega: uncountably many p_a lie in one P_{alpha_n}. By ccc some condition forces uncountably many of them into G. So there is a filler at stage alpha_n.
* T_lambda: a filler f in V_lambda[b][H] is in N_delta[b][c], c Cohen over N_delta[b]. It has a name for the countable poset T_delta, which is in V_lambda[b]. By the first point there would be a filler there.
All arguments run over V[b].

### 2.3 One tower for all branches
Work in V_lambda with S-names. Given s and gamma, let R = omega \ B_gamma, so 1_S forces R not in I. Iterating (S+) gives F_sigma, sigma in 2^{<omega}, with F_empty = R, F_sigma the disjoint union of F_{sigma0} and F_{sigma1}, none in I. This is a real, so s_1 below s decides it.
For any branch b' let Z(b') = {sigma : R \ F_sigma in I^{b'}}. For incomparable sigma, tau the sets F_sigma, F_tau are disjoint, so R is the union of R \ F_sigma and R \ F_tau. As R is not in I^{b'}, Z(b') is a chain. Its union z(b') is in 2^{<=omega}. S is ccc and adds no reals, so z(b') has countably many values in all.
Take z in 2^omega different from them. (L) gives, below s_1, a set F not in I almost contained in each F_{z|k}. Put E = F cap R. For each b' some z|k is not in Z(b'), and R \ E contains R \ F_{z|k} mod finite. So 1_S forces R \ E not in I.
Limits delta: countable maximal antichain (r_n) of S, r_n deciding C_n not in I almost disjoint from the earlier B's. One C almost contains all C_n and is almost disjoint from all earlier B's. So 1_S forces C not in I. The construction is in V_lambda, and one tower works for every branch.

### 2.4 Killing
By CH in V_lambda there are aleph1 pairs (s, Y), s below s0, Y a T_lambda-name of a real. Each real of V_lambda[b][H] has such a name in V_lambda, since S adds no countable set over V_{lambda+1}. For (s, Y) take E and s' from 2.3. In N_{delta+1}[b], b through s', let X be generic. If the claim fails for all X symdiff Delta, with Delta finite,
then Phi on a comeagre part of a clopen piece of P(E) is one of countably many Borel functions with codes in N_delta. (S+) and `mem_Jcont_of_relComeager` put E into triv(Phi). Contradiction. So s'' below s' decides a good Delta, Phi(E), and Phi of the generic set. The dense sets D_m computed from these values are in N_{delta+1}, and are sealed.
The set of the s'' is dense below s0 for each Y, so s0 forces that no T-name fills the tower.

### 2.5 Colour posets add no filler
Let (X, <) have countable linearly ordered sets of predecessors and no uncountable chain, and let p_a (a in A, m fixed) be as in 2.2. K is the poset of finite subsets of A whose members conflict pairwise (h_a(j) != h_{a'}(j) for some j >= m).
1. K^n is ccc: thin to a Delta-system. The least nonroot index a_xi in the xi-th tuple has B_{a_xi} \ l inside all the others, with equal values there. If no two h_{a_xi} conflicted above l, the tower would have a filler. A conflict at j >= l between a_xi and a_eta is a conflict of all pairs of nonroot indices.
2. K adds no uncountable chain to X. The proof in 4: 5.4 is right. It uses only that K x K is ccc.
3. So the colour poset is ccc after K, while an uncountable generic clique gives aleph1 pairwise incompatible p_a. The argument of Baumgartner, Malitz and Reinhardt for ccc applies to orders that are not well founded: use a uniform ultrafilter on aleph1 to get two elements below one element. They are comparable since predecessors of a point are linearly ordered. PROVED HERE.
A trivialisation of an automorphism on a set outside the ideal would also be a filler. So nothing else about "adding trivialisations" has to be shown: the killed towers stay unfilled, and Phi of the generic X would fill them.

### 2.6 The end, with the repair
Let Phi be a nontrivial automorphism in V[G][b] (s0 forces this). Dow's Lemmas 2.4 and 2.9 (PUBLISHED, read; reproved) give (S+) and (L) for I = triv(Phi) restricted suitably, from two principles:
* omega^omega-cohere: a coherent family of functions on the sets below f, f in omega^omega, is induced by one function mod finite;
* P-cohere: the same for a P-ideal that is ccc over fin.
Suppose one fails, by a family h. Club many lambda in S21 reflect this. The set of those lambda in S21 at which the diamond sequence guesses the empty set is stationary. Take lambda in both. The iterand at lambda is Cohen. A tower cofinal in V_lambda[b] has no filler in V_lambda[b]. By 2.2 it has none in V_{lambda+1}[b].
It is in V_{lambda+1}, so earlier than every later T_mu, and 2.2, 2.5 apply. The rest of 4: 3.5 is right: restrict the tower to the set below a later Cohen real, or to a member of an ADF family; the restriction still has no filler; but h supplies one.
If both principles hold, diamond guesses (Phi, I) at some lambda, the iterand is T_lambda, and the tower (B_a, Phi(A_a)) of V_{lambda+1} has no filler there. All later T_mu have mu > lambda, so it stays without filler. But Phi(X_T) gives one. Hence Tr in V[G][b].

### 2.7 MF
The entangled set of 4: 5.5 is right. The countable set F_0, dense in F, is in some M_xi, and a member f of F above xi is Cohen over M_xi, so the closure of F_0 contains a neighbourhood of f. Preservation was checked for sigma-centred posets, limits, T_lambda and ADF (through closed sets), and colour posets (boxes for pairs with different index, long tuples for equal index).
MF implies ~O1, ~OC and ~PF.

## 3. The 13 values in the plain rows
S adds no reals, so s, b, d, cov(M), non(M), c and the partition statement are those of V[G]. P has a dense subset of size aleph2 and is ccc, so c = aleph2 = 2^aleph1 there, and also after S.
* t = aleph1 and no uncountable Q-set: `souslinTree_towerNumberEqAleph1In`, `souslinTree_not_existsQSetIn` (LIBRARY).
* cov(M) > aleph1 by the Cohen reals. So d > aleph1, every set of aleph1 reals has strong measure zero (Borel conjecture fails), and there is no partition of [0,1] into aleph1 closed sets.
  For the last: if C_i are such sets, F = [0,1] minus the union of their interiors is nonempty, closed, and each C_i is nowhere dense in F. So aleph1 nowhere dense sets cover the Polish space F.
* Cell 1: Hechler and MP(U) give b, s > aleph1. Cell 3: MP(U) with an unbounded increasing family kept (`exists_preserving`, whose hypotheses are CH, `Stems`, `Unbounded`), s > aleph1 = b. Cell 5: Hechler; `EventuallySplits` is kept by Hechler, Cohen, T_lambda, ADF and by colour posets (`eventuallySplits_of_countableTraces`, with item 2). non(M) >= s, b in all three.
* Plain T: S0 is left. Plain S: each Souslin tree of V[G][b] gives an order in some V_nu which is thin, with countable antichains, in every extension by S. Its colour poset is used later, so the tree is destroyed.

## 4. The six entries of values-Tr.yaml
I compared the six entries by a script with the cell table of `notes/forcing/universe-combinations.md` and with C2, ~TC, BE / ~BE, ~CT (cells 1, 5), Tr, MF, ~O1, ~OC, ~PF. All codes agree, none is missing, none is extra. With the repairs of section 0 I recommend `checked: true` for all six. I did not change the file.

## 5. g4: Tr in the power rows with a Souslin tree. PROVED HERE, needs its own referee

The idea is that of Farah and Shelah (arXiv 1112.3571, PUBLISHED, read): use one definable poset that treats all automorphisms, so that nothing is guessed and 2^aleph1 does not matter. They use a measurable cardinal and bounding posets. Changes here: Cohen and dominating reals are allowed, and they replace the large cardinal.

**Theorem P.** Let V satisfy CH, with 2^aleph1 arbitrary. Let P be the countable-support iteration of length omega2 with these iterands: S* on a stationary set E1 inside S21; Cohen forcing on a stationary set E2 inside S21 disjoint from E1; at the other stages, Cohen forcing and Mathias forcing, or Cohen and Hechler forcing, each cofinally often. Then V[G] satisfies Tr, c = aleph2 = b = cov(M), and 2^aleph1 has its value in V.

*S\*.* A condition is (I, f), I a partition of omega into finite intervals, f a partial function from omega to 2 whose domain is disjoint from infinitely many I_n. (I, f') extends (I, f) if f' contains f. The generic real x is the union of the f. The largest condition is a new element; the first step chooses I.
For fixed I the poset is `FinitelyDecisive`: keep finitely many intervals free, treat the finitely many assignments on them one after another by finite extensions of conditions, and free a new interval only when the bound 2^n allows it. So it is proper, omega^omega-bounding, `RowPreserving`, and keeps Souslin trees (`rowPreserving_of_finitelyDecisive`, `preservesSouslin_of_finitelyDecisive`).

### 5.1 Coding
All iterands are definable without uncountable parameters, their conditions are reals, and for each countable transitive model N of a large part of ZFC and p in Q^N there is q <= p which is Q-generic over N. By the usual induction for countable supports:
(a) the conditions with countable support w and coordinates that are Borel functions of the earlier generic reals in w are dense; (b) if N contains the code of such a condition r (for the iteration along w, of countable length), there is q <= r in P that forces (x_eta), eta in w, to be generic over N.
Consequence. Let q be coded and psi Borel. If q forces psi(x), then N satisfies "q forces psi" for every candidate N containing the codes: otherwise some r <= q in N forces the negation, and (b) gives a contradiction. If some candidate N satisfies "q forces psi", then some q' <= q forces psi. So "q forces psi" is a Sigma^1_2 relation of the codes (some countable wellfounded N ...), and equivalent to this form.

### 5.2 Baire property
Let W = V[G_xi], cf(xi) = omega1. In W every Sigma^1_2 set A with a real parameter has the Baire property. *Proof.* The parameter is in V[G_eta], eta < xi. A is a union of aleph1 Borel sets with codes in V[G_eta], and CH holds there. A Cohen real followed by a dominating real, at stages between eta and xi, makes the union of all meagre sets coded in V[G_eta] meagre.
Let B_i be the Borel sets, U_i open with B_i symdiff U_i meagre and coded in V[G_eta]. Then A \ (union of U_i) is meagre in W, and (union of U_i) \ A is meagre since countably many U_i have the same union. QED
So Sigma^1_2 relations have uniformising functions that are Baire measurable on their domains (Kondo; LIBRARY `exists_coanalytic_uniformization`).

### 5.3 Reflection
Let 1 force Phi to be a lifting of an automorphism. CH holds in V[G_xi], P has the aleph2-chain condition. So for club many xi in S21, Phi_xi = Phi restricted to W is in W, and (H(omega1)^W, Phi_xi) is an elementary submodel of (H(omega1)^{V[G]}, Phi). So triviality of Phi_xi, "a is in triv", and "triv is meagre" are absolute between W and V[G].

### 5.4 triv(Phi) is not meagre
Otherwise some interval partition I has: no a in triv(Phi) contains infinitely many I_n (LIBRARY-type fact on ideals; standard). Take xi in E1 in the club, with I and this property in W. In the tail over W choose a coded q, with first coordinate (I, f) and support w, and a Borel name y with q forcing y = Phi(x_xi).
Let D = omega \ dom f. Choose a, a union of infinitely many I_n inside D such that infinitely many others remain in D. For b inside a let q_b be q with f enlarged by the characteristic function of b on a. Then q_b forces y cap Phi(a) =* Phi(x cap a) = Phi(b).
Let theta(b, e) say: some candidate N satisfies "q_b forces y cap Phi(a) =* e". This is Sigma^1_2. It holds for e = Phi(b). If it holds for e, then some q' <= q_b forces e =* y cap Phi(a) =* Phi(b). So by 5.2 there is a Baire measurable lifting of Phi_xi on P(a). By `mem_Jsigma_of_baireMeasurable`, `mem_Jcont_of_Jsigma_partition` and `Jcont_subset_Jca`
(use a union of infinitely many disjoint subsets of a, each containing infinitely many I_n) some subset of a containing infinitely many I_n is in triv. Contradiction. QED
So triv(Phi) is not meagre. Hence it is dense: every infinite c has an infinite subset in triv (apply the criterion to intervals meeting c).

### 5.5 One function
Take xi in E2 in the club. x = x_xi is Cohen over W. Take q, y as before. Let theta'(a, h) say: h : a -> omega is one-to-one and some candidate N satisfies "q forces y cap h[a] =* h[x cap a]". For a in triv let h_a induce Phi on P(a), one-to-one after a finite change. Then theta'(a, h_a).
*Uniqueness.* Let a in triv and theta'(a, h), and suppose U = {i in a : h(i) != h_a(i)} is infinite. Some q' <= q forces the equation for h. Choose an infinite v in triv with Phi(v) almost contained in h[U]. For almost all l in v, h_v(l) = h(i) for one i = j(l) in U. Now q' forces, for almost all l in v: l in x iff h_v(l) in y iff h(j(l)) in y iff j(l) in x. As x is Cohen, j(l) = l for almost all l in v.
Then h(l) = h_v(l) = h_a(l) for almost all l in v, since h_v =* h_a on a cap v. But l is in U. Contradiction.
*Gluing.* E = {a : there is h with theta'(a, h)} is Sigma^1_2 and contains triv, so it is not meagre, and is comeagre in some basic open [s]. Let H be a Baire measurable uniformisation on it. So H(a) =* h_a for a in triv. Let M be a countable elementary submodel with the codes. Triv is invariant under finite changes and not meagre, so it has members in each [t] which are Cohen over any given countable model.
Take a in triv cap [s] Cohen over M and a' in triv cap [s] Cohen over M[a]. H(a) and H(a') agree on a cap a' above some m. So there are finite t, t' extending s and m such that this is forced by (t, t') over M. For i > m, |t'|, the value H(a)(i) is the same for all a in [t] Cohen over M with i in a: compare two such a with one a' in [t'] Cohen over both and containing i. Call it h(i). So h is in W.
For d in triv take a in triv cap [t] Cohen over a countable model containing M and d. Then h =* h_a on a and so h =* h_d on a cap d. The set a symdiff d is in triv, and Cohen over that model; after a finite change it is in [t]. So h =* h_d on d \ a as well. So h induces Phi on P(d) for every d in triv.
*h induces Phi_xi.* h is one-to-one off a finite set: otherwise some a in triv contains infinitely many disjoint pairs with equal value (triv is not meagre). Let c be a set in W. If Phi(c) \ h[c] is infinite, it almost contains Phi(d) for an infinite d in triv, d almost contained in c; but Phi(d) =* h[d]. If h[c] \ Phi(c) is infinite, it contains h[d] for an infinite d in triv, d inside c; but h[d] =* Phi(d), almost contained in Phi(c). Both are impossible.
So Phi_xi is trivial, and by 5.3 Phi is trivial. QED

### 5.6 Values without large cardinals
Let V = L[Add(omega1, omega3)]. It satisfies CH, 2^aleph1 = aleph3, and has a Souslin tree S0. S0 stays Souslin: S* and Mathias forcing by fusion (`preservesSouslin_of_finitelyDecisive`, `mathias_souslinDecides`), Cohen and Hechler forcing as sigma-centred posets, countable-support limits by the library's theorem (`mathiasIter_preserves_binarySouslinTree` is the model).
c = aleph2 < 2^aleph1 = aleph3 gives X, ~TC and E (no uncountable Q-set), and t = aleph1. cov(M) > aleph1 gives ~Z, ~Pa.
* *Cell 1, power T:* Cohen and Mathias stages. s, b, cov(M) > aleph1.
* *Cell 5, power T:* Cohen and Hechler stages. b, cov(M) > aleph1. s = aleph1 by `csIter_splittingNumberEqAleph1In`: it needs `RowPreservingFor` for `tailRows` at each step. Hechler: `supplies_hechler_rowPreservingFor`. Cohen: countable. S*: `RowPreserving` for all relations, above. In my first attempt I thought one ground set must contain many finite sets of growing size; this is not needed, the assignments are treated one at a time.
Values: cell 1 `~BN, X, ~D, Hu, Me, R, M, ~C, ~Co, E, ~O, ~Z, ~Pa, C2, ~TC, BE, ~CT, Tr, ~PF`; cell 5 the same with `D`. MF, O1, OC are not claimed. These are proposals for `values-Tr.yaml`, not `checked`.
In particular Tr is consistent with cov(M) > aleph1 and 2^aleph1 > c relative to ZFC.

### 5.7 Cells 3, 7, 8 (b = aleph1), from an inaccessible cardinal
Without dominating reals 5.2 fails as written. Let kappa be inaccessible in L and V = L[Col(omega, < kappa)][Add(omega1, omega3)].
*Claim.* In every V[G_xi], omega1 is inaccessible in L[r] for every real r. *Proof.* For a real a of V this is true, since a is in L[Col(omega, < alpha)] for some alpha < kappa. Let r be a real of V[G_xi]. By 5.1 (a), r = F(x restricted to w) with codes in a real a of V. Let N = L_mu[a], mu a cardinal of L[a] above the aleph_5 of L[a] and below omega1.
By 5.1 (b) and density, x restricted to w is generic over N for the iteration along w as computed there, which is that of L[a]. So r is in a generic extension of L[a] by a poset smaller than omega1. QED
So for each r the reals Cohen over L[r] form a comeagre set, and every Sigma^1_2(r) set has the Baire property (Solovay's argument with Shoenfield absoluteness). The rest of the proof uses no dominating real.
* *Cell 3, power T:* Cohen and the forcing with big families. Its conditions are pairs of reals, bigness is arithmetical (`big_iff`), and the skeleton argument uses only countably many dense sets, so it has generic conditions over all candidates. It keeps Souslin trees (`FilterMiller/Souslin.lean`) and adds unsplit reals, so s > aleph1. b = aleph1: `fmPoset_rowPreservingOn` and `RowPreserving` for S* and Cohen give the hypothesis of `catchesRows_iterate_on`.
* *Cell 7, power T:* Cohen and the poset with narrow sets (sigma-centred, definable): `supplies_narrow_rowPreservingOn`; non(M) > aleph1 = b = s.
* *Cell 8, power T:* Cohen alone. S* and Cohen are `RowPreserving`, so non(M) = aleph1, hence b = s = aleph1.
Values as in the power T rows of these cells with C2, ~TC, ~BE, Tr, ~PF. I do not know whether the inaccessible cardinal can be removed here. What is needed is the Baire property for the two relations theta, theta' only.

### 5.8 Points a second reader should attack
(1) 5.1 (b) for lengths w with iterands prescribed by labels, and for Mathias, Hechler and big-family forcing over models N that are not elementary. (2) The choice of a in 5.4 and that q_b is a condition whose later coordinates still make sense. (3) Uniqueness in 5.5. (4) The Souslin tree through the mixed iteration (each iterand has a library or fusion proof, the mixture is not in the library).

## 6. g4: power rows without Souslin trees. GAP
Cohen reals add Souslin trees, so a poset destroying trees must be used cofinally. The library's R (`TreePoset.treePoset`) adds no reals, but its conditions contain *promises*, which are uncountable sets. A candidate N that is not the collapse of an elementary submodel has promises that mean nothing in W. So 5.1 (b) fails for R.
Let P^- be the iteration with the same real stages as P and without R, and let x be the sequence of the generic reals at the real stages of P.
**Reduction (PROVED HERE).** Suppose, over each V[G_xi], that (PR): x restricted to the tail is generic for the tail of P^-, and every real of V[G] is in V[G_xi][x]. Then P gives Tr, as in section 5. *Proof.* Let q in the tail of P force y = Phi(x_xi). Below q we may assume y = z(x) for a P^- name z. Let p in the tail of P^- be coded and below the projection of q.
A generic x through p extends to a generic G containing q, so z(x) =* Phi(x_xi). This also holds for conditions p_b <= p. So theta and theta' can be defined with P^- and p in place of P and q. The rest is unchanged. QED
*What is missing*: (PR) at limits of cofinality omega. The tool should be the library's proof that iterations of R add no reals (`NoNewReals/`: uniform extension of filters, `Info`, `Engine`), relative to x: at an R-stage one chooses a filter over K[x] with lower bounds for all traces with names in N, K in N. A real depends on x in the desired way for one K.
But the real coordinates of the resulting condition must be generic for the larger models as well, and they are then not Borel functions of x known in V. I have no proof that they can be so chosen, and no counterexample.
Other attempts: (i) R after the whole definable iteration: CH is gone, and a poset with countable conditions of this kind may collapse c; Tr would not follow either. (ii) Specialising posets with finite conditions: a node above level delta restricts infinitely many nodes below, so the part below delta is not completely embedded, and 5.1 (b) fails.

**Time log for g4 (`date`).** Start 01:49:09 UTC, 23 December 2026. End: 02:04:25 UTC (more than 15 minutes, including the writing of sections 5 and 6 and a last check of 5.4, 5.7 and the reduction).

## 7. The four repairs at the head of axioms-check-4.md
1. *Killing.* With only one generic X the argument of `axioms-check-3.md` does not exclude that Phi(X cap E) is computed correctly by accident. With all X symdiff Delta one gets countably many Borel functions Psi_{p,u,v} covering a relatively comeagre part of P(E). Then E is in triv. dom s cap E is finite, so the changes are automorphisms of the poset. CORRECT.
2. *A one stage later.* If A is chosen in V[G_nu], x_xi, xi in A, may be decided by the earlier model; one stage later A is Cohen over the model containing X, and the relative F_sigma argument works. CORRECT.
3. *p<mu>.* Checked against math/0011166, section 2 (PUBLISHED, read): the exactness clause gives p^+ >= p; density by induction at beta + 1; for the amalgamation the promises of p(alpha) are put on all delta_i, those of q of level below mu on all gamma_i, and each coordinate is bound to its predecessor. p<mu> needs a coordinate above mu; alpha is one. If p has no other coordinate in C above mu the argument is the same. CORRECT.
4. *MF.* 2.7. CORRECT.

## 8. Order of lemmas for Lean
Theorem A'
1. ZFC: if Phi is given by countably many Baire measurable functions on a relatively comeagre part of P(E), then E is in `Jcont`. Uses `mem_Jcont_of_relComeager`, `mem_Jsigma_of_baireMeasurable`, `mem_Jcont_of_Jsigma_partition`, `Jcont_subset_Jca`, `exists_perm_of_addMap`.
2. ZFC: Dow 2.4, 2.9: (S+), (L) or trivial, from the two cohering principles (as hypotheses).
3. Towers: no filler through sigma-centred posets (`IsSigmaCentredIn`), limits (`fsIterPoset`, `fsIter_hasCCC`), models without new reals; restriction to the set below a Cohen real and to an ADF family.
4. T_lambda: compatibility, finite changes, sealing, ccc, "each real is Cohen over some N_delta", killing.
5. Diamond on S21 in L for names, with reflection, and the stationary set of stages with empty guess (item 1). Not in the library; start from `exists_ctm_constructible`.
6. Preservation in real form through T_lambda and ADF; instances `Escapes`, `Narrow`, `LabelledUnbounded`, `CatchesLabelled`, `EventuallySplits`.
7. End of the proof, then the rows.
g3, in addition
8. 2.3: a chain in 2^{<omega} with countably many values; one tower for all branches.
9. P x S ccc: `prod_hasCCC_of_thinIn`, `b3_prod_hasCCC_of_sigmaCentred`, `exists_ctm_gch_souslinPair`.
10. Killing for pairs (s, Y).
Plain T of cells 5 and 3 can be stated here. These are the shortest targets.
11. 2.5 for `colourPoset`; `hasCountableTraces_colourPoset` with `hanti`; `exists_thinOrder_antichain`; `not_existsBinarySouslinTreeIn`; the coherent tree from `diamondIn_exists_merging_souslin`.
12. Entangled set, MF.
13. Row values by `souslinTree_not_existsQSetIn`, `souslinTree_towerNumberEqAleph1In` and the lemmas `souslinTree_..._iff`.
Theorem P (after a second reader): (i) S* and `FinitelyDecisive`; (ii) coded conditions and generics over candidates; (iii) Sigma^1_2 uniformisation from `exists_coanalytic_uniformization`, 5.2; (iv) 5.4 and 5.5 as ZFC statements about relations theta, theta'; (v) `realised_all_large_power` with Tr. It needs no diamond and no towers, so it may be shorter than Theorem A'.

## 9. Sources
Read: `axioms-check-4.md` complete; the parts of `axioms.md`, `axioms-2.md`, `axioms-check-3.md`, `axioms-check-5.md` it uses; arXiv math/0011166 (section 2), 2207.10557 (Lemmas 2.4, 2.6 to 2.14), 1112.3571 (complete); the Lean declarations named above (statements). Not read: Kondo's, Solovay's and Shelah's originals; the general theory of definable proper posets. No statement about the literature beyond this is made, and nothing here is claimed to be new.
No tracked file was changed; lake, lint and pytest were not run. No information from the memory notes was used.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
