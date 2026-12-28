# Report on perfect-normality-10.md, part 2: sections 1, 3 and 4

Independent reading. Nothing was compiled. Files written: this one, and four entries of `values-perfect-normality.yaml`.
"Read" means that the source was read here, in the repository; "from memory" means a published fact that was not looked up.
Section 2 of the paper was read by the first referee (`perfect-normality-check-10.md`); I use its results 2.1 and 2.2.

## 1. Errors and repairs first

No statement is false and no gap was found. These places need a correction.

1. **4.5, hypothesis on Σ too weak.** "A∩v_{a,n} contains, for each promise, members of 𝒯_k for infinitely many k" says nothing when 𝒫 is empty, for instance for (D,∅). Then F(v) and A_ζ need not generate a proper filter. Repair in 4.5 below.
2. **3.1, use of 1.5.** Lemma 1.5 bounds |S(i)| by a function of i. In the library the bound depends on the earlier terms of the generic sequence (`Mathias/CoidealAvoid.lean`, `CreatureTower/Sparse.lean`, read). Repair in section 3; the lemma is in fact not needed for 3.1.
3. **3.1, "This is all the library uses", as a remark on Lean.** The mathematics is right, but the compiled theorems do not apply as they stand: `UsesTower` (now `UsesSteps`) fixes the iterand at each stage of E, and `decides_of_not_countable` takes any stage of E. The new stage has to be admitted and the choice of stage changed (section 3).
4. **3.2.** `LaverAlternation.IsIterand` is a closed list, as the paper says itself. The one-step theorem for the tests with values has to be proved again for the new poset; I checked that the argument carries over (section 4). It is not a corollary of the compiled theorem.
5. **4.1.** The model does not decide E, and I could not decide it (section 6). So 4.1 realises N for no single row.

| Item | Verdict |
|---|---|
| 1.1 ranks, fronts, pure decision | CORRECT |
| 1.2 properness and T | CORRECT |
| 1.3 fusion, Laver property | CORRECT |
| 1.4 dominating | CORRECT |
| 1.5 strong measure zero | CORRECT as stated; for 3.1 with widths depending on the stem CORRECT AFTER REPAIR |
| 1.6 splitting | CORRECT |
| 1.7 (6B, T, N; E not decided) | CORRECT |
| 3.1 (2B Q T) | CORRECT AFTER REPAIR (section 3) |
| 3.2 (6B Q T) | CORRECT, given the library's proof for Laver forcing, whose use of successor sets I checked (section 4) |
| 4.2, 4.3, 4.4 | CORRECT |
| 4.5 | CORRECT AFTER REPAIR (section 5) |
| 4.6 and 4.1 | CORRECT with the repaired 4.5 |
| Uncountable Q-set in the model of 4.1 | NOT DECIDED (section 6) |

## 2. Search for contradictions

*All theorems.* 2^{aleph0}<2^{aleph1} with a Souslin tree refutes N (2.1). In all four models 2^{aleph1}=c=aleph2: the iterations have length w2 over GCH, with the aleph2-chain condition and conditions of size aleph1. So 2.1 does not apply. In 3.1 and 3.2 there is a Q-set, which forces 2^{aleph1}=c anyway.
CH with a Souslin tree refutes N (S(b), read): CH fails in the last models, and holds at the stages, where spaces are destroyed later. No stage is a last step by a Souslin tree, so 2.2 does not apply.

*3.1.* MA for sigma-centred posets is consistent with a Souslin tree (from memory). It gives t>aleph1, hence N, and an uncountable Q-set. So T, N and a Q-set are compatible. The values file has N false in a universe of the same row (`full-qset-borel-tree`); that is another universe, whose guessed space is never treated.
*3.2.* The same with `full-qset-measured-tree`. s=aleph1 is no obstacle: 7.4.2 of part 9b gives N with T and s=aleph1.
*1.7.* The published diamond for s^omega refutes N in the usual Laver model (part 1, section 5, read). There no space is destroyed. In 1.7 s=aleph1, but the posets L(H(v)) have parameters which are not Borel, so the theorem of Moore, Hrusak and Dzamonja on suitable Borel iterations says nothing. No conflict.
*4.1.* b=aleph1 refutes K (compiled), not N. N with b=aleph1 is known without a Souslin tree (`gently-bigfamilies-cohen-notree`, checked). A theorem "b=aleph1 and a Souslin tree refute N" would contradict 4.1. I know of none, and two web queries showed none.
Does the method prove too much? For the filter of a tower with b=aleph1 there is no space, hence no points y_j with countable bases such that each member of the filter contains some W^j_n. 4.4, Case B, uses exactly this. With diamond for cofinality w1 one might also ask why the method does not destroy a sub-Ostaszewski space under CH: it does destroy it, by a new real, at the next stage. No conflict.
Dow and Tall: PFA(S)[S] gives compactness for countably compact regular spaces with closed sets G_delta (search summary only). There is no Souslin tree there (from memory). No conflict.

## 3. Section 1 and Theorem 3.1

**1.1.** If the successors of σ in p which have a rank formed a set in H_σ, σ would have a rank. So by (0) the successors without rank form a set in H_σ, and the tree of these nodes is a condition. Correct. Fronts: a branch along which the rank falls is finite. In a fusion the successor sets below the n-th front are fixed at step n, so the limit is a condition.

**1.2.** b is generic over N, since T is Souslin and δ=N∩w1. The rank uses b as a parameter and is computed in N[b]. A tree of finite sequences in N[b] is coded by a real, so it is in N. "u1 forces that σ has rank 0" contradicts the choice of r0. Each r∈N above a front node may be continued with the next pair (Ḋ,t), so countably many tasks can be done. Different nodes of T_δ are treated separately. The result: each maximal antichain of T in N[G] is contained in T_{<δ}. Correct; only (0) is used.

**1.3.** ν(k)→∞ along A since A is almost contained in each successor set, so ν is finite-to-one and (Q) applies. For the count: along a branch the numbers m increase and at each node they determine the successor, so there are at most 2^{n+1} nodes with m_t<=n. The value f(n) is decided at the first node with m>n. The slalom is in N. Correct for families H_t depending on t.

**1.5.** The exceptional points z^j_t depend on q only, and the last removal of finitely many successors works below each p'<=q. Correct.
*Repair for widths depending on the sequence.* Let |S(i)|<=w(r|i) with w∈V defined on finite sequences. For fixed t the sets S_{t,k} have at most w(t) members, and the proof is unchanged with j<w(t). QED

**1.6.** *Values.* If the values at the successors converge to a number j, then a set in H_t has the value j: otherwise all sets {k : value>l} are in H_t for each l, or the value is ∞ on a set in H_t. A finite value at s is forced by a pure extension. *Finite case.* w_m>=m, so the finite values form an infinite set in N, split by a.
*Infinite case.* On B the values are finite and tend to ∞, so each E_i gives an infinite set in N. The set C of good k meets each E_i in an infinite set, so (R) gives C∈H_s. The rank of the name e_m at the front is well-founded, so after finitely many steps a number in x∩c is decided. Correct.
*Limits.* For a name x at a limit stage and the current condition, in N[G_{α_k}] decide longer and longer parts of x by a decreasing sequence of conditions of the tail. The set x* obtained is infinite and in N[G_{α_k}], so a splits it; take an element of x*∩c and the condition which decides it. This is the usual argument and is correct.

**1.7.** A∩v_{a,n}∈H(v) for A∈H(v), by (0). So one pure extension puts all later terms into v_{a,n}. Borel conjecture: if aleph1 reals of V_α had strong measure zero at the end, there would be strings s_i of length r(i) such that each of these reals extends infinitely many s_i. The Laver property of the tail puts s_i into a slalom of width in V, against 1.5. The bookkeeping is that of `perfect-normality-check-9.md`, section 4. Correct.

**Theorem 3.1.** Read for it: `CreatureTower/{Spec,Sparse,Borel,Bounds,Assembly,Facts}.lean`, parts of `Selective.lean`, and the module texts of the rest.

*The poset.* At λ of cofinality w1 the coideal C of the tower satisfies (0), (P), (Q) in V_λ (`selectiveAt`), and for almost all such λ so does H(v). λ is a limit, so it is an even stage, where the library prolongs the tower. L(𝓗) with alternating coideals satisfies 1.1-1.4. A∩T_ξ∈C for A∈C, so {r(2i)} is almost contained in each earlier T_ξ; {r(2i+1)} is almost contained in each v_{a,n}.

*What is needed later from T_λ.* I went through the uses.
* `Params.splits`, `meagre`, at the next stage: T_λ is infinite, and the family x avoids narrow slaloms. The second is a property of the whole model, kept by localization (`IsPartner.avoiding`). So no growth of T_λ is needed.
* `Bounding.prod_le`: if T' is almost contained in T, the bounds given by the next element of T have products below i∈T' which are smaller than the number of colours of level i. No growth is needed. So P_Y along T_λ, or along later sets, localizes functions for the bounds given by all earlier sets.
* The new stage itself localizes for all bounds, by the Laver property.
* Selectivity at later stages. After λ the tower has a last set, or a countable base, until the next stage of cofinality w1. At a stage μ of cofinality w1 a sequence of sets in V_μ is in some earlier V_α, and an *ordinary* tower stage between α and μ decides it. Such stages are cofinal, since the new stages are limits. All later sets, T_λ' included, are almost contained in the ordinary ones. So the statement that some member of the tower decides holds, although T_λ alone need not decide.

*Borel conjecture, simpler than in the paper.* `sparseAgreementIn_of_tower` uses one tower stage above the stage where the set of reals appears. Take an ordinary one. Then neither 1.5 nor the growth of T_λ is needed, only localization along ordinary sets, which is the previous list.
*Rest.* The Q-set: each Y is treated at late odd stages. b, s: ordinary tower stages. cov(M)=aleph1: the family x avoids slaloms of the last model. T: 1.2 and the library. Isomorphism condition: size aleph1. N: reflection as in 7.2 of part 9b, and {r(2i+1)} destroys the space. QED

*For Lean:* replace the fixed iterand in `UsesTower` (now `UsesSteps`) by "at each stage of E a poset with the Laver property and the isomorphism condition, which keeps Souslin trees and adds an infinite set almost contained in the earlier ones", ask for cofinally many ordinary stages, and use these in `decides_of_not_countable` and `sparseAgreementIn_of_tower`.

## 4. Theorem 3.2

Read: `MeasuredModel/{Point,Rows}.lean`, `LaverAlternation/Iteration.lean`, `RandomKept/{OneStep,Construct,Real,State}.lean`, parts of `RandomKept/Names.lean` and `MeasuredModel/Reflect.lean`, and the module texts of the others.

(i) `exists_oneStepR_point` has the hypotheses "proper" and "Laver property" only. 1.1-1.3 give them. For the Borel conjecture the library uses a true Laver real, and Laver stages remain cofinal. Correct.

(ii) The proof for Laver forcing uses the set of successors at four places.
* *Dense sets* (`Front`): 1.1.
* *Convergent measures* (`Read`, `Reading`). For each j finitely many properties Φ_{j,i} are given, which pass to stronger conditions, hold if they hold densely, and one of which can be reached below each condition. Colour the nodes of a front by i and go down with (0): some pure extension has one Φ_{j,i}. For all j at a node t take a decreasing sequence of such pure extensions r_j. By (P) there is A∈H_t almost contained in all their successor sets, and at t⌢k one uses r_{ν(k)}, as in 1.3. So for each j almost all successors have one Φ_{j,i}. This is the statement of `Read` for H_t. The limits at t are then limits along A, and all of this is in N.
* *The first state* (`exists_first_goodState`) is chosen among conditions with arbitrary stems. No successor sets occur.
* *The step* (`exists_goodState`). It is given trees X_i∈N with stems v⌢g(i), i<=g(i), the sequence and the limits in N, and gives good states for some i>=b, for each b. In N choose X_k for all k∈B at once, each below the next dense set in the sense of a front. Then choose (E_i) for B in N by (R). An increasing enumeration of E_i satisfies the hypothesis on g, and the subsequence has the same limits. So the set C of the k∈B with a good state meets each E_i in an infinite set, and C∈H(v). C is not in N, but the states above C have trees in N.
* *The fusion* (`exists_run`) then takes all k∈C in place of infinitely many successors. The statements about the generic run (`Track.not_hit`, `not_bad`, `meets`) use only that the trees of the states are in the generic filter.
The parameters: the poset and v are in N, and this is among the hypotheses of the one-step property. Correct.

(iii) 1.2, and size aleph1. The points x_l avoid slaloms at all stages, since the iterands without a task only have to localize for all bounds (`IsLocalizing`), and 1.3 gives this.
*The values.* b by Laver reals, non(M)>=b, s=aleph1 because the old reals are not null, cov(M)=aleph1 and the Q-set as in the library. N as in 1.7. All 13 values of the row are determined. QED

## 5. Theorem 4.1

**Setting.** For infinite K and each g some h_ξ is larger than g at infinitely many points of K: otherwise, the h_ξ being nondecreasing, n↦g(min(K\n)) would bound all of them. Finite changes of A do no harm, as members of 𝒯_k are contained in w\k. E(σ) is closed. Norms: if z has norm >=m² and each of r<=m pieces is divided into m bad pieces, then one of the at most m² pieces contains members for p_1,...,p_{m²} with k>=m²>=m, so it is not bad. Norms are finite, since a chunk of norm >=m has an element >=m. The existence of chunks: the finite set A∩W∩m is an additional piece, which is never the infinite one; then compactness. Correct.

**4.2.** E(σ_{n+1})⊆E(σ_n). The intersection is not contained in any U_a by countable compactness, and as in 7.1 a right-separated sequence in it is hereditarily separable. A partition of A∩W into r pieces has, for large m, a piece containing the needed members inside z^i_m, and one piece occurs infinitely often. Correct.

**4.3.** Take the intersection of the two bad neighbourhoods and the union of the two bad partitions and of the finite sets of promises. Correct.

**4.4.** This is the heart, and I rebuilt it.
* ℋ on the set 𝒟 of chunks satisfies (0), (P), (Q): acc(𝒮∪𝒮')=acc(𝒮)∪acc(𝒮'), and in the proof of 7.1 replace "x∈W" by "z⊆W".
* The theorem of Mathias is used for an open set of infinite subsets of 𝒟, those which have a finite subset in 𝒬_k. Open sets are Ramsey for each selective coideal (from memory). If all infinite subsets of 𝒮' are outside, 𝒮' has no finite subset in 𝒬_k. So the two cases are as stated.
* *Case A.* "No member of 𝒳_k is contained in the union of the w_z, z∈q" passes to subsets of q, and there are finitely many choices for each z. So König's lemma gives one choice for 𝒮. For z∈𝒮 near y the norm of w_z is large, and one of r pieces of w_z has a large norm. So σ' is good on acc(𝒮). Correct.
* *Case B.* (P) gives one 𝒮 for all k, as finite sets do not matter for "each infinite subset". The claim: infinitely many z∈𝒮 lie in W^j_n\k with norm >=(k+1)²; the best of at most k pieces is large and has norm >=k+1. Infinitely many of them lie in one piece P. A finite set of these chunks is in 𝒬_k, and P∩z is an admissible choice for each of them, so P contains a member of 𝒳_k. P also has the norm. Correct.
* The members obtained are contained in W^j_n\k, so 𝒯_k is a finite set of finite subsets of w\k, by compactness of the space of partitions. The bound G_k is taken before ξ is chosen, and ξ depends on the values for all j,n<=k at once. This is where countably many neighbourhoods suffice for aleph1 sets v_{a,n}. Goodness at y_j for all old and new promises together follows for large k∈K. Correct.

**4.5, repaired.** *Hypotheses to be added:* for σ=(A,𝒫)∈Σ and each finite intersection v of sets v_{a,n}, the set A∩v is infinite and contains, for each promise of 𝒫, members of 𝒯_k for infinitely many k. Conditions (t,A) of M(G) have max t<min A.
For true states this holds: a finite intersection of sets V_{a,n} is open and contains Z\U_b for some b, so it contains a point of E(σ), and goodness there with the trivial partition gives both statements. They are absolute, so they pass to V_λ.
*Proof.* The sets A_ζ∩v are infinite and the A_ζ decrease modulo finite sets, so F(v) and the A_ζ generate a proper filter, and 4.3 makes it an ultrafilter G. All sets in the conditions of a name are in the filter of some stage, since there are countably many. So each pair (s,ġ) is treated after that stage. Case (A): (s,A') would be compatible with some (t',A'')∈C_k, and a common extension (s∪t,...) has t∈𝒳_k, t⊆A' (also when t is empty). Contradiction.
Case (B): the promise is in all later 𝒫_ζ, and each A∈G contains some A_ζ∩v up to a finite set, which does not matter for large k. So A contains some t∈𝒯_k with k∈K large, and (s∪t, A∩A'') forces ġ(k)<h_ξ(k). For countably many stems take ξ* above all ξ(s,ġ); if (s,A) forced h_{ξ*}(i)<=ġ(i) from some i0 on, the same would hold for h_{ξ(s,ġ)} from some i1 on. QED

**4.6.** *Diamond.* The iteration is ccc of size aleph2 with coherent codes of conditions below w2, so a name of a subset of the reals of the last model is a subset of w2. Its restriction to λ names Σ∩V_λ for a club of λ of cofinality w1. Diamond on these λ holds under V=L (from memory). Under GCH alone it is not a theorem for this cofinality (from memory), so the assumption is needed as stated.
*Reflection.* It is right to reflect Σ and not "true state": being true speaks about the last space, but 4.2-4.4 only say that for given reals there are others in Σ with arithmetical relations to them and to B. By CH in the models V_λ the solutions for the objects of V_λ are in V_λ for almost all λ of cofinality w1. Correct.
*Other stages.* The ultrafilter exists by `CanjarIteration/Ultrafilter.lean`; B stays unbounded at limits by the argument of `CanjarIteration/Bounding.lean` (module texts read).
*Values.* sigma-centred iterands keep T. b=aleph1 by B. Unsplit reals of M(G) and Cohen reals at limits give s, cov(M)>aleph1. c=2^{aleph1}=aleph2. t=aleph1 as t<=b. Cohen reals refute the Borel conjecture. *N:* the real added at λ is almost contained in all v_{a,n}, and v is the family of the last space, so nothing about the space has to be reflected. QED

## 6. Has the model of 4.1 an uncountable Q-set?

**Not decided.** What can be said:
* The values proved in 4.1 cannot decide it. Both rows, 3 plain T and 3 Q T, occur (`collapsed-canjar`, `guess-qset-large-splitting-tree` in the values file; `Forcing/CanjarQSet/Model.lean`), and they differ only in E.
* The two usual ways to remove Q-sets, a last step with a Souslin tree and a collapse of 2^{aleph1}>c, make N fail (2.2, 2.3(c)). Lemma 5.4 of part 3 uses definable iterands with countable local versions. M(G) with G⊇F(v) has a parameter of size aleph1, so that proof does not apply.
* "The model" is not unique: it depends on the guesses and on the ultrafilters G at all stages.
* *One step, PROVED HERE.* Let Y⊆2^w and g⊆Y be in V_λ, ċ=(ċ_n) a countable name of closed sets. For a stem s, a state σ' and y∈Y say that σ' puts y into ċ_n at s if (s,A') forces y∈ċ_n. *The recursion of 4.5 can also ensure that no condition of M(G) forces Y∩∪ċ_n=g, unless at some state σ\* g is the union of sets Q_{s,n}(σ\*)={y∈Y : some σ'<=σ\* puts y into ċ_n at s}, over a set of pairs (s,n).*
  Proof. Go through the stems s. If some σ'<=σ puts a point y∉g into some ċ_n at s, pass to σ'. Then no condition with stem s forces equality. Otherwise call s bad and go on. Let σ\* be below all these states. For bad s all Q_{s,n}(σ\*) are contained in g. If (s,A)∈M(G) forces equality, then s is bad, and so is the stem of each extension. Each y∈g is put into some ċ_n by an extension (s',A''). The set A'' contains A_ζ∩v for some late ζ and v∈F(v), up to a finite set, and (A_ζ∩v,𝒫_ζ) is a true state, as V_{a,n} contains E(σ_ζ)\U_a. So y∈Q_{s',n}(σ\*). QED
  (Here Σ must also be closed under A↦A∩v; for true states it is.) For given Y a stage can therefore be forced to code at most aleph1 subsets of Y. But there are aleph2 stages and aleph2 subsets, so counting alone does not give a subset which is never coded. The step at limits was not treated.
* *A Q-set on purpose* needs 4.4 with one ξ for all finite sets of labels, and one countable state which carries the promises for aleph1 labels through 4.2. The norms of 4.2 deal with finitely many promises on each finite chunk. This is the failure point I see; it agrees with the remark in the paper.
So the entry for 4.1 must stay without E, and it settles neither row 3 plain T nor row 3 Q T. It does show that b=aleph1 with a Souslin tree does not refute N. This paragraph records a short attempt and is no basis for listing the question as open.

## 7. Entries of `values-perfect-normality.yaml`

Marked checked, with this report in `source`: `coideal-creature-tower-qset-tree` (3.1), `coideal-laver-measured-qset-tree` (3.2), `coideal-laver-tree` (1.7, without E), `chunk-canjar-tree` (4.1, without E). The values listed there are those proved.
Not touched: the rule `X, ~O => ~N`, which belongs to the first referee's part (he finds 2.1 correct), and `selective-coideal-mathias-tree`.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
