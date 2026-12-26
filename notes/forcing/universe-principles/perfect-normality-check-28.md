# Referee report on `perfect-normality-21.md`: Theorem 2 (with 1.1 and 1.15), Proposition 8, item 1.10, Propositions 1 and 5

23 December 2026. Read: part 21 in full; part 13 in full (theorem B and its corollary line by line); part 11, sections 0-2; part 10, sections 1, 2 and 4; part 9b, section 7; part 1, sections 1 and 7; part 17, 4.1; the two yaml files. No build, no literature search. "Part n" is `perfect-normality-n.md`. Arguments marked NEW HERE are mine and have had no second reader.

## 0. Errors first
1. **The main consequence drawn from Theorem 2 is wrong. WB holds in its model, so N FAILS there** (section 2, NEW HERE). Part 21 says that BC\* refutes WB "as in part 11, 1.1", and concludes that "not WB, no Q-set, T" is consistent without Miller's posets (section 0; 1.1 after Proposition 1; 1.3, last paragraph). The argument of part 11, 1.1 computes g|γ from a real b by recursion, and needs s↦y_s to be a Borel function on each 2^γ. The definition of BC\* does not ask for this, and the generic labels of Theorem 2 do not have it.
2. **Hence Theorem 2 does not show that "N and T cannot give a Q-set through the information of Proposition 1".** The proof of Proposition 1 gives more than BC\*: its y_s are Borel in s (call this BC\*\_B). BC\*\_B does refute WB, and it fails in the model of Theorem 2. Whether BC\*\_B gives an uncountable Q-set is untouched.
3. **Proposition 8 is false as stated.** "No reals are added, so (p_ξ)∈V" confuses reals with w1-sequences of reals. Counterexample in section 4. It is correct for families (p_ξ)∈V, and the consequence for ZFC + T + CH is saved by adding aleph2 generic colourings.
4. **Proposition 5: the conclusion "{p_ξ} is a Q-set" is not proved** when countably many exceptions are allowed; removing a countable set from an F_σ set need not leave an F_σ set. Repair in section 5; the conclusion "there is an uncountable Q-set" survives.
5. **The plan of 1.2(a), 1.6 and 1.16 defeats itself.** If the copying argument worked for all iterands of a model, it would give WB, hence ~N in the presence of T (section 2, remark 2).

## 1. Verdicts
| Statement | Verdict |
|---|---|
| Proposition 1 | CORRECT AFTER REPAIR (indexing; and it should state that s↦y_s is Borel) |
| "BC\* refutes WB" (after Proposition 1) | WRONG; correct for BC\*\_B |
| "An uncountable Q-set gives BC\*" | CORRECT (and it gives BC\*\_B) |
| Theorem 2, as displayed (BC\*, T, no uncountable Q-set) | CORRECT AFTER REPAIR (the note after 1.3 is needed; take λ as in 1.15; q1 can be omitted) |
| Theorem 2, consequences for WB and for "N, T => Q-set" | WRONG |
| 1.15, "No fresh branches" | CORRECT |
| 1.15, the other items | CORRECT, but "No error found" missed error 1 |
| Part 13, theorem B and corollary | CORRECT |
| Part 11, 1.1, 1.2(b), 1.2(d) (all that is used) | CORRECT |
| Proposition 5 | CORRECT AFTER REPAIR |
| Proposition 8 | WRONG as stated; CORRECT AFTER REPAIR |
| 1.10 | CORRECT AFTER REPAIR (notation; for Proposition 8 the same repair) |

## 2. WB holds in the model of Theorem 2   (NEW HERE)
Notation of 1.1. Let λ<w2 have cofinality w1 and be a limit of steps (ii). Then each s∈2^{<w1}∩W_λ has its label in W_λ. P' is the rest of the iteration over W_λ. All conditions are in normal form: all finite data are decided. Let N be a countable elementary submodel containing λ, P' and what is named below, δ=N∩w1.

**The suborder B'.** B' is the set of conditions q∪o, where q∈N∩P' is in normal form and o is a finite set of *old promises*: pairs (γ,n), γ>=δ, at coordinates ν∈N∩supp q of kind (iii) for which q|ν decides g_ν=h_ν∈W_λ, with h_ν(γ)=1 and y_{h_ν|γ} avoiding t_ν(q). (These labels are reals of W_λ.)

**Lemma A.** *B' is a regular suborder of P'. The same holds for the conditions q∪o∪τ, with τ a string at one further Cohen coordinate c∉N of kind (i).*
Proof. Let p1∈P'. After extending p1 we may assume: for ν∈N∩supp p1 of kind (iii), p1|ν decides whether g_ν∈W_λ; if so, its value h_ν; if not, some γ_ν with g_ν|γ_ν∉W_λ (this exists by "no fresh branches"). By ccc h_ν∈N and γ_ν<δ. So a pair (γ,n) of p1 at ν∈N is of one of three kinds: γ<δ, and then the coordinate of its label is in W_λ or in N; γ>=δ and old; or γ>=δ and new, with a label at a coordinate x_j added after λ. As a name in N for a member of 2^{<w1} has length bounded below δ, x_j∉N. Let τ_j=p1(x_j).
By elementarity there is q0∈N∩P' in normal form such that: its strings at the finitely many coordinates in N used by p1 extend those of p1; for ν∈N∩supp p1, t_ν(q0)=t_ν(p1), q0 contains the pairs of p1 with γ<δ, and q0|ν decides g_ν=h_ν for old ν; there are different coordinates x'_j, with strings extending τ_j, such that whenever p1 has a new pair (γ,n) with label x_j at ν, q0 has a pair (γ',n) with label x'_j at ν. (p1 itself is a witness.) Let p̄=q0∪(old pairs of p1 with γ>=δ at ν∈N). This is a condition: q0|ν forces g_ν=h_ν, h_ν(γ)=1, and the label is a real of W_λ which avoids t_ν(p1)=t_ν(q0).
*Each p*=q∪o<=p̄ in B' is compatible with p1.* Let r be the union of p1 and p*, with the string q(x'_j) at x_j. By induction on ν, r|ν is a condition below p1|ν and p*|ν. At ν∉N the t-part is that of p1 and strings only became longer. At ν∈N the t-part is t_ν(q); the pairs of p* respect it, as p* is a condition; the pairs of p1 with γ<δ are in q0, the old ones in p̄; a new pair (γ,n) with label x_j respects it, because q contains (γ',n) with label x'_j at ν, so q(x'_j) is incompatible with all σ, (σ,n)∈t_ν(q).
If p1 lies below two members of B', its p̄ does so too; so incompatibility is the same in B' and P'. The coordinate c is not in N and is different from all x_j (kinds (i) and (ii)), so p1(c) can be put into p̄ and lengthened. QED

**Theorem W.** *WB holds in the model of Theorem 2.*
Proof. Let (A_γ), γ<w1, be Borel sets with codes c_γ. These are aleph1 reals, so (c_γ)∈W_λ for some λ as above. Let g(ξ)=c_ξ(0) for w1 later Cohen reals of kind (i). Suppose p forces g(ξ)=[b∈A_ξ] for all ξ. Take N containing p and the name b, and ξ>=δ. The antichains deciding b are in N, so b is a B'-name. By Lemma A some q'∈B', q'<=p, decides "b∈A_ξ" (A_ξ is coded in W_λ, and the statement is absolute). The coordinate of c_ξ is not in N, so it is not in the support of q', and q' can be extended to give c_ξ(0) the other value. Contradiction. QED

*Consequences.* (1) No uncountable Q-set (part 11, 1.2(b)); this is a second proof of Theorem 2, without the closed sets F[n] and without the step from p0 to q. (2) With T, **N fails** (part 11, 1.1; listed as a Lean rule in `universe-principles.yaml`). (3) BC\* and WB are consistent together, so BC\* does not refute WB.

**Remarks.** 1. *Test against known models.* For Q-set posets (labels z_ξ∈W_λ, g∉W_λ) a pair is neither old nor new and Lemma A stops, as it must. In every model of N and T WB fails, so Lemma A must fail there too; the places where it stops are those listed in 1.6 and 1.16.
2. *What this says about the plan.* 1.2(a) hopes that "the proof of Theorem 2 works for L(v)", which would give 1 plain T and 5 plain T with N. If every p1 had a reduction p̄ of the above kind (which is what the copying in 1.1 constructs), WB would hold and N would fail. So the copying argument cannot be extended to iterations that destroy all counterexamples. A successful argument must use that the sets are F_σ in an essential way.
3. *What would be wanted in place of Theorem 2:* a model of BC\*\_B, T and no uncountable Q-set. The labels must then be Borel in s, so for s∈W_λ they lie in W_λ and are not free. I have no such model. "Not WB and no Q-set" remains with Miller's Q_α-sets, as in part 11; I know of no argument for T there.

## 3. Theorem 2 and Proposition 1, step by step
**Proposition 1.** *Repairs.*
(a) *Indexing.* The spaces X_g use g(γ) for limit γ only, while BC\* is about all γ. Apply the proof to g' with g'(wγ)=g(γ), and let y_s, s∈2^γ, code the sets at level wγ.
(b) *Statement.* "N and a Souslin tree imply BC\*\_B: there are different reals y_s, s∈2^{<w1}, such that s↦y_s is Borel on 2^γ for each γ<w1 (2^γ identified with 2^w by a fixed enumeration), and for each g there is an F_σ set F with y_{g|γ}∈F iff g(γ)=1 for all but countably many γ." The Borel clause is the induction in part 11, 1.1.
*Rest: correct.* For wγ above the level of B, B∩O^{g(γ)} is finite, since Q_0∪{t_0} is compact, and the other part is infinite. The entry n with ρ_{α_n}=ρ_α is unique, and "∃n (entry n is ρ_α and ∃m no k>=m is in both sets)" is F_σ. A real with g(γ)=0 is not in the set.
*BC\*\_B refutes WB:* let b code α, g|α and F, and put g_b(γ)=[y_{g_b|γ}∈F] for γ>=α. By induction b↦g_b|γ is Borel, so {b : g_b(γ)=1} is Borel.

**Theorem 2.**
* *The iteration.* CH holds before w2, all iterands have size at most aleph1, 2^{aleph1}=aleph2 at the end, so the bookkeeping is possible. E_g is sigma-centred. Density: if g(γ)=0, y_{g|γ} differs from the finitely many labels in H, so it can be excluded from each F_n; if g(γ)=1, take a new n. So BC\* holds for all γ.
* *T:* the iteration is Knaster, so T×P is ccc. Correct.
* *Choice of λ:* use the text of 1.15. For a general λ an old pair may have a Cohen label outside N, whose string must then be carried through p0, p''' and r; 1.1 does this, but only in passing. For Lemma A the choice in 1.15 is used.
* *q1.* The downward construction ends: a new coordinate used to decide a fact about ν lies below ν, so finitely many ordinals are replaced by smaller ones. But q1 is superfluous. Choose q0 directly from p1 by elementarity, as in Lemma A.
* *From p0 to q.* The sentence in 1.1 "decided by a member of the generic filter in N" is wrong, as the author says in the note after 1.3; with that note (same t_ν as p''') the step is correct. Lemma A avoids it.
* *r is a condition:* correct, for the reason in Lemma A. c_ξ keeps the value of p1, since its coordinate is neither in N nor among the x_j.
* *Names and objects:* z_ξ and the labels of old pairs are reals of W_λ, F[n] is a name in N. No confusion found.
* *Limits:* only "finite support iterations of Knaster posets are Knaster" is used. Standard.
* *Does it prove too much?* It does not refute Q-sets (remark 1). It proves more than its author saw, namely WB.

**1.15, "No fresh branches": correct.** p_α, q_α force u_α, v_α into ġ. If (p_α,q_α) and (p_α',q_α') are compatible, α<α', then u_α⊆u_α' and v_α⊆v_α', since they are comparable and w_α' is longer than u_α and v_α. So both lie in w_α', against their incompatibility. If ġ∉V is forced only by a condition, work below it. For the use at (b): the tail of the iteration below ν is Knaster in W_λ, so its square is ccc.

## 4. Part 13, theorem B; Proposition 8; item 1.10
**Theorem B: CORRECT.** Checked:
* *Z\*⊆U_{a\*}:* if not, right-separated points of Z\* give a countable S⊆Z\* with closure in no U_a; one ε∈Y' is blocked at all points of S, because Y' is uncountable. The finite sets 𝒯_k exist by compactness, and the state is good on cl(S).
* *Not excludable gives realisable:* 4.4 of part 10, confirmed in check-11; the values of members of 𝒳_k are not needed.
* *Two worlds:* g|δ decides the reals and forces the statements, so all hold in both worlds. E∩v_{a\*,n}∈H^1, since cl(E\V_{a\*,n})⊆U_{a\*}; then (P). In world 0 E is not in H^0, so its closure lies in one U_a and is compact. If each z had a neighbourhood W with E∩W∉H^1, finitely many would cover E. E' converges to z in X^0, and z∈∩cl V_{a\*,n}, so z∉U_{a\*}.
* *S is countable:* S∈V and g1=1 on S\(θ+1). If ε'∉S, ε' is blocked at z. So z∈Z\*. The contradiction is right.
**Corollary: CORRECT**, also with countably many exceptions. It needs (p_ε)∈V, as it says.

**Proposition 8, counterexample to the statement.** Let D=w=B∪C, both infinite and disjoint. Let X be the disjoint sum of the discrete space B and the convergent sequence C∪{∞}. X is metrizable and not compact, D is dense, (d) holds with B, and X is not countably compact, so (cpt) and perfect normality ask nothing. Let a_ξ⊆C, ξ<w1, be different sets in V, and in V[g] let p_ξ=B∪a_ξ if g(ξ)=1, p_ξ=a_ξ if g(ξ)=0. The p_ξ are different, and p_ξ^{1-g(ξ)}⊆C has compact closure for every ξ. So in V[g] there is such a family for this g. Each p_ξ is in V, the sequence is not.

**Proposition 8, repaired.** *Let V satisfy CH, and g be generic over V for countable conditions. If (p_ξ)∈V, then V[g] has no space X_g as in Proposition 5 for this family and this g, with (d) and, if X_g is countably compact, with (cpt) for some increasing open cover (U_a), a<w1, of X_g without a countable subcover.*
Proof. The case "not countably compact" as in the text: {ξ : B⊆\*p_ξ}∈V. In the other case D=w is dense, so Z=X_g. X_g is regular, separable and first countable, so |X_g|<=c=aleph1 in V[g], and as X_g is not Lindelöf a cover (U_a) as described exists. [This point is missing in the text: the set D of part 1, section 1, is not the given D.] Now apply the corollary of theorem B. QED
**Consequence, repaired.** *ZFC + T + CH does not prove that there is a family (p_ξ) with such spaces for all g.* Proof. Over V with CH and T add aleph2 colourings g_i, i<w2, with countable supports. This is sigma-closed with the aleph2-chain condition; it keeps CH and T. A family (p_ξ) of the extension depends on aleph1 of the g_i. Let i be another index and V'=V[g_j : j≠i]. Then (p_ξ)∈V', V' satisfies CH, and g_i is generic over V'. Apply the repaired proposition over V'. QED With one generic g this consequence does not follow, because the family may be made from g.
*Proposition 7* is not affected: there the p_ξ and the rule can be taken in V.

**Item 1.10: CORRECT AFTER REPAIR.** Let c=(c_ξ) be the Cohen reals, g(ξ)=c_ξ(0). Write V[c|S] in place of V[g|S]: the names depend on c. A finite condition p forces the facts used; take ε outside S, supp p and θ+1. Changing c_ε(0) gives a generic sequence c^0 containing p, with V[c^0]=V[c] and the same A, 𝒳, a\*, v_{a\*,n}.
E' and 𝒳 lie in V[c|S'], S' countable, and Y∈V, so the set of ε' for which E'\k is a union of r free sets is in V[c|S']; by genericity of the rest it has only finitely many members outside S'∪(θ+1). CH and T survive (aleph1 Cohen reals over CH; Cohen forcing is Knaster). Nothing else used closure under countable sequences.
For Proposition 8 assume (p_ξ)∈V again; the counterexample above works for Cohen g too. The "use in a ccc iteration" is then right, for spaces with (cpt) in W_{κ0+1} and families in W_{κ0}. The honest limits stated there are real.

## 5. Proposition 5
*Proof up to the last sentence: correct.* If X_g is countably compact, N makes it compact, against the hypothesis; so (d) gives B, B∩p_ξ^{1-g(ξ)} is finite with countably many exceptions, and {p : B⊆\*p} is F_σ. (d) for normal X_g is part 17, 4.1(a), whose proof is right.
*Gap.* This shows that each subset of {p_ξ} is relatively F_σ **up to a countable set**. To remove countably many wrong points one needs countable sets to be relatively G_δ, which holds if b>aleph1 but is not given.
*Repair, either of these.*
(i) Require compact closures for **all** ξ. Then {p_ξ} is a Q-set, by the proof as written.
(ii) Keep the hypothesis and conclude: *N implies that there is an uncountable Q-set.* Proof. Let (f_ξ), ξ<w1, be strictly <\*-increasing in w^w. For each α the set {f_ξ : ξ>=α}={f_ξ : f_α<=\*f_ξ} is relatively F_σ, so the complement of each countable subset is relatively F_σ, that is, all countable subsets are relatively G_δ. Let q_ξ=(p_ξ,f_ξ). For A⊆w1 there is an F_σ set F with {ξ : p_ξ∈F} equal to A outside a countable set.
In {q_ξ} the points of F×w^w form an F_σ set; removing the countably many wrong ones leaves an F_σ set, and adding countably many points does too. So {q_ξ} is a Q-set. QED
The summary of part 21 ("would turn N into a Q-set") is right with (ii).

## 6. The row, and the 14 properties
**Row of the model: cell 8, plain T,** `--+--++-+----` (order BN X D C Hu Me R M E Z Co O Pa). It was realised before.
**Lemma C (NEW HERE).** *Every real of the model lies in V or in a Cohen extension of V.* Proof. Use Lemma A with λ=0. V contains no labels, so every label is a Cohen real added later. Pairs with γ>=δ have labels outside N, whether g_ν∈V or not, and can all be copied like the new ones; no old promises are needed. So P∩N is a countable regular suborder of P. QED
*Values.*
* V∩w^w is unbounded, V∩[w]^w is splitting, V∩2^w is not meagre: so b=s=non(M)=aleph1, by CH in V. Hence t=aleph1, D holds, C, Hu, M fail, and the Borel conjecture (Z) fails.
* Cohen reals are added cofinally: cov(M)=d=c=aleph2, so R, Me hold, BN fails, and Pa fails.
* 2^{aleph1}=aleph2=c, so X fails. T is Souslin, so O and Co (MA) fail. E holds by Theorem 2.

*The 14 further properties.* **Settled: 9.**
| Property | Value | Reason |
|---|---|---|
| L | fails | Souslin tree |
| N | fails | WB and T; also DP below |
| K | fails | K => Hu |
| T | fails | s=aleph1, 2^{aleph1}=c |
| J | holds | E => J |
| I | fails | s=aleph1, not CH |
| Mp | fails | cov(M)>aleph1, c=aleph2 (rule of kind "ordinary") |
| Al | fails | ~Hu => ~Al |
| A | fails | DP => ~A, with the next lemma |

**Lemma D (NEW HERE).** *The splitting diamond DP holds.* Proof. Let F_δ:2^δ→P(w), δ<w1, be Borel (open is enough for the Lean form), with codes in W_λ. Let g(δ) be a Cohen function w→w read from the δ-th of w1 later reals of kind (i). For a name f:w1→2 and δ=N∩w1, N in a continuous chain of countable elementary submodels containing f, F_δ(f|δ) is in W_λ[G∩B']. By the second sentence of Lemma A g(δ) is Cohen over this model, so if F_δ(f|δ) is infinite, g(δ) takes every value infinitely often on it. This happens for a club of δ. QED

**Not settled by the statement or by my lemmas: B, V, Hp, F, Tr.** For B one would need LS (as in the Cohen model), for V splitting columns or a tower tree, for Hp and F a uniformisation or a guessing principle, for Tr a traced filtration. The old promises are the reason why I do not transfer the arguments for the Cohen model. V, Hp and F may also depend on the ground model.
The closure of the row with c=aleph2 and WB was computed with the rules of `universe_rows.py` (all four levels agree); it gives the values above except A, which needs DP.

## 7. What should be changed in part 21
* Section 0, "Theorem 2": delete "So N and T cannot give a Q-set through that information alone" and the clause on "not WB". Replace by: "BC\* without a Borel dependence of y_s on s does not give a Q-set. In this model WB holds and N fails."
* 1.1: replace BC\* by BC\*\_B in Proposition 1; delete "BC\* refutes WB" or state it for BC\*\_B; delete the consequences in the paragraph that states Theorem 2.
* 1.3, "Miller's posets": the claim that Theorem 2 gives the model that was wanted from them is wrong.
* 1.2(a), 1.16: add remark 2 of section 2.
* 1.5, 1.9, 1.10: the repairs of sections 4 and 5.
* No value in the yaml files depends on these statements, as far as a search for references to part 21 shows. Nothing should be entered for N in a plain T row on the basis of part 21.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
