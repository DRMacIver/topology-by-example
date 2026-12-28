# Report on `j-and-t.md` and `values-JT.yaml`

I did not write the text. Every proof was reconstructed by hand. Lean files were read, not run; "read" below means that the statement and the relevant part of the proof were read.
Codes, cells and notation as in `j-and-t.md`. A, B (sequences), P(A,C), gamma(A), u_x = A_{c_{x+1}} \ A_{c_x} as there.
Result: no claimed value is false. Two arguments do not work as written and are repaired in full (E1, E2); E3 to E5 are smaller. Nothing in the repairs has been checked by another person.

## 1. Errors, most important first

**E1 (11P and 12P; section 2, "All these statements (read) are for arbitrary B, A', Y in the current model").** False for the partition.
`preservesLines_codePoset` (`Forcing/PartitionQSet/Preserve.lean:185`) proves `PreservesLines M Q C Omega B X` for the poset built from *the same* B: a line of a countable model N is marked by the row of B with index N cap omega1 (`IsLine.marks`, `Forcing/PartitionTight/OneStep.lean`).
`Lines.closedPartitionIn` (`Partition.lean:83`) needs this at every stage for the one ground sequence B and the one parameter X. The poset of Lemma 7 is built from another sequence B''. So the theorem cannot be quoted. For 11 and 12 there is no such problem: `codePoset_isProper`, `_slalom`, `_souslin` are for an arbitrary setting.
*Repair.* Two changes.
1. *Lemma 7 with rows kept.* Let E be the club of limit d with c_d = d. B'' must satisfy B''_d = B_d exactly for d in E. "Leave out an index whose difference is finite" can shift indices and change the row at d. Instead: at a place x use the two indices of Lemma 7 if both h_x^{-1}(0) and h_x^{-1}(1) are infinite;
   otherwise use one index, with row B_{c_x}, with A'' the infinite one of the two sets, and in Y iff this is h_x^{-1}(0). (u_x is infinite, so one is.) Enumerate the indices place by place. Each place uses one or two indices, so the first index of the place d is d for every limit d, and its row is B_{c_d}, which is B_d for d in E.
   The gap property, the decrease modulo finite sets and the values W cap u_x are as in Lemma 7; if one of the sets is finite, W is almost all of u_x or almost disjoint from it, as h_x asks.
2. *A form of the preservation theorem with a club.* **Claim.** Let (B'',A'',Y) be a setting of the current model with B''_d = B_d for d in a club E. Then `PreservesLines ... B X` holds for its poset Q.
   *Proof.* Let N be a countable elementary submodel of some H(theta) with Q, its order, and X in N, d = N cap omega1, and let a line for B at N be given. In H(theta) there are B1, A1, Y1 and a club E1 such that Q is the poset of (B1,A1,Y1) and B1_x = B_x for x in E1.
   By elementarity there are such in N (B and the fixed enumeration are coded in X). They need not be the original ones; only the poset matters. E1 is in N, so d is in E1 and B1_d = B_d. Only the row with index d enters `IsLine`, so the given line is a line for B1.
   The library's proof now applies to (B1,A1,Y1): it uses that these are in N (hypothesis `hX` there), that the row d is almost contained in the rows with index in N (`exists_index`, `Stage.next`, `Run.limit_mem`), and that it is unchanged by the conditions built. Its conclusion speaks of the same line, so it is the conclusion for B. QED
   The other iterands of 11P and 12P do not mention B''. So `Lines.closedPartitionIn` gives Pa. The bookkeeping (`UsesCodes`) lists codes for subsets of omega1; the pair (C,h) must be coded by one.

**E2 (6B; section 3).** The list of places where the points are used omits the folder `Forcing/PointKept/` (`Fix.lean`, `Formula.lean`, `Meaning.lean`, `Fusion.lean`, `Keeps.lean`, `OneStep.lean`). It proves the second one-step property `KeepsPoints` (`MeasuredModel/Rows.lean`), without which Z is not proved. Points are used there in an essential way.
*Repair.* Notation: O is a big set of labels, fix(O) the set of points p < P_j on which all labels of O agree.
1. `fixedPts` and `ar_fixedPts`: replace "the family points fixed by O" by fix(O). The width bound is already proved for all of fix(O) (`narrow_fix`), and fix(O) is arithmetical in the label data, so it lies in N.
2. `eventually_avoids` (`Fix.lean:204`), for an index a not in N: the slalom W of the points fixed along the run is coded in N and narrow, so it is covered by some ground slalom S_v. By elementarity v may be taken in N, so v < N cap omega1 <= a <= c_a; by (2) of the tower, u_a cap W is finite.
3. `Env.Right`, `Cond`, `right_iff_right`: "right for x_a at j" becomes "p in r(j,d) iff h_a(p) = 0, for all p in u_a(j)"; this is a bounded quantifier over a finite set.
4. End of `Run.exists_limit`: `exists_right_of_not_fixes` is replaced by `System.prescribe` with s = u_a(j). Late levels have 2|u_a(j)| <= j, no point of u_a(j) is fixed, and the pruned label sets keep every exponent n at late levels, so an exponent >= 2 is available and the resulting set of right labels is not empty.

**E3 (4, 9, 6B; section 3, "This is the one place where the argument changes").** There are more places, and an interface changes. The list, all repairable:
(a) `exists_right_of_not_fixes` is used in `Mixable.exists_mix`, `isCond_of_steps` *and* `Thread.isCond`; each needs `prescribe`, so an exponent >= 2 (available from block 2 on in `exists_mix`, and for any exponent n at late levels in the other two). (b) `fixedValues`/`Misses`/`Tame.slim` must speak of all of fix(O), as in E2.1; the bound proved is the same.
(c) `IsCond.right`, `rightOn`, `ThinAt`, `isCond_full`, `poset_splits` get the new meaning of "right". (d) `SplittingPoset` (`CreatureModel/Interface.lean`) and `fullDescribed` take a family and a subset of omega1 from the ground model as parameters; here the tower A is a ground parameter and (C,h) a code *of the current model*.
(e) `meagre` and cov(M) = aleph1 use one function per index: keep the functions x_a whose graphs are added to A at successor steps. They are single functions avoiding the slaloms, so these proofs are unchanged.

**E4 (6.2, "proved for an arbitrary narrow sequence of the current model").** `narrow_step`, `narrow_of_countableTraces`, `narrow_iteration` have the hypothesis `A in M.carrier` with M the *first* model of the iteration. *Repair:* apply them to the tail over V[G_d], or restate with A in V[G_d]; the proofs use only that A belongs to the model before the step and that omega1 is the same.
Also `Good` and `exists_good` are for one sequence, and `TowerQSet/Book.lean` chooses ultrafilters for one sequence; the version for aleph1 sequences needs a new bookkeeping theorem.

**E5 (section 2, Lemma 6).** The hypothesis on W says nothing about A_{c_0}, which the proof calls u_{-1}. *Repair:* A_{c_0} is almost disjoint from every u_x, so W may be changed on it at will.

**E6 (yaml).** See section 4: sources only; no value is wrong.

## 2. Verdicts

| Claim | Verdict |
|---|---|
| Section 1, Lemmas 1 to 5, Theorem 1; J in the library models 8 Q, 5 Q, 1 Q, 7 Q (T and S) | CORRECT |
| J in the variant of 3 Q with exact Mathias-Prikry posets | CORRECT (not for the recorded theorem, as the text says) |
| Lemma 6 | CORRECT AFTER REPAIR (E5, one line) |
| Lemma 7 and Theorem 2 for 11, 12 | CORRECT |
| Theorem 2 for 11P, 12P | CORRECT AFTER REPAIR (E1) |
| Theorem 3 for 4, 9 | CORRECT AFTER REPAIR (E3) |
| Theorem 3 for 6B | CORRECT AFTER REPAIR (E2, E3) |
| Lemma 8, Theorem 4 (7 Q) | CORRECT |
| Lemmas 9 to 14, Theorem 5 (t > aleph1, S, not MA) | CORRECT |
| 6.1, not T with t > aleph1, c = aleph3, T and S | CORRECT |
| 6.2, not T in 1 Q, T and S | CORRECT AFTER REPAIR (E4) |

For 4, 9 and 6B the verdict is relative to long Lean proofs with modified definitions. I followed every use of the points, but the modified files have not been compiled.

**The three points to look for.**
* *Isomorphic countable models.* The only such argument in the files concerned is the aleph2-chain condition (`isPicIn`). A condition is a set of finite sequences, hence fixed by the isomorphism, and the parameters (code of (C,h), A, U) lie in both models. Nothing is claimed about names outside the common part. None is used for 7 Q, N4 or 6.
* *Sets new at stages of cofinality omega1.* Tasks (C,h), sets S0, S1, trees, subsets of X have size aleph1, so with the chain condition they appear before the end, and the bookkeeping treats later all objects of each intermediate model, the limit ones included. In 6.2 the sequence (B_x), x < d, *is* new at d; it is guessed and listed at d itself, before the iterand of stage d is chosen.
* *Profile values.* Kept in every row, given E1 (Pa), E2 (Z) and E3(e) (cov(M)).

## 3. Reconstructions

### 3.1 J in finite-support models
*Lemma 1.* p forces that W almost contains z_x (x in S) and almost misses z_x (x not in S). Fix one n for uncountably many x in I, with p_x forcing z_x \ n into W, and p* <= p forcing uncountably many p_x into G (ccc). Apply (K\*). Each Z of the countable family contains uncountably many z_x \ n, so by (G) it meets all but countably many z_x infinitely.
Choose x0 not in S good for all Z, then q <= p* bounding z_{x0} cap W by m, then Z inside Z_q and j >= m in Z cap z_{x0}. Some p_x compatible with q has j in z_x \ n. Contradiction.
*Lemma 2.* Correct for active and inactive Z; in the inactive case countably many x are lost.
*Lemma 3.* The intervals (c_x,c_{x+1}] are clopen; a point in the closure of the union of infinitely many of them and outside them is c_l with l limit, which lies in no such interval. So H0 and H1 are separated. Compactness of the intervals gives z_x inside U0 or U1 modulo a finite set.
*Lemma 4(a).* For uncountably many x choose q_x <= q, p_x and U_x containing p_x with members compatible with q_x. One U serves uncountably many x, Z_U is inside Z_q. In the library this is `Linked`: colour n and label e; the set U is given by n and by O in d.F, and d.F is countable (finite subsets of omega in `cohenData_F`).
 Narrow sets are closed under finite unions (widths add), small sets of `HechlerQSet/Poset.lean` form an ideal, ultrafilters are filters; so for the posets (s,f) the sets U_{s,t} work.
*Lemma 4(b).* The trace on d is one of countably many, by `CountableTraces`. If r <= q forces x in J and w_x inside Z_inf, then each j in w_x is forced by some extension of r into w_y with y in J, y < d; so w_x is inside Z_q^d. This happens for uncountably many x. The slim orders satisfy the hypothesis.
*Lemma 4(c).* `Settles` with ccc (`BoundedPreorder.bounded`) says that the set Z of j in some w_x, p_x in G, is decided on a maximal antichain; a compatible pair q, a shows Z_a inside Z_q.
*Lemma 5.* Two steps: r_x <= p_x forces w_x into Z_k; the families Zz_{k,a} for a in a maximal antichain for each k are countably many. Given (p,q), p' <= p, a and k with p' forcing Z_k into Z_q; Z in Zz_{k,a} inside Z_{p'} works, since each j in Z is forced by some extension of p' into some w_y with p_y in G and q_y compatible with q.
 Limits, of any cofinality: root of the supports below b < l; split the indices into countably many parts I_m, on each of which a forces uncountably many r_x|b into G_b; the support of q beyond b meets only finitely many of the disjoint supports, so some I_m is free of it.
*Theorem 1.* A tower of size aleph1 appears at a < omega2 where CH holds; apply Lemma 3 to the tail. With `compact-convergence.md` 5.1, J holds. The classes of iterands were compared with the Lean definitions `NiceBy`, `AlwaysCopy`, `SlimIf`, `IsCopy` (narrow sets), and the four kinds of `TowerQSet/Book.lean`.
 In 3 Q the iterands are known only through `CanjarIteration.Stage` and `LabelledStage`; `Stage.colour` gives a sigma-centred order, which is not enough for (K\*), so the text is right to restrict to the exact posets.

### 3.2 Cells 11, 11P, 12, 12P
*Lemma 6.* Separating E0 and E1 is enough, points of omega being isolated. If E0 is stationary, pressing down gives a final interval inside O0, so E1 lies in some [0,d]; K = [0,d] u A_d is clopen, countable and metrizable. If neither is stationary, take a club missing both. Y_x = (c_x,c_{x+1}) u u_x is open and metrizable; separate in Y_x, let h_x record the side, and take W.
 A neighbourhood of b in E0 cap Y_x inside N0_x has its part in omega inside h_x^{-1}(0), so inside W after removing a finite set; dually for E1. The unions are disjoint in omega by W and in omega1 by O0, O1.
*Lemma 7.* B''_{2x} \ B''_{2x+1} = u_x minus h_x^{-1}(1), which is h_x^{-1}(0), and B''_{2x+1} \ B''_{2x+2} = h_x^{-1}(1), modulo finite sets. If i <= c_x, then B''_{2x} is almost inside B_i, so its gaps are longer at almost all places. So this is a setting (`IsTower`, `Setting`), also in a bounding extension (`IsTower.extend_of_dominated`), for the current model's C and h. For 11P, 12P use E1.1.
*Iteration.* `codePoset_isProper`, `_slalom`, `_souslin` and the versions for `mixPoset` are for arbitrary settings of the current model, so b = d = s = cov(M) = aleph1, the value of non(M), c = 2^aleph1 = aleph2 and the status of Souslin trees come out as in the library. Borel's conjecture fails since b = aleph1. Each (C,h) appears before omega2. E1.2 gives Pa.
 Lemma 6 applies to A_i = omega \ B_i, which is strictly increasing modulo finite sets, because the sets A'_i of the library's tower are infinite. Constant h_x give the Q-set.

### 3.3 Cells 9, 4 and 6B
*Tower.* Successor: at level j the function must avoid the first n(j) of the slaloms S_v, v <= x, and A_x(j), with n(j) tending to infinity slowly. For width s_j this is possible when j s_j + j < P_j; `Num.mul_s_lt` gives (j+1)(s_j j + 1) < P_j. In 6B `IsStage.few` bounds slalom(U d) by the same width, so these slaloms can be put on the list, two per index if the number treated at level j is at most j/3.
 Limit y: the text's choice of N_n works. For v <= x < y take n with x and v among the first n indices and below x_n: at levels >= N_n, A_y(j) \ A_x(j) is inside (A_{x_m} \ A_v)(j) for the m in question, plus finitely many levels, and misses S_v(j). (1) holds since n|A_{x_n}(j)| <= j on the block n.
*(big_right)* Finitely many a. At late levels the u_a(j) are disjoint, s = their union has 2|s| <= j, and points of s fixed by all labels have the wanted value because for each a some label is right for all of u_a(j). `prescribe` turns a big set of exponent n+2 into one of exponent n with the prescribed values on s.
*(exists_mix)* Mixing along blocks n: for a in N use `big_right` in N. For a not in N the slalom fix of the chosen sets is in N, is narrow (`Tame.slim` in the form E3(b)) and covered by a ground slalom S_v, v in N (localisation); u_a misses it at late levels as c_a >= a > v. `prescribe` with s = u_a(j) gives a right label; the sets of block n+1 have exponent n+1 by `exists_starts`, so >= 2 from block 2 on.
*(isCond_of_steps, Thread.isCond)* The same, with the exponent k of the step, and with `labels_limit`, which gives any exponent n at late levels.
*(Fuse.lean)* Read in full: it speaks only of `Fixes`, `Thins` and numerical tests, never of points of the family. F may be the full fixed set. No change.
*(Other files)* `Souslin.lean`, `Localize.lean`, `Homogeneous.lean`, `BoundName.lean`, `GenericMeagre.lean` do not use right labels, apart from `rightOn` of the empty set. So properness, bounding or almost bounding, localisation, and the preservation of Souslin trees are unchanged.
*(Avoidance later)* An S_v covers every slalom of an extension (`Avoiding.extend`, `LocalizesIn`), and C may be new: only c_a >= a is used.
*(6B, keepsValues)* `hb.misses_slalom` is used for one slalom(U d) and a not below d; u_a avoids it by (2) since c_a >= a >= d. A code (C',h') with the same poset can be chosen in N, again with c'_a >= a. `keepsPoints` by E2. Then `splitting_and_borel` gives s = aleph1 and Z. Laver, Souslin and trivial iterands use only the base U.
*(Values)* 9: `IsPartner.last_model` with Miller forcing. 4: `IsCompanion.last_model`; b = aleph1 from almost bounding, s = c from the unsplit reals, and `fullDescribed` codes at all levels. cov(M) = aleph1 by E3(e). The generic W has W cap u_a =* h_a^{-1}(0) for all a, so Lemma 6 refutes J. The exact variants with and without trees are those of the library.

### 3.4 Cell 7
Lemma 8. *Start:* clear. *Finite-object posets:* E'' = {((q,i),s)} over countably many antichains and y'' = {(q,i) : R0(q,p), i in y}, which is in V0 since p, y, R0 are; a witness for E'' is forced into E'[y] by a common extension of p and q. This covers Cohen, the Q-set posets for X in V0 and Q(A,C,S0,S1), whose compatibility depends on A only.
*Random:* p_b has measure more than 7/8 in one u for uncountably many b, with one m; by countable additivity, for each n some finite F with first coordinates in y_b and minima >= n meets E' with probability more than 3/4 in u. (H+) for the pairs (first coordinates of F, union t of F) gives t disjoint from a_b with min t >= m, and 7/8 + 3/4 > 1 gives a condition below p_b forcing some s inside t into E'. The half "inside a_b" is the same, since s is inside t.
*Limits of cofinality omega:* the sets E_n of the pairs forced by some quotient condition are countable by ccc; a condition with support below l_n is trivial in the quotient. *Trees and uncountable cofinality* add no countable sets of ground elements.
s = b = aleph1 follow with E = {(0,{n}) : n in x} and E = {(0,[k,f(k)])}. A stays a sigma-centred NSV tower in ccc extensions (`compact-convergence.md` 5.5: a club contains a ground club, and pieces stay centred), NM holds by bookkeeping, and NM implies not J.
All iterands but the trees are sigma-linked, so T x R is ccc and a ground Souslin tree survives. ~T follows from s = aleph1 and 2^aleph1 = c.

### 3.5 t > aleph1, Souslin's hypothesis, not MA(aleph1)
*Lemma 9.* Both directions correct; ccc from n >= 2. *Lemma 10.* Z is a ground set. If {n} x n is not inside Z for n > k, choose v_n; the uncountably many s_x with t_x above t miss v_n at all n > k, against `Fills`. So some n > k works, and the finitely many t_x used lie in one branch.
*Ground.* `nsvProdPoset_hasCCC` is for index set (clubs of M0) x omega (`nsvProdIdx`), so omega copies of each P(A,C) are included, as the text needs.
*Lemma 11.* After thinning, the e_x are pairwise compatible, have second coordinates below N, and s_x are distinct. n > N indices with p_x having a common bound in Q_C; f is not decided at (s_{x_i},n), so f(s_{x_i},n) = i can be added. Passing to a smaller club of M0 is harmless, since a common bound of conditions of P(A,C) can be taken to be their union.
*Lemma 12.* (a) one centred piece contains uncountably many first coordinates; (b) both posets embed, with common bounds, in P(A, C cap C0). Goodness of R x Q_C in N gives, by Lemma 9, that Q_C is ccc and forces `Fills` in N^R, that is, Q_C is good there.
*Lemma 13.* If T is Souslin after Q_C, then T is good there by Lemma 10, Q_C * T is ccc and forces `Fills`, so T x Q_C is good. If T x Q_C is not good and C1 is a smaller club of M2, T x Q_{C1} is not good either; so C may be taken in M2, as the bookkeeping needs.
*Lemma 14.* Correct: Delta-system, and goodness of P_b x Q_C for the restrictions. Successors P_{b+1} x Q_C = P_b * (R x Q_C) by Lemma 12 or 13.
*Theorem 5.* `Fills` at the end refutes MA(aleph1); all sigma-centred posets of size aleph1 give t = p > aleph1; a tree spoiled by Q_C has an uncountable chain or antichain in all later models; Q_C makes P(A,C) sigma-centred, for each club C of M2, and every club contains one. So NS and NM hold and J fails.

### 3.6 Not T with t > aleph1
A closed nowhere dense K contains at most aleph1 of the r_i, at every stage. Start: countable support. Step: K cap V[G_a] is the union of the K_q, |Q| = aleph1, each K_q nowhere dense. Limits of cofinality omega: the union of countably many K_n, because a condition forcing r_i into K is trivial in the quotient from some l_n on. So {r_i} is not meagre and non(M) <= aleph2.
With s <= non(M) and s >= t > aleph1, s = aleph2; 2^{aleph2} = aleph3 = c. `ContinuumSizeSequences.lt_two_pow_splittingNumber` (read) says T implies c < 2^s. So T fails. T row: sigma-centred iterands keep the tree. S row: the Cohen, sigma-centred and tree steps are good for a ground f, so MA(aleph1) fails, and every tree is treated.

### 3.7 Not T in 1 Q
*One ultrafilter for aleph1 sequences.* `exists_tame` needs an infinite Y and the narrowness of the sequence at hand, so the recursion runs over pairs (h,i). `Good` for each A^i gives, by the step theorem, that each stays narrow; Hechler and avoiding posets and slim orders keep every narrow sequence.
*Limit of cofinality omega.* If p in G_{l_n} forces an infinite name x to meet uncountably many A_v in finite sets, let x_n be the set of j that some quotient condition over V[G_{l_n}] forces into x. A late A_v meets all x_n in infinite sets, so any bound can be passed by a condition compatible with p.
*NB.* Let (B_x), x < omega2, have no infinite pseudointersection. For club many d of cofinality omega1, (B_x), x < d, is in V[G_d] and has none in V[G_d] (V[G_d] has aleph1 reals, all from earlier stages). For stationary many of these the guess is right and the sequence is listed at d, so its complements stay narrow to the end; but B_d is an infinite pseudointersection. Contradiction.
At each stage at most aleph1 sequences are listed. The rule NB, c = 2^{aleph1} = aleph2 => not T (`compact-convergence.md` 2.6) applies. J by 3.1: the changed ultrafilters are still ultrafilters.

## 4. `values-JT.yaml`, entry by entry

| Entry | Result |
|---|---|
| rule `C2, SU => ~NB` | right |
| recorded J, eight models | right (cells 8, 5, 1, 7; Q; T and S) |
| uniformised-tower-qset-11-*, 12-* | codes agree with the rows; right |
| uniformised-tower-qset-11P-*, 12P-* | codes agree; Pa depends on E1; add the repair to `source` |
| creature-tower-coding-9-*, 4-* | codes agree (4: ~D); depend on E3; add the repair to `source` |
| creature-tower-coding-6B-* | codes agree (Hu, Z); depend on E2 and E3; add both to `source` |
| nsv-qset-random-* | right, with NS, NM, ~T |
| canjar-qset-exact-* | right (~D, ~Hu, J) |
| nsv-sigma-centred-noSouslin | right |
| sigma-centred-c-aleph3-* | right (~C2, ~TC, since t = aleph2 < c) |
| tower-qset-no-long-tower-* | right, with NB, ~T, J; add E4 to `source` |

~T is not listed in cells 4 to 12P where it follows from 2^{aleph1} = c and b = aleph1 or s = aleph1 by the existing rules; this is an omission of a derivable value only. The header line "Nothing here has been read by a second person" can now refer to this file; I leave `checked` to the author.

## 5. Order of lemmas for Lean

1. `J_iff_library`, `T_iff_library`; not J from a completely normal gamma(A). Lemma 6 for `nsv` spaces gamma(A) (pressing down; metrizable pieces). This serves 11 to 12P, 4, 9, 6B at once.
2. 11 and 12: Lemma 7 in the form E1.1 as a `Setting`; `IsTower.extend_of_dominated`; tasks coded by subsets of omega1 (variant of `UsesCodes`, `withTasks`); `codePoset_isProper`, `codePoset_slalom`, `codePoset_souslin`; a variant of `existsQSetIn_of_codes` that returns W for every (C,h).
3. 11P and 12P: `preservesLines_codePoset` with a club E and two sequences (E1.2); then `Lines.closedPartitionIn` unchanged.
4. (K*): definition; from `Linked`; from `CountableTraces`; from `Settles`; two steps; finite-support limits; Lemmas 1 to 3; Theorem 1 for the books of `QSetIteration`, `RandomTreeIteration`, `HechlerQSet`, `TowerQSet`.
5. 6.1: `Fills` for the S row; the nowhere dense lemma; `lt_two_pow_splittingNumber`.
6. N4: `FillsRel` as goodness; Lemmas 9, 10; `nsvProdPoset_hasCCC`; Lemmas 11 to 14; the book; NM => not J from the proof of `completelyNormalSpace_gammaN_of_maSigmaCentred`.
7. 7 Q: (H+), steps in the order start, finite objects, trees, limits, random; persistence of the sigma-centred tower (`ccc_club_contains_ground_club`).
8. Creature posets: the tower; `Num.mul_s_lt`; full fixed sets in `Tame.slim`; `Params.IsCond.big_right`; `System.prescribe` as a replacement of `exists_right_of_not_fixes`; `Mixable.exists_mix`; `isCond_of_steps`; `IsCond.exists_mixture`, `IsCond.exists_thin`, `exists_fusion_param`; `poset_isProper`, `poset_isPicIn`, `poset_bounding`, `poset_splits`;
   the interface `SplittingPoset` with a code from the current model; `exists_splittingPoset_fullDescribed`; `IsPartner.last_model` (9); `IsCompanion.last_model` (4).
9. 6B after 8: `Thread.isCond`, `keepsValues`; `PointKept.fixedPts`, `PointKept.eventually_avoids`, `Run.exists_limit`, `keepsPoints`; `splitting_and_borel`.
10. 6.2: `narrow_step`, `narrow_of_countableTraces`, `narrow_iteration` with A in the current model; `exists_tame` over pairs; a book with lists; diamond at cofinality omega1 on omega2; NB; the rule of 2.6.

Items 1, 2, 4 and 5 need the least new material.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
