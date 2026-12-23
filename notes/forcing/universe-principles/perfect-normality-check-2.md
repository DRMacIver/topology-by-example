# Second referee report on perfect-normality.md (sections 9-13 and the new part of section 7)

I reconstructed each proof before giving a verdict. "Theorem L*" is the statement called Theorem L in section 10.
I read Lean statements and some proofs, and ran no build. **I found no false theorem and no wrong value in the table of rows.**
What needs repair is mostly the link between a result and the Lean model that realises the row.

## Errors and gaps, most serious first

1. **Cell 1, plain S, L = +. The Lean theorem cited is too weak for the citation, and the key proof is unread.**
   * Larson and Tall's Lemma 8 (read) says: under MA_{w1}(S), an S-name for a first countable HL space is forced to be HS. For them a coherent Souslin tree is *closed under finite modifications*.
     `exists_ctm_martinAxiomFor_coherent` exports only `Coherent S` (two nodes of one level differ at finitely many places). I see no proof that this gives closure.
   * The tree used there does have it (Repair A), because it comes from `diamondIn_exists_merging_souslin`. The existence theorem must export merging.
   * The lemma is only stated in that preprint and credited to Larson and Todorcevic, "Katetov's problem" (2002). The AMS copy refused access (403). I have not reconstructed its proof.
   So the value is supported by a published statement, not by a proof that anyone here has checked.
2. **Cell 8, Q S: the theorem was proved for a model which is not the one in Lean.** The manuscript says so. The Lean iteration uses all `Linked` posets and all `Settling` posets of size aleph1.
   Repair B extends the preservation step to that class, so L fails in the Lean model too.
3. **Cell 8, plain S: the Lean model does not begin by adding aleph1 Cohen reals.** It starts the iteration over a constructible model. The manuscript's own model does realise the row. Repair C gives the result for the Lean model as well.
4. **The plain T rows of cells 1, 2B, 3, 5, 6, 6B, 7, 8, 9, 10, 11, 11P, 12, 12P: the listed Lean models are forced with a Souslin tree at the end.** (`realised_of_pair`; cells 11 and 12 use the tree directly. Cell 4 is collapsed.)
   The manuscript never says this. Its preservation lemma needs property K, which a Souslin tree does not have, so the lemma does not apply to that last step.
   * The *row* values are still right. N and K fail in the power T model, and `realised_withTree_of_power` collapses it to a plain T model without new w1-sequences. The manuscript names this route only in general terms. It should say that the witness is the collapsed model, not the listed one.
   * For cells 8, 9, 6 and 11P the listed models also work (Repair D).
5. **An implication of the reports in section 12 is missed.** Rinot and Shalev (introduction, read) report that under CH Dahroug's space from a Souslin tree can be made countably compact and normal. They also note that in an O-space all closed sets are G_delta.
   So the reported space is perfectly normal, countably compact and not compact. Hence, *as a report only*:
   * CH and a Souslin tree refute N, so N = - is forced in the row "CH, T" [r].
   * Eisworth's model of CH + N has no Souslin tree. It lies in "CH, S", where N = - also occurs (section 7). So both values of N occur in that row [r].
   The sentences "I do not know in which" and "in no single row have I established both values" need this qualification.
6. **Cell 11P, power S and plain S, N = -.** This is a different model from the Lean one, as the manuscript says. It rests on Hirschorn, "Random trees under CH", Israel J. Math. 157 (2007), of which I could read only the abstract:
   it is consistent with CH that SH holds in every extension by a measure algebra. That is what is used. The ground model is not in Lean, so by the standard for realised rows this value is a **lead** until Hirschorn's forcing is checked and formalised. The same holds for N = - in "CH, S".
7. **Cell 1, plain S, N = + and K = +.** Tall's Theorem 4.1 is proved by "an amalgamation" of four papers. The model is not in Lean. Both values are **leads**, K a weak one.
8. **Theorem L*, small points.** (a) In D_U the sets x^q must be part of the code x. (b) The map from K_delta to K_{e0} depends on the place of e0 in the enumeration of delta. This is harmless because (*) allows all indices e at once.
   (c) A generic sequence of conditions is read from c_delta through a map from strings to conditions, which should be fixed so that every extension of a condition is reached.

## Verdicts

| Result | Verdict |
|---|---|
| (*) for the first Cohen reals; one step for countable posets and for Q_Y; trees; limits | CORRECT |
| K is not HS | CORRECT |
| K is HL | CORRECT (with item 8) |
| Theorem L* as stated | CORRECT |
| Cell 8, Q S and plain S, for the manuscript's models | CORRECT |
| Cell 8, Q S and plain S, for the Lean models | CORRECT AFTER REPAIR (B, C) |
| Not HS and HL survive precaliber aleph1 (zero-dimensional case) | CORRECT |
| cof(N)=aleph1 refutes L; the six S rows of cells 12, 12P; CH + SH | CORRECT, given the Sacks property asserted in the notes |
| Section 11: rank argument for M(U) | CORRECT |
| Section 11: P(w)/fin, limits, and the conclusion for cell 2B, power T | CORRECT |
| Cell 2B, plain T | CORRECT AFTER REPAIR (use the collapse, item 4) |
| Theorem G for the T rows of cells 1, 3, 5, 6, 7, 8, 9 | power T CORRECT; plain T CORRECT AFTER REPAIR (item 4) |
| N fails in cell 8, Q T; K fails in cells 1 and 5, Q T | CORRECT |
| Cell 6, power S and plain S: L holds, N and K fail | CORRECT for N and K; L supported by a citation whose proof is unread |
| Cell 9, power S and plain S: N fails | CORRECT |
| Cell 11P, S rows: N fails | supported by an abstract; LEAD |
| Cell 1, plain S: L holds in the Lean model | GAP: statement supported after Repair A, proof unread |
| Cell 1, plain S: N, K | LEAD |
| Table of rows | no wrong value; labels to change as in items 4-7 |

## Theorem L*: reconstruction

**(*) holds first.** A real x of V[c_xi : xi<w1] has countable support, and for delta outside it c_delta is Cohen over a model containing x, a and y_delta.
The same argument works if other ccc posets are interleaved with the Cohen reals, provided c_delta is Cohen over the stage before it: x appears at a stage before w1.

**Countable posets.** p_delta = p and e are fixed on an uncountable set. D_delta is enumerable in x* + a_delta + y_delta by one index, is dense since p forces density, and a string of D_delta below c_delta comes from some s in x*.
A condition t<=p forcing s in x contradicts p forcing badness.

**Q_Y.** Two conditions with the same positive part are compatible, so the poset is sigma-centred. Compatibility of t with p_delta only compares strings with points, so it is decidable from a_delta and the code. The antichain argument for density is right: t' decides nothing
new, but it is compatible with a member t of the countable antichain, and then t forces the same s.

**Limits.** p_delta in P_k for uncountably many delta; by ccc some condition puts uncountably many of them into G_k; over V[G_k] every tail condition forces badness, so x* may be computed from all tail conditions. For uncountable cofinality reals appear earlier.

**Positive measure.** Both cases of the density of D_U are right. In the second one needs eta > theta mu(V) + q, which holds for small q. If the generic sequence meets D_U in the second case, then mu(x^q\x)<q gives mu(V\(U n x_delta)) < eta <= mu(N_delta n V).
The promise V need not be a subset of U.

**HL.** The induction for S_delta uses only that x_delta\S_delta is null and that relatively open nonempty parts of x_delta n N_delta have positive measure. At a limit a clopen set comes from an earlier stage. The part of x outside S is a countable union of closed null sets, whose preimages miss N_delta from some stage on.
Points over it are therefore not split again, so F is the preimage of F_e. A preimage of a closed subset of a metrizable space is a G_delta. All sets F of the last model are covered, because F_{e0} is a real there.

**Not HS.** N_delta is nonempty because of the promise (K_delta,1/2). The points q_delta are left-separated by clopen sets of the ground model. This persists.

**After the last step.** In cell 8, Q S and plain S, nothing is forced after the iteration (`realised_withoutTree` and `realised_withQSet` are applied to the iteration itself). K is the Stone space of the same Boolean algebra, recomputed in the last model, and is compact there.

## Repair A. The tree in cell 1

Let S be the tree of `diamondIn_exists_merging_souslin`. It is normal (both immediate successors of each node are in S, and nodes have extensions at all higher levels) and closed under merging: if x, y in S and z have the same length and z is contained in the union of x and y, then z is in S.
*S is closed under finite modifications.* Let x in S and i in dom x. The node (x restricted to i) followed by the other bit has an extension y in S with dom y = dom x. Let z be x with bit i changed. Then z is contained in the union of x and y, so z is in S. Repeat finitely often. QED
So S is a coherent tree in the sense of Larson and Tall.
*The axiom.* Theirs treats every ccc P which forces no uncountable antichain in S, which means that P x S is ccc. Lean's has |P|<=aleph1. For general P take an elementary submodel of size aleph1 containing the dense sets. Its part P0 of P keeps incompatibility, so P0 x S is ccc,
and the dense sets stay dense in P0. A filter on P0 generates one on P. So the two axioms agree.
*To do in Lean:* add closure under merging (or finite modification) to the conclusion of `exists_ctm_martinAxiomFor_coherent`.
The last forcing in this row is S itself, and Lemma 8 is about the extension by S. There is no collapse. So L would hold in the final model.

## Repair B. (*) for the posets of the Lean model of cell 8 with a Q-set

There V is the first model, the c_delta are added to it, and the iteration follows. A `Linked` poset has a colouring c by integers and labels e(p) in Z = P(w) n V such that:
if t<=p, there is a finite O disjoint from e(p) such that every r with c(r)=c(p) and e(r) disjoint from O is compatible with t.

*Step.* Suppose p_delta forces delta to be bad for the name x, with a_delta and index e, for uncountably many delta. Fix the colour n and e. In V1 let z be the set of pairs (O,s), O finite, s a finite string, such that every r of colour n with label disjoint from O has an extension forcing that s is an initial segment of x.
This is a real. Let D_delta be the union of the strings enumerated from s + a_delta + y_delta over all (O,s) in z with O disjoint from e(p_delta). It is enumerable in z + a_delta + e(p_delta) + y_delta, and the label is in V, so it may be joined to a_delta.
* *Dense.* Given u, some t<=p_delta forces a string extending u to be enumerated from a definite s, with s forced into x. Take O for t<=p_delta. Every r of colour n with label disjoint from O is compatible with t, and a common extension forces s. So (O,s) is in z.
* *Contradiction.* By (*) for z some delta has an initial segment of c_delta in D_delta, from some (O,s). Apply the definition of z to r = p_delta itself: some extension of p_delta forces s into x, so c_delta meets the e-th set. QED

This covers Q_Y and countable posets at once and needs no elementary submodel. `Settling` posets add no reals. Limits are as before. So **L fails in the Lean model of cell 8, Q S**.

## Repair C. The Lean model of cell 8, plain S

Its ground V is constructible, so CH holds. All its posets are Linked with trivial labels, or Settling. So the parameters a are not needed, and (*) can be stated for x and y_delta alone.
Under CH write the reals as an increasing union of countable sets R_delta, where R_delta is the set of reals of a countable elementary submodel containing the construction so far. Choose c_delta Cohen over that model. Then y_delta is in R_delta, and (*) holds in V: a real x lies in R_delta for all large delta.
The step of Repair B with O empty, and the limit step, preserve it. The proof that K is HL and not HS uses only (*) without a. So **L fails in the Lean model of cell 8, plain S**. This also proves the row over any CH ground, with no preliminary Cohen reals.

## Repair D. The listed plain T models of cells 6, 8, 9 and 11P

Let the last model be V[b][G], where b is a sequence of random (or Cohen) reals over V and G is generic for a Souslin tree S of V. The tree S adds no reals over V, so the measure algebra (or Cohen poset) of V[G] is that of V. The two forcings form a product, so V[b][G] = V[G][b].
Now MHD Theorem 6.1, which has no hypothesis on the ground, applies over V[G]. So diamond(non(N)) (or non(M)) holds in the last model, and N and K fail there. For the other cells use the collapse of the power T model.

## Section 11

*Hitting.* Compact open subsets of X_delta are bounded below delta, so they belong to N when N n w1 = delta. For E in N unbounded, E n delta is then in no W_l. The countably many sets to be hit can be read from the guess of diamond. Correct.
*Conclusion.* For a closed unbounded E in V[G] choose the chain to contain its name. Some delta hits N_delta, a condition forces that delta hits N_delta[G], and so all delta+i are in E. All later points are in the closure of {delta+i : i<w}. The rest follows as in Theorem G.
*P(w)/fin.* For a name E forced unbounded, the set of z which some extension of the current condition forces into E is in N and unbounded. A lower bound of the sequence exists by countable closure. Correct.
*M(U).* I checked these points.
* Each s has a rank. Otherwise the set of k for which s with k added has no rank is in U, and as U is Ramsey a condition (s,B) has only unranked extensions of its stem. Some extension decides e=z, and then z is favoured at its stem. Contradiction.
* v is a countable object, so it belongs to the model before U, where X is countably compact and first countable. So by genericity U contains a set on which the sequence converges.
* v(s) is outside W, as W is clopen. For open O containing v(s), every (s,B) has an extension forcing e in O: choose k in B with v(s with k added) in O, and use the induction hypothesis for that stem.
* For fixed s, the points v(s) for varying W form an unbounded set in N[U]. So one of them is in the open set L\W_l, and every condition with stem s can force E to meet it.
*Limits.* The set of z forced into E by extensions of the current condition is in N[G_n] and unbounded. The lemma should be stated for a name of a condition below a given generic one, as is usual for countable supports. The argument then covers every cofinality through sup(N n alpha).

*Final models.* Power T: the Lean ground is 5a, which has diamond (`exists_ctm_model5a_full`), and nothing is forced later. Plain T: the listed model ends with a Souslin tree, and the argument does not cover that step. Use the collapse: it adds no w1-sequences, so X keeps its closed sets.

## Citations

| Source | Read | Supports the use? |
|---|---|---|
| Moore, "Random forcing and (S) and (L)", Theorem 5.1 | statement | Yes: MA(aleph1) in the ground, *any* measure algebra. It is credited to Todorcevic (1996), whose proof I have not seen. The library's grounds for both S rows of cell 6 satisfy MA(aleph1), and nothing is forced after the random reals |
| Moore, Theorem 5.2 | statement and proof | Yes: any ground, any homogeneous nonseparable measure algebra. Gives not N and not K |
| Larson and Tall, Lemma 8 | statement, in a preprint (Lemma 7 in another version) | Yes, after Repair A |
| Larson and Todorcevic, "Katetov's problem" | not accessible | undecided |
| Moore, Hrusak and Dzamonja, Theorems 6.1, 6.2, 6.6 | statements and proofs of 6.1, 6.2 | Yes |
| Hirschorn, "Random trees under CH" | abstract only | Yes, as far as the abstract goes |
| Plebanek, arXiv 2012.01849, Theorem 1.2 | statement and construction | Yes: a Corson compact L-space from cof(N)=aleph1 |
| Rinot and Shalev, arXiv 2104.09150 | introduction | Yes as a report, and it gives more than the manuscript uses (item 5) |
| Eisworth (2001) | abstract, in a search result | Yes |
| Tall, arXiv 1607.04370, Theorem 4.1 | statement | Yes, weakly for K |

## Rows, checked against their models

"Final step" is what is forced last in the listed Lean model.

| Rows | Final step | Values of the manuscript in the final model |
|---|---|---|
| 1 pl S | the coherent tree S | L: citation, Repair A. N, K: leads from another model |
| 6 p S, 6 pl S | random reals over MA(aleph1) | L +, N -, K - |
| 8 pl S, 8 Q S | none after the iteration | L - by Repairs C and B; K - by b=aleph1; N open |
| 9 p S, 9 pl S | random reals | N -, K -; L open |
| 11P p S, pl S | R and wide trees; then the collapse | K - by b=aleph1; N - only in Hirschorn's model |
| 12, 12P p S, pl S, Q S | iterations with the Sacks property; collapse for plain | L -: cof(N)=aleph1 survives the collapse, which adds no slaloms and no w1-sequences of them |
| 2B p T | Mathias iteration | N -, K - |
| 1, 3, 5, 6, 7, 8, 9 p T | the iteration | N -, K - by Theorem G |
| plain T rows | a Souslin tree (cell 4: collapse) | as in item 4 |
| 8 Q T | none | N -: the posets are sigma-centred; X is sub-Ostaszewski by section 3, countably compact by (*) or Repair B |
| 1, 5 Q T | none | K - by section 4; the Lean posets in the T versions are sigma-centred |
| t>aleph1 T | none | N +, K - |

The entries "?" are honest. I found no further row that these arguments decide.

*Sacks property in cells 12 and 12P.* The Lean files state a slalom property for the coding model (`BoundedQSet/SouslinFree.lean`), but for the power S rows I found only "bounding" and "row preserving". For the posets of perfect trees the
Sacks property is the usual fusion count (at most 2^n nodes at step n), and R and Souslin trees add no reals, so I accept the notes' claim. It is a separate item to formalise.

## What to formalise first

1. **"A sub-Ostaszewski space refutes K, and if it is also countably compact it refutes N", and "property K keeps sub-Ostaszewski spaces".** The first is ZFC topology, the second a short forcing lemma. They serve sections 2, 4, 6 and 11 and most T rows.
2. **not L in cell 8, plain S and Q S** (Repairs B and C). Needed: the inverse system with measures; a ZFC theorem that K is compact, HL and not HS when (*) holds; and preservation of (*).
   `EscapeData.Escapes` and `Book.escapes_extend` in `Forcing/QSetIteration` already prove a property of this kind for sequences of Cohen reals with parameters from a fixed set. What must be added is a parameter y_delta which depends on delta. Repair B is written for exactly that class of posets.
3. **cof(N)=aleph1 => not L** (Plebanek's construction). It shares the inverse system with item 2, and gives the six S rows of cells 12 and 12P and "CH, S". Also needed there: cof(N)=aleph1 in those models, from the Sacks property.
4. **Moore's Theorem 5.2**, directly for the random models. It needs only measure algebras and item 1, and gives not N and not K in cells 6 and 9 with SH.
5. **Section 11.** Longer: the hitting lemma through P(w)/fin, M(U) and countable supports. The library has a fusion argument for Mathias forcing, which may not have this form.
6. **L in cell 1, plain S, and in cell 6 with SH.** Each needs a proof that has not been read yet (Larson and Todorcevic; Todorcevic 1996). Obtain the papers first.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
