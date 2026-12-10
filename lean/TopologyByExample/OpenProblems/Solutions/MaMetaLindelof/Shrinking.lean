/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Order.Prod.Lex.Basic
public import TopologyByExample.OpenProblems.Definitions

/-!
# Compact shrinkings and σ-compact refinements in locally compact spaces

In a locally compact Hausdorff space, an open cover by sets with compact closures has a shrinking
by compact sets (`exists_compact_shrinking_of_compact_closure`); no point-finiteness is needed.
The proof orders the index set so that each index has only finitely many earlier indices whose
compact closure needs it, and then assigns each point to the first member containing it. As a
consequence, every open cover of a locally compact Hausdorff metalindelöf space has a
point-countable open refinement by σ-compact sets with compact closures
(`exists_pointCountable_sigmaCompact_refinement`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MaMetaLindelof

open Set Topology

universe u v

section Order

variable {S : Type v} (N : S → Finset S)

/-- The `n`-th iterate of `N` starting at `r`. -/
private def iterN (r : S) : ℕ → Set S
  | 0 => {r}
  | n + 1 => ⋃ s ∈ iterN r n, (N s : Set S)

/-- The set of indices reachable from `r` by iterating `N`. -/
private def reachN (r : S) : Set S := ⋃ n, iterN N r n

private lemma reachN_countable (r : S) : (reachN N r).Countable := by
  refine countable_iUnion fun n => ?_
  induction n with
  | zero => exact countable_singleton r
  | succ n ih => exact ih.biUnion fun s _ => (N s).countable_toSet

private lemma self_mem_reachN (r : S) : r ∈ reachN N r :=
  mem_iUnion.2 ⟨0, rfl⟩

private lemma mem_reachN_of_mem {r s t : S} (hs : s ∈ reachN N r) (ht : t ∈ N s) :
    t ∈ reachN N r := by
  obtain ⟨n, hn⟩ := mem_iUnion.1 hs
  exact mem_iUnion.2 ⟨n + 1, mem_biUnion hn ht⟩

/-- Any finitely branching relation on a type admits a well-founded linear order in which every
element has only finitely many predecessors pointing to it. -/
private lemma exists_order (N : S → Finset S) :
    ∃ lt : S → S → Prop, WellFounded lt ∧ (∀ s t, s ≠ t → lt s t ∨ lt t s) ∧
      ∀ t, {s | lt s t ∧ t ∈ N s}.Finite := by
  classical
  let e : S ↪ Cardinal.{v} := embeddingToCardinal
  have wf : WellFounded (fun a b : S => e a < e b) := InvImage.wf e wellFounded_lt
  let ρ : S → S := fun s => wf.min {r | s ∈ reachN N r} ⟨s, self_mem_reachN N s⟩
  have hρ : ∀ s, s ∈ reachN N (ρ s) := fun s =>
    wf.min_mem {r | s ∈ reachN N r} ⟨s, self_mem_reachN N s⟩
  have hρle : ∀ s t, t ∈ N s → e (ρ t) ≤ e (ρ s) := fun s t ht =>
    not_lt.1 (wf.not_lt_min {r | t ∈ reachN N r} (mem_reachN_of_mem N (hρ s) ht))
  have hc : ∀ r, ∃ f : S → ℕ, InjOn f (reachN N r) := fun r =>
    countable_iff_exists_injOn.1 (reachN_countable N r)
  choose code hcode using hc
  let key : S → Cardinal.{v} ×ₗ ℕ := fun s => toLex (e (ρ s), code (ρ s) s)
  have hkey : Function.Injective key := by
    intro s t h
    simp only [key, toLex_inj, Prod.mk.injEq] at h
    have h1 : ρ s = ρ t := e.injective h.1
    have h2 := h.2
    rw [h1] at h2
    exact hcode (ρ t) (h1 ▸ hρ s) (hρ t) h2
  refine ⟨fun s t => key s < key t, InvImage.wf key wellFounded_lt, fun s t hst => ?_, fun t => ?_⟩
  · rcases lt_trichotomy (key s) (key t) with h | h | h
    · exact Or.inl h
    · exact absurd (hkey h) hst
    · exact Or.inr h
  · refine Set.Finite.subset (s := {s ∈ reachN N (ρ t) | code (ρ t) s < code (ρ t) t}) ?_ ?_
    · refine Set.Finite.of_finite_image ((Set.finite_lt_nat (code (ρ t) t)).subset ?_)
        ((hcode (ρ t)).mono fun x hx => hx.1)
      rintro _ ⟨x, hx, rfl⟩
      exact hx.2
    · rintro s ⟨hlt, hts⟩
      have hle := hρle s t hts
      simp only [key, Prod.Lex.toLex_lt_toLex] at hlt
      rcases hlt with h | ⟨h, h'⟩
      · exact absurd h (not_lt.2 hle)
      · have h1 : ρ s = ρ t := e.injective h
        rw [h1] at h'
        exact ⟨h1 ▸ hρ s, h'⟩

end Order

/-- Closed (compact) shrinking of an open cover by sets with compact closures. -/
theorem exists_compact_shrinking_of_compact_closure {X : Type u} [TopologicalSpace X]
    [T2Space X] [LocallyCompactSpace X] {S : Type v} (V : S → Set X)
    (hVo : ∀ s, IsOpen (V s)) (hVc : ∀ s, IsCompact (closure (V s)))
    (hcov : ⋃ s, V s = univ) :
    ∃ F : S → Set X, (∀ s, IsCompact (F s)) ∧ (∀ s, F s ⊆ V s) ∧ ⋃ s, F s = univ := by
  classical
  have hN : ∀ s, ∃ n : Finset S, closure (V s) ⊆ ⋃ t ∈ n, V t := fun s =>
    (hVc s).elim_finite_subcover V hVo (by rw [hcov]; exact subset_univ _)
  choose N hN using hN
  obtain ⟨lt, wf, htri, hfin⟩ := exists_order N
  obtain ⟨B, hB⟩ : ∃ B : S → Set X, B = fun s => ⋃ t, ⋃ (_ : lt t s), V t := ⟨_, rfl⟩
  have hBo : ∀ s, IsOpen (B s) := fun s => by
    subst hB; exact isOpen_iUnion fun t => isOpen_iUnion fun _ => hVo t
  have hBmem : ∀ s x, x ∈ B s ↔ ∃ t, lt t s ∧ x ∈ V t := fun s x => by
    subst hB; simp
  -- `E s` is the closure of the part of `V s` not covered by earlier members.
  have hEcl : ∀ s, closure (V s \ B s) ⊆ closure (V s) ∩ (B s)ᶜ := fun s =>
    closure_minimal (fun x hx => ⟨subset_closure hx.1, hx.2⟩)
      (isClosed_closure.inter (hBo s).isClosed_compl)
  have hKc : ∀ s, IsCompact (closure (V s) ∩ (V s ∪ B s)ᶜ) := fun s =>
    (hVc s).inter_right ((hVo s).union (hBo s)).isClosed_compl
  let M : S → Finset S := fun s => (N s).filter (fun t => lt s t)
  have hKM : ∀ s, closure (V s) ∩ (V s ∪ B s)ᶜ ⊆ ⋃ t ∈ M s, V t := by
    intro s x hx
    obtain ⟨t, ht, hxt⟩ : ∃ t ∈ N s, x ∈ V t := by simpa using hN s hx.1
    have hts : t ≠ s := by rintro rfl; exact hx.2 (Or.inl hxt)
    have hnlt : ¬ lt t s := fun h => hx.2 (Or.inr ((hBmem s x).2 ⟨t, h, hxt⟩))
    have hst : lt s t := (htri s t hts.symm).resolve_right hnlt
    exact mem_iUnion₂.2 ⟨t, Finset.mem_filter.2 ⟨ht, hst⟩, hxt⟩
  have hO : ∀ s, ∃ O, IsOpen O ∧ closure (V s) ∩ (V s ∪ B s)ᶜ ⊆ O ∧
      closure O ⊆ ⋃ t ∈ M s, V t ∧ IsCompact (closure O) := fun s =>
    exists_open_between_and_isCompact_closure (hKc s) (isOpen_biUnion fun t _ => hVo t) (hKM s)
  choose O hOo hKO hOM hOc using hO
  have hQ : ∀ s, ∃ Q : S → Set X, (∀ t, IsCompact (Q t)) ∧ (∀ t, Q t ⊆ V t) ∧
      closure (V s \ B s) ∩ closure (O s) = ⋃ t ∈ M s, Q t := fun s =>
    ((hOc s).inter_left isClosed_closure).finite_compact_cover (M s) V (fun t _ => hVo t)
      (inter_subset_right.trans (hOM s))
  choose Q hQc hQV hQeq using hQ
  refine ⟨fun t => (closure (V t \ B t) \ O t) ∪ ⋃ s ∈ {s | lt s t ∧ t ∈ N s}, Q s t,
    fun t => ?_, fun t => ?_, ?_⟩
  · refine IsCompact.union ?_ ((hfin t).isCompact_biUnion fun s _ => hQc s t)
    exact (hVc t).of_isClosed_subset (isClosed_closure.sdiff (hOo t))
      (sdiff_subset.trans ((hEcl t).trans inter_subset_left))
  · refine union_subset ?_ (iUnion₂_subset fun s _ => hQV s t)
    rintro x ⟨hxE, hxO⟩
    by_contra hxV
    exact hxO (hKO t ⟨((hEcl t) hxE).1, fun h => h.elim hxV ((hEcl t) hxE).2⟩)
  · refine eq_univ_of_forall fun x => ?_
    have hne : {s | x ∈ V s}.Nonempty := by
      have hx : x ∈ ⋃ s, V s := hcov ▸ mem_univ x
      exact mem_iUnion.1 hx
    have hxs : x ∈ V (wf.min _ hne) := wf.min_mem _ hne
    have hxB : x ∉ B (wf.min _ hne) := fun h => by
      obtain ⟨t, hts, hxt⟩ := (hBmem _ x).1 h
      exact wf.not_lt_min _ hxt hts
    have hxE : x ∈ closure (V (wf.min _ hne) \ B (wf.min _ hne)) := subset_closure ⟨hxs, hxB⟩
    by_cases hxO : x ∈ O (wf.min _ hne)
    · have hx : x ∈ ⋃ t ∈ M (wf.min _ hne), Q (wf.min _ hne) t :=
        hQeq _ ▸ ⟨hxE, subset_closure hxO⟩
      obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hx
      obtain ⟨htN, hst⟩ := Finset.mem_filter.1 ht
      exact mem_iUnion.2 ⟨t, Or.inr (mem_iUnion₂.2 ⟨_, ⟨hst, htN⟩, hxt⟩)⟩
    · exact mem_iUnion.2 ⟨_, Or.inl ⟨hxE, hxO⟩⟩

/-- A compact subset of an open set in a locally compact Hausdorff space lies in an open
σ-compact set inside the open set. -/
lemma exists_isOpen_isSigmaCompact_between {X : Type u} [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] {F V : Set X} (hF : IsCompact F) (hV : IsOpen V) (hFV : F ⊆ V) :
    ∃ W, IsOpen W ∧ IsSigmaCompact W ∧ F ⊆ W ∧ W ⊆ V := by
  obtain ⟨f, hf1, hf0, hfc, -⟩ := exists_continuous_one_zero_of_isCompact hF hV.isClosed_compl
    (disjoint_compl_right_iff_subset.2 hFV)
  refine ⟨{x | 0 < f x}, isOpen_lt continuous_const f.continuous, ?_, fun x hx => ?_,
    fun x hx => ?_⟩
  · refine ⟨fun n => {x | 1 / ((n : ℝ) + 1) ≤ f x}, fun n => ?_, ?_⟩
    · refine hfc.of_isClosed_subset (isClosed_le continuous_const f.continuous) fun x hx => ?_
      refine subset_tsupport f (ne_of_gt (lt_of_lt_of_le ?_ hx))
      positivity
    · ext x
      simp only [mem_iUnion, mem_ofPred_eq]
      refine ⟨fun ⟨n, hn⟩ => lt_of_lt_of_le (by positivity) hn, fun hx => ?_⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx
      exact ⟨n, hn.le⟩
  · simp [hf1 hx]
  · by_contra hxV
    have : f x = 0 := hf0 hxV
    simp [this] at hx

/-- In a locally compact Hausdorff metalindelöf space, every open cover has a point-countable
open refinement by σ-compact sets with compact closures. -/
theorem exists_pointCountable_sigmaCompact_refinement {X : Type u} [TopologicalSpace X]
    [T2Space X] [LocallyCompactSpace X] (hml : TopologyByExample.OpenProblems.IsMetaLindelof X)
    (𝒰 : Set (Set X)) (hUo : ∀ U ∈ 𝒰, IsOpen U) (hcov : ⋃₀ 𝒰 = univ) :
    ∃ (ι : Type u) (W : ι → Set X), (∀ i, IsOpen (W i)) ∧ (∀ i, IsSigmaCompact (W i)) ∧
      (∀ i, IsCompact (closure (W i))) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
      (∀ x, {i | x ∈ W i}.Countable) ∧ ⋃ i, W i = univ := by
  let 𝒢 : Set (Set X) := {G | IsOpen G ∧ IsCompact (closure G) ∧ ∃ U ∈ 𝒰, G ⊆ U}
  have h𝒢 : ⋃₀ 𝒢 = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (hcov ▸ mem_univ x)
    obtain ⟨G, hGo, hxG, hGU, hGc⟩ := exists_open_between_and_isCompact_closure
      isCompact_singleton (hUo U hU) (singleton_subset_iff.2 hxU)
    exact mem_sUnion.2 ⟨G, ⟨hGo, hGc, U, hU, subset_closure.trans hGU⟩, hxG rfl⟩
  obtain ⟨ι, V, hpc, hV, hVcov⟩ := hml 𝒢 (fun G hG => hG.1) h𝒢
  have hVc : ∀ i, IsCompact (closure (V i)) := fun i => by
    obtain ⟨G, hG, hVG⟩ := (hV i).2
    exact hG.2.1.of_isClosed_subset isClosed_closure (closure_mono hVG)
  obtain ⟨F, hFc, hFV, hFcov⟩ :=
    exists_compact_shrinking_of_compact_closure V (fun i => (hV i).1) hVc hVcov
  have hW : ∀ i, ∃ W, IsOpen W ∧ IsSigmaCompact W ∧ F i ⊆ W ∧ W ⊆ V i := fun i =>
    exists_isOpen_isSigmaCompact_between (hFc i) (hV i).1 (hFV i)
  choose W hWo hWs hFW hWV using hW
  refine ⟨ι, W, hWo, hWs, fun i => (hVc i).of_isClosed_subset isClosed_closure
    (closure_mono (hWV i)), fun i => ?_, fun x => (hpc x).mono fun i hi => hWV i hi, ?_⟩
  · obtain ⟨G, hG, hVG⟩ := (hV i).2
    obtain ⟨U, hU, hGU⟩ := hG.2.2
    exact ⟨U, hU, (hWV i).trans (hVG.trans hGU)⟩
  · exact eq_univ_of_subset (iUnion_mono hFW) hFcov

end TopologyByExample.MaMetaLindelof
