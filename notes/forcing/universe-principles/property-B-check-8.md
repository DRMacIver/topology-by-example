# Eighth check of property B: second reading of Lemma R, Theorem R and Lemma 4.1' (`property-B-check-5.md`), and of section 9 of `property-B-check-7.md`

Second reader's report, 23 Dec 2026 (UTC). [DM] = Dow, *Generalized side-conditions and Moore-Mrowka* (preprint of 22 Sept 2014). Read for this report: [DM] sections 1-5 and the start of 6, with proofs. Not read again: the Velickovic-Venturi paper (its lemma that M_q u M_r generates a finite chain closed under intersections is used as published). No Lean was run. The order was: the statement and [DM]'s definitions, my own proof, then the comparison.

## 0. Verdicts
| item | verdict |
|---|---|
| "Prepared conditions" | **FALSE as stated** (v_t cannot always be a limit node; the slip is already in [DM], Definition 3.1); CORRECT AFTER REPAIR (section 2) |
| Lemma R | CORRECT |
| Theorem R | CORRECT, with prepared conditions as repaired |
| Properness paragraph | CORRECT |
| Lemma 4.1' | statement right; **proof has two errors and one omitted clause**; CORRECT AFTER REPAIR (section 4) |
| Corollary to 4.1' | statement right; **the reduction to order type omega1 is unjustified** when the least level has countable cofinality; CORRECT AFTER REPAIR (section 5) |
| check-7, section 9 (collapse) | CORRECT (section 6) |

So the three arguments stand after the repairs written out here. The repairs in sections 2, 4 and 5 are new and are short; they have been read by nobody else. The counterexample in section 1 of check-5 was not checked; nothing below depends on it.

## 1. Lemma R: CORRECT
Own proof. d_N = min(d_M,d_P), and N in M gives d_N < d_M, so d_P = d_N =: d. By condensation P collapses to L_c with d = omega1 of L_c. If e is least with a map of omega onto d in L_{e+1}, then c <= e (c is a limit and d is uncountable in L_c). e is countable and definable from d, so e, c and L_c are in M, and L_c is a subset of M. N is transitive in P: for x in N, z in x cap P, z = h(i) with h in N the least enumeration of x and i in P cap omega1 = d. So the collapse k of N is the restriction of that of P, and k is in M. Put u' = image of u, an element of L_c. For w in N: w <= u iff k(w) <= u'. So C_u cap N is definable in M from N, k, u'. QED. Same as the report. V = L is used twice: P collapses to a level of L, and that level is below the first one collapsing d. The well-order in the structure H(aleph2) must be the canonical one of L.

## 2. Prepared conditions: the error and the repair
**Error.** The report (and [DM], Definition 3.1 with Lemma 3.2) wants v_t to be a *limit* node of M below t with (v_t^+ \ t^+) cap H^r = {v_t}. Let t = x|omega with x a real not in M, and let x|3 be in H^r. The only limit node below t is the root, and x|3 is in its cone and not above t. So there is no such v_t, for r or for any stronger condition. The same happens at each t = (x|l)^(real not in M).
**Repair.** Let v_t be any node of M below t, limit or successor. Take it on C_t above all meets s cap t (s in H^r, s not above t) and above all bounded sets P cap M cap C_t; if t has a last limit node below it, v_t is a successor and v_t, its twin and the finitely many nodes under it are added by 2.8. These are in M cap t, so L and the other v's are not disturbed. Then u_t is added; the other new nodes are >= t, not in M and below u_t (or their twins), so they add nothing to L either, and by v_{t1} >= u_t for t < t1 they are in no v_{t1}^+ \ t1^+, except possibly u_t = v_{t1}. "Limit" is not used in Theorem R, in the definition of G(r,M) or in [DM] 4.2.
*Also checked:* 2.8 with its twin rule: the new node is a copy of the node y where s leaves the chosen maximal branch, and every P treats the two alike above y.

## 3. Theorem R and properness: CORRECT
*Lemma 3.10* re-derived: for s in H^q \ D with an element of H^r above it, s is primary and all its lower q-nodes are removed, so [s]^q_* = {s}; for s in D only points of H^r remain, and one gets [s]^r_{r'}.
*Missing meets.* If s in H^q lies in v_{t1}^+ \ t1^+ and t is in L with t cap s missing, then t = t1: the three cases t < t1, t1 < t, t and t1 incomparable each put the meet in H^r, by the property of v. So the added nodes are in v_t^+ \ t^+.
*New models.* A direct argument needs no information on their form: for any intersection X of models and s in X, X cap C_s = g_s[least d of the countable ones], so X puts the same requirement on nodes below s as one of the given models.
*Cases.* (a): as in the report. (b): with s in H^q \ D, u in H^r \ D the node t in L lies in v_t < s < t <= u; s itself is in N, so N cap C_t is unbounded in t. If N has a node n >= t on C_u, then u_t exists, is a limit, and t is the union of the nodes of g_n[d_N] below u_t, which is in M; otherwise t is in M by Lemma R. Both are impossible. (c): 1.11 gives d_M <= d_P; the induction on w in H^q cap C_u goes through, the sets [z]^q_* being Boolean combinations of a*_{z'}, z' <= z.
I checked that P = M falls under (c), and that s, u in H^r always falls under (a).
*Properness.* r is in G(r,M): if h in H^r \ M were above u_t, a successor of u_t would be in C_h cap M, against t < u_t. The statement for uncountable M: as in the report. I also agree that the last clause of [DM] 3.4 should be dropped.

## 4. Lemma 4.1'
**4.1 Omitted clause.** Demand of the copies also r_i|K_i = r|K. (r has this with K, so it can be asked for by elementarity.) Without it M_i may contain nodes of H^{r_i} below K_i that are not in D; then [z] formed in r* is larger than in r_i, and "holds because r_i is a condition" does not follow.

**4.2 Error: the successors of meets.** The report puts a_{w0} = {w0} and a_{w1} = {w1} u everything below, for a meet w of u_j, u_i, and says that a countable X in M_{r_i} contains no meet. That is true of meets with earlier u_j, but the meet w of u_i with *later* ones is above x|(K_i cap omega2) and can be in M_i. Example: u = (x|l)^e^0 with e different from x(l). Then M_i contains c = (x|l_i)^e, c < u_i. If c = w1 and some y in e_i is in no a_z, z in N cap D, then y and c are both in [c]_{M_i}, and a_{u_i} contains y but not c. So r* is not a condition.
*Repair.* Every new successor node c < u_i gets a_c = {c}, and its twin gets everything else. (For j < i the meet of u_j and u_i is the meet of u_j with x, and its successor towards u_j belongs to u_j; so the rule is consistent.) Then [c]_X = {c}, and the requirements for z in D are those of r_i. The twin has no later node of X above it.

**4.3 Error: "at most one".** The report says that a point k of Q outside a_d is in at most one a_{u_i}, "since no a_{u_i} contains a lower u_j, nor the successor of a meet on its own side". This fails if u_j is *itself* a successor of a meet, that is, if its twin is on x. Then the branch of u_i meets only the twin of u_j. k in a_{u_j} says that k is not in the twin's set, so k is in no atom below u_i, and nothing prevents a_{u_i} from containing k: adding one low node k to r* with a_k = {k}, k in a_{u_j} and in a_{u_i}, gives a condition q <= r*. Such u always occur, since x|l is in H^r and both its successors are.
*Repair.* If the twin of u is on x, use the twin v_i of u_i in place of u_i (v_i is in M_i as well, and its trace is D \ e). Now each v_i is either on x or leaves x strictly below itself. For j < i: if v_j < v_i then v_j is not in a_{v_i}, so the atom of k is missed. If they are incomparable, exactly one successor c of the meet has k in a_c; it is below v_j or below v_i, not equal to it, and not in that a_v. So k is in at most one a_{v_i}. For a pair of twins one gets a_z cap b(D \ e) in B(z,N), hence a_z cap b(e) = (a_z cap a_d) \ b(D \ e) in B(z,N), since b(D) = a_d. The two copies with trace D are to be taken for each pair (P,u).

**4.4 The rest: CORRECT.** Reconstructed: r* is closed under intersections (by CH each K_i is closed under omega-sequences, so R cap K_j is in r|K for R in M_{r_j}); countable members of M_r contain no new node; q|K_1 forces k in A because K_1 is generic and omega1 is contained in K_1. H^{q'} is in H_T because x|l is in H^q; the models of q' form a chain closed under intersections. W is disjoint from the traces, [y] becomes {y} u W for the node y at which a branch leaves C_{x_0}, and all other atoms of U stay singletons, so q' <= r. For z in Q, u in U: a_u cap a_z = (a_z cap b(e)) u (a_z \ a_d or nothing), which is in B(z,N), and [z]_P is an atom of B(z,N). For d' in F above x|l: d' is below the twin of s, so W_{d'} is empty; for d' in D: a_{d'} is contained in a_d. So k is in a_s and in no a_{d'}. QED

## 5. The corollary
**Error.** "We may take A of order type omega1, cofinal in C_x below a level n." Let n be least such that A below n is uncountable modulo every finite union. If cf(n) = omega, a subset of order type omega1 is bounded below n and is covered, up to a countable set, by a finite union. So the reduction is lost.
**Repair.** *(i) If A in C_x has size aleph1, some t in C_x has A cap a_t uncountable.* If not, take B contained in A of order type omega1, cofinal below a level n (of cofinality omega1). B cap a_t is countable for all t, so Lemma 4.1' applies to each B \ T_{<c}, c < n, with one K; so B cap a_s is cofinal in n for s = x|(l+1), hence uncountable, a contradiction. *(ii)* The least such t has A cap a_t uncountable modulo every finite union of a_v, v < t. *(iii)* Let A be uncountable modulo finite unions and A_1 the set of the t as in (ii). For finite L contained in C_x apply (i), (ii) to A minus the union over L; by [DM] 2.9 the t obtained is in no a_v, v in L. So A_1 is infinite modulo finite unions. *(iv)* By the infinite case A_1 is t-large for all t in a tail, and [DM] 5.2 gives the uncountable case for A. The infinite case is as in the report; it needs no reduction to countable A, as 4.1' allows size aleph1. QED So [DM] 4.6 and 5.4 are replaced, and [DM] 5.5(1) and (2) follow as in check-5, 3.2.

## 6. `property-B-check-7.md`, section 9 (the collapse): CORRECT
The poset (partial functions of size <= aleph1 from omega2 to P(omega1)) is closed under omega1-sequences, so omega1, omega2, the reals and all omega1-sequences of old objects are unchanged, and 2^aleph1 becomes aleph2 = c. Points of X are branches of length <= omega1, so X has the same points and clopen sets. HS, and HL of each X^d, speak about separated sequences of length omega1. T5: as A is in cl H0 minus cl L0 and B in cl L0 minus cl H0, and these are old and separated, old disjoint open sets serve. An uncountable Q-set contains one of size aleph1, which would be an old Q-set, against 2^aleph1 > c. Families witnessing d, b, s, cov(M), non(M) <= aleph1, a partition into aleph1 closed sets and an uncountable antichain of the Souslin tree have size aleph1 and would be old. So all 13 values and ~A, ~B, ~K are as stated. It is the same model as in `property-B-6.md` 1.2, found there independently; the entry is `efimov-1-plain-T`.

## 7. Consequences
* `property-B-4.md` D.1, D.2, D.6: ground model L, with check-5 sections 2-5 and the repairs of sections 2, 4, 5 here.
* `dow-specialised-not-A`, `dow-ma-not-A`, `dow-sigma-centred-tree-not-A`: `source` fields updated. **I have not set `checked: true`**: Lemma R and Theorem R are confirmed by two readers, but the proof of Lemma 4.1' as I found it was wrong, and the corrected proof (4.1-4.3 and section 5) has been read by its author only. What remains for a fresh reader is exactly those paragraphs and the repair in section 2, about one page.
* `property-B-3.md` 4.1 and 4.2 need the same change; "the ground model needs only 2^omega < 2^{omega1} = omega2" there is not justified by the published proof.

## 8. Log (UTC; `date` readings)
| start | end | work | stop |
|---|---|---|---|
| 03:05:25 | 03:08:27 | reading [DM] 1-4 | interrupted by a message |
| 03:08:27 | 03:13:03 | [DM] 4-6; Lemma R, Theorem R, Lemma 4.1', corollary, collapse | errors of sections 2, 4, 5 found and repaired |
| 03:13:54 | 03:14:42 | this file, the notices and corrections in property-B-4.md, -5.md, -6.md, `source` fields in values-B.yaml | done |

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
