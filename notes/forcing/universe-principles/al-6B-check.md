# Second reading of al-6B.md, "Second session" (Theorems 7 and 8), and of menger-alpha.md 4.7

Labels as in BRIEF.md. Nothing here is claimed to be new. The reader is not the author of al-6B.md or menger-alpha.md.

## Verdict

- **Theorem 7: correct.** One reader more; [2R].
- **Theorem 8: correct**, with three places where the text is too short or slightly wrong (E2, E3, E4), all repaired below.
- **Al <=> HS when b = c: correct.** Countable supports keep (H): correct; the passage from (H) to SH needs one repair (E5).
- **E1. The model is in cell 5 Q, not in 2B Q.** It has s = aleph1 and cov(M) = b = c = aleph2. In 2B, s = b = c = aleph2, so Al is false there (4.5; rule `~D, C2 => ~Al`).
- Al, SH and HS are already recorded as true in both cell 5 Q rows (`realised_hechler_qset_tree`, `realised_hechler_qset_noTree`; Lean `exists_hechler_qSet_tree_smallHitting` and `..._noTree_...`).
  So Theorem 8 gives no new value of Al.
- The same iteration does give a value that is not recorded: **MG true in cell 5 Q T and Q S** (section 5). This part is mine and has had one reader.

## 1. Theorem 7

(a) I checked: Sigma^0_2 has the reduction property, and the traces on X are already disjoint, so reduction does not change them. |X| = aleph1 < b gives one g; it has countably many finite changes.
On X_i the bit is decided by two disjoint compact sets, which are separated at a finite level. Correct.

(b) I checked:
- X is mapped onto any set of size aleph1; pieces are uniformly continuous images of subsets of X; countable unions of SMZ sets are SMZ.
- d exists: let e_xi(j) be the least length at which every string in 2^j has an extension whose cone misses K_xi; let g be increasing and dominate all e_xi, and d(k+1) = g(d(k)).
- "z(k) = u_xi(k) infinitely often for every xi" uses the cover by cylinders of length k+1 in the product of the S_k with every point covered infinitely often. This follows from SMZ by splitting the indices into infinitely many infinite sets.
- When z(k) = u_xi(k) and k is large, the cone of c|d(k+1) misses K_xi. aleph1 meagre sets lie in aleph1 closed nowhere dense sets. Correct.

(c) Rothberger, standard. Correct.

## 2. Theorem 8

**Definition.** The condition on E_t and b_t is for t at or above the stem. Runs are only required to exist, so the order (inclusion) is unaffected.

**Step 1 (coding).** Correct. Reaching y inside T gives an extension whose stem ends with some y|n, so the generic meets y infinitely often. Thus X \ A is G_delta in X.

**Step 2 (pure decision).** Correct. The point to verify is that gluing keeps a condition: if T_(t^z|n) has pure extensions S_n for n in I, with runs b_n, put b(t) = sup of the b_n(t^z|n) + 1.
Every y in X \ A is reached at each t^z|n, hence at t. The set Z grows by countably many points. Deleting good successors at a node that is not good removes finitely many z|n and y|n for each y, so every recursion survives.

**Step 3 (properness).** Correct after filling in E2.

*E2.* The text gives runs "by ranks of these well-founded parts" and does not treat nodes in the interior of the part made by pure decision, where the run may leave that part. Repair (PROVED HERE):
- The fused tree F is cut into well-founded blocks. A block starts at u with a condition S_u in N, contains all S_u-successors of its interior nodes, and ends in nodes e, where the next block starts. For the blocks of the second kind the interior is {s : b_u falls strictly along the way from u to s}.
- Alternate: first kind P (pure decision front), second kind R (run block). Inside a block R from u, every y in X \ A is reached from u using only interior nodes. Later steps change nothing inside the block, so y is reached from u in F. So y is reached from every start of a block R.
- Let t be interior to a block B (of either kind) of S_u. S_u is a condition, so it has a run b_t from t. For s in B above t let b'(s) = rho + b_t(s), where rho is a countable ordinal above all values used at the ends of B; if an end starts a block R, use its own run there; if it starts a block P, first do this repair for that block.
- By induction on b_t(s), each y reached at s in S_u is reached at s in F. The next node s^z|n of the recursion is either interior, where the induction applies, or an end of B, where y is reached by the case already done; the ordinals fall in both cases, and rho + 1 is countable because B is.
- The y outside N cause no trouble, since the statement "every y in X \ A is reached" holds for S_u in V.
- F is N-generic: for the k-th dense set D_k in N, every branch passes a node u with S_u in D_k and N, and F_u <= S_u.

**Step 4 ((H)).** Correct after filling in E3.

*E3.* The text says "as in 2., from every node a pure extension has a well-founded front of ready nodes" without saying which k. Repair (PROVED HERE):
- Suppose not. Then some node t has a pure extension T' without ready nodes (delete successors that have a front of ready nodes, as in step 2). Take the stem s of T'. Only finitely many m are forced into E' by pure extensions of T'_s. Choose k above all of them.
- Then no pure extension of T'_s decides min(E' \ k). Let rank 0 mean "some pure extension decides min(E' \ k)", and let a node have rank at most alpha if, for one z in X \ A, infinitely many s^z|n in the tree have rank below alpha. As in step 2 every node is ranked.
- s has positive rank. Descending from s there is a node w of rank exactly 1: infinitely many w^z|n, for one z, have pure extensions deciding min(E' \ k) = v_n. If some value occurred infinitely often, w would have rank 0. So v_n -> infinity on an infinite set of n, and w is ready. Contradiction.
- At a ready node of the first kind {v_n} is an infinite set in N, so h contains infinitely many v_n. The thinned successor set is not in N, but the parts above its members are. The new run at the node is the supremum + 1, so this fits into the blocks above. At a node of the second kind {m : some pure extension forces m into E'} is infinite and in N, and elementarity gives the extension in N.
- Asking for members above a growing bound, for all names in N, gives (H).

**E4. s = aleph1.** The text applies (H) to S and to its complement, but (H) as defined handles one set h, and two applications give two conditions. Either note that the proof handles countably many h at once, or use `SH => s = aleph1` (menger-alpha.md 2.12, graphs of characteristic functions). I checked the second: correct.

**The remark "Why this is not 6B Q"** is correct and does not depend on the bookkeeping (PROVED HERE). Given f in an intermediate model, only aleph1 subsets of X have been handled, so some A and X \ A are both handled later.
Their two generic sequences, taken with lengths from f on the even and on the odd places, cover X. So X is SMZ, and cov(M) = aleph2 by Theorem 7. Handling the empty set cofinally often is not needed.

## 3. Al <=> HS (4.7) when b = c

- 4.6 (HS => Al): correct. I rechecked that the sets B form an omega-hitting family: sets with an infinite column part are served by one alpha2 sequence, the others by a set with finite columns. The final contradiction uses that V_B converges while J avoids a neighbourhood of the point.
- 4.1 and 4.4 (~HS => ~Al): correct. A family without a hitting subfamily of size < b has size at most c = b, so it can be listed in type b; and b = c gives b = d, which 4.4 needs.
  I checked both cases for the A_i, that J_gamma lies above f_beta0 almost everywhere for gamma >= delta, and that fewer than b members J_gamma are served by one choice of the F_i.
- SH and b > aleph1 give HS, hence Al.

## 4. (H) through countable supports, and from (H) to SH

- Successor steps: apply (H) in V[G_gamma] to N[G_gamma]. Limit steps: the usual fusion along a cofinal omega-sequence. `LaverHitting.extension_limit` and `extension_of_succ` (LEAN, statements read) are for any countable-support specification `CSIterSpec`. Correct.
- *E5 (menger-alpha.md 2.12).* The text reflects H to H n V_alpha, "not necessarily a member of V_alpha". For tame posets this is enough. For (H) it is not: one needs that the set of q forcing some B in H n V_alpha to hit E' is met by the generic, so this set must be in V_alpha.
  Repair: with CH at the stages and the aleph2-chain condition, H n V_alpha is in V_alpha for club many alpha of cofinality omega1. This is the reflection lemma of 2.11. L_A has aleph1 conditions under CH and is proper, so it has the aleph2-isomorphism condition (`isPicIn_of_finSeqs`, LEAN, statement read, for proper posets of sets of finite sequences).

## 5. What the iteration realises

Values from the text: ~BN, C2, ~X, ~E, D, ~C, Hu, Me, R, M, ~Z (X is uncountable and SMZ), ~Co, ~Pa (cov(M) > aleph1), SH, HS, Al, ~MR, ~Mp. This is cell 5 Q. al-6B.md does not say whether there is a Souslin tree. Both rows can be had, with MG true.

**Proposition (PROVED HERE, one reader).** *Over CH, use Laver forcing at limit stages and L_A, for all A, at successor stages, with countable supports. If S is a Souslin tree of V, it stays one, and the model is in 5 Q T. If also the tree poset R is used at successor stages, as in the Laver/R model, there are no Souslin trees, and the model is in 5 Q S. In both SH, Al and MG hold.*

1. *MG.* Laver forcing is used at every stage of cofinality omega1. So "Generic reals at reflection stages" of 2.11 applies with beta = alpha; its hypotheses (aleph2-chain condition, CH at the stages) hold as in section 4.
2. *R* satisfies (H) because it adds no reals, and has the isomorphism condition (`isPicIn_treePoset`, LEAN). So SH, b = aleph2 and Al hold as before. That suitable bookkeeping leaves no Souslin tree is as in the Laver/R model.
3. *L_A keeps Souslin trees.* Let S be Souslin and let D' name a dense, upward closed subset of S. Let N be countable, with everything in N, and delta = N n omega1. For a node e with its condition T_e in N let
   G_e = {s in S : T_e has a pure extension with a well-founded front whose parts all force s in D'}. It is in N and upward closed.
   - *G_e is dense.* Given s_0 let y be a branch of S generic over V with s_0 in y. V[y] has no new countable sequences, so L_A is the same poset there. In V[y] the conditions forcing some s in y into D' are dense: in V, for each condition T* the set {s : some T** <= T* forces s in D'} is dense in S.
     Step 2 in V[y] gives a pure extension with a front, whose parts force some s_u in y into D'. The front is countable, so one s in y lies above s_0 and all s_u. The pure extension is in V. So s is in G_e.
   - Every y in S_delta is above a member of G_e n N, as S is Souslin. So the fusion of step 3 can treat each of the countably many y in S_delta at every branch, with conditions in N. The result forces D' to contain every y in S_delta. So every maximal antichain of S in the extension is bounded.
4. *Iteration.* Countable supports keep a Souslin tree if each step does: LEAN `souslin_iteration_of_step` (its use in LaverAlternation/Iteration.lean read), and `preservesSouslin_laver` for Laver forcing.

No universe in the value files had a value of MG in cell 5 Q (query of all models with tools/universe_rows.py). Both values are entered with `checked: false`, since only I have read this section. L_A itself is not in Lean.

## Log (UTC, 2026-12-23)

| from | to | content |
|---|---|---|
| 05:01:41 | 05:04:08 | al-6B.md, menger-alpha.md 2.12, 2.13, 4 read; Theorems 7 and 8 and 4.7 checked (one block) |
| 05:04:08 | 05:05:44 | sources for 2.11 and 2.14, Lean statements, query of the recorded models, Proposition of section 5 |
| 05:05:44 | 05:07:14 | Souslin trees, repairs worked out |
| end of the row above | 05:07:31 | this note written, yaml entries added and loaded with tools/universe_rows.py |

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
