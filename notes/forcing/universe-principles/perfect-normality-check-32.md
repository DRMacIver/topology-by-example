# Referee report on `perfect-normality-23.md`, section 6 (cells 1 and 5, plain, no Souslin tree)

Reader independent of the author. Read: section 6 in full; of part 16 the statements 1.3, 1.4, 3.4 and sections 4, 5, whose proofs have a reader (`perfect-normality-check-22.md`). Work started 05:42 UTC, 23 December 2026. Nothing compiled. MEMORY = not looked up.

## 0. Errors first
1. **6.2 is WRONG: Hechler forcing does not have (G).** Exact step: "So s∈Q^ is Δ^1_1 in Q". s∉Q^ says "some f has no t∈Q extending (s,f)". This is Σ^1_1, and s∈Q^ is Π^1_1 only.
   *Counterexample to the step.* For a tree T⊆w^{<w} let Q_T = {t : no node of T of length |t| is pointwise <= t}; T↦Q_T is Borel.
   If T has a branch b, take f(t)=b(|t|): each t extending (∅,f) is pointwise >= b| |t|, so it is not in Q_T, and ∅∉Q_T^.
   If T has no branch, let f be given and g an infinite path obeying f. The nodes of T below g form a finitely branching tree without branch, so a finite one (König). So some g|k is in Q_T, and ∅∈Q_T^.
   Hence {T : ∅∈Q_T^} is the set of well-founded trees, which is not Borel.
   *Counterexample to (G).* Let d be the generic real and Ḃ = {T : for all k, T has a node of length k pointwise <= d|k}, a closed set. By the same two arguments (∅,0) forces T∉Ḃ iff T is well-founded.
   *This is not special to 𝔻.* No poset P which adds a real dominating W has (G): p forces "T has a branch which is <=\* d" iff T has a branch in W. The manuscript says this itself in 6.8 ("a later dominating real makes the trace of an old analytic set F_σ").
2. **So 6.6 is NOT PROVED.** 6.4 and 6.5 need (G) at the stages 𝔻, and these are what gives b = aleph2. I have no counterexample to the statement of 6.6. *5 plain S with ~L stays without a proof.*
3. **What falls with 6.6:** "5 settled" in the heading and in 6.10; "by 6.6 only s>aleph1 is missing" (6.7); the first sentence of 6.9; and the paragraph on WB in 6.9, which applies (G).

| Item | Verdict |
|---|---|
| 6.2, 𝔻 | WRONG |
| 6.2, countable posets | CORRECT |
| 6.3 | CORRECT |
| 6.4 | CORRECT as an implication |
| 6.5 | CORRECT as an implication; it never applies to an iteration with cofinal dominating reals |
| 6.6, (PN), so ~L; SH; c, 2^{aleph1}, b, cov(M), s | CORRECT, relative to part 16 as read in check 22 |
| 6.6, no uncountable Q-set | NOT PROVED |
| 6.7 to 6.9 | read, not judged, except for the remarks above |

No entry was made in `values-perfect-normality.yaml`, and none there cites 6.6.

## 1. 6.3
*ρ is a projection.* If a node y has only countably many nodes of E above it, so has a minimal such node; these minimal nodes form a countable antichain, which lies in N, and so do the countably many nodes of E above each of them. So for y∈E\N uncountably many nodes of E lie above y|δ, and all of them outside N have the same π.
New nodes z for different pairs (π,n): if two of them are comparable they have the same π, so different values. A new z and a node y∈dom p\N which are comparable have π_z=π_y, and p(y)=n would put (π,n) into ρ(p). A new z and w∈dom q below it: excluded by the promise. So the union with p∪q is a condition, and its image is below (q,Φ).
By ccc a maximal antichain which belongs to N is contained in N, so Ḃ is an R-name, R countable. *Case A:* S adds no reals; for a level δ which decides the code, {x : s⊩x∈Ḃ} is the intersection of countably many Borel sets.

## 2. 6.4 and 6.5
*Cofinality w.* The ranks are bounded in W by ccc. The induction is on the rank, for all m at once: Y_l is a countable intersection of sets known to be Borel in V_l; a condition q which forces ¬φ(x) has its support below some β_l, and then q⊩x∈Y_l; (G) for P_{β_m,β_l} and a countable union finish. *Successor:* (G) of the iterand in V[G] gives a name of a Borel set, to which (G) for P applies. *6.5:* p, Ḟ are over V_α by ccc and the bound on supports; B∩X is uncountable and contained in A because A∈V_α.

## 3. What can be saved, and the exact gap
*One step (PROVED here).* Replace "Borel" by "Δ^1_2 with a proof": pairs of a Σ^1_2 formula and a Π^1_2 formula with a real parameter which are equivalent in all forcing extensions.
 * For 𝔻 (a Suslin ccc poset): p⊩φ(x,ċ) iff some (equivalently every) countable transitive model M which contains x, p, ċ and satisfies enough of ZFC has M⊨"p⊩φ(x,ċ)"; a filter generic over W is generic over M, as "maximal antichain" is absolute for 𝔻.
 * For Sp(E): use 6.3 and Shoenfield's theorem for the countable R. For S: a countable intersection over a level.

Under CH there are aleph1 such sets, so A in 6.5 can be chosen against all of them. This settles finite iterations.
*Gap: limits of cofinality w.* 6.4 is an induction on the rank of a name of a Borel set. Beyond a limit the successor steps now give names of Δ^1_2 sets, and these have no rank. For them the limit step has no proof.
*Other way tried:* replace the iteration below p by a countable one, as in 6.8 (e). The stages 𝔻 make no difficulty, since a real which is Hechler over a larger model is Hechler over a smaller one. At a stage Sp(E_β) the poset R_β needs the set of the π_y, and its name uses conditions of earlier stages outside the countable model. A choice of larger models going down the stages does not end. This is the unproved Lemma of 6.8 (e).
*Without 𝔻* (Cohen forcing and Kill(S) only) 6.3 to 6.5 are sound and give cell 8, plain S, with ~L. That value is recorded already (`realised_noSouslin_cohen`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
