# Seventh check: perfect-normality-4.md, sections 7, 8, 9

Second reader, 23 December 2026, 01:22-01:30 UTC (`date`). Read for this: the manuscript; parts 2 and 3 where they are used; `perfect-normality-check-5.md`; `Definitions.lean`; the rows and cells of `universe-combinations`; and the TeX source of Eisworth, Nyikos and Shelah, "Gently killing S-spaces" (arXiv math/9812133, cited as ENS), all of its proofs. The poset below is compared with theirs line by line. Sections 1-6 of part 4 were **not** checked here; the table of section 9 uses them.

## 1. Errors, in order of importance

### E1. The order of P(𝒵) in 7.4 is wrong: the aleph2-p.i.c. fails   (repaired)
The definition of q≤p demands [q]_ξ\[p]_ξ⊆F^ξ_{β_p} **for all ξ<κ**. Let h:N_0→N_1 be as in (C), ξ'∈N_0∩κ, ξ=h(ξ')∉N_0. For p∈N_0 we have [p]_ξ=∅, and h(p) puts the set [p]_{ξ'} into coordinate ξ. A common extension q of p and h(p) has [p]_{ξ'}⊆[q]_ξ\[p]_ξ⊆F^ξ_{β_p}. Nothing gives this inclusion, and one may choose p with a point of [p]_{ξ'} outside F^{ξ'}_{β_p}, so that (by h) it is outside F^ξ_{β_p}.
Then *p and h(p) are incompatible*, and no q as in (C) exists.
If κ≥aleph2, even the aleph2-c.c. fails: for each ξ take p_ξ with [p_ξ]_ξ={x_ξ}, x_ξ∉F^ξ_β, β_{p_ξ}=β, with one β for aleph2 many ξ; these are pairwise incompatible. The sentence of (C) "we get a lower bound of the sequence p_n∪h(p_n)" is where the proof breaks: ENS's lemma "r∪h(r) extends r and h(r)" is false for this order. (Total properness, N_0=N_1, is not affected.) ENS has no condition of this kind, so this is not an error of the paper.

**Repair.** Let β_p be a *countable partial function* from κ to w1, and replace the clause by: β_q⊇β_p in the sense dom β_p⊆dom β_q, β_q(ξ)≥β_p(ξ), and **[q]_ξ\[p]_ξ⊆F^ξ_{β_p(ξ)} for ξ∈dom β_p**. What changes:
* *Transitivity.* [r]\[p]⊆([r]\[q])∪([q]\[p])⊆F_{β_q(ξ)}∪F_{β_p(ξ)}⊆F_{β_p(ξ)}, ξ∈dom β_p. The clause on promises is transitive since {ζ : [r]\[p]⊆f(ζ)} is the intersection of the sets for (q,p) and (r,q).
* *r∪h(r).* If ξ∈dom β_r and ξ∈N_1, then ξ∈N_0∩N_1, so h(ξ)=ξ, β_{h(r)}(ξ)=h(β_r(ξ))=β_r(ξ), [h(r)]_ξ=h([r]_ξ)=[r]_ξ. So r∪h(r) extends r and h(r).
* *(B).* 𝒮^β is formed with the condition (a_p,Φ_p,β_p') where β_p'(ξ)=max(β,β_p(ξ)) for ξ∈u, and β_p'=β_p elsewhere. Only the coordinates in u are used in (B).
* *(C).* β_q(ξ)=δ for ξ∈(N_0∪N_1)∩κ.
* *(D).* "inside F^ξ_{β_p}" becomes "inside F^ξ_{β_p(ξ)} if ξ∈dom β_p".
With this order all of (A)-(D) is correct (section 3).

### E2. (r1) does not give "HS"   (repaired)
"No uncountable discrete subspace (so it is HS and regular)" is false as an implication: a regular space of countable spread which is not HS contains an L-space (ENS, introduction), and under CH, which holds in V1, nothing excludes that. HS is used twice: "closed sets are closures of countable sets", and the countable dense subset of ban(f) in (A). *Repair:* put "Z is HS" into (r1). The space Z of 7.3 has it: an uncountable left-separated sequence of Z in V1, with its basic neighbourhoods, would stay one in W, but X is HS there. (Without it one can use ENS Proposition 3.1: a space without uncountable free sequences suffices.)

### E3. (D), "points can be added": the values 0 of a_p   (repaired)
If a_p(ξ,x)=0, the point x cannot be added. So the member of 𝓕_u must also avoid the countable sets {x : (ξ,x)∈dom a_p}. As ∩𝓕^ξ=∅ and 𝓕^ξ is countably complete, some member of 𝓕^ξ is disjoint from any given countable set. The same omission is in the proposition before ENS Corollary 3.13. It also gives the x^η_ξ∉[p]_ξ which the last part of (D) needs.

### E4. Stages in 7.2   (one sentence)
At a stage of cofinality w1, P(𝓘)*P(𝒵) must come before any iterand which adds reals: 7.3 needs that V1 and V[G_α] have the same countable sets of ordinals. P(𝒳) and R may come first.

### E5. 7.6, "An attempt which gives nothing"
"With b>aleph1 such sets exist in every space of this kind, also if it is countably compact" is not true for sets E_n in *small* neighbourhoods. If w_n→w∈V_ξ and E_n⊆O_n⊆V_ξ for almost all n, then V_ξ contains almost all E_n; by first countability or 7.1(b) this occurs in a countably compact space for every choice of O_n with O_n→w. The sentence is true at best for large neighbourhoods. Nothing depends on it. Delete it or say which neighbourhoods are meant.

### E6. 7.6, cell 6B
The text says that only (r3) is missing. That holds for 2B. In 6B s=aleph1 and cov(M)=aleph1, so (b) has no proof either, and with it (r2) and the last step of 7.3 are missing. (The convergence of y_{δ_l} in (C) also uses (r2).) Say: "in 6B (b), hence (r2), is missing as well". Also (r3) is used in the choice of the y_ζ, not only in (B), but only for the sake of (B).

### E7. Section 9, remark on pairs
"A counterexample to N is locally compact in all our examples, and then its one-point compactification is a counterexample to K" needs that the counterexample is HS. A perfectly normal countably compact space has countable spread (part 3, 4.1, step 1), which does not give HS. Add "and hereditarily separable"; it holds in the examples, which are Ostaszewski.

## 2. Verdicts
| Result | Verdict |
|---|---|
| 7.1 (a)-(d) | CORRECT |
| 7.2 | CORRECT (E4) |
| 7.3 | CORRECT |
| 7.4, Z is relevant | CORRECT AFTER REPAIR (E2) |
| 7.4, data 𝓕, y_ζ, thinning | CORRECT after E2 |
| 7.4 (A) | CORRECT after E2 |
| 7.4 (B) | CORRECT; the text changes with E1 |
| 7.4 (C), totally proper | CORRECT |
| 7.4 (C), aleph2-p.i.c. | **FALSE as written; CORRECT AFTER REPAIR (E1)** |
| 7.4 (D) | CORRECT AFTER REPAIR (E3) |
| 7.5, all six rows | **CORRECT AFTER REPAIR (E1-E4)**, given part 3, 4.1 and 4.2 |
| 7.6, 2B | accurate; the remark "as far as I remember" on cov(M) is right there, proof in section 4 |
| 7.6, 6B | inaccurate (E6) |
| 7.6, attempt with E_n | not supported (E5) |
| 7.6, reduction | CORRECT ("nonempty" to be added) |
| 8.1 | CORRECT |
| 8.2 | what it states is correct; the unproved step is proved in section 4; it gives no value |
| 8.3-8.5 | failure points accurate; no value claimed |
| 9, table | agrees with the values file in every row (section 5) |
| 9, pairs | E7 |

## 3. Reconstruction of 7.1-7.5, with the repairs

**7.1.** (a) πw(E)≤d(E)·sup πχ, and πχ≤t for compact spaces, so a countable π-base 𝒰. The dense sets "cl U⊆ a given earlier member" and "f_ξ has oscillation <1/n on U" are aleph1 many, and cov(M)>aleph1 is Martin's axiom for countable posets and aleph1 dense sets. The filter has ∩U=∩cl U={x}; by compactness it is a base at x. The argument applies to every nonempty closed subset of E and inside every open set. (b) C discrete, infinite, is open in cl(C), so C' is a closed G_δ there; character and pseudocharacter agree in compact spaces, so χ(z,cl C)=w. (c) Take cl(O_{k+1})⊆O_k and H∩∩O_k={z}; then ∩(cl O_k∩cl D_k)={z}, and compactness applies. (d) as written.

**7.2.** *Cozero sets.* Let g_ξ(x_ξ)=1, g_ξ=0 outside U_ξ, where U_ξ misses x_η for η>ξ. Map by (g_ξ) into [0,1]^{w1}. Use all sets {g_ξ>1/n}, n≥1, as the family (V_ξ), indexed again by w1. Then cl V⊆{g_ξ≥1/n}⊆L, and each V meets Y in a countable set. The image is compact and HS, and not HL.
*Reflection.* The base is that of the cube, so its index set w1 is in every M_α. For i<α, ξ<w1 the real x_i(ξ) is decided by conditions of G_α (names in M_α, aleph2-c.c.), so (x_i : i<α)∈V[G_α]. Every countable subset of α and every real of V[G_α] is in M_α and conversely (ENS, section 4, for α of cofinality w1 closed under their function F). "s converges to x", "O_k∩cl(D_k)⊆O" and so on mean the same in M_α, V[G_α] and W, as they speak about aleph1 fixed open sets. So an existence statement of W about points of X°, sequences and reals has its witness in M_α, so in V[G_α].

**7.3.** *𝓘 is a P-ideal:* for (C_n)∈V[G_α], so in M_α, a function which dominates ξ↦max(V_ξ∩C_n) exists in W by b>aleph1, so in M_α.
*Case [B]^w⊆𝓘:* B∩V_ξ is finite for each ξ, so B is discrete, in W as well. *Case [B]^w∩𝓘=∅:* the trees T_n are countable objects of V1, so they are in V[G_α] and M_α. (F_ξ)_ξ is definable from them, so r exists in M_α. For fixed ξ almost all n have c_n∉cl V_ξ and no exceptional node in T_n; then each step along r stays outside cl V_ξ, and the path is finite. So b_n∉V_ξ for almost all n. No point of B is taken infinitely often, so {b_n} is infinite and in 𝓘. Contradiction. So some cl V_ξ contains infinitely many c_n; in W a subsequence converges to a point of cl V_ξ∩X°, as X° is closed under limits of sequences; the pair is found in M_α. So the limit is in X_α∩L, and in Z.
Z is covered by the V_ξ, each of which contains only countably many points of the uncountable set B⊆Z. So Z is not compact.

**Relevance.** (r1) with E2. (r2) was shown. (r3): c∈∩cl_Z(D_n) is a limit of d_n∈D_n. D_n'=D_n∩V_ξ has decreasing closures since V_ξ is open. H=∩cl_X(D_n') is compact, and H∩V_ξ is open in H and contains c. 7.1(a) gives z∈H∩V_ξ of countable character in H, and 7.1(c) gives O_k⊆V_ξ. As O_k∩cl(D_k)⊆cl(D_k'), the sets O_k serve for D_k. z is a limit of points of Z and lies in L, so it is in Z after reflection. (O_k) may be taken from the base, so it is a countable sequence of ordinals. (r4): 7.1(d) needs only aleph1 basic sets and b>aleph1; reflect r.

**Data.** 𝓕 is countably complete: ∩F_n meets each member of 𝓕 by countable compactness, so it is in 𝓕 by maximality. *Thinning.* Let c:w1→w1 be continuous and increasing with y_{c(ν')}∉F_{c(ν)} for ν'<ν, and use F_{c(ν)}, y_{c(ν)} in place of F_ν, y_ν. For limit ν and any sequence γ_j→c(ν) property (r3) of y_{c(ν)} transfers from (β_k) to (γ_j): put O'_j=O_{k(j)}, β_{k(j)}≤γ_j, k(j)→∞. So one fixed ladder system may be used for all spaces, which (B) needs, since there one sequence (β_k) serves all ξ∈u.

**(A).** cl(A)⊇F_β for some β, and y_ζ∈F_β for ζ>β. So f(ζ) meets A for almost all ζ∈dom f, and some a∈A is in uncountably many f(ζ).

**(B).** As written, with β_p' of E1. By CH |𝒮^β|≤aleph1. If the claim fails for uncountably many ζ, the witnesses form a promise f; for q≤(a_p,Φ_p∪{(u,f)},β_p') in D the set {ζ : s⊆f(ζ)} is uncountable and s∈𝒮^β_{ζ_0}, contradiction for ζ≥ζ_0. The club is the set of limit ζ with sup E_β<ζ for β<ζ, E_β the exceptional set. Finally s_{k,ξ}⊆O^ξ_k∩F^ξ_{β_k}=O^ξ_k∩cl(D_k), and these sets converge to y^ξ_ζ.

**(C).** All data are in N_0∩N_1. h fixes countable ordinals and countable sets of them. So y^{h(ξ)}_{δ_l} is the same ordinal as y^ξ_{δ_l}, as a point of another space. *z is not banned:* E_ξ may be taken as F^ξ_β with β<δ, so it contains y^ξ_{δ_l} for δ_l>β, and it is closed.
(*) combines (r4) for countably many spaces: r is above each r_ξ, r_{h(ξ)} at almost all quadruples. r need not be in N_0, as only its single values are used. (*) must hold for *all* aleph1 basic sets O, since the sets f(ζ)_ξ with ζ≥δ need not come from N_0. This is what (r4) gives, and it is the point which replaces the closedness of ban(v,f) in ENS, which uses first countability.
*One l^\*:* for v⊆N_0 with v⊆u_n∪h(u_n) we have v⊆u_n, as h is the identity on N_0∩N_1; similarly for N_1. For uncountably many ζ∈dom f' the point z is in f(ζ), each ζ has a bound l(ζ)∈w, and one bound occurs uncountably often. All later steps have l_m≥l^\*, so all later points in the coordinates of v are in f(ζ)_ξ. The bookkeeping has to treat every triple (v,f,i) with (v,f)∈Φ_{p_i} or Φ_{h(p_i)}.
*Lower bound:* cl[a]_ξ⊆cl[p_n]_ξ∪cl(O), O∋z_ξ with cl(O)∉𝓕^ξ (regularity, and ∩𝓕^ξ=∅). a is a function, since common arguments are fixed by h. With E1 q extends each p_n∪h(p_n). So q is N_0- and N_1-generic and forces r∈G iff h(r)∈G. The same with h the identity gives total properness.

**(D).** With E3. *Z∈𝒵:* G is countably closed and V1[G] has no new countable sets, so each countable subset of the generic set A is in some [p]_ξ. The recursion gives a free sequence. *Z∉𝒵:* the dangerous set w contains Z, as 𝒵 is safe, and w≠{Z} by (A). As written; note that q∈G, q≤p, contains all x^η_ξ, η∈I_0, ξ∈v, outside [p]_ξ, so the promise (v,f|v) gives uncountably many ζ at once.

**7.5.** CS iteration of length w2 over CH of proper p.i.c. posets: CH below w2, aleph2-c.c., c=aleph2.
* *What is added.* P(𝓘) and P(𝒵) are totally proper: no reals, no countable sets of ordinals. For the lower bound of an N-generic sequence the reals of N[G] are those of N. So every preserved property of part 3, 4.2, which speaks of reals of N[G], holds trivially at these stages.
* *t=aleph1.* Power rows: 2^{aleph1}>c implies it. Q row 1: property (t) for the tower. Cell 5: s=aleph1 by (s). Plain rows: no new reals or w1-sequences in the collapse.
* *Q-sets.* Power rows: a set of size aleph1 has 2^{aleph1}>c subsets, so it is no Q-set. Plain rows: every set of aleph1 reals after the collapse is an old one with the same subsets and the same F_σ-codes, so it is no Q-set. Q rows: the new subsets of the fixed set Y which P(𝓘), P(𝒵) add are subsets in an intermediate model; there are aleph2 many in all (2^{aleph1}=aleph2, |P(𝒵)|≤2^{aleph1}), and the bookkeeping treats them. Nothing is asked of Y except its size.
* *b, cov(M)>aleph1:* Mathias or Hechler forcing, and Cohen reals, at cofinally many stages.
* *Plain rows, K.* In V[G][C] take the image X⊆[0,1]^{w1} of weight aleph1. The cube has the same points as in V[G], X=cl(D) for a countable D∈V[G], and w1-sequences are old. So X is compact, HS and not HL in V[G]. Correct.

**Test against known theorems and the rules.** K implies b>aleph1 and SH; both hold. K excludes a dense system of neighbourhoods on w1 and "guessing by escaping finite sets"; both follow from known hypotheses only with b=aleph1, diamond or a Souslin tree. The Franklin-Rajagopalan type space from t=aleph1 is not HS and not perfectly normal; van Douwen's space from b=c (first countable, countably compact, not compact) is not claimed to be perfectly normal; so neither contradicts K or N. s=aleph1 in cell 5 does not contradict 7.1(b): that speaks of HS spaces only, and uses cov(M)>aleph1 in place of s>aleph1. ENS itself is the case 2^{aleph0}<2^{aleph1}, so t=aleph1, with N and with K for first countable spaces.
No large fragment of MA is needed: only MA(countable) and b>aleph1 occur. A run of the rules of all files at the level `paper` closes all six new profiles without a contradiction.

## 4. Sections 7.6 and 8

**The remark on cov(M).** Let (P) be: for aleph1 closed nowhere dense sets N_α⊆2^w there is a sequence of nonempty open sets such that each N_α misses almost all of them. *cov(M)>aleph1 implies (P):* x∉∪N_α, take [x|l]. *(P) and b>aleph1 imply cov(M)>aleph1:* apply (P) to all sets {y : s⌢y∈N_α}, s∈2^{<w}, to get [σ_l]. Let g_α(s) be such that [s⌢σ_l]∩N_α=∅ for l≥g_α(s). Let g be above all g_α at almost all s, and put s_{n+1}=s_n⌢σ_{g(s_n)}. The limit is in no N_α. In 2B and 6B b>aleph1, so (P) fails there.

**"(a) fails as a general principle"** is not proved in the text, for HS spaces or otherwise. It should read "(a) has no proof". The count of points is right: a nonempty compact space without points of countable character has at least 2^{aleph1} points.

**The reduction.** X\P is open, and has an HL neighbourhood at each point. Points of it are G_δ in compact neighbourhoods, so it is first countable and locally compact, of countable spread, so HL by hypothesis. If P∩O≠∅ is HL, so is O=(O∩P)∪(O\P), so O∩P=∅. P=∅ gives X HL by compactness. Conversely a nonempty such space is not HL. The hypothesis holds in ENS's model and in the iterations of part 3, 4.2 for 2B and 6B if P(𝓘) is added.

**8.1.** All but countably many x_ξ are Cohen over a countable submodel containing q (a Luzin set meets each of its countably many meagre sets in a countable set). For a splitting node t and successors k let t_k be the next splitting node. The blocks decided between t and t_k lie in [k,max t_k), except the first, [last value of t,k). Thin such that the sets [k,max t_k) are disjoint. By genericity x_ξ is 1 on [k,max t_k) for infinitely many k, for all t at once, and not eventually 0. The thinned tree is superperfect and forces x_ξ∈m(f). m(f) is meagre for increasing f. Correct.

**8.2.** "Each closed null set is contained in a null set of V" is stated without proof. It is true in every extension in which the reals of V are not meagre, so in the Miller model if, as I recall without having checked a source, its iteration keeps the ground reals nonmeagre. Proof: let F=∩W_n, W_n clopen in V, and f(i)=W_n for the least n with measure <2^{-i}. Some g∈V has g(i)=f(i) for infinitely many i (Bartoszyński's description of nonmeagre sets), with all g(i) of measure <2^{-i}. So F⊆limsup g(i). The gap named by the author (one null set of V for uncountably many) is as stated.

**8.3-8.5.** No values are claimed. The remark on block splitting in 8.5 is right: families which split all block sequences have size at least max(b,s). Section 8 rightly says that these attempts are too short to count for the list.

## 5. The values file and the table
The entries of `values-perfect-normality.yaml` for 7.5 are `no-compact-s-space-` followed by `all-large-notree`, `tower-qset-notree`, `hechler-notree`, `hechler-qset-notree`, `mathias-cohen-notree-power`, `hechler-notree-power`. A script compared them with the cells and rows of `universe-combinations.yaml`: all fixed values agree, and N, K are what 7.5 gives (after repair). L is rightly left out. They may be marked `checked: true` **when E1-E4 are in the text**. The other entries citing part 4 (`full-*`) agree with their cells and rows, but their proofs (sections 1-5) were not read here. No entry is needed for sections 8 and 9. The work copy and `notes/forcing/universe-principles/` agree.

*Table of section 9.* The script listed, for each row with S, the triples (L,N,K) of all models of the files. Every triple of the table occurs, and no model has a triple which the table lacks, apart from weaker ones. The entries (-,-,-) in the power rows and in 2B, 4, 6B, 9 Q, 10, 11, 11P, 12, 12P rest on sections 1-5. In the row t>aleph1 the table omits that MA(aleph1) gives (+,+,+), which adds nothing. The sentence "(+,-) and (-,+) are not decided" for cells 1 and 5 agrees with the files.

## 6. Order of lemmas for Lean
Names exist now unless marked new.
1. *Interface first.* `ProperIteration/Pic.IsoPair` still has no clause "h is the identity on K₁∩K₂" (noted in check 5, F.3). P(𝓘), P(𝒳) and P(𝒵) all need it.
2. New, topology with a cardinal hypothesis: 7.1(a), from `CichonDiagram.lt_meagreCoveringNumber_of_countable_forcing` and the countable π-base of a separable, countably tight compact space; then (b), (c); (d) from the bounding number.
3. New: the reduction of ¬K to a subspace of [0,1]^{w1} (7.2, first part), and the lemma for the plain rows (`PowerCollapse`): a closed subset of the cube which is HS and not HL after the collapse is one before.
4. New: closed filters: maximal, countably complete, generated by a sequence of length w1; free sequence from a large set whose countable parts have closures outside the filter (ENS 3.1). This serves N (check 5, F.1) as well.
5. New: "relevant" (r1 with HS, r2-r4), and y_ζ for one ladder system. State it for a topology on w1 with a base indexed by w1, so that no space of a forcing extension is needed.
6. New: conditions, with β_p a countable partial function (E1), order, transitivity. Then (A); (D) "points can be added" (with E3); (B).
7. New: (C) once, for an isomorphism h; total properness is h=id. Isolate (*) and the choice of l^\* as a lemma without forcing: *countably many sequences of tuples of sets converging to points y_{δ_l}, and y_{δ_l}→z; then one r works for every O with finitely many exceptions.*
8. New: (D) in the extension; use `SouslinFree/Countable/ProperStep` for total properness.
9. New: P(𝓘) (ENS section 2), then 7.3, stated for M_α with the same countable sets as V[G_α].
10. The iterations of part 3, 4.2, with two more totally proper iterands; `*_of_totallyProper` as in check 5, F.5. First the power rows, then the collapse, then the Q rows.
P(𝒳) is the special case of P(𝒵) in which the points are first countable: (r3) and (r4) are then as in 7.1(c) and need countable compactness and b>aleph1. As ENS does not need b>aleph1 for P(𝒳), keep both if N is wanted in rows with b=aleph1. In the rows of 7.5 N can also be had from K for those counterexamples whose one-point compactification exists and is HS, but not for all, so P(𝒳) stays.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
