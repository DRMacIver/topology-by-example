# Referee report on perfect-normality-14.md, section 1: posets which keep every compact L-space

Labels: PROVED HERE, LEAN (rule with a Lean theorem, not rebuilt), MEMORY (published, not read here), SEARCH (seen only in a search summary, paper not opened). (FC) is the finite character property of the manuscript. HL: hereditarily Lindelöf. L: every perfectly normal compact Hausdorff space is separable.

## 0. Errors first

1. **No row of the table gets a new value from (B).** An infinite finite-support iteration adds Cohen reals, hence a Souslin tree, and the later (FC) posets keep it. So these models have ~O, and `~O => ~L` is already a LEAN rule. This agrees with the manuscript's own section 0.
2. **1.1 assumes too much about the space.** A compact L-space need not have weight aleph_1 or be zero-dimensional. Repair in 2.1.
3. **1.1, non-separability in the extension** needs an argument. Repair in 2.1.
4. **1.5, the bookkeeping** must catch posets which have precaliber aleph_1 in the final model. The manuscript's argument serves sigma-centred posets only. Repair in 2.3.
5. **Mathias forcing: one step only.** Nothing follows for countable-support iterations of it.

**No step is false. The headline is CORRECT AFTER REPAIR. No contradiction with published facts was found.**

## 1. Verdicts

| Step | Verdict |
|---|---|
| 1.1 finite character of "K is a compact L-space" | CORRECT AFTER REPAIR (2.1) |
| 1.2 precaliber aleph_1 implies (FC): Cohen, Hechler, Mathias-Prikry, Laver-Prikry | CORRECT |
| 1.2 sigma-closed posets; two-step iterations | CORRECT |
| 1.3 Mathias forcing, one step | CORRECT |
| 1.4 finite supports, all cofinalities | CORRECT (2.2) |
| 1.5 MA for posets of precaliber aleph_1 with a compact L-space | CORRECT AFTER REPAIR (2.3) |

## 2. The steps

**2.1 Finite character.** Let K be a compact L-space. It has a left-separated sequence of points x_ξ (ξ < ω1) in a non-separable subspace. Choose aleph_1 continuous functions into [0,1] that separate each x_ξ from the closure of the earlier points. They map K onto a compact HL space of weight at most aleph_1 which is still not separable. So let K ⊆ [0,1]^{ω1}.

A compact space is HL if and only if there is no uncountable right-separated sequence. By compactness and thinning out, a failure is witnessed by rational boxes C_ξ (closed, finitely many coordinates) inside open rational boxes U_ξ, with K ∩ C_ξ not covered by finitely many earlier U_η. "K ∩ C is not covered by U_1, ..., U_n" is absolute, for K interpreted in the extension as the closure of the old K, or by its traces on finitely many coordinates. So the failure is an uncountable set H of pairs, each finite part of which has a ground model property R. (FC) gives such an uncountable set in the ground model, a contradiction. So K stays HL.

*Non-separability.* Let F_ξ be the closure of {x_η : η < ξ}; the open box separating x_ξ from F_ξ is kept, so the F_ξ increase strictly in the extension. A compact HL space is first countable. So each point of the closure K' of all x_ξ is the limit of countably many x_η, and lies in some F_ξ, since ω1 is preserved. A countable subset of K' therefore lies in one F_ξ ≠ K'. So K' is a compact, perfectly normal, non-separable space. ∎

**2.2 Precaliber, sigma-closed, limits.** If P has precaliber aleph_1 and forces an uncountable H, choose p_ξ forcing distinct elements h_ξ into H. For uncountably many ξ the p_ξ are centred, and any finite set of these h_ξ is forced into H by one condition. For sigma-closed P decide elements along a decreasing sequence of length ω1, with lower bounds at limits. Two steps: apply (FC) twice. Hechler, Mathias-Prikry and Laver-Prikry forcing are sigma-centred, because finitely many conditions with the same stem have a common extension; Cohen forcing is countable. Mathias forcing is P(ω)/fin followed by Mathias-Prikry forcing for the generic Ramsey ultrafilter: sigma-closed, then sigma-centred.

Finite-support limits of length λ. For cofinality ω, uncountably many witnesses have their conditions in one earlier stage. For cofinality ω1 and more, form a Δ-system of the supports; its root is bounded by some α < λ. In V[G_α] uncountably many of the conditions have their root part in the generic filter (ccc). The tails have disjoint supports, so any finitely many are compatible, and (FC) for stage α finishes the proof. ∎

**2.3 The Martin axiom.** Start with CH and κ^{<κ} = κ, κ regular and above aleph_1. A compact L-space exists by CH (rule `BN => ~L`, LEAN). Iterate with finite supports, length κ, posets of size below κ with precaliber aleph_1. The union satisfies c = κ.

*Reduction to small posets.* Let Q have precaliber aleph_1 in V[G], and let fewer than κ dense sets be given. Take Q_0 elementary in Q, of size below κ, closed under witnesses for the dense sets and for compatibility of finite sets. An uncountable subset of Q_0 has an uncountable subset centred in Q, hence in Q_0. So Q_0 has precaliber aleph_1.

*Reflection.* Let Q_0 ∈ V[G_α]. The tail is a finite-support iteration of posets of precaliber aleph_1, hence has (FC) over V[G_α]. Let A ∈ V[G_α] be an uncountable subset of Q_0. In V[G] it has an uncountable centred subset H. By (FC) there is an uncountable H' ∈ V[G_α], each finite part of which is forced into H by some condition; so each finite part has a lower bound, and H' ⊆ A is centred. So Q_0 has precaliber aleph_1 already in V[G_α], and the usual bookkeeping catches it. By 2.1 and 2.2 the compact L-space survives. ∎

## 3. Published facts: is there a contradiction?

- *MA(sigma-centred), MA(precaliber aleph_1).* Consistent with a Souslin tree (Kunen and Tall, MEMORY); posets of precaliber aleph_1 keep Souslin trees. A compact Souslin line is a compact L-space (SEARCH: Kunen, "Aronszajn compacta"). So the headline is a weaker form of a classical fact, and no contradiction is possible there. The content of section 1 is that *every* compact L-space is kept.
- *MA(aleph_1)* excludes compact L-spaces (Szentmiklóssy, MEMORY; rule `Co => L`). The ccc poset used for this cannot have precaliber aleph_1 in the presence of such a space. This fits the theorem that MA(aleph_1) holds if and only if every ccc poset has precaliber aleph_1 (Todorcevic and Velickovic, MEMORY; the reduction for `Co` in the property table).
- *MA(measure algebras)* removes compact L-spaces which carry a measure of uncountable type (Kunen and van Mill, Fremlin; MEMORY). It does not follow from the manuscript's axiom, and random forcing need not have precaliber aleph_1 (it fails when cov(N) = aleph_1). The manuscript does not list random forcing in section 1. No conflict.
- *Hechler forcing.* A dominating real destroys spaces built from an unbounded family of size aleph_1 when they are *not* compact L-spaces, for instance countably compact non-compact ones (rule `C => N`). I found no statement in the literature that Hechler forcing destroys a compact L-space. Two web searches gave no source on this question in either direction. That is weak evidence only; the proof in section 2 does not depend on it.

## 4. Rows with ~L by (B) alone

Computed with `tools/universe_rows.py` at level `checked`: 101 rows, 50 with ~O and 51 with O.

- **Rows with ~O (50): ~L is forced by the LEAN rule in all of them.** Section 1 gives a second proof where the row has a model by finite supports of precaliber aleph_1 posets over CH. For t > aleph_1 there is exactly one such row: `~BN, ~X, ~D, C, Hu, Me, R, M, ~E, ~Z, ~Co, ~O, ~Pa`.
- **Rows with O (51): none.** Finite-support iterations of infinite length of nontrivial posets give ~O. Sigma-closed posets and one Mathias step over CH leave CH true, where ~L is known. A single step over a model with O and not CH keeps ~L only if the ground model had it, and I know no such step which reaches a row whose value was missing. This last sentence is a report of what I tried, not a proof of impossibility.

So the answer to the question is: by (B) alone, no exact row receives a value of L that was not forced already.

## 5. Entry

Written to `values-perfect-normality.yaml` with `checked: true`: `precaliber-martin-compact-l-space`, values `~BN, C, TC, ~Co, ~O, ~L`. TC (t = c) because the model satisfies MA(sigma-centred) and c = κ (Bell, MEMORY; the note at `TC` in the table). It records the model; it settles no new cell. No conflict with the rules at level `paper`.

## 6. Log

Times from `date`, 23 December 2026, UTC. Start 03:39 (together with `axioms-check-17.md`); rows computed 03:45; this file written 03:50. Two web searches and one abstract page; no paper was opened.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
