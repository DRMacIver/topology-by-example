# Report 24: a hostile reading of axioms-13.md (Tr in cells 12 and 12P)

Reader: not the author. Labels: READ (where), LEAN (statement read, nothing rebuilt), MEMORY (published, not read here), PROVED HERE. r <= q: r is stronger. "Report n" = axioms-check-n.md; W = V[G_xi]; triv = triv(Phi).

## 0. Errors first

**No step is false, no gap remains, and all twelve entries stand**, relative to Theorem T' (READ: axioms-8.md 2, 3; Reports 8, 10, 16). Small repairs:

1. *Section 3, choice of q.* The proof uses Phi(x cap a) =* h_a[x cap a], where x cap a is not in W. So q must also force "for each a in triv(Phi_xi), h_a induces Phi on P(a)". "Names normalised as in Report 10, 2.1" gives only that Phi extends Phi_xi. Repair in 2.4.
2. *2.5, the partition (J_i)* must contain i + 1 *whole* intervals [k_n, k_{n+1}) in J_i; intervals that cross an end point are dropped. A candidate with fewer whole intervals in J_i is dropped too.
3. *Section 4, Sacks property of C_Y.* The sketch is right after a speed-up (2.6), but not needed: LEAN `codePoset_slalom` is stated for every `Setting`, so also for the branching tower.
4. *1.6* gives no reason. It is in 2.3.
5. *Notation.* "diamond(LP)" in section 4: LP is the code of another property (Lindelof cones) in the tables, and that LP is *true* in the T rows.

Not verified: 5.3 and 5.4 (no entry rests on them).

## 1. Verdicts

| Step | Verdict |
|---|---|
| 1.1 late coordinates are not tied | CORRECT |
| 1.2 orders and limits | CORRECT |
| 1.3 Fusion Lemma, disjoint gaps | CORRECT (2.1) |
| 1.4 (Meet) for sets dense in SP cap M, not in M; proper, bounding | CORRECT (2.2) |
| 1.5 `Fusing`, lines preserved | CORRECT (2.3) |
| 1.6 isomorphism condition; the Test | CORRECT, reason supplied (2.3) |
| 2.1 (E), 2.2 Cohen, 2.3 Souslin trees, 2.4 | CORRECT |
| 2.5 Sacks property keeps Cohen reals | CORRECT AFTER REPAIR (error 2; 2.5) |
| 2.6 iterations, non(M) = aleph1 | CORRECT (2.5) |
| 3, G and g are one-to-one functions; the dichotomy (A)/(B) | CORRECT |
| 3, density of D(i, k) and the order of the choices | CORRECT (2.4) |
| 3, Theorem T'' | CORRECT AFTER REPAIR (error 1) |
| 4, power and plain rows, 12 and 12P | CORRECT |
| 4, Q rows, 12 and 12P | CORRECT, relative to the paper construction of the tower in Report 17, 2 |
| 4, "Is there a rule?" | CORRECT relative to a theorem on parametrised diamonds (MEMORY); not used for the rows |
| 5.1, 5.2 | CORRECT; 5.2 uses Bartoszynski's characterisation (MEMORY) |
| 5.3, 5.4 | NOT CHECKED; they claim nothing for a row |

## 2. Details

### 2.1 Lemma 1.3
Let w_1, ..., w_R be the nodes of length N, L_0 >= N and >= all K_p(w_j).
*Above one w_j.* Up to length L_{j-1} all nodes of p above w_j are in q. So a server t of p with |t| = k < L_{j-1} is a server of q (its two successors have length at most L_{j-1}). For k >= L_j the tree T_w above any one w of length L_{j-1} has a server, as L_j >= K_{T_w}(w). So the unserved levels k >= K_p(w_j) lie in [L_{j-1}, L_j). Each earlier step is untouched by later ones, since the T_w for different j lie above different nodes.
*Short nodes.* Let |s| <= n, k >= K_p(s). If k < L_0, the server of p has successors of length at most L_0, and all nodes of p of length at most L_0 are in q. If k >= L_0, two different w_i, w_j lie above s. L_0 >= K_p(w_i), K_p(w_j), and the gaps [L_{i-1}, L_i), [L_{j-1}, L_j) are disjoint. So k is served above one of them.
*Attack.* A single w above s would break the lemma; hence N. K_q(w_j) itself may be much larger than K_p(w_j). This does no harm, because the preorder of level n speaks only of nodes of length <= n, and the next step uses K of the *new* tree. In a fusion each s is frozen from step |s| on.
*Pieces.* At w (length L_{j-1}, above w_j) q_w = T_w exactly, as only T_w contributes nodes above w. The w form a front, with different lengths for different j.
A finite test (full binary tree of height 13, random thin T_w, 300 runs) found no unserved level above nodes of length <= n. This tests the bookkeeping only.

### 2.2 (Meet)
The lemma is applied in M to p_i and D_i, where D_i need not be in M. It is used only for the finitely many trees (p_i)_w, which are in M. So each T_w can be taken in D_i, and the finite union p_{i+1} is in M. The sequence (p_i) is outside M; 1.2 needs nothing of it. For r <= q, r meets some w of the i-th front, and r_w <= q_w <= T_w. The dense sets of M are among the D_i. Correct.

### 2.3 `Fusing` and the isomorphism condition
READ: `PartitionTight/Forced.lean`, the structure. *refl, trans, le* are clear. *fuse*: a sequence with p_{n+1} <=_n p_n has q <=_n p_n for all n: this is 1.2. *fin* asks for a finite set of pieces in D, D open downwards and dense below p, without a bound on their number: 1.3. *func*: index w, piece q_w. The relations L, K and the index set 2^{<omega} are arithmetical in the conditions and lie in each submodel, as `preservesLines_of_fusing` asks. D is not assumed to be in M there; it is in V.
*Isomorphism condition.* Let h: N -> N' be an isomorphism of countable elementary submodels. It fixes the natural numbers, so it fixes each real and each subtree of 2^{<omega} in N; so N and N' have the same conditions of SP, and D cap N = h(D) cap N' for dense sets D in N. One N-generic q <= p serves for both, and forces h to carry the generic filter on N to that on N'. Under CH SP has size aleph1.

### 2.4 Section 3
*q.* In V[G] each h_a, a in triv(Phi_xi), induces Phi on P(a), for xi in the club (READ: Report 16, 2.3; the statement about h_a is reflected). So some q in the generic filter of the tail forces "y' = Phi(x), y'' = Phi^{-1}(x), Phi extends Phi_xi, and for each a in triv(Phi_xi) h_a induces Phi on P(a)". Take this q. M is chosen next, then a, then q' <= q(xi). q' followed by the rest of q is below q, so it still forces all this.
*Forms.* G_{T,i} is a function n -> l, as T forces x(l) = x(l') only for l = l' if both are >= K_T(empty). In g(T, i, T', i'), l determines n by the second clause and n determines l by the first. Forcing for single statements is definable in M, so G and g are in M; the family of all g is countable in W.
*Dichotomy.* If (T, i) violates (A) and (T', i') violates (B), then (h(l), l) is in G_{T,i} and (l, h(l)) in G_{T',i'} for almost all l in a. Correct.
*Density of D(i, k).* Let T <= p in M. By (A) there is l in a, l >= k, l >= K_T(empty), with (h(l), l) not in G_{T,i}. Because l >= K_T(empty), the only reason is that T does not force e_i(h(l)) = x(l). So some T' <= T forces "e_i(h(l)) is undefined or different from x(l)". T' may be taken in M: the numbers l and h(l) are in M although a and h are not. **T' is in D(i, k)** with the same l. In case (B) choose l with h(l) >= K_{T'}(empty); h is one-to-one, so almost all l qualify.
Here 1.1 is not used for the density, only for "G is a function". This is the point where Silver forcing fails: there T may tie x(l) to x(l') for infinitely many pairs, and the g are not one-to-one functions.
*End.* A partial function e in M[x] is some e_i[x]; q' makes it fail at arbitrarily large h(l), l in a. So (h[a], h[x cap a]) escapes M[x], a countable elementary submodel of H(theta)^{W[x]} which contains the tail. (E) for the tail gives a condition below the rest of q for which it escapes M[x][G'], which contains y'. Contradiction as stated. Lemma D in W needs countably many injections in W, each h_a almost inside one of them, and triv(Phi_xi) dense (Step 1, reflected): all present.
*Lean.* The compiled argument (LEAN headers `Wip/TrivialGluing2/Last.lean`, `Wip/TrivialInPowerRows/ThreeIterands.lean`) asks of the second iterand that it be *separable*, and of all iterands that they preserve the rows used for escaping pairs. SP is not separable (a separable poset is sigma-linked there). By the header of `Last.lean` (the proof was not read) this serves only to get, at a stage, one sequence of functions catching all h_a. The Claim supplies this. So a Lean version needs a weaker hypothesis there; the present Lean theorem does not cover T''.

### 2.5 2.5 and 2.6
*2.5.* Let F be a set of at most i + 1 candidates, each with at least i + 1 whole intervals in J_i. Take the interval with the least right end point b among those of candidates not yet served. An interval of another candidate that meets it contains b, since its right end point is not smaller. Intervals of one candidate are disjoint, so at most one is lost. After j choices each unserved candidate has at least i + 1 - j >= 1 intervals left. So v_i exists. The set of y with y|J_i = v_i for some i (from any place on) is dense open, is in M, and is inside E below a condition which captures the list. Such conditions are dense and the slalom may be taken in M, by elementarity; so every M-generic condition works.
*Attack.* Random forcing makes the ground reals meagre and is bounding, so the Sacks property must be used: it is, in the number of candidates. SP lacks the Sacks property, and for it 2.2 is used instead. Consistent.
*2.2.* For r in M the set of t for which some r' <= r forces [t] inside E is dense and in M, so c meets it, and r' can be found in M. The dense sets of conditions depend on c, which (Meet) allows.
*2.6.* A requirement "[c|m] inside E_n for some m" is settled by one condition, so at limits of cofinality omega nothing has to be kept in balance: in M[G_{gamma_n}], over which c is Cohen by induction, 2.2 for the quotient gives p_{n+1}. Genericity for "Cohen" and for (E) may be given by different conditions, since non(M) = aleph1 and Tr are separate statements about V[G]. Given names of countably many dense open sets and p, take M containing them and c in V Cohen over M; so V cap 2^omega is not meagre, and CH holds in V. Correct.

### 2.6 The Q rows
*(E)* for C_Y: READ Report 17, 2 and 3. It uses a `Setting`, the branches, elementarity over W, and that functions of W are bounded by ground functions. Silver, SP, the promise poset, the trees and C_Y are bounding, so the gaps of the tower still beat all functions at each stage. Nothing about random forcing was used there. Replacing random forcing by SP is therefore harmless.
*Q-set.* LEAN `IsBackdrop` asks for the isomorphism condition, bounding and small names; conditions of SP are reals, like those of Silver forcing.
*Sacks property of C_Y.* LEAN `codePoset_slalom`, any width tending to infinity. (By hand: let requirement i decide f up to m_{i+1}, where m_i >= 2^{i+1} is known before; there are 2^{i+1} assignments on F_i, so the width at place j in [m_i, m_{i+1}) is at most 2^{i+1} <= j.) So 2.5 applies over each stage.
*Lines (12P).* C_Y by LEAN `withCodes_preservesLines` with the joint tower of Report 17, 2 (paper), SP by 2.3, Silver by Report 16, 5, the trees by LEAN. *12:* the promise poset, as in Report 17, 4.4.
*Stages.* E1 and E2 carry no task; the other stages remain cofinal. The Q-set, partition and tree tasks are met there.

### 2.7 The thirteen values

| Value | Reason |
|---|---|
| ~BN; X / ~X; E / ~E | c = aleph2; 2^aleph1 = aleph3 in the power rows (so E), collapse in the plain rows (no new real or omega1-sequence, so E stays), Q-set in the Q rows |
| D, ~C, ~Hu, ~Me, ~R | d = aleph1 as all iterands are bounding; s, b, cov(M) <= d, t <= b |
| ~M | 2.5 |
| ~Z, ~Co | from ~Hu and from ~C |
| Pa / ~Pa | 12P: a ground partition is preserved. 12: aleph1 closed codes appear at some stage, and a later promise stage adds a point outside. Both kept by the collapse, which adds no reals |
| ~O / O | T: Silver, SP (2.3 of the manuscript), promise poset, C_Y keep the ground tree. S: R, or the trees one at a time |

Plain rows: Tr by Proposition C (READ: Reports 8, 16).

## 3. Search for a contradiction

* *Localisation.* BL and LB refute Tr (rules of the tables), and cof(N) = aleph1 gives BL. They must fail here. They do: by 5.1, SP adds below every bound a function which meets each old function infinitely often, hence leaves each old slalom infinitely often. This also makes the ground reals null, so cof(N) = non(N) = aleph2 with cof(M) = aleph1. No conflict: cov(N) <= non(M) = aleph1 only.
* *P-points with a base of size aleph1* refute Tr (rule PT => ~Tr). None exists here: for a Silver real x, the set of n for which x has an even number of ones below n splits every old infinite set.
* *The models of ~Tr in the same twelve rows* (Sacks forcing, promise poset, coding posets) all satisfy LB. So Tr is independent of the 13 values in these rows, and no rule can link it to d, non(M) or Pa.
* *Diamond for non(M) and Souslin trees.* This diamond gives a Souslin tree (MEMORY). The manuscript claims it only for the iteration of Silver forcing and SP, where the ground tree survives. The S rows use R, which is outside that theorem. No conflict.
* *Iterations of SP alone.* Step 2 then says: an automorphism with dense triv is trivial. Without Silver stages nothing gives density. So nothing too strong is proved.
* *Tool.* All twelve lists closed under the rules at the levels lean, ordinary, checked and paper, with the tables in notes/ and (level paper) with those in work/: no conflict; each fixes all 13 values and exactly one row; the twelve rows are different; each had only models of ~Tr. (The list of models cannot be computed from work/: a duplicate id `cohen-over-sigma-centred` and an unknown model `realised_cohen_noTree`, both noted in axioms-9.md 0. So only the closure was run there.)

## 4. Entries

Added to `values-axioms.yaml` with `checked: true`: `tr-axioms13-cell{12,12P}-{power,plain,qset}-{tree,souslin}`. The copy under notes/ was not touched.
Weakest points for a next reader: the tower of Report 17, 2 for 12P (paper only), and T' itself.

## 5. Log (UTC, 23 December 2026, from `date`)

04:42:04 start and first reading; 04:45:33 Lean statements read; closure and finite test after that; 04:48:38 writing. No Lean build, lint or test, no web search, no git operation. No memory note used.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
