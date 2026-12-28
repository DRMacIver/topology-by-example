# Report on Theorem S and Theorem E of `normality-check-8.md`

Paper mathematics, together with a reading of the Lean definitions. Nothing was compiled. No literature search was made. Notation as in `normality-check-8.md` (N8). For countable N write e = N n omega1.

## 0. Errors first, and verdicts

1. **The step "work over V[G_g]" (N8, End of the proof of Theorem S; also Theorem E).** The data E0, c, Z of UC lie in V[G_g], not in V. N8 then needs the tail as a countable-support iteration over V[G_g], and (S3) there, for models N in V[G_g]. On paper this is standard. The library has no such theorem. The statement (S3) for N in V only is not enough by itself (section 2.1). **Repair 1** (section 2) removes the tail: the aleph2-chain condition gives a suitable N in V.
2. **"(S1)-(S3) plus: every subset of omega1 appears at some stage" is too weak for Repair 1**; state the theorem with the aleph2-chain condition of P. All library models have it.
3. **Swap (ii) for wide trees is wrong as printed.** In `PartitionForcing/Different/Nodes.lean`, `full` consists of the sequences with s(n) <= n, so coordinate 0 has only one value. The swap must exchange the values 0 and 1 at coordinate 1. This affects `realised_partition_uniformity_noTree(_power)` only, and is repaired in section 4.
4. **The families in the promise posets need not be countable** (`PartitionPromise/Families.lean`: point-countable). The bit flip is still an automorphism.
5. **The diamond and the special Souslin tree of swap (iii) are not needed for any `_noTree` model.** Limit ordinals are even (`mem_evens_of_isLimitOrdinal`), so at limit stages the iterand is A's, not R, and swap (ii) with n = 0 works in every model (**Repair 2**, section 4). N8, section 7, notes this for Cohen, Sacks, Miller and Laver; it holds for Mathias, Hechler, narrow sets, `fmPoset`, promises and wide trees too. This removes the hardest part of a formalisation.
6. **Theorem E, form for Lean**: in the Lean principle the absence of an answer is not decided by one condition of N, so the two cases of N8 have to be exchanged (section 6). The theorem is unaffected.
7. **Theorem E applies to none of the `_noTree` models**: R does not have (E) (section 6). N8 does not claim that it does, but the two theorems must not be merged.
8. The library statements `realised_...` are existential. What is proved is that the witness built in the proof satisfies Hp; the Lean theorem has to be proved for that witness, inside `realised_souslinFree`.

| Statement | Verdict |
|---|---|
| Theorem S, abstract | CORRECT AFTER REPAIR (Repair 1; hypothesis: aleph2-chain condition) |
| Swap (i), Add(omega1,1) | CORRECT |
| Swap (ii) | CORRECT AFTER REPAIR (wide trees: coordinate 1) |
| Swap (iii), steps for a given tree T | CORRECT; not needed for the library models |
| Theorem E, Lemma 3.1 | CORRECT for UC as in N8 (with Repair 1 for data in V[G_g]); for the Lean principle exchange the cases |
| Hp in the 12 power models | CORRECT AFTER REPAIR (table in section 5) |
| Hp in the 9 plain models | CORRECT AFTER REPAIR (the same, plus section 5.2) |
| Existence of T (diamond) for the CH + SH type models | NOT CHECKED |

The two errors that killed the earlier theorems do not occur here; see 1.3 and section 3.

## 1. Theorem S reconstructed

**Hypotheses.** P = (P_b, Q_b : b < omega2) is a countable-support iteration in V, V satisfies CH, and

- (S1) if K, K' are generic for P_b and V[K] = V[K'], then Q_b[K] = Q_b[K'] (poset and order);
- (S2) every Q_b satisfies `IsPicIn` in V[G_b];
- (S3) P has the aleph2-chain condition (follows from CH and (S2): `AllPic.aleph2CC`);
- (S4) a swap exists above every stage (1.1).

**Conclusion.** `UnpredictabilityPrincipleIn` holds in V[G]: for E0 stationary in omega1 and any relation Q(e,m,a,i) there is A contained in omega1 such that for all r, h: omega1 -> omega1 some e in E0 closed under h has: e in A and infinitely many m without an answer, or e not in A and infinitely many m with an answer, where "answer at m" is: some a < e has Q(e,m,a,r(a)).

### 1.1 The swap (S4)

Fix g with E0, Q in V[G_g] (chain condition). A swap above g is a stage x > g and a name A in V^{P_x} for a subset of omega1 such that, for each suitable N (with g, x, A and the names of E0, Q in N) and each N-generic q_g in P_g there is an N-generic q_x in P_x with q_x|g <= q_g and: each generic G_x containing q_x has a companion G'_x with

- V[G'_x] = V[G_x], and G'_x and G_x have the same restriction to P_g;
- G'_x n N = G_x n N;
- e is in A[G_x] if and only if e is not in A[G'_x].

A given p in N n P_x can be put above q_x.

### 1.2 The companion filter above x

Let G be generic for P with q_x in G. Define G'_b for b >= x by recursion: at a successor, G_{c+1} is given by G_c and a filter H_c generic for Q_c[G_c] over V[G_c]. Take G'_{c+1} given by G'_c and **the same H_c**. This makes sense by (S1). At limits b, G'_b is the set of t in P_b with t|b' in G'_{b'} for all b' < b.

**Lemma 1.** G'_b is generic for P_b and V[G'_b] = V[G_b].

*Proof.* At successors H_c is generic over V[G_c] = V[G'_c], and V[G'_c][H_c] = V[G_c][H_c]. Now let b be a limit. For t in P_b below a condition which forces the situation, define a translation t* in P_b coordinate by coordinate: t*(c), for c >= x, is a name whose value, computed from G'_c, is t(c)[G_c]; below x use the names witnessing V[G'_x] = V[G_x]. This is possible because each of G_c, G'_c is the value of a fixed name evaluated by the other one, and by (S1) the value is a condition of the same poset. The support does not grow, so t* has countable support. By induction on b' <= b,

    t is in G_{b'} if and only if t* is in G'_{b'},

and the translation in the other direction inverts this up to equivalence. Let D in V be dense in P_b and t in G_b. Translate t to t*, take s in D below t*, translate s back to s° <= t. So the conditions s° with s in D are dense below t. One is in G_b, and its s is in G'_b n D. Finally G'_b is computed from G_b in V[G_b] and conversely. QED

There are two points a formal proof must respect. First, the construction does not say "the tail iteration is the same", which would need quotients. Secondly, at limits of cofinality omega the filter G'_b is not automatically generic by its restrictions: the translation of dense sets is what proves it. For cofinality omega1 and omega2 the same argument is used. At a coordinate c not in N nothing else is needed: G' and G simply use the same H_c.

**Below x**, for swap (ii), the companion is made in the same way, from H at the one coordinate g_e, see 4.1.

### 1.3 The Claim: equal traces

**Claim.** Let b in N, b >= x. Every q_x as in 1.1 extends to q_b in P_b with q_b|x = q_x, N-generic, forcing: for all r in P_b n N, r is in G_b if and only if r is in G'_b. More generally one can extend from any c in N n [x,b), and stay below a given p in N n P_b with p|c in G_c.

*Successor b = c+1.* Let q_c be in G_c. Both G_c and G'_c are N-generic: they have the same trace on N, hence they meet the same sets D n N, D in N. Let h: N[G_c] -> N[G'_c], t[G_c] -> t[G'_c]. By the truth lemma, every formula about names in N is decided by a member of the common trace. So h is well defined and an isomorphism. Both models are countable elementary submodels of the **same** H(theta)[G_c] = H(theta)[G'_c], and h is in V[G_c]. The name of Q_c is in N, and h maps its value under G_c to its value under G'_c; by (S1) these are equal, so h fixes Q_c and its order. Hence (N[G_c], N[G'_c], h) is an `IsoPair` in V[G_c] and `IsPicIn` applies: below p(c)[G_c] there is an N[G_c]-generic condition u with `Moves`. If u is in H_c then, for every a in Q_c n N[G_c], a is in H_c iff h(a) is in H_c (`agree_of_moves`). For r in P_{c+1} n N:

    r in G_{c+1}  iff  r|c in G_c and r(c)[G_c] in H_c
                  iff  r|c in G'_c and r(c)[G'_c] in H_c  iff  r in G'_{c+1}.

Put a name for u at the coordinate c.

*Limit b.* N n b has a cofinal sequence of type omega, whatever the cofinality of b is. Iterate along it with the usual fusion, meeting the dense sets of P_b in N, and obtain q_b, N-generic with q_b|c = q_c for c in N n b. Cofinality omega1 is not different: q_b has support contained in sup(N n b), and members of N have supports contained in N. For the trace:

**Lemma 2.** If K is generic for P_b, b a limit, then r is in K if and only if r|c is in K_c for all c < b. If K is N-generic and r in N it is enough to take c in N n b.
*Proof.* Let D be the set of t in P_b such that t <= r, or t|c is incompatible with r|c for some c < b. D is dense: if no extension of t is of the second kind then, by induction on c, each t|c forces r|c in G_c, and so t and r have a common lower bound w, built coordinate by coordinate: w|c forces that t(c) and r(c) are compatible, as otherwise some extension would force the second kind at c+1; the support is countable, and at limits of the recursion w|c is a common lower bound of the restrictions. Take t in D n K. The addition: D is in N, so t can be taken in N, and c can be taken in N. QED

Apply Lemma 2 to G_b and G'_b (both generic by Lemma 1) and the Claim at c in N n b. QED

**Why the old error does not return.** The refuted theorems took two isomorphic models N1, N2 in V and controlled names only up to N1 n N2. Here there is one model N. The isomorphism is between N[G_c] and N[G'_c], it exists because **every** member of P_c n N has been controlled, and `IsPicIn` does not ask that h be the identity on the common part of its models. (I read the Lean definition for this: `IsPicIn` asks only `apply h Q.P = Q.P` and the same for the order.) No identity on the common part is asserted or used.

### 1.4 The end

Suppose p in G forces that r, h refute the conclusion for this A. Choose N in V as in section 2 with p, r, h, x, g, A and the names of E0, Q in N, and q_g N-generic, q_g <= p|g, forcing e in E0. Extend to q_x (1.1) and to an N-generic q <= p in P_b, b <= omega2, by the Claim (b = omega2, or b < omega2 with r, h in V[G_b]). Let G contain q.

- p is in N n G, so p is in G'. Hence p also forces the assumption about G'.
- G'_g = G_g, so E0 and Q have the same values, and e is in E0 in both extensions.
- N[G] n omega1 = N[G'] n omega1 = e, so e is closed under h[G] and under h[G'].
- For a < e the value r(a) is below e and is decided by a member of N n G = N n G'. So r[G]|e = r[G']|e. Hence the set S of the m with an answer at e is the same set in both extensions.
- p in G: if e is in A[G] then S is cofinite, if not then S is finite. p in G': the same with A[G']. But e is in exactly one of A[G], A[G']. Contradiction, since S cannot be finite and cofinite. QED

Not only the function r but also the set of answers below e agrees; the relation Q is used at the ordinal e, which is **not** in N. This is the reason why Q must lie below the swap: h or trace arguments say nothing about Q(e,.,.,.). So G'_g = G_g is essential, not a convenience.

## 2. Repair 1: finding N in V

**2.1 Why something is needed.** Take P = Cohen real, followed by the countable collapse of H = H(kappa)^V to omega1, and let (N_i : i < omega1) be the generic continuous chain of countable sets with union H. Let E0 = {i : N_i is not in V}. It is stationary, because adding a real makes the set of new countable subsets of H stationary (recalled, not proved here). If N in V is countable elementary and contains the names, and q is N-generic, then q forces N_e = N[G] n H = N, so q forces e not in E0. So no model in V sees E0. This P does not have the aleph2-chain condition, and it does not contradict Theorem S; it shows that the reduction needs an argument.

**Lemma 3.** Let P_g have the aleph2-chain condition, p in P_g, E0 a P_g-name forced by p to be stationary, z a parameter. Then there are N in V, countable elementary in H(theta), with z, P_g, p, E0 in N, and an N-generic q <= p in P_g with q forcing N n omega1 in E0.

*Proof.* In V choose a continuous increasing chain (N_i : i < omega1) of countable elementary submodels with z, P_g, p, E0 in N_0 and (N_j : j <= i) in N_{i+1}. Let M* be the union. Then omega1 is contained in M* and M* is elementary. Let B in M* be a maximal antichain of P_g. It has size <= aleph1, a surjection of omega1 onto B is in M*, so B is contained in M*. Let G contain p. In V[G] let f(i) be a countable ordinal j such that for each maximal antichain B in N_i the member of B n G is in N_j. The set C of limit i closed under f, with N_i n omega1 = i, is a club, and for i in C the filter G is N_i-generic. Take e in C n E0, N = N_e. Some q in G, q <= p, forces that G is N-generic and that e is in E0. This is an N-generic condition. QED

`antichain_mono` gives the chain condition of P_g from that of P. CH is not used here.

## 3. Tests

**3.1 `BoundedQSet`.** Each iterand satisfies `IsPicIn` (`supplies_task_isPicIn`) and the chain condition holds. **(S1) fails**: by `Described.eval_eq` the iterand is `stagePoset M D P hK hb hβ`, and b is a name read by bookkeeping. The set Y[G_c] of the stage which treats A differs from Y[G'_c] at e. The coding posets for Y and Y' are different, H_c is not generic for the second, and Lemma 1 stops at c+1. If one makes the iterand canonical (countable-support product, or lottery sum, over all Y contained in omega1), (S1) holds and **(S2) fails**. Here h maps the coordinate Y in N[G_c] to Y' = h(Y), with Y n e = Y' n e and with different values at e. A condition with `Moves` forces the generic reals of Y and Y' to agree, so this real is almost 1 and almost 0 on the infinite set A_e. So `IsPicIn` for a coding poset of a fixed Y does not give it for the canonical poset. For a fixed definable Y both hypotheses may hold; then no Q-set results, since the set A of the swap is not among the Y. Theorem S does not contradict the existence of these models.

**3.2 Bookkeeping as for Martin's axiom.** Finite-support iterations are outside the theorem. For countable-support versions (posets of size aleph1 one after the other) **(S1) fails**, exactly as in 3.1. For the lottery sum of all proper posets on omega1 **(S2) fails**: h moves the condition "choose R" to "choose h(R)", R and h(R) agree below e only, and the two conditions are incompatible when h(R) is not R.

**3.3 Uniformisation of ladder systems.** Let Q_f uniformise the colouring f of a ladder system (L_d : d in S). With f from bookkeeping, **(S1) fails** at the stage of the colouring defined from A. With the canonical product or sum over all f, **(S2) fails precisely for the models with e in S**: f and h(f) agree below e and may differ at e, and the generic function on L_e would have almost everywhere both colours. For e outside S there is no conflict. So the theorem fails exactly at the heights that matter for UC, and gives no contradiction with these posets forcing UC.

**3.4 Direction of the check.** In all three tests the failing hypothesis is the one which allows an iterand to depend on the set A at the height e. Conversely (S1) + (S2) are used in the proof only at 1.3 Successor and in Lemma 1. I found no iteration satisfying (S1)-(S4) and UC.

**3.5 Cardinal arithmetic.** In the power models 2^aleph0 < 2^aleph1, where weak diamond holds. This is consistent with the failure of UC. In the plain models 2^aleph0 = 2^aleph1, so the failure of UC there is not a consequence of the arithmetic, but is inherited (5.2).

## 4. Repair 2: one swap for all library models

### 4.1 Swap (ii) with n = 0

Let x > g have cofinality omega1, and (g_i : i < omega1) in N be increasing, continuous, cofinal in x, with g_0 > g and g_i a limit for limit i. Assume that for each limit i the poset Q_{g_i} has in V[G_{g_i}] incompatible conditions c_0, c_1, given by a definition without parameters, and an isomorphism s of the cone below c_0 onto the cone below c_1. Put A = {i limit : c_1 is in H_{g_i}}. This name is in N.

Here sup(N n x) = g_e, since (g_i) is in N and N n omega1 = e. Members of N n P_x have support below g_e. Extend q_g to an N-generic q' in P_x (properness).

**Lemma 4.** q'|g_e is N-generic for P_x, and so is every condition of P_x below it.
*Proof.* Let D in N be dense in P_x and v <= q'|g_e. Let w be v|g_e together with q' on [g_e,x). Then w <= q', so some r in D n N and u satisfy u <= w and u <= r. The support of r is below g_e, so u|g_e together with v on [g_e,x) is below v and r. QED

Let q_x be q'|g_e together with c_0 at the coordinate g_e. If q_x is in G_x, let H'_{g_e} be the filter generated by s[H_{g_e} below c_0]. It contains c_1, is generic over V[G_{g_e}], and gives the same extension. Let G'_c = G_c for c <= g_e, use H' at g_e, and H_c at the later coordinates (Lemma 1 from g_e+1 on). Then:

- the trace on N n P_x is unchanged, because r in N n P_x has no coordinates from g_e on, so r is in G_x iff it is in G_{g_e}, and the same for G'_x and G'_{g_e} = G_{g_e};
- e is in A[G'_x] and not in A[G_x], since c_0 and c_1 are incompatible.

The Claim is started at x, **which is in N**, not at g_e+1, which is not. Between g_e+1 and x nothing about traces is needed, only (S1).

### 4.2 The cone isomorphisms

| Iterand | c_0, c_1 | isomorphism |
|---|---|---|
| Cohen | first bit 0, 1 | flip the first bit |
| Sacks | full tree with first bit 0, 1 | flip the first bit in all members |
| Miller, Laver | stem (0), stem (1), full above | exchange the first value |
| Mathias | stem (0) and stem (1), both with the set [2, omega) | exchange the first term of the stem |
| Hechler (s, phi) | s = (0), s = (1), phi = 0 | exchange the first value of s; replace phi by phi composed with the exchange |
| narrow sets (s, Y) | s = (0), s = (1), Y empty | exchange the first value of s, same Y (the order restricts only terms outside the smaller s) |
| `fmPoset` | stem {0}, stem {1}, with the sequence of all finite nonempty subsets of [2, omega) | {0} u y -> {1} u y |
| promises (T, F) | T with first bit 0, 1; F empty | flip the first bit in T and in every member of F; `Rows`, `Thin` and point-countability are invariant |
| wide trees | value 0 or 1 at **coordinate 1** | exchange these two values; `full` and `IsWide` are invariant |

Every map is defined without parameters. For stems the reflexive order must give that c_0, c_1 are incompatible: their stems, or first bits, are incomparable.

## 5. The library models

All theorems of `RealisedSouslinFree.lean` go through `realised_souslinFree`, with P = `souslinFree A = alternate A (TreePoset.iterSpec M ..)` over a ground model of CH and 2^aleph1 > aleph2. A is used at even stages, R at odd ones.

**R is not chosen by bookkeeping.** `TreePoset.conds V` consists of pairs (a, F), a a countable antichain of nodes (T, t) of **all** T in `trees V`, F a countable set of promises. `trees V` is the set of all binary Souslin trees of V. So one stage treats all trees of V[G_b] at once, and `supplies_treePoset` gives `Q = orderPoset N.carrier (aleph1In M.carrier)`, where N is the preceding extension. `aleph1In M` is a ground-model set. (S1) holds. (S2) is `supplies_treePoset_isPicIn`.

(S1) for the other parts: `supplies_laver`, `_miller`, `_sacks`, `_mathias`: `Q = laverPoset N.carrier`, etc.; `FilterMiller.supplies_fmPoset`: `Q = fmPoset N.carrier`; promises: `stageQP` ignores the stage and `evalPoset` is `promisePoset` of the carrier (`val_stageQP`, `val_stageQle`), so no bookkeeping; Cohen, Hechler, narrow sets: `BoundedPoset.supplies_spec` gives `Q = D.poset h` with D in the ground model; wide: `BoundedPoset.supplies`. `alternate` and `limitMix` are `mix` with the sets `evens`, `limits` of the ground model. (S2) is `allPic_souslinFree`; (S3) is `AllPic.aleph2CC`. **Two filters with equal extensions give equal iterands in every case.** One must read this as equality of the evaluated posets, not of names.

### 5.1 The table

"Limit" is the iterand at limit stages, where the swap is made.

| `realised_..._noTree` | limit | (S1)-(S4) | `_power` | plain |
|---|---|---|---|---|
| mathias_cohen | Mathias | yes | CORRECT AFTER REPAIR | no such theorem |
| mathias | Mathias | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| miller | Miller | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| filterMiller | `fmPoset` | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| laver | Laver | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| hechler | Hechler | yes | CORRECT AFTER REPAIR | no such theorem |
| narrow | narrow | yes | CORRECT AFTER REPAIR | no such theorem |
| noPartition | promises | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| noPartition_uniformity | promises | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| bigFamilies_cohen | `fmPoset` | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| sacks | Sacks | yes | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |
| partition_uniformity | wide trees | yes, coordinate 1 | CORRECT AFTER REPAIR | CORRECT AFTER REPAIR |

"Repair" is the same for all rows: Repair 1 (Lemma 3), and Repair 2 in place of the unspecified choice between swaps; no model fails. The model of `realised_noSouslin_cohen_power` is of the same kind and is covered.

**Not covered:** `BoundedQSet`, thin posets for named families, `treeStage` (a Souslin tree as an iterand), for want of (S1).

### 5.2 The plain models

`realised_of_collapse` uses `exists_extension_powerAleph1EqContinuumIn`: an extension N of the last model W with `NoNewAleph1Sequences W N` (every function in N from omega1 into a member of W is in W). So omega1 and the subsets of omega1 are the same. Let E0, Q be in N, E0 stationary there. E0 is in W and stationary in W. Replace Q by Q restricted to omega1 x omega x omega1 x omega1; it is a subset of a set of size aleph1 of W, hence in W. The set A of W works in N, because every r, h of N is in W. So `UnpredictabilityPrincipleIn W` gives `UnpredictabilityPrincipleIn N`, and no new forcing argument is needed. The collapse comes after the iteration, so it does not matter that it is not an iterand and depends on W. CORRECT.

## 6. Theorem E

**Property (E)** as in N8. **Lemma 3.1 is correct.** For D dense in P_b n N, p' in P_b n N, a in N n b the set D(p',a) is dense in P_a n N: given s in P_a n N, either s is incompatible with p'|a, or N contains t <= s, p'|a; then t together with p' on [a,b) is in N and has an extension r in D, and r|a <= s is in D(p',a). The closure of a countable family is countable. In the successor step the sets of the values r(c)[G_c], r in D and r|c in G_c, are dense in Q_c n N[G_c] because G_c meets each D(p',c), and (E) in V[G_c] applies to this family, which is in V[G_c] but not in N[G_c]. (E) must therefore be formulated in V[G_c] for families there. Limits are as usual.

**Theorem E is correct, but the two cases must be exchanged for the Lean principle.** N8 decides "no answer at m" by one condition in N. This is right for its form of UC, where only r(c(e,m)) is asked. In `UnpredictabilityPrincipleIn` an answer is "some a < e has Q(e,m,a,r(a))"; a condition in N can force an answer, but in general none in N forces that there is no answer. The following form covers both. Let p force the assumption, N, e, x, A, q_g be as in 1.4 and 4.1, and work with the r' in N n P whose restriction to g is in G_g.
- *Case 1: some p' <= p of this kind and some k are such that no r' <= p' forces an answer at any m >= k.* Take an N-generic q below p' with c_1 at g_e. An answer at m would be forced by a member of G n N, below p' without loss. So there is no answer from k on, and e is in A, against p. Only properness is used.
- *Case 2: otherwise* for each k the set D_k of the r' which force an answer at some m >= k is dense below p. By Lemma 3.1, take q below p which meets every D_k and every dense set of N, with c_0 at g_e. So there are infinitely many answers and e is not in A, against p.

The sets D_k depend on Q at e, so they are not in N[G_g]; here (E), and not only properness, is used. The family (D_k) lies in V[G_g]. Lemma 3.1 has to be started at the stage g with a family in V[G_g], of sets dense in {r' in P_b n N : r'|g in G_g}; the proof is unchanged, since every later step takes place in some V[G_c], c >= g. The coordinate g_e does not interfere: take q' in P_x meeting the sets D(p',x), which are subsets of N; the proof of Lemma 4 shows that q'|g_e, and each condition below it, still meets them. Put c_0 or c_1 at g_e and continue from x, which is in N.

**Hypotheses.** (E) holds for countable posets, for Add(omega1,1), and for posets which satisfy `FinitelyDecisive` (`PartitionForcing/Poset.lean`: the given D_n are arbitrary subsets of the model in V): promises, wide and thin trees; and for Sacks and Miller by the usual fusion. It needs neither CH nor (S1), given the chain condition.

**R does not have (E).** Let T be a Souslin tree in N. For a node b of T of height e let D_b be the set of the (a,F) in R n N such that a contains a node of T below b.
- *D_b is dense in R n N.* Let (a,F) in N have bound alpha, and suppose no member of a is below b. A node t of T below b with alpha < height of t < e is in N and incomparable with the members of a. Adding t to a keeps the promises: they are spread at some higher level (`Spread.raise`), so each has members there which avoid the one node t. A watching promise for t is added by `insert_promise`.
- *No (a,F) forces that all D_b are met.* There are countably many b. If all are met, a stronger (a,F) contains below every node of height e a node of a, and F contains a promise watching one of these nodes (`Good`). The promise is spread at some level alpha >= e (`Spread.raise`), and it has a member s at this level which is free from a. By `Watches`, s contains a node of T. It extends a node of height e of T, hence a node of a. Contradiction.

So Theorem E gives nothing for `souslinFree A`. The Q-set poset also fails (E); see N8, 3.2, correct.

## 7. Order of lemmas for Lean

Let `L` be `lean/TopologyByExample/Forcing`, `P b` be `csIterPoset M S hb`, `E hG` be `(M.extend _ hG).carrier`. Statements are proposals and were not elaborated.

1. **Preservation (easy, do first).** `L/PowerCollapse/Sequences.lean`:
   `theorem NoNewAleph1Sequences.unpredictabilityPrincipleIn (h : NoNewAleph1Sequences M N) : UnpredictabilityPrincipleIn M → UnpredictabilityPrincipleIn N`. Uses `h.aleph1In_eq`, `h.func_mem`, `h.subset`.
2. **Invariance.** `def Invariant (S : CSIterSpec M κ) : Prop := ∀ b (hb : b ∈ κ) K K' (hK : IsGeneric (P b) K) (hK' : IsGeneric (P b) K'), E hK = E hK' → ((csIterStageQ M S hb).eval hK).P = ((csIterStageQ M S hb).eval hK').P ∧ (same for .le)`.
   `theorem invariant_mix (hA : Invariant A) (hB : Invariant B) : Invariant (mix A B s)` from `mix_of_mem`, `mix_of_notMem`; instances from `supplies_treePoset`, `supplies_laver`, ..., `BoundedPoset.supplies_spec`, `BoundedPoset.supplies`. The two extensions are different types with equal carriers; so state it for `.P` and `.le` as sets, never as an equality of `ForcingPoset`s.
3. **Limit membership (Lemma 2).** `theorem mem_generic_limit_iff (hl : b is a limit) (hG : IsGeneric (P b) G) (hr : r ∈ (P b).P) : r ∈ G ↔ ∀ c ∈ b, restrict r c ∈ G`. From `csIterConcat_props`, `le_concat`, `restrict_self`, `csIter_generic_restrict`; and the version with c ∈ N for N-generic G.
4. **Companions.** `structure Twin (S) (b) (G G') : Prop` with fields: G, G' generic for `P b`; equal extensions. Two lemmas:
   (a) `Twin.succ`: for `Invariant S`, `Twin S c (G|c) (G'|c)` and G generic for `P (c+1)` there is G'' generic with `Twin S (c+1) G G''`, restriction G', and for r: `r ∈ G'' ↔ restrict r c ∈ G' ∧ (c ∈ dom r → val G' (r c) ∈ H)`. From `CSIterSucc.Stage.mem_J_iff`, `.split`, `.after_eq_step`, `exists_split_restrict`.
   (b) `Twin.limit`: Lemma 1 at limits, by translation of conditions (`mixName_exists` for the names, `csIterConcat`). **This is the only long new lemma.** Keep the names of G in terms of G' in the induction hypothesis; an existential statement at each stage cannot be glued.
5. **Good N (Lemma 3).** `theorem exists_model_stationary (hcc : HasAleph2CC (P g)) (hE : p forces E0 stationary) (hz : z ∈ M) : ∃ θ N q, IsCountableElemSubmodel .. N .. ∧ z ∈ N ∧ Le q p ∧ IsNGenericIn M (P g) N q ∧ q forces (N ∩ ω₁) ∈ E0`. From `exists_countable_elemSubmodel`, `antichain_mono`, `elemSubmodel_exists_maxAntichain_in`, `elemSubmodel_inter_aleph1In_isOrdinal`. The library has no continuous omega1-chain of models: `NoNewReals.IsChain` is for countable chains. The chain has to be built by an internal recursion of length omega1 in M.
6. **The isomorphism.** `theorem isoPair_of_trace (hT : Twin S c G G') (hN : N-generic) (htr : ∀ r ∈ N, r ∈ (P c).P → (r ∈ G ↔ r ∈ G')) : ∃ h, IsoPair (E hG) θ (genericSubmodel (P c) N G) (genericSubmodel (P c) N G') h ∧ ∀ τ ∈ N, IsName (P c).P τ → apply h (val G τ) = val G' τ`. From `elemSubmodel_generic_extension` (for G and for G') and `truth_lemma_heredCardLtIn`. `genericSubmodel_iso_eq_and_mem` treats two models and one filter and is **not** the needed statement, but its proof is the pattern.
7. **Successor step.** From `IsPicIn`, 2, 6 and `agree_of_moves`: a name u for a condition of the iterand; the pattern is `Coordinate.exists_coord`.
8. **Claim.** Let W be the set of pairs (b, q) in M such that q is N-generic, q|x <= q_x, and q forces equal traces. Apply `extension` and `Ext.exists_le` with `hsucc` from 7 and `hlim` from 3. W must be shown to be in M; define it by the names of 4(b).
9. **Traces and supports (Lemma 4).** `theorem isNGenericIn_restrict_sup (hx : cofinality ω₁, chain (g_i) ∈ N) (hq : IsNGenericIn M (P x) N q) (hv : Le v (restrict q g_e)) : IsNGenericIn M (P x) N v`. From `le_concat`, `csIterConcat_props`.
10. **Swaps.** `def HasSwap (V) (Q : ForcingPoset V) : Prop`: definable incompatible c_0, c_1 with: every generic H ∋ c_0 has a generic H' ∋ c_1 with the same extension. `theorem HasSwap.of_cone (e an isomorphism of the cones)`; the pattern is `Copy.exists_extend` (for cones, not whole posets; a flip of the whole poset, as for Cohen, Sacks and promises, can use `Copy` directly). Nine instances from 4.2.
11. **Main theorem.** `theorem unpredictabilityPrincipleIn_csIter (hCH : CHIn M.carrier) (hS : AllPic S) (hi : Invariant S) (hsw : ∀ b limit, HasSwap of the iterand at b) (hG : IsGeneric (P ω₂) G) : UnpredictabilityPrincipleIn (E hG)`. Uses `AllPic.aleph2CC`, `exists_stage_of_subset`, 3-10.
12. **Models.** `theorem unpredictabilityPrincipleIn_souslinFree (hA : Supplies A IsPicIn) (hi : Invariant A) (hsw)`, with `mem_evens_of_isLimitOrdinal`. Then strengthen the hypothesis h and the conclusion of `realised_souslinFree` by the sentence of `UnpredictabilityPrincipleIn.exists_sentence`, use 1 for `power = false`, and finish by `unpredictabilityPrincipleIn_univ` and `UnpredictabilityPrinciple.hp`.

Risk: 4(b) high, 5 and 8 medium, the others low. Order of work: 1, 2, 3, 6, 9, 10 can be done independently; then 4, 5; then 7, 8, 11, 12.

## 8. What was not checked

- Nothing was compiled; the statements of section 7 may need changes in form.
- The existence of the finitely modifiable Souslin tree from diamond (N8, swap (iii)), which only the models of CH + SH type need.
- The stationarity statement recalled in 2.1, which is used only for a warning.
- The implication from the failure of UC to Hp (`UnpredictabilityPrinciple.hp`), taken as given.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
