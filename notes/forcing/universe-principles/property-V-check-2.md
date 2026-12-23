# Referee's report on property-V-3.md

Read: property-V-3.md, property-V-2.md, the relevant parts of property-V-check.md, Definitions.lean, universe-theorems.yaml, and the Lean files named below (paths relative to
`lean/TopologyByExample/Forcing/`). Nothing was built or run. Sections 1-3 check the manuscript. Sections 4-6 contain **new proofs by the referee, which nobody else has checked**.

## 0. Result

**The theorem is CORRECT.** I found no gap and no false lemma. The repairs in section 2 are matters of wording. Four further points:

1. **Section 6, last bullet, is out of date.** The Q row of cell 8 *without* Souslin trees also has V (section 4 below). The proof of the manuscript does not give this; the stage-by-stage proof does.
2. **No new iteration is needed.** `QSetIteration/` already contains one which uses every poset of size aleph1 with a linked, centred colouring (`LinkedPoset`), and R(Z,O) is such a poset (4.4).
   So V, and even SC, hold in the models of `exists_ctm_qset_souslinTree` and `exists_ctm_qset_not_souslinTree`. These have the profiles `realised_qset_tree` and `realised_qset_noTree`.
3. **Section 4 of the manuscript can be shortened a lot.** The elementary submodels, Fodor's lemma, the set T and the isomorphisms are not needed. CH is still needed, for |P(omega) cap V[G_g]| < c.
4. **The proof gives SC (splitting columns), not only V.** So `SC => no uncountable Q-set` is refuted as well.

## 1. Verdicts

| Item | Verdict |
|---|---|
| 1, R(Z,O): order, sigma-centred, infinite generic set | CORRECT |
| 1, bookkeeping, c = 2^aleph1 = aleph2, determined conditions | CORRECT |
| 1, Q is a Q-set in V[G], late subsets included | CORRECT |
| 2a | CORRECT (r must be determined, repair 2.1) |
| 2b | CORRECT |
| 3, non(M) = aleph1, hence s = b = t = aleph1 | CORRECT |
| 3, cov(M) = d = aleph2, consequences, Souslin tree | CORRECT |
| 4.1, choice of x, y_i, T, isomorphisms | CORRECT AFTER REPAIR (wording, 2.2) |
| 4.2, patterns, O in V[G_h], O_n open | CORRECT AFTER REPAIR (definition of the pattern, 2.3) |
| 4.3 Claim 1, 4.4 (*), 4.5 Claim 2, 4.6 | CORRECT (determined r in 4.5, repair 2.1) |
| 5 | CORRECT; first bullet to be sharpened (2.4) |
| 6 | refutation of the rule CORRECT; last bullet superseded by section 4 |

## 2. Repairs

**2.1 Determined conditions.** In 2a, 2b, 4.2, 4.3 and 4.5, r ranges over determined conditions. In 4.5 "some r in G forces this" must be followed by "extend r in G to a determined condition". They are dense, so this is free. Z in 4.4 is defined from determined r in G.

**2.2 Names in 4.1.** Take one name for the whole sequence (A_i, B_i)_{i < omega2} and from it, in V, nice names for subsets of omega for all i.
No condition has to be suppressed: the construction of N_i, T, h and R uses only the names, and the facts A_i in L(x), B_i in L(y_i), "disjoint closures" are used only in V[G] for the real G. D is infinite because X is, and X \ D has more than c points.

**2.3 Patterns.** Fix a finite listing of each F^r_a. A pattern is: a finite set of coordinates a >= i in S_i; at Cohen coordinates a finite function; at R-coordinates a finite set s_a and finitely many pairs (c', J), where J is a finite sequence of positions < k. The pair stands for the demand (c', z|J) at a.
For z in (2^omega)^k, taken in any model, the demands are then points of E, and "r' strongly meets (c,z)" is a statement about finitely many basic open sets.
*O_n is open:* the map z -> z|J is continuous, so if B is used for (c', z|J) then B is used for (c', w|J) for all w near z. *O is in V[G_h]:* the set of (n, basic box) with a witness r' is defined from the forcing relation, which is in V, and from {u in P_h : u in G_h}, as r'|i has support in R ⊆ h. A union of open boxes indexed by a set of V[G_h] has a code there.

**2.4 Section 5.** CH enters twice: in the pressing down (removable, section 4) and in "V[G_i] has only aleph1 < c reals" (not removable: this fails over a ground with t = c = aleph2).

## 3. Reconstruction, and the attacks which failed

**R(Z,O).** Transitivity: let (s'',F'') <= (s',F') <= (s,F) and n in s'' \ s. If n is in s' use the second inequality; otherwise F ⊆ F' ⊆ O_n. Given (s,F) and k, (*) gives n > k with F ⊆ O_n, and (s u {n}, F) is stronger. So m is infinite.
Given e in Z, (s, F u {e}) is stronger than (s,F), so e is in O_n for all n in m outside a finite set. (s,F) and (s,F') have the common extension (s, F u F').

**Q-set.** Y ⊆ Q has size <= aleph1, so by ccc and support counting it lies in some V[G_a], and a later stage uses its pair. (*) holds: a finite set of reals lies in the clopen set 2^omega, which is listed infinitely often. Reals q outside Y are missed infinitely often by density, for all q in Q \ Y, whatever the stage.
Y = Q cap (union over k of the closed sets cap{C_n : n in m, n > k}). This remains true in V[G]. Since *every* subset of Q in V[G] is treated, nothing can appear later.

**2a.** *First round.* For a Cohen coordinate, a member of G cap N whose domain at a contains dom r(a) extends r(a), as both are parts of the same generic function. For an R-coordinate, each n in s^r_a is in m_a, and a member of G cap N which decides "n in m_a" with a witness contains n in s_a.
*Second round.* For n in s^{r'}_a \ s^r_a, a common extension p of r and r' in G has n in s^p_a \ s^r_a, so p|a forces F^r_a ⊆ O_{a,n}. For e in F^r_a (e need not be in N) choose a basic B with e in B ⊆ O_{a,n} in V[G_a]. B and a, n are in N, so some u in G_a cap N forces B ⊆ O_{a,n}.
Going from the top coordinate down matters: strengthening r'|a may enlarge s^{r'}_b for b < a, which is treated afterwards, and it does not change s^{r'} at a or above. u followed by r'|[a,omega2) is in G, because a member of G below r' with restriction below u is below it.

**2b.** By induction on a, q|a is a condition below r|a and r'|a. A coordinate in supp(r) \ S is not in supp(r'), because r' is in N and has finite support. At a common R-coordinate q(a) <= r'(a) holds without demands, since s does not grow, and q(a) <= r(a) needs exactly q|a |- F^r_a ⊆ O_{a,n} for n in s^{r'}_a \ s^r_a. This is what "strongly meets" says.

**non(M).** x is not in supp(r'), as x is not in N. After replacing q(x) = t by u ⊇ t, all later q(a) stay legitimate, since by induction q|a is still below r|a and r'|a. The new q is below r and r' <= r_0, so it forces c_x in [u] and [u] cap K_j empty. This contradicts r |- c_x in K_j.

**4.4 and 4.5.** The point that carries the proof is B*(e_i(r)) in V[G_h] ⊆ V[G_i], so that it moves from L(y_i) to L(x). In 4.5 the condition g in G_i forces n in M (as d <= i), and q|i = g. So no knowledge of G above i is used.

**Does it prove too much?** Each known failure of V violates a stated hypothesis:
 * *t = c, or MA(aleph1) for sigma-centred posets, by an iteration over GCH.* Demands are reals which appear at stage a. Patterns are then not points of one set of size aleph1, O cannot be defined before the stage at which the labels appear, and Z has size aleph2 = c. 4.2 and 4.4 fail.
 * *2^aleph1 > c.* The injection in 4.1 fails, and so does the bookkeeping.
 * *Inner model W with t^W = aleph2 (TT, TF; `nsv-qset-cohen-tree`).* The iteration then starts from c = aleph2. All stages have c reals, h and R cannot be fixed by counting, and |P(omega) cap V[G_i]| < c fails.

**Must the iteration add a tower of length omega2? No.** *Claim: in V[G] no sequence (t_i : i < omega2) of subsets of omega is strictly decreasing modulo finite.*
Proof. Take A_i = t_i and T, N_i, h, R as in 4.1. Let i < i' be in T and let r in G force t_{i'} \ t_i ⊆ j. Let A* = A*(e_{i'}(r)) for the names t_{i'}, and C* = the set of n such that some r'' in P cap N_i with r''|i in G_i strongly meets r above i and forces n not in t_i.
By Claim 1, t_{i'} ⊆ A* and omega \ t_i ⊆ C*. Suppose n >= j is in A* cap C*, with witnesses r' in N_{i'} and r'' in N_i. Choose g in G_i below r|i, r''|i and r'|i' (the last has support in R ⊆ i). By (2b) there is q_1 <= r, r'' with q_1|i = g.
As supp(r'') ⊆ S_i ⊆ i', the condition g' = q_1|i' is below r|i', r'' and r'|i'. By (2b) at i' there is q <= r, r' with q|i' = g'. It forces n in t_{i'} \ t_i, a contradiction. So t_{i'} ⊆ A* and A* is almost contained in t_i, and A* is in V[G_h].
Doing this for aleph2 pairs from T with pairwise disjoint intervals [i,i'] gives aleph2 sets in V[G_h] which are pairwise different modulo finite. But V[G_h] has aleph1 reals. QED
So the trees of towers behind TT, which need long towers of an inner model, do not occur. (~TF also follows from V and the rule `TF => ~V`.)

## 4. A stronger theorem with a simpler proof (referee; not checked by anyone else)

Notation of `QSetIteration/`: d.Z is the set of all subsets of omega in the first model M_0 (GCH), d.F the finite subsets of omega, and "O avoids z" means that O and z are disjoint. M = M_0[aleph1 Cohen reals], and (P_a) is the iteration of length omega2 over M.
A *code* is a set C of triples (m,k,O), with m, k in omega and O in d.F, coded as a subset of omega. For a *point* e = (k,z) in omega x d.Z let

    C(e) = C(k,z) = {m : some (m,k,O) in C has O avoiding z}.

For models W ⊆ N' let **Shadow(W,N')** say: for each A ⊆ omega in N' there is a code C in W such that for every M in W with M cap A finite there is a point e with **A ⊆ C(e) and M cap C(e) finite**.

**4.1 Lemma (one step).** Let N1 be a model containing d and let N2 = N1[g], where g is generic for a relation R on omega1 which is `Linked` with colouring c and labelling l. Then Shadow(N1,N2).
*Proof.* Let A have the name A'. Let C be the set of (m,k,O) such that some z1 in omega1 forces m in A' and is compatible with every condition of colour k whose label avoids O. C is in N1. Let r be in g, with colour k and label z, and e = (k,z).
A ⊆ C(e): if m is in A, some z1 <= r in g forces m in A'. By `Linked.compat` for z1 <= r there is O avoiding z such that z1 is compatible with all conditions of colour k with label avoiding O. So (m,k,O) is in C.
Now let M in N1 with M cap A ⊆ j, and choose r in g forcing this. Suppose m >= j is in M cap C(e), with O and z1. As r has colour k and a label avoiding O, it is compatible with z1. A common extension forces m in M cap A' although m >= j. Contradiction. So M cap C(e) ⊆ j. QED

**4.2 Lemma (transitivity).** Shadow(W,N1) and Shadow(N1,N2) imply Shadow(W,N2), if d and a join (`IsJoin d j`) are in W.
*Proof.* Let A be in N2 and C in N1 a shadow of A. C is a subset of omega in N1; let C' in W be a shadow of C. Let C'' be the set of (m, <k,k'>, V) such that for some O, O': ((m,k,O), k', O') is in C', and for all z, z' in d.Z, if V avoids j(z,z') then O avoids z and O' avoids z'. C'' is in W.
By `IsJoin.refine`, C''(<k,k'>, j(z,z')) = {m : some O avoiding z has (m,k,O) in C'(k',z')}. (1)
Let M in W with M cap A finite. Choose e = (k,z) with A ⊆ C(e) and b = M cap C(e) finite. Let M' = {(m,k,O) : m in M \ b, O avoids z}. It is in W, because z is in d.Z, and M' cap C is empty. So there is e' = (k',z') with C ⊆ C'(e') and M' cap C'(e') finite. Let e'' = (<k,k'>, j(z,z')).
By (1) and C ⊆ C'(e'), A ⊆ C(e) ⊆ C''(e''). If m is in M cap C''(e''), then m is in b or some (m,k,O) is in M' cap C'(e'). So there are only finitely many such m. QED

**4.3 Proposition.** Let every good stage of the iteration be `Linked` or `Settles` (`Book.Tame`), and let G be generic. For g <= a <= omega2, Shadow(M[G_g], M[G_a]).
*Proof.* Write W = M[G_g]. Induction on a.
 * *a = g.* Let C = {(m,k,O) : m in A}. Then C(e) = A for each e.
 * *a = b + 1.* If stage b is not good or `Settles`, there are no new subsets of omega (`no_new_bad`, `no_new_settles`). Otherwise use 4.1 and 4.2.
 * *a a limit without countable cofinal set.* Each subset of omega is in an earlier stage (`no_new_limit`), which can be taken >= g.
 * *a a limit with b_0 < b_1 < ... cofinal in a, in M, b_0 >= g.* Let A have the name A', and let A_k = {m : some p in P_a with p|b_k in G_{b_k} forces m in A'}. A_k is in M[G_{b_k}], and A ⊆ A_k.
   *If M in W and M cap A ⊆ j, then M cap A_k ⊆ j for some k.* Take r in G_a forcing it, and k with supp(r) ⊆ b_k. Suppose m >= j is in M cap A_k with witness p. Choose u in G_{b_k} below r and p|b_k which forces m in M. Then u followed by p|[b_k,a) is below p and r and forces m in M cap A'. Contradiction.
   By induction each A_k has a shadow C_k in W; choose the sequence in M[G_a]. It need not be in W. But P_a is ccc over M, so there is a sequence (D_l : l < omega) *in W* of codes with {C_k} ⊆ {D_l}: cover the names of the C_k by a countable set of names of M (`ccc_countable_approx`) and evaluate it in W.
   Let C = {(m, <l,k'>, O) : (m,k',O) in D_l}. Let M in W with M cap A finite. Choose k as above and l with C_k = D_l. There is e = (k',z) with A ⊆ A_k ⊆ D_l(e) = C(<l,k'>, z) and M cap D_l(e) finite. QED

Souslin trees do no harm because only subsets of omega are looked at. This is why section 4.5 fails for them, but 4.3 does not.

**4.4 Lemma (generic sets).** Let N = M[G] with `B.Ready d I s`. Let C in N be a code and Z in N a set of points such that the intersection of the C(e), e in F, is infinite for each finite F ⊆ Z. Then N has an infinite M0 almost contained in C(e) for each e in Z.
*Proof.* Let R be the set of (s,F), with s ⊆ omega and F ⊆ Z finite, ordered as in the manuscript, with O_n replaced by {e : n in C(e)}. We check `LinkedPoset`. The colour of (s,F) is s. Its label is

    z_F = {b : b a finite set of pairs (k,O), some (k,z) in F has no (k,O) in b with O avoiding z}

(b is coded by a natural number). So b is not in z_F if and only if F is covered by the basic open set of b. F is finite and a subset of omega x d.Z, hence in M_0, so z_F is in d.Z.
*compat:* let (s1,F1) <= (s,F). For n in s1 \ s each e = (k,z) in F has some O_e avoiding z with (n,k,O_e) in C. Let b_n = {(k,O_e) : e in F}. Then b_n is not in z_F, so V = {b_n : n in s1 \ s} avoids z_F.
If V avoids z_{F'}, then n is in C(e') for all e' in F' and n in s1 \ s. So (s1, F1 u F') is below (s1,F1) and (s,F').
*directed:* (s,F) and (s,F') are above (s, F u F'), of the same colour.
R has size <= aleph1. By `Book.Ready.exists_filter` some filter H in N meets {(s,F) : s has an element > n} for n in omega and {(s,F) : e in F} for e in Z. Let M0 be the union of the s. It is infinite. If e is in F with (s,F) in H, every n in M0 \ s is in s'' \ s for some (s'',F'') <= (s,F) in H, hence in C(e). QED

**4.5 Theorem.** N satisfies `SmallTestsIn`. As c = aleph2 = 2^aleph1 in N, it satisfies `SplittingColumnsIn`, hence V.
*Proof.* Let F be a free filter and K a dense family in N. For codes C, D let Phi(C,D) in K be infinite, almost contained in C(e) whenever C(e) is in F, and in D(e) whenever D(e) is in F. It exists: apply 4.4 to the sum code of C and D (first index even or odd) and to Z = the points whose section is in F. Finite intersections of members of F are infinite. Then use that K is dense.
Each M[G_a], a < omega2, has aleph1 reals, and each real of N is in some M[G_a]. So by omega1 closing steps there is g < omega2 of cofinality omega1 such that W = M[G_g] is closed under Phi. Let CC = P(omega) cap W. It has size <= aleph1.
Let A be in F and let B ⊆ omega be such that E in F for all E in CC with B ⊆ E. By 4.3 A and B have shadows C and D in W. Let T = Phi(C,D), a member of K and of W.
Suppose T cap A is finite. Then some e has A ⊆ C(e) and T cap C(e) finite. As A is in F, C(e) is in F, so T is almost contained in C(e), and T is finite. Contradiction.
Suppose T cap B is finite. Then some e has B ⊆ D(e) and T cap D(e) finite. D(e) is in W (e = (k,z) with z in M_0), so it is in CC and contains B, hence is in F. Again T is finite. Contradiction.
So T meets A and B in infinite sets. QED

**4.6 Consequences.** `realised_qset_tree` and `realised_qset_noTree` have SC and V. In both rows of cell 8 with a Q-set, V is independent of the row (the models `nsv-qset-cohen-tree` and `nsv-qset-cohen-noTree` have ~V). The manuscript's own model has SC as well, by its own proof: if `SmallTestsIn` fails for F and K, then CC = P(omega) cap V[G_i] gives for each i a set A_i in F and a set B_i all of whose supersets in V[G_i] are in F, such that no member of K meets both in infinite sets.
Now run 4.1-4.5 of the manuscript with F in place of L(x) and L(y_i), and take M in K inside M0.

**4.7 No omega2-chains, again.** Let (t_i : i < omega2) be strictly decreasing modulo finite in N. For g of cofinality omega1 (large enough) let C_g in M[G_g] be a shadow of t_g over M[G_g], restricted to those g with t_i in M[G_g] for i < g (a club). C_g is in M[G_h] for some h = h(g) < g. By Fodor fix h on a stationary set S.
For i < g in S, M = omega \ t_i is in M[G_g] and M cap t_g is finite. So some a = C_g(e) in M[G_h] has t_g ⊆ a, almost contained in t_i. As in section 3 this gives aleph2 reals in M[G_h]. Contradiction.

## 5. The principle: open shadows (OS)

**OS.** For each kappa < c, 2^kappa <= c, and there is Q ⊆ P(omega) with |Q| < c such that, for points in omega x Q:
 * **(a)** for each code C and each set Z of points such that all finite intersections of the C(e), e in Z, are infinite, some infinite M is almost contained in C(e) for all e in Z;
 * **(b)** for each Phi : P(omega) x P(omega) -> P(omega) there is a family WW ⊆ P(omega), |WW| < c, closed under Phi, such that each A ⊆ omega has a code C in WW with: for each M in WW with M cap A finite there is a point e with A ⊆ C(e) and M cap C(e) finite.

**OS implies ReflectingColumns, hence SC and V.** This is the proof of 4.5 with CC = {C(e) : C in WW, e a point}, which has fewer than c members. No closure of WW beyond Phi is needed: T = Phi(C,D) is in WW, and the sections are put into CC. (a) is applied to the sum code of C and D.
(a) is a gamma-set property of the finite powers of Q. If Q is countable then (a) holds in ZFC, and (b) says that names have countably many hulls. I expect that this covers the Cohen model and the `MeetsTraces` iterations; not checked.
Since `SmallTestsIn` already has a sentence and preservation theorems for the last step, I advise proving `SmallTestsIn` directly in Lean, and stating OS only if a common principle is wanted.

## 6. Order of lemmas for Lean

Suggested directory: `Wip/OpenShadows/`. Statements are given with the library's names; E1 stands for `(M.extend _ hG).carrier`. All declarations named are in the library unless marked NEW.

1. **NEW `Section d C k z`** `: ZFSet := {m in omega : exists O in d.F, pair (pair m k) O in C and Avoids O z}`, and
   **NEW `Shadows d W A C`** `: Prop := forall X in W, X ⊆ omega -> Finite (X cap A) -> exists k in omega, exists z in d.Z, A ⊆ Section d C k z and Finite (X cap Section d C k z)`,
   **NEW `Shadow d W N`** `: Prop := forall A in N, A ⊆ omega -> exists C in W, C ⊆ (omega x omega) x d.F and Shadows d W A C`.
   Show with `PureDelta0.avoids` that `Section` is Delta_0 and so in every transitive model containing d and C. Write "finite" as "bounded in omega".
2. **NEW `shadow_step`** (4.1). For `Q : ForcingPoset N1` on `d.W` with order R, `Linked d R c e` with c, e in N1, and g generic: `Shadow d N1 (N1.extend Q hg).carrier`. Uses `exists_forcing_relation` (`QSetIteration/Truth.lean`) for the code. Pure one-poset lemma; do it first.
3. **NEW `Shadow.trans`** (4.2). Hypotheses `IsJoin d j`, `j in W`, `d.In W`, and `IsCountableIn W d.F` (for coding triples by integers). No forcing.
4. **NEW `shadow_of_no_new`**: if every subset of omega in N2 is in N1, then `Shadow d W N1 -> Shadow d W N2`. For the use with `no_new_zero`, `no_new_bad`, `no_new_settles` and `no_new_limit` take I = omega, or transfer from `prod rndBinSeqs d.F`, for which `Book.Tame` is stated: the map m -> pair (0^m) ∅ is an injection of omega into it.
5. **NEW `ccc_countable_codes`**: for g <= a and a sequence f : omega -> P(omega) cap W in E1 of stage a, some F in W is a function on omega with ran f ⊆ ran F ⊆ P(omega) cap W. From `ccc_countable_approx` (`Layer015.lean`) applied to nice names in M, then evaluation in W.
6. **NEW `Book.shadow_limit`** (4.3, last case). Hypotheses as in `Book.escapes_limit`, with the conclusion of Shadow for all b with g ⊆ b in a. The restriction and gluing of conditions are already used there (`B.res`, `le_restrict`, `exists_extend`, `restrict_mem_res`).
7. **NEW `Book.shadow_extend`** (4.3): for `B.Tame d I`, indices g ⊆ a: `Shadow d (M.extend _ hK).carrier (M.extend _ hG).carrier`, where K = `B.res G g`. Induction as in `Book.escapes_extend`, with `index_cases`, `res_generic`, `res_res`, `stage_mono`.
   The successor step needs M[G_{b+1}] = M[G_b][g_b]; `escapes_succ` avoids it by working with conditions of P_{b+1} (`exists_top`, `le_of_restrict`, `insert_le`). Do the same: prove 4.1 for `B.poset (B.index_succ hb)` over M[G_b] directly. Then lemma 2 is only a model for the proof.
8. **NEW `diagPoset N Z C`** with `LinkedPoset d (diagPoset ..) c e`, its ccc by `LinkedPoset.hasCCC`, and size <= aleph1 (4.4). Pattern: `SeparatingPoset.lean` (`sepPoset`, `sepLabel`, `exists_linked`). The hypothesis there that all labels are in d.Z has the same form here: `forall F, label F in d.Z`, proved from `cohenData_Z` and finiteness of F.
9. **NEW `Book.Ready.exists_almost_subset`** (4.4): from `Book.Ready.exists_filter` with J = omega plus Z.
10. **NEW `Book.exists_closed_stage`**: for a definable total relation on P(omega) in E1 there is g in omega2 such that P(omega) cap M[G_g] is closed under it. It uses `Book.exists_stage_forall` or its proof (each real is in a stage), regularity of aleph2, `Book.stage_mono` and `no_new_limit` at cofinality omega1.
    `ConvergenceModels/StageReflect.lean` does this for countable supports (`earlier`, `regular`, `small`). `SplittingColumns.exists_closed_subset` (`Closure.lean`) needs CH in the model where the closure is taken, so it does not apply to E1.
11. **NEW `Book.Ready.smallTestsIn`** (4.5): `B.Ready d I s -> B.Tame d I -> IsJoin d j -> GCHIn M.carrier -> SmallTestsIn E1`.
12. **`splittingColumnsIn_iff`** (`ConvergenceModels/Small.lean`) with `Book.Ready.cardinals` gives `SplittingColumnsIn E1`.
13. **Models.** `exists_model` in `QSetIteration/Model.lean` is private. Add `SplittingColumnsIn N.carrier` to its conclusion in a new module, or export the pair (Ready, Tame) from it. Then
    `realised_qset_tree_splittingColumns : exists N : CTM, (withQSet true false true true false false false false).Holds N.carrier and ContinuumEqAleph2In N.carrier and SplittingColumnsIn N.carrier`, and the same for `noTree`, with last argument `true`. Pattern: `ConvergenceModels/MoreIterationModels.lean`.
14. V follows by `UniversePrinciple.SC_imp_V` and `SplittingColumnsIn.exists_sentence`, as for the other SC models.

Long parts: 6, 7 and 10. Lemmas 1-4 and 8 are short and can be done in parallel.

## 7. Proposed changes to the values (for the coordinator; nothing was changed)

* `realised_qset_tree`: V by property-V-3.md (its argument, applied to this model by section 4), SC and V by section 4 here. `realised_qset_noTree`: SC and V by section 4 here, **not yet refereed**.
* Strike the candidate rules "V => no uncountable Q-set", "V and cov(M) > aleph1 => no uncountable Q-set" and "SC => no uncountable Q-set".
* property-V-3.md, section 6: replace the last bullet by a reference to section 4 here.
* The Q rows of cells 1, 6, 9, 10, 11, 11P, 12 and 12P are untouched by all this. Shadow is a statement about finite supports and linked relations, and the countable-support coding posets of `BoundedQSet/` are not covered.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
