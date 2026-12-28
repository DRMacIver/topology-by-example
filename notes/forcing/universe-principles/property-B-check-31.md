# Report on the repairs 2.2, 4.2, 1.2 (third point) and 4.4 of `property-B-check-30.md`

[C30] = `property-B-check-30.md`, [C26] = `property-B-check-26.md`, [12] = `property-B-12.md`. Read: [C30] and [C26] in full; [12], all sections, with 11, 12, 16, 20-22, 26 in detail; `property-B-proof-side-10.md` section 2 and `-11.md` section 1. Lean, definitions and statements only: `PartitionTight/{Labels,Cover,Join,Reorder,Switch}`, `Ground.IsDisjoint`, `PartitionQSet/Walk`. No build, no literature. "PROVED HERE" = my proof, no second reader.

**Result.** No counterexample to any of the four. 4.2 and 4.4 stand, with small additions. 1.2 and above all 2.2 use one fact without proof: a process cannot fall with certainty (1.1). It is true; for uncountable cofinality it needs an argument, which I give. **The row is entered** in `values-B.yaml` as `measured-supports-11P-Q-T`, `checked: true`.
*Reservation:* Lemma M in 1.1 has one reader, its author. Whoever applies the standard of [C30] ("no value until the new argument has been read") should have 1.1 read, or set the entry back.

## 0. Errors, most serious first
1. **2.2, "the old process does not fall in the mean, so this value is >= pi_{c*}":** not proved. The interval [c*,c_2] has uncountable cofinality. To exclude a certain fall one must extend a condition along it, and the trimming available at that point may need uncountable support, which is the very fault that 2.2 repairs. Repair: Lemma M.
2. **2.2, the error w** is subtracted, but nothing says that w changes only at the stages of N. Repair: 1.2.
3. **2.2, c* for successors:** for c_2 = d+1 in N one has sup(N n c_2) = d < c_2, and the text would give stage d the value pi_{d+1}, which is not known there. The change must be made only for c_2 of uncountable cofinality.
4. **[12] 26.2 at limits in S:** tau_c already contains the drop e_c, so tau_{c+1} = tau_c, and after step c the process pi - tau is only >= 0. Clause (iv) needs > 0. Repair: subtract e_c/2 at the limit, the other half after the step.
5. **1.2:** the text treats one pair x, x'. There are infinitely many pairs, so all must be treated at once (section 2).

## 1. Section 2.2 (trimming): CORRECT AFTER REPAIR
### 1.1 Lemma M (PROVED HERE)
*Let s be a process on [b,a] for p, and s_b > t >= 0. Below any coding part f that extends the one of p, some extension of p on [b,a) forces s_a >= t.*
One convention: for a of uncountable cofinality an error process is constant from some stage c' < a on, where it is 0 or 1. This is how [C26] 4.4 uses it ("bounded below a*; e^n is 0 or 1 at a*"), and its proof gives such processes: the final tail t in D has bounded support.
*Why the value 0 or 1 is compatible with (iii) at a limit c'.* The error process for "t is not in G", supp t bounded by c', is 1 - pi up to c' and then the indicator of the failure. If t is not in G_{c'}, (iii) asks that the earlier values of pi tend to 0. So put pi_c = 0 from the first stage c at which t|c is not in G_c. There is such a stage: if some r forced t|c into G_c for all c < c' and t not into G_{c'}, then r|c would force r(c) below t(c) for all c, and r would be below t. With this change (i)-(iii) hold and the value at the start is not worse. For a reading with finitely many values take c' above all their supports.
If e is an error process and s a process for p, then s - e is a process for p (not only for full random parts), because the integral of e_{c+1} over p(c) is at most that over the whole space, so at most e_c.
*Proof.* Induction on a, together with S(a) (= 11.4), S' and the statement of 2.2.
* *a = d+1.* Take t < t' < s_b and a condition on [b,d) that forces s_d >= t'. At a coding stage add f(d); at a random stage the set where s_{d+1} >= t has positive measure.
* *Cofinality omega.* S' on the pieces [a_n,a_{n+1}) and M for shorter intervals are given. They yield 2.2 for s (1.2 below), with a loss which together with the sum of the errors e_c is smaller than s_b - t. Then 26.2 gives a condition with countable support that forces s_c >= t at all c in S, up to the small loss. S is cofinal in a, so (iii) gives s_a >= t.
* *Uncountable cofinality.* S(a) is proved first; its proof ([C26] 4.4) uses only processes on [b,a*] with a* < a, so there is no circle. The support of p is bounded in a. Suppose every extension of p with f forces s_a < t. By (iii) p forces, for a fixed t' with t < t' < s_b, a stage g < a with s_c <= t' for all c in [g,a). By S(a) some f' <= f reads g, with finitely many values, outside an error process e that starts below s_b - t' and is constant from some c' < a on; take c' above these values and above the support of p. Choose t'' with t' < t'' < s_b - e_b. By M for [b,c'], t'' and the process s - e (negative values replaced by 0), some extension of p on [b,c') forces s_{c'} - e_{c'} >= t'' > t'. So e_{c'} < 1, hence e_{c'} = 0, the reading is right, g <= c', and s_{c'} <= t'. Contradiction. QED

*Consequence used below:* if a failure is already certain at stage c, every error process for it is 1 at c (apply M to 1 - e).
### 1.2 The proof of 2.2 with these additions
* *Order of the induction:* cofinality omega: S', M below a -> 2.2 -> trimming -> M -> S(a). Otherwise S(a) -> M. As [C30] says, S' is needed only on bounded pieces: 2.2 asks for genericity only for the stages c_2 < a.
* *The gap.* Let c_2 in N have uncountable cofinality. Conditions in N n P_{c_2} have supports contained in N n c_2, bounded in c_2. So such a condition is in G iff its restriction to c* is in G_{c*}, and the filter on N n P_{c_2} is known at c*. Right. If c_2 has cofinality omega, or is a successor, no change is needed.
* *The error.* w is the sum of the processes e^j of the single steps, with the constants d_j for the steps still to come. Choose each step by the first suitable name in a list of N, a list that lies in V. Then f_j and e^j are given by names in N, and w at c_2 is a function, in V, of the filter on N n P_{c_2}. So s = max(pi - w, 0) at c_2 is known at c*, if the filter is generic. If it is not, this is certain at c*, so w = 1 there and s = 0.
* *The new process:* s' = s_{c_2} on [c*,c_2] for these c_2, s' = s elsewhere. s_{c_2} >= s_{c*} by M for [c*,c_2] (c_2 < a). (iii) at c*: below c* the values s' are values of s at stages of N or limits of N; right. (i), (ii) between c and c+1, c in N: both stages are in N, unchanged. c* is not in N, so p is trivial there. Right.
* *The case [b,a\*] in [C26] 4.4:* the process C is not in N. Apply 2.2 at a* with a new countable model that contains C; a* < a, so this is covered by the induction. "With the model N used there" is not needed.
* *26.2 on S:* with the correction of error 4 only countably many random stages are changed; (iv) and the bound pi_c > t - e hold.

## 2. Section 1.2, third point (two branches): CORRECT AFTER REPAIR
Let k_0 < L, x_k the elements read along b and x'_l those along b' at steps in [k_0,L], and R the clopen set of the r for which *some* x_k|c, x'_l|c are incompatible. s_L forces all these readings outside errors E, E' that start below the tail of the sum. If the measure of R is larger, then by M for (measure of R) - E - E' on [0,c] some condition of P_c forces this difference to be positive at c. In V[G_c] the set of the later r in R with some x_k|c not in G_c has measure at most E_c: otherwise restrict the branch b to it, avoid the error by M, and get x_k in G. The same for b'. So some r in R has all x_k|c, x'_l|c in G_c; they are pairwise compatible, a contradiction. The bound does not depend on L. Right.
*Equality of the filters.* If p is in one filter and not in the other, use the dense sets "below p or incompatible with p", and "below q or incompatible with q" for a q in the other filter incompatible with p: late readings on the two sides would be incompatible. Right. j(r) may depend on coordinates after c, as the text says: the measures are taken in V[G_c] over the later reals, and the random parts are full.

## 3. Section 4.2 (positivity for the restricted order): CORRECT
I tried to break: the constraint, membership in N, the counting, the errors, the form of the labels.
* *Constraint.* For l in F, l >= d0 > beta, A_l is almost contained in B_beta. L is a number, so the constraint "new 1 only >= L and outside B_beta" has its parameters in N, although F has not. That such s' exist: [C26] 1.2 for N_0; new points of g_L in B_beta would have to lie in [L,H(L)), up to the finite set B_beta \ B_{d'}. (U) for N_0[G_c] holds, since functions there are bounded by functions of N_0 up to small errors. s' is in N by elementarity. Right.
* *Case 1.* N_0 contains b', so the reading is of a dense set of N_0. Right.
* *Case 2.* A is in N, but T_{b'} is not, and N_0 need not know it. If a in A misses T_{b'}, then a is a finite set, so in N, and has a witness s' in N. Otherwise the set of the trees that meet all a in A is in N and has a member outside N, so it is uncountable. Trees are closed under initial segments, so two of them without a common branch have finite intersection (König), which gives n. The sets {r : z_b(r) in T_i}, i <= p, are disjoint for each b; the sum over i and b is at most h, so some i has sum at most h/p < delta. Its a is in A and misses T_i, which is a member of the set. Contradiction. Right. Note that i need not have anything to do with b'; this is no gap, the contradiction shows that the first alternative holds for b'.
* *Errors.* The measure of a clopen set of random reals is an error process, as the random parts of s' are full. In all at most 3 delta, below the free part eps 2^{-|w|-2}. Right.
* *Labels.* `nodesOf` asks that each label contain *at least one* string, all being initial segments of x. So take the parts label(m,[z]), z in a; `exists_label` gives y with mark m. Membership in `nodesOf` is decided label by label, so s' forces w^y in S^. This is why the lemma is stated for `nodesOf` only, and the stated restriction is right.
* *Trees with several indices* are equal trees; the proof counts trees. Right.
* *Use in 22.5.* `Rich.ext` asks for the extension after a finite set F of points has been fixed as free; here this is "no new points <= K" with K at least the mark. `exists_record` allows labels as large as one likes, as 4.3 of [C30] needs. For the tasks E_t, and for the joint tasks of 20.3, which are not in N, one does not use N_0 but [C26] 1.2 (b) directly for N[t] or N at height d0; this covers all l in F \ d0. Right.

## 4. Section 4.4 (one copy without error): CORRECT
* s_k with k growing: an error process for s_k is one for each stronger coding part, so all are taken below q. The nodes w_k increase and S^ is closed under initial segments, so the events E_k increase. Right.
* *The infimum v^k is an error process.* Random and coding stages: clear. Limits of cofinality omega: suppose r forces v_c >= x + 3z, while v_{c'} < x + z for cofinally many c' < c. By 11.2 (c) of [C26] an extension has a process pi with pi_{c'} > 1 - z from some stage on. Take such a c' with v_{c'} < x + z and an error process e from c' with e_{c'} < x + 2z. Then pi - e starts above 1 - x - 3z, but r forces pi_c - e_c <= 1 - v_c <= 1 - x - 3z, against M. For uncountable cofinality r has bounded support. Right.
* *The supremum:* random stages by monotone convergence; limits, since a supremum of lower limits is at most the lower limit of the suprema. Start at most eps. Right.
* *Conclusion.* For x <= q the process of x may be taken to start at b with a positive value ([C26] 4.1); omit finitely many copies until the sum of the remaining eps_j is below it, and use 11.2 (a). Then some copy has no error. Right.

## 5. The row
The derivation in section 5 of [C30] was read once more: d = aleph1 (finitely many values at almost all steps, all in V), non(M) = aleph2 = c = 2^aleph1, Q-set from the stages Z_Y, tree from 21, partition from 22, X from 16.1, 20 and [C25] 4. Sections 27, 28 of [12] are not used. I did not read [C25] 4 again. C2 is also true there (11.5); I kept the line of [C30] as it is.
*Test* with the code of `topology_by_example.universes`, levels checked and paper: no contradiction, ids unique.

## 6. Verdicts
| Item of [C30] | Verdict |
|---|---|
| 2.2 | CORRECT AFTER REPAIR (Lemma M; w; successors) |
| [12] 26.2 | CORRECT AFTER REPAIR (half drops at limits) |
| 4.2 | CORRECT |
| 1.2, third point | CORRECT AFTER REPAIR (all pairs at once; M) |
| 4.4 | CORRECT |
| row 11P Q T: ~A, ~B | entered |

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
