/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
public import TopologyByExample.Theorems.Consolidated.MaMetaLindelof

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.MaMetaLindelof`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: MaMetaLindelof/Shrinking.lean
section _Consolidated_001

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
    subst hB; simp only [mem_iUnion, exists_prop]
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
  · simp only [mem_ofPred_eq, hf1 hx, Pi.one_apply, zero_lt_one]
  · by_contra hxV
    have : f x = 0 := hf0 hxV
    simp only [mem_ofPred_eq, this, lt_self_iff_false] at hx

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

end
end _Consolidated_001

-- Source: MaMetaLindelof/Core.lean
section _Consolidated_002

/-!
# The separation construction of Gruenhage and Koszmider

This file contains the topological core of the Gruenhage–Koszmider argument.

* `SepProp κ X`: the combinatorial separation property for families indexed by a stationary
  subset of `κ`, supplied by Martin's Axiom for `κ = ℵ₁` and by a ZFC colouring for `κ > ℵ₁`.
* `core_construction`: from a closed discrete family of points `x t` with `x t` in the closure of
  `Z t` but not in `Z t`, a discrete family of compact sets `H t`, compact neighbourhoods `B t` and
  countable sets `Y t ⊆ Z t` converging to `H t`.
* `final_normality`: normality turns a separated subfamily into points `y t ∈ Y t` with no
  accumulation point.
* `card_closedDiscrete_frontier_lt`: in a normal locally compact metalindelöf space with
  `SepProp κ`, a closed discrete subset of the frontier of a union of fewer than `κ` compact sets
  has fewer than `κ` points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MaMetaLindelof

open Set Filter Topology Cardinal Ordinal Order Function TopologyByExample.OpenProblems

universe u v

/-- The separation property `SepProp κ X`: for every stationary `T ⊆ κ`, every family of compact,
point-countable sets `B α` and countable sets `Y α` (`α ∈ T`) such that `Y α` is not covered, up to
a finite set, by finitely many `B β` with `β ≠ α`, there is a stationary `A ⊆ T` such that each
`Y α` (`α ∈ A`) has infinitely many points outside all `B β` with `β ∈ A`, `β ≠ α`. -/
def SepProp (κ : Cardinal.{u}) (X : Type v) [TopologicalSpace X] : Prop :=
  ∀ T : Set κ.ord.ToType, IsStationary T → ∀ B Y : κ.ord.ToType → Set X,
    (∀ α ∈ T, IsCompact (B α)) → (∀ x : X, {α | α ∈ T ∧ x ∈ B α}.Countable) →
    (∀ α ∈ T, (Y α).Countable) →
    (∀ α ∈ T, ∀ F : Finset κ.ord.ToType, (∀ β ∈ F, β ∈ T ∧ β ≠ α) →
      (Y α \ ⋃ β ∈ F, B β).Infinite) →
    ∃ A ⊆ T, IsStationary A ∧ ∀ α ∈ A, (Y α \ ⋃ β ∈ {β | β ∈ A ∧ β ≠ α}, B β).Infinite

section Helpers

variable {X : Type u} [TopologicalSpace X]

/-- A compact set around a point inside an open set, whose removal keeps `σ`-compact sets
`σ`-compact. -/
theorem exists_compact_remove_sigmaCompact [T2Space X] [LocallyCompactSpace X] {U : Set X}
    (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ K : Set X, IsCompact K ∧ x ∈ K ∧ K ⊆ U ∧
      ∀ W : Set X, IsSigmaCompact W → IsSigmaCompact (W \ K) := by
  obtain ⟨f, hf1, hf0, hfc, hfr⟩ := exists_continuous_one_zero_of_isCompact
    (isCompact_singleton (x := x)) hU.isClosed_compl (disjoint_compl_right_iff_subset.2
      (singleton_subset_iff.2 hx))
  refine ⟨{y | f y = 1}, ?_, hf1 (mem_singleton x), ?_, ?_⟩
  · refine hfc.isCompact.of_isClosed_subset (isClosed_eq f.continuous continuous_const) ?_
    intro y hy
    exact subset_tsupport f (by simp [show f y = 1 from hy])
  · intro y hy
    by_contra hyU
    have h0 : f y = 0 := hf0 hyU
    have h1 : f y = 1 := hy
    simp only [h0, zero_ne_one] at h1
  · intro W hW
    obtain ⟨L, hLc, hLW⟩ := hW
    have hEq : W \ {y | f y = 1} =
        ⋃ p : ℕ × ℕ, L p.1 ∩ {y | f y ≤ 1 - 1 / ((p.2 : ℝ) + 1)} := by
      rw [← hLW]
      ext y
      simp only [Set.mem_sdiff, mem_iUnion, mem_ofPred_eq, mem_inter_iff, Prod.exists]
      constructor
      · rintro ⟨⟨m, hym⟩, hy1⟩
        have hlt : f y < 1 := lt_of_le_of_ne (hfr y).2 hy1
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
        exact ⟨m, n, hym, by linarith⟩
      · rintro ⟨m, n, hym, hyn⟩
        refine ⟨⟨m, hym⟩, fun h ↦ ?_⟩
        rw [show f y = 1 from h] at hyn
        have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        linarith
    rw [hEq]
    exact isSigmaCompact_iUnion_of_isCompact _ fun p ↦ (hLc p.1).inter_right
      (isClosed_le f.continuous continuous_const)

end Helpers

section Construction

variable {X : Type u} [TopologicalSpace X]

/-- A point of a discrete subset has an open neighbourhood meeting the subset only in it. -/
theorem exists_isOpen_inter_eq_singleton {D : Set X} [DiscreteTopology D] {d : X} (hd : d ∈ D) :
    ∃ W : Set X, IsOpen W ∧ W ∩ D = {d} := by
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hd⟩} : Set D))
  refine ⟨W, hWo, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hyW, hyD⟩
    have : (⟨y, hyD⟩ : D) ∈ Subtype.val ⁻¹' W := hyW
    rw [hWeq, mem_singleton_iff] at this
    exact congrArg Subtype.val this
  · rintro rfl
    have : (⟨y, hd⟩ : D) ∈ Subtype.val ⁻¹' W := by rw [hWeq]; rfl
    exact ⟨this, hd⟩

/-- A family of sets in which every point has a neighbourhood meeting at most one member is
locally finite. -/
theorem locallyFinite_of_subsingleton {τ : Type v} {H : τ → Set X}
    (hHd : ∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton) : LocallyFinite H :=
  fun z ↦ by
    obtain ⟨N, hN, hsub⟩ := hHd z
    exact ⟨N, hN, hsub.finite.subset fun t ⟨y, hyH, hyN⟩ ↦ ⟨y, hyN, hyH⟩⟩

/-- **The construction of Gruenhage and Koszmider** (Case 1 of their main proof, with Lemma 6):
given an injective closed discrete family of points `x t` with `x t ∈ closure (Z t) \ Z t` in a
normal locally compact metalindelöf space, there are closed sets `H t` forming a discrete family,
compact neighbourhoods `B t` of `H t` missing the other `H s`, point-countable, and countable
infinite sets `Y t ⊆ Z t` converging to `H t`. -/
theorem core_construction [T2Space X] [LocallyCompactSpace X] (hml : IsMetaLindelof X)
    {τ : Type u} (x : τ → X) (hxinj : Injective x) (hxc : IsClosed (range x))
    (hxd : DiscreteTopology (range x)) (Z : τ → Set X)
    (hxZ : ∀ t, x t ∈ closure (Z t)) (hxZ' : ∀ t, x t ∉ Z t) :
    ∃ H B Y : τ → Set X,
      (∀ t, IsClosed (H t)) ∧
      (∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton) ∧
      (∀ t, IsCompact (B t)) ∧ (∀ t, H t ⊆ interior (B t)) ∧
      (∀ s t, s ≠ t → Disjoint (B s) (H t)) ∧
      (∀ z, {t | z ∈ B t}.Countable) ∧
      (∀ t, Y t ⊆ Z t) ∧ (∀ t, (Y t).Countable) ∧ (∀ t, (Y t).Infinite) ∧
      (∀ t G, IsOpen G → H t ⊆ G → (Y t \ G).Finite) := by
  classical
  set D := range x with hD
  -- a cover by open sets each meeting `D` in at most one point
  let 𝒰 : Set (Set X) := insert Dᶜ {W | IsOpen W ∧ (W ∩ D).Subsingleton}
  have hUo : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U (rfl | ⟨hU, -⟩)
    · exact hxc.isOpen_compl
    · exact hU
  have hUcov : ⋃₀ 𝒰 = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ D
    · obtain ⟨W, hWo, hWeq⟩ := exists_isOpen_inter_eq_singleton hz
      refine mem_sUnion.2 ⟨W, Or.inr ⟨hWo, ?_⟩, ?_⟩
      · rw [hWeq]; exact subsingleton_singleton
      · have : z ∈ W ∩ D := by rw [hWeq]; rfl
        exact this.1
    · exact mem_sUnion.2 ⟨Dᶜ, Or.inl rfl, hz⟩
  obtain ⟨ι, Wf, hWo, hWs, hWc, hWref, hWpc, hWcov⟩ :=
    exists_pointCountable_sigmaCompact_refinement hml 𝒰 hUo hUcov
  have hsub : ∀ j, (Wf j ∩ D).Subsingleton := by
    intro j
    obtain ⟨U, hU, hWU⟩ := hWref j
    rcases hU with rfl | ⟨-, hU⟩
    · intro a ha
      exact absurd ha.2 (hWU ha.1)
    · exact hU.anti (inter_subset_inter_left _ hWU)
  have uniq : ∀ j t s, x t ∈ Wf j → x s ∈ Wf j → t = s := fun j t s ht hs ↦
    hxinj (hsub j ⟨ht, t, rfl⟩ ⟨hs, s, rfl⟩)
  have hiex : ∀ t, ∃ j, x t ∈ Wf j := fun t ↦ mem_iUnion.1 (hWcov.symm ▸ mem_univ (x t))
  choose i hi using hiex
  have hiinj : Injective i := fun t s hts ↦ uniq (i t) t s (hi t) (hts ▸ hi s)
  have hKex := fun t ↦ exists_compact_remove_sigmaCompact (hWo (i t)) (hi t)
  choose K hKc hxK hKW hKs using hKex
  -- remove `K t` from every other member containing `x t`
  let W' (j : ι) : Set X :=
    if h : ∃ t, x t ∈ Wf j ∧ j ≠ i t then Wf j \ K h.choose else Wf j
  have hW'sub : ∀ j, W' j ⊆ Wf j := by
    intro j
    by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
    · simp only [W', h, ↓reduceDIte]; exact sdiff_subset
    · simp only [W', h, ↓reduceDIte]; exact Subset.rfl
  have hW'o : ∀ j, IsOpen (W' j) := by
    intro j
    by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
    · simp only [W', h, ↓reduceDIte]; exact (hWo j).sdiff (hKc _).isClosed
    · simp only [W', h, ↓reduceDIte]; exact hWo j
  have hW's : ∀ j, IsSigmaCompact (W' j) := by
    intro j
    by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
    · simp only [W', h, ↓reduceDIte]; exact hKs _ _ (hWs j)
    · simp only [W', h, ↓reduceDIte]; exact hWs j
  have hW'c : ∀ j, IsCompact (closure (W' j)) := fun j ↦
    (hWc j).of_isClosed_subset isClosed_closure (closure_mono (hW'sub j))
  have hW'pc : ∀ z, {j | z ∈ W' j}.Countable := fun z ↦
    (hWpc z).mono fun j hj ↦ hW'sub j hj
  have hW'i : ∀ t, W' (i t) = Wf (i t) := by
    intro t
    have h : ¬∃ s, x s ∈ Wf (i t) ∧ i t ≠ i s := by
      rintro ⟨s, hs, hne⟩
      exact hne (congrArg i (uniq (i t) t s (hi t) hs))
    simp only [W', h, ↓reduceDIte]
  have hxW' : ∀ t j, j ≠ i t → x t ∉ W' j := by
    intro t j hj hxj
    have hxf := hW'sub j hxj
    have h : ∃ s, x s ∈ Wf j ∧ j ≠ i s := ⟨t, hxf, hj⟩
    have hc : h.choose = t := uniq j _ _ h.choose_spec.1 hxf
    simp only [W', h, ↓reduceDIte, hc] at hxj
    exact hxj.2 (hxK t)
  have hW'cov : ⋃ j, W' j = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨j, hzj⟩ := mem_iUnion.1 (hWcov.symm ▸ mem_univ z)
    by_cases hz : z ∈ W' j
    · exact mem_iUnion.2 ⟨j, hz⟩
    · by_cases h : ∃ t, x t ∈ Wf j ∧ j ≠ i t
      · simp only [W', h, ↓reduceDIte, Set.mem_sdiff, not_and, not_not] at hz
        have hzK := hz hzj
        refine mem_iUnion.2 ⟨i h.choose, ?_⟩
        rw [hW'i]
        exact hKW _ hzK
      · simp only [W', h, ↓reduceDIte] at hz
        exact absurd hzj hz
  -- Lemma 6 for each `t`
  have hYex : ∀ t, ∃ Y : Set X, Y ⊆ Z t ∩ W' (i t) ∧ Y.Countable ∧ Y.Infinite ∧
      ∀ G : Set X, IsOpen G → (W' (i t) \ ⋃ j ∈ {j | j ≠ i t}, W' j) ∩ closure (Z t) ⊆ G →
        (Y \ G).Finite := fun t ↦
    exists_countable_converging_subset W' hW'o hW's hW'pc (i t) (hW'c (i t))
      (by rw [hW'cov]; exact Set.subset_univ _) (by rw [hW'i]; exact hi t)
      (fun j hj ↦ hxW' t j hj) (hxZ t) (hxZ' t)
  choose Y hYsub hYcnt hYinf hYconv using hYex
  let H (t : τ) : Set X := (W' (i t) \ ⋃ j ∈ {j | j ≠ i t}, W' j) ∩ closure (Z t)
  have hHW : ∀ t, H t ⊆ W' (i t) := fun t z hz ↦ hz.1.1
  have hHdisj : ∀ t j, j ≠ i t → Disjoint (W' j) (H t) := fun t j hj ↦
    disjoint_left.2 fun z hzj hzH ↦ hzH.1.2 (mem_biUnion hj hzj)
  have hHc : ∀ t, IsClosed (H t) := by
    intro t
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨j, hzj⟩ := mem_iUnion.1 (hW'cov.symm ▸ mem_univ z)
    by_cases hj : j = i t
    · subst hj
      by_cases hzo : z ∈ ⋃ j ∈ {j | j ≠ i t}, W' j
      · obtain ⟨j', hj', hzj'⟩ := mem_iUnion₂.1 hzo
        exact ⟨W' j', fun y hy hyH ↦ disjoint_left.1 (hHdisj t j' hj') hy hyH, hW'o j', hzj'⟩
      · have hzZ : z ∉ closure (Z t) := fun hzZ ↦ hz ⟨⟨hzj, hzo⟩, hzZ⟩
        exact ⟨(closure (Z t))ᶜ, fun y hy hyH ↦ hy hyH.2, isClosed_closure.isOpen_compl, hzZ⟩
    · exact ⟨W' j, fun y hy hyH ↦ disjoint_left.1 (hHdisj t j hj) hy hyH, hW'o j, hzj⟩
  have hHd : ∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton := by
    intro z
    obtain ⟨j, hzj⟩ := mem_iUnion.1 (hW'cov.symm ▸ mem_univ z)
    refine ⟨W' j, (hW'o j).mem_nhds hzj, fun t ht s hs ↦ ?_⟩
    have hjt : j = i t := by
      by_contra hne
      obtain ⟨y, hyN, hyH⟩ := ht
      exact disjoint_left.1 (hHdisj t j hne) hyN hyH
    have hjs : j = i s := by
      by_contra hne
      obtain ⟨y, hyN, hyH⟩ := hs
      exact disjoint_left.1 (hHdisj s j hne) hyN hyH
    exact hiinj (hjt.symm.trans hjs)
  have hHcpt : ∀ t, IsCompact (H t) := fun t ↦
    (hW'c (i t)).of_isClosed_subset (hHc t) ((hHW t).trans subset_closure)
  let R (t : τ) : Set X := ⋃ s : {s // s ≠ t}, H s
  have hRc : ∀ t, IsClosed (R t) := fun t ↦
    ((locallyFinite_of_subsingleton hHd).comp_injective Subtype.val_injective).isClosed_iUnion
      fun s ↦ hHc s
  have hHR : ∀ t, Disjoint (H t) (R t) := by
    intro t
    refine disjoint_left.2 fun z hzt hzR ↦ ?_
    obtain ⟨⟨s, hs⟩, hzs⟩ := mem_iUnion.1 hzR
    have hne : i t ≠ i s := fun h ↦ hs (hiinj h).symm
    exact disjoint_left.1 (hHdisj s (i t) hne) (hHW t hzt) hzs
  have hBex : ∀ t, ∃ L, IsCompact L ∧ H t ⊆ interior L ∧ L ⊆ W' (i t) \ R t := fun t ↦
    exists_compact_between (hHcpt t) ((hW'o (i t)).sdiff (hRc t))
      (subset_sdiff.2 ⟨hHW t, hHR t⟩)
  choose B hBc hHB hBW using hBex
  refine ⟨H, B, Y, hHc, hHd, hBc, hHB, ?_, ?_, fun t ↦ (hYsub t).trans inter_subset_left,
    hYcnt, hYinf, fun t G hG hHG ↦ hYconv t G hG hHG⟩
  · intro s t hst
    refine disjoint_left.2 fun z hzB hzH ↦ (hBW s hzB).2 ?_
    exact mem_iUnion.2 ⟨⟨t, fun h ↦ hst h.symm⟩, hzH⟩
  · intro z
    refine ((hWpc z).preimage hiinj).mono fun t ht ↦ ?_
    exact hW'sub _ (hBW t ht).1

end Construction

section Normality

variable {X : Type u} [TopologicalSpace X]

/-- The hypothesis of `SepProp` for the output of `core_construction`. -/
theorem infinite_diff_of_core [T2Space X] {τ : Type v} {H B Y : τ → Set X}
    (hBc : ∀ t, IsCompact (B t)) (hBH : ∀ s t, s ≠ t → Disjoint (B s) (H t))
    (hYi : ∀ t, (Y t).Infinite) (hYG : ∀ t G, IsOpen G → H t ⊆ G → (Y t \ G).Finite)
    (t : τ) (F : Finset τ) (hF : t ∉ F) : (Y t \ ⋃ s ∈ F, B s).Infinite := by
  have hcl : IsClosed (⋃ s ∈ F, B s) :=
    F.finite_toSet.isClosed_biUnion fun s _ ↦ (hBc s).isClosed
  have hHG : H t ⊆ (⋃ s ∈ F, B s)ᶜ := by
    intro z hz hzU
    obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 hzU
    exact disjoint_left.1 (hBH s t fun h ↦ hF (h ▸ hs)) hzs hz
  have hfin := hYG t _ hcl.isOpen_compl hHG
  have := (hYi t).sdiff hfin
  simpa only [Set.sdiff_eq, compl_iUnion, compl_iInter, compl_compl, sdiff_inf_self_left] using this

/-- **The normality step** of Gruenhage and Koszmider: if the sets `H t` form a discrete family
of closed sets with neighbourhoods `B t`, the countable sets `Y t` converge to `H t`, and on `A`
each `Y t` has infinitely many points outside the other `B s`, then one can pick `y t ∈ Y t`
(`t ∈ A`), injectively, so that every compact set contains only finitely many of them. -/
theorem final_normality [NormalSpace X] [T2Space X] {τ : Type v} {H B Y : τ → Set X}
    (hHc : ∀ t, IsClosed (H t))
    (hHd : ∀ z : X, ∃ N ∈ 𝓝 z, {t | (N ∩ H t).Nonempty}.Subsingleton)
    (hHB : ∀ t, H t ⊆ interior (B t))
    (hYG : ∀ t G, IsOpen G → H t ⊆ G → (Y t \ G).Finite) {A : Set τ}
    (hA : ∀ t ∈ A, (Y t \ ⋃ s ∈ {s | s ∈ A ∧ s ≠ t}, B s).Infinite) :
    ∃ y : A → X, (∀ t : A, y t ∈ Y t) ∧ Injective y ∧
      ∀ K : Set X, IsCompact K → {t : A | y t ∈ K}.Finite := by
  classical
  have hlf : LocallyFinite fun t : A ↦ H t :=
    (locallyFinite_of_subsingleton hHd).comp_injective Subtype.val_injective
  have hHAc : IsClosed (⋃ t : A, H t) := hlf.isClosed_iUnion fun t ↦ hHc t
  have hKAc : IsClosed (⋃ t : A, interior (B t))ᶜ :=
    (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  have hdisj : Disjoint (⋃ t : A, H t) (⋃ t : A, interior (B t))ᶜ := by
    refine disjoint_left.2 fun z hz hzK ↦ ?_
    obtain ⟨t, hzt⟩ := mem_iUnion.1 hz
    exact hzK (mem_iUnion.2 ⟨t, hHB t hzt⟩)
  obtain ⟨G, G', hGo, hG'o, hHG, hKG', hGG'⟩ := normal_separation hHAc hKAc hdisj
  have hpick : ∀ t : A, ∃ y, y ∈ Y t ∧ y ∈ G ∩ interior (B t) ∧
      y ∉ ⋃ s ∈ {s | s ∈ A ∧ s ≠ t.val}, B s := by
    intro t
    have hfin := hYG t.val (G ∩ interior (B t)) (hGo.inter isOpen_interior)
      (subset_inter (fun z hz ↦ hHG (mem_iUnion.2 ⟨t, hz⟩)) (hHB t))
    obtain ⟨y, hy, hyn⟩ := ((hA t.val t.property).sdiff hfin).nonempty
    refine ⟨y, hy.1, ?_, hy.2⟩
    by_contra hyG
    exact hyn ⟨hy.1, hyG⟩
  choose y hyY hyG hyB using hpick
  have hyinj : Injective y := by
    intro s t hst
    by_contra hne
    have hne' : s.val ≠ t.val := fun h ↦ hne (Subtype.ext h)
    exact hyB t (mem_biUnion (x := s.val) ⟨s.property, hne'⟩
      (hst ▸ interior_subset (hyG s).2))
  refine ⟨y, hyY, hyinj, fun K hK ↦ ?_⟩
  by_contra hinf
  have himg : (y '' {t : A | y t ∈ K}).Infinite := (Set.infinite_image_iff hyinj.injOn).2 hinf
  obtain ⟨p, -, hp⟩ := himg.exists_accPt_of_subset_isCompact hK (by
    rintro _ ⟨t, ht, rfl⟩; exact ht)
  have hpG : p ∈ closure G := by
    refine closure_mono ?_ (hp.clusterPt.mem_closure)
    rintro _ ⟨t, -, rfl⟩
    exact (hyG t).1
  have hpK : p ∈ (⋃ t : A, interior (B t))ᶜ := by
    intro hpU
    obtain ⟨t, hpt⟩ := mem_iUnion.1 hpU
    have honly : ∀ q ∈ interior (B t) ∩ y '' {t : A | y t ∈ K}, q = y t := by
      rintro _ ⟨hqB, s, -, rfl⟩
      by_contra hne
      have hst : s.val ≠ t.val := fun h ↦ hne (by rw [Subtype.ext h])
      exact hyB s (mem_biUnion (x := t.val) ⟨t.property, fun h ↦ hst h.symm⟩
        (interior_subset hqB))
    obtain ⟨q, hq, hqp⟩ := accPt_iff_nhds.1 hp _ (isOpen_interior.mem_nhds hpt)
    have hq' := honly q hq
    obtain ⟨q', hq'm, hq'p⟩ := accPt_iff_nhds.1 hp (interior (B t) ∩ {y t}ᶜ)
      (inter_mem (isOpen_interior.mem_nhds hpt)
        (isOpen_compl_singleton.mem_nhds (by rw [← hq']; exact hqp.symm)))
    exact hq'm.1.2 (honly q' ⟨hq'm.1.1, hq'm.2⟩)
  exact disjoint_left.1 (hGG'.closure_left hG'o) hpG (hKG' hpK)

/-- A subset of a closed discrete set is closed and discrete. -/
theorem isClosed_discrete_of_subset {D S : Set X} (hDc : IsClosed D) [DiscreteTopology D]
    (hSD : S ⊆ D) : IsClosed S ∧ DiscreteTopology S := by
  refine ⟨?_, DiscreteTopology.of_subset inferInstance hSD⟩
  have h := hDc.isClosedEmbedding_subtypeVal.isClosedMap (Subtype.val ⁻¹' S)
    (isClosed_discrete _)
  rwa [Subtype.image_preimage_coe, inter_eq_right.2 hSD] at h

/-- **Case 1 of Gruenhage and Koszmider.** In a normal, locally compact, Hausdorff, metalindelöf
space with `SepProp κ` (for a regular uncountable `κ`), a closed discrete set contained in
`closure V \ V`, where `V` is covered by fewer than `κ` compact sets, has fewer than `κ` points. -/
theorem card_closedDiscrete_frontier_lt [NormalSpace X] [T2Space X] [LocallyCompactSpace X]
    (hml : IsMetaLindelof X) {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) (hreg : κ.IsRegular)
    (hsep : SepProp κ X) {V : Set X} {J : Type u} (C : J → Set X) (hCc : ∀ j, IsCompact (C j))
    (hJ : #J < κ) (hVC : V ⊆ ⋃ j, C j) {D : Set X} (hDc : IsClosed D) [DiscreteTopology D]
    (hDV : D ⊆ closure V \ V) : #D < κ := by
  classical
  by_contra hlt
  push Not at hlt
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨e⟩ := (Cardinal.le_def I D).1 (hIcard ▸ hlt)
  let x : I → X := fun α ↦ (e α : X)
  have hxinj : Injective x := fun a b h ↦ e.injective (Subtype.ext h)
  have hxD : range x ⊆ D := by rintro _ ⟨a, rfl⟩; exact (e a).property
  obtain ⟨hxc, hxd⟩ := isClosed_discrete_of_subset hDc hxD
  obtain ⟨H, B, Y, hHc, hHd, hBc, hHB, hBH, hBpc, hYZ, hYc, hYi, hYG⟩ :=
    core_construction hml x hxinj hxc hxd (fun _ ↦ V) (fun t ↦ (hDV (hxD ⟨t, rfl⟩)).1)
      (fun t ↦ (hDV (hxD ⟨t, rfl⟩)).2)
  have hne : Nonempty I := by
    have : (0 : Cardinal) < #I := by rw [hIcard]; exact Cardinal.aleph0_pos.trans hκ
    exact Cardinal.mk_ne_zero_iff.1 this.ne'
  obtain ⟨A, -, hAst, hA⟩ := hsep Set.univ (isStationary_univ_iff.2 hne) B Y
    (fun α _ ↦ hBc α) (fun z ↦ (hBpc z).mono fun α h ↦ h.2) (fun α _ ↦ hYc α)
    (fun α _ F hF ↦ infinite_diff_of_core hBc hBH hYi hYG α F fun h ↦ (hF α h).2 rfl)
  obtain ⟨y, hyY, -, hyK⟩ := final_normality hHc hHd hHB hYG hA
  have hpick : ∀ t : A, ∃ j, y t ∈ C j := fun t ↦ mem_iUnion.1 (hVC (hYZ t (hyY t)))
  choose f hf using hpick
  have hAle : #A ≤ #J * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le f fun j ↦
    Cardinal.le_aleph0_iff_set_countable.2
      ((hyK (C j) (hCc j)).subset (t := f ⁻¹' {j}) fun t ht ↦ by
        simp only [mem_preimage, mem_singleton_iff] at ht
        exact (show y t ∈ C j from ht ▸ hf t)).countable
  have hcof : Order.cof I ≤ #A := Order.cof_le hAst.isCofinal
  rw [Ordinal.cof_toType, hreg.cof_ord] at hcof
  exact (hcof.trans hAle).not_gt (Cardinal.mul_lt_of_lt hκ.le hJ hκ)

end Normality

end TopologyByExample.MaMetaLindelof

end
end _Consolidated_002

-- Source: MaMetaLindelof/Induction.lean
section _Consolidated_003

/-!
# The cardinal induction of Gruenhage and Koszmider

The regular and singular steps of the cardinal induction behind the paracompactness theorem for
normal, locally compact, metalindelöf spaces. The induction framework (filtrations, the singular
compactness step, the clopen partition) is adapted from the private part of
`TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider` (David R. MacIver), with the
use of collectionwise Hausdorffness replaced by a closure-cover hypothesis and, in the regular step,
by Case 2 of Gruenhage and Koszmider (via `SepProp`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman); it adapts code written by Gemini (Google's AI model) under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open TopologyByExample.OpenProblems TopologyByExample.CompactHausdorff

namespace TopologyByExample.MaMetaLindelof

universe u v

/-- A stationary subset of a regular uncountable `κ` cannot be mapped into fewer than `κ` points
with finite fibres. -/
theorem false_of_stationary_fiber_finite {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) (hreg : κ.IsRegular)
    {A₀ : Set κ.ord.ToType} (hst : IsStationary A₀) {J : Type u} (hJ : #J < κ) (f : A₀ → J)
    (hfin : ∀ j, (f ⁻¹' {j}).Finite) : False := by
  have hAle : #A₀ ≤ #J * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le f fun j ↦
    Cardinal.le_aleph0_iff_set_countable.2 (hfin j).countable
  have hcof : Order.cof κ.ord.ToType ≤ #A₀ := Order.cof_le hst.isCofinal
  rw [Ordinal.cof_toType, hreg.cof_ord] at hcof
  exact (hcof.trans hAle).not_gt (Cardinal.mul_lt_of_lt hκ.le hJ hκ)

/-- A locally finite family of sets meets any compact set in only finitely many indices. -/
private lemma locallyFinite_finite_inter_compact {X : Type u} [TopologicalSpace X] {ι : Type v}
    {F : ι → Set X} (hFlf : LocallyFinite F) {K : Set X} (hKc : IsCompact K) :
    {i : ι | (K ∩ F i).Nonempty}.Finite := by
  classical
  have hnb : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i : ι | (F i ∩ W).Nonempty}.Finite := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hFlf x
    obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
    exact ⟨W, hWo, hxW, hfin.subset fun i ⟨y, hyF, hyW⟩ ↦ ⟨y, hyF, hWU hyW⟩⟩
  choose W hWo hxW hWfin using hnb
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover W hWo fun x _ ↦ mem_iUnion.2 ⟨x, hxW x⟩
  refine (t.finite_toSet.biUnion fun x _ ↦ hWfin x).subset ?_
  rintro i ⟨y, hyK, hyF⟩
  obtain ⟨x, hxt, hyW⟩ := mem_iUnion₂.1 (ht hyK)
  exact mem_iUnion₂.2 ⟨x, hxt, y, hyF, hyW⟩

private lemma isRegularCardinalOrder_ord_toType {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    IsRegularCardinalOrder κ.ord.ToType :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, hreg.cof_ord]⟩

private lemma cof_ord_toType_eq {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    Order.cof κ.ord.ToType = κ := by
  rw [Ordinal.cof_toType, hreg.cof_ord]

private lemma noMaxOrder_ord_toType {κ : Cardinal.{u}} (hκinf : ℵ₀ ≤ κ) :
    NoMaxOrder κ.ord.ToType := by
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf
  refine ⟨fun a ↦ ?_⟩
  let o : Ordinal.{u} := (Ordinal.ToType.mk.symm a : Ordinal.{u})
  have ho : o < κ.ord := (Ordinal.ToType.mk.symm a).property
  refine ⟨Ordinal.ToType.mk ⟨Order.succ o, hlim.succ_lt ho⟩, ?_⟩
  rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
  exact Subtype.mk_lt_mk.2 (Order.lt_succ o)

private lemma isClub_limitStages_ord {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular) :
    IsClub {l : κ.ord.ToType | IsSuccLimit l} := by
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have : NoMaxOrder κ.ord.ToType := noMaxOrder_ord_toType hκinf.le
  have hne : Nonempty κ.ord.ToType := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := SuccOrder.ofLinearWellFoundedLT κ.ord.ToType
  refine ⟨?_, ?_⟩
  · intro t ht htne _ a ha
    change IsSuccLimit a
    rw [Order.isSuccLimit_iff]
    refine ⟨?_, fun b hba ↦ ?_⟩
    · intro hmin
      obtain ⟨c, hc⟩ := htne
      have hca : c ≤ a := ha.1 hc
      have hac : a ≤ c := hmin hca
      have heq : c = a := le_antisymm hca hac
      exact (ht hc).not_isMin (heq ▸ hmin)
    · obtain ⟨c, hc, hbc, hca⟩ := ha.exists_between hba.lt
      rcases hca.eq_or_lt with rfl | hlt
      · exact (ht hc).isSuccPrelimit b hba
      · exact hba.2 hbc hlt
  · intro a
    let step : κ.ord.ToType → κ.ord.ToType := fun x ↦ Order.succ x
    have hstep_lt : ∀ x : κ.ord.ToType, x < step x := fun x ↦ Order.lt_succ x
    have hmono : StrictMono fun n : ℕ ↦ step^[n] a :=
      strictMono_nat_of_lt_succ fun n ↦ by
        rw [Function.iterate_succ_apply']
        exact hstep_lt _
    have hbdd : BddAbove (range fun n : ℕ ↦ step^[n] a) := by
      by_contra hnb
      rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
      have hle : Order.cof κ.ord.ToType ≤ #(range fun n : ℕ ↦ step^[n] a) := Order.cof_le hnb
      rw [cof_ord_toType_eq hreg] at hle
      have hcnt : #(range fun n : ℕ ↦ step^[n] a) ≤ (ℵ₀ : Cardinal.{u}) :=
        Cardinal.le_aleph0_iff_set_countable.2 (countable_range _)
      exact hκinf.not_ge (hle.trans hcnt)
    let Ubs : Set κ.ord.ToType := upperBounds (range fun n : ℕ ↦ step^[n] a)
    let l : κ.ord.ToType := wellFounded_lt.min Ubs hbdd
    have hl_ub : l ∈ Ubs := wellFounded_lt.min_mem Ubs hbdd
    have hlub : IsLUB (range fun n : ℕ ↦ step^[n] a) l :=
      ⟨hl_ub, fun x hx ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs hx)⟩
    refine ⟨l, (Order.isSuccLimit_iff l).2 ⟨?_, fun b hbl ↦ ?_⟩, hlub.1 ⟨0, rfl⟩⟩
    · intro hmin
      have h0 : a ≤ l := hlub.1 ⟨0, rfl⟩
      have h1 : step a ≤ l := hlub.1 ⟨1, rfl⟩
      have hle : l ≤ a := hmin h0
      exact (hstep_lt a).not_ge (h1.trans hle)
    · obtain ⟨_, ⟨n, rfl⟩, hbn, _⟩ := hlub.exists_between hbl.lt
      exact hbl.2 (hbn.trans (hmono (Nat.lt_succ_self n)))
        (lt_of_lt_of_le (hmono (Nat.lt_succ_self (n + 1))) (hlub.1 ⟨n + 2, rfl⟩))

private lemma mk_Iio_ord_lt {κ : Cardinal.{u}} (α : κ.ord.ToType) :
    #(Iio α : Set κ.ord.ToType) < κ := by
  have h1 : #(Iio α : Set κ.ord.ToType) = (Ordinal.ToType.mk.symm α : Ordinal.{u}).card := by
    let e : (Iio α : Set κ.ord.ToType) ≃ (Ordinal.ToType.mk.symm α : Ordinal.{u}).ToType :=
      { toFun := fun ⟨β, hβ⟩ ↦ Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm β).val,
          Ordinal.ToType.mk.symm.strictMono hβ⟩
        invFun := fun γ ↦ ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm γ).val,
          show (Ordinal.ToType.mk.symm γ).val < κ.ord from
            lt_trans (Ordinal.ToType.mk.symm γ).property (Ordinal.ToType.mk.symm α).property⟩, by
          change Ordinal.ToType.mk _ < α
          rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
          exact Subtype.mk_lt_mk.2 (Ordinal.ToType.mk.symm γ).property⟩
        left_inv := fun ⟨β, _⟩ ↦ by ext; simp only [OrderIso.symm_apply_apply, Subtype.coe_eta,
            OrderIso.apply_symm_apply]
        right_inv := fun γ ↦ by ext; simp }
    rw [Cardinal.mk_congr e, Cardinal.mk_toType]
  rw [h1]
  exact Cardinal.lt_ord.1 (Ordinal.ToType.mk.symm α).property

private lemma mk_Iic_ord_lt {κ : Cardinal.{u}} (hκinf : ℵ₀ ≤ κ) (α : κ.ord.ToType) :
    #(Iic α : Set κ.ord.ToType) < κ := by
  have hEq : (Iic α : Set κ.ord.ToType) = insert α (Iio α) := by ext β; simp only [mem_Iic,
      le_iff_eq_or_lt, insert_Iio]
  rw [hEq]
  calc #(insert α (Iio α) : Set κ.ord.ToType)
      ≤ #(Iio α : Set κ.ord.ToType) + 1 := Cardinal.mk_insert_le
    _ < κ := Cardinal.add_lt_of_lt hκinf (mk_Iio_ord_lt α) (one_lt_aleph0.trans_le hκinf)

/-- Helper: build the continuous `κ`-filtration `A : κ.ord.ToType → Set ι` for a regular
uncountable cardinal `κ`. -/
private lemma regular_filtration_exists
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hι : #ι ≤ κ)
    (hcl : ∀ S : Set ι, ∃ B : Set ι, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ B, U i ∧
      #B ≤ max #S (ℵ₀ : Cardinal.{u})) :
    ∃ A : κ.ord.ToType → Set ι,
      Monotone A ∧
      (∀ α, #(A α) < κ) ∧
      (∀ l, IsSuccLimit l → A l = ⋃ β : Iio l, A β.val) ∧
      (⋃ α, A α) = Set.univ ∧
      (∀ α β, α < β → closure (⋃ i ∈ A α, U i) ⊆ ⋃ i ∈ A β, U i) := by
  classical
  let I := κ.ord.ToType
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := SuccOrder.ofLinearWellFoundedLT I
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType hκinf.le
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hι : #ι ≤ #I)
  let clCov (S : Set ι) : Set ι :=
    Classical.choose (hcl S)
  have hclCov_sub (S : Set ι) : closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i :=
    (Classical.choose_spec
      (hcl S)).1
  have hclCov_card (S : Set ι) : #(clCov S) ≤ max #S ℵ₀ :=
    (Classical.choose_spec
      (hcl S)).2
  let recStep (α : I) (f : ∀ β < α, Set ι) : Set ι :=
    if α = ⊥ then ∅
    else if hsucc : ∃ β : I, α = Order.succ β then
      let β := hsucc.choose
      let prev := f β (hsucc.choose_spec ▸ Order.lt_succ β)
      prev ∪ clCov prev ∪ (e ⁻¹' {β})
    else ⋃ β : Iio α, f β.val β.property
  let A : I → Set ι := wellFounded_lt.fix recStep
  have hA_eq (α : I) : A α = recStep α (fun β _ ↦ A β) := wellFounded_lt.fix_eq recStep α
  have hA_bot : A ⊥ = ∅ := by rw [hA_eq ⊥]; simp only [iUnion_coe_set, mem_Iio, ↓reduceIte, recStep]
  have hA_succ (β : I) : A (Order.succ β) = A β ∪ clCov (A β) ∪ (e ⁻¹' {β}) := by
    have h0 : Order.succ β ≠ ⊥ := ne_of_gt (lt_of_le_of_lt bot_le (Order.lt_succ β))
    have hsucc : ∃ γ : I, Order.succ β = Order.succ γ := ⟨β, rfl⟩
    have hγ : hsucc.choose = β := (Order.succ_eq_succ_iff.1 hsucc.choose_spec).symm
    rw [hA_eq (Order.succ β)]
    simp only [recStep, h0, ↓reduceIte, ↓reduceDIte, hsucc, hγ]
  have hA_lim (l : I) (hl : IsSuccLimit l) : A l = ⋃ β : Iio l, A β.val := by
    have h0 : l ≠ ⊥ := (Order.isSuccLimit_iff_of_orderBot.1 hl).1
    have hns : ¬∃ β : I, l = Order.succ β := by
      rintro ⟨β, rfl⟩
      exact hl.isSuccPrelimit β (Order.covBy_succ_of_not_isMax (not_isMax β))
    rw [hA_eq l]
    simp only [recStep, h0, hns, ↓reduceIte, ↓reduceDIte]
  have hA_mono : Monotone A := by
    intro α β hab
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      rcases hab.eq_or_lt with rfl | hlt
      · exact Subset.rfl
      · by_cases hbot : β = ⊥
        · exact (not_lt_bot (hbot ▸ hlt)).elim
        · by_cases hsucc : ∃ γ : I, β = Order.succ γ
          · obtain ⟨γ, rfl⟩ := hsucc
            rw [hA_succ γ]
            exact (ih γ (Order.lt_succ γ) (Order.le_of_lt_succ hlt)).trans
              (subset_union_left.trans subset_union_left)
          · have hlimβ : IsSuccLimit β :=
              Order.isSuccLimit_iff_of_orderBot.2
                ⟨hbot, Order.isSuccPrelimit_of_succ_ne fun γ hEq ↦ hsucc ⟨γ, hEq.symm⟩⟩
            rw [hA_lim β hlimβ]
            exact subset_iUnion (fun γ : Iio β ↦ A γ.val) ⟨α, hlt⟩
  have hA_card : ∀ α : I, #(A α) < κ := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_cases hbot : α = ⊥
      · subst hbot
        rw [hA_bot]
        simp only [Cardinal.mk_eq_zero]
        exact Cardinal.aleph0_pos.trans hκinf
      · by_cases hsucc : ∃ β : I, α = Order.succ β
        · obtain ⟨β, rfl⟩ := hsucc
          rw [hA_succ β]
          have hβ : #(A β) < κ := ih β (Order.lt_succ β)
          have hcl : #(clCov (A β)) < κ := (hclCov_card (A β)).trans_lt (max_lt hβ hκinf)
          have hpre : #(e ⁻¹' ({β} : Set I) : Set ι) ≤ 1 := by
            have hsub : (e ⁻¹' ({β} : Set I) : Set ι).Subsingleton := fun a ha b hb ↦
              e.injective (ha.trans hb.symm)
            exact Cardinal.mk_le_one_iff_set_subsingleton.2 hsub
          have h1lt : (1 : Cardinal.{u}) < κ := one_lt_aleph0.trans hκinf
          calc #(A β ∪ clCov (A β) ∪ e ⁻¹' {β} : Set ι)
              ≤ #(A β ∪ clCov (A β) : Set ι) + #(e ⁻¹' {β} : Set ι) := Cardinal.mk_union_le _ _
            _ ≤ (#(A β) + #(clCov (A β))) + 1 := add_le_add (Cardinal.mk_union_le _ _) hpre
            _ < κ := Cardinal.add_lt_of_lt hκinf.le (Cardinal.add_lt_of_lt hκinf.le hβ hcl) h1lt
        · have hlimα : IsSuccLimit α :=
            Order.isSuccLimit_iff_of_orderBot.2
              ⟨hbot, Order.isSuccPrelimit_of_succ_ne fun γ hEq ↦ hsucc ⟨γ, hEq.symm⟩⟩
          rw [hA_lim α hlimα]
          have hIio_lt : #(Iio α : Set I) < κ := mk_Iio_ord_lt α
          have hsup_lt : (⨆ β : Iio α, #(A β.val)) < κ :=
            Cardinal.iSup_lt_of_lt_cof_ord (f := fun β : Iio α ↦ #(A β.val))
              (a := κ) (by rw [hreg.cof_ord]; exact hIio_lt) (fun β ↦ ih β.val β.property)
          exact (Cardinal.mk_iUnion_le _).trans_lt
            (Cardinal.mul_lt_of_lt hκinf.le hIio_lt hsup_lt)
  have hA_cov : (⋃ α : I, A α) = Set.univ :=
    eq_univ_of_forall fun i ↦
      mem_iUnion.2 ⟨Order.succ (e i), by rw [hA_succ (e i)]; exact Or.inr rfl⟩
  refine ⟨A, hA_mono, hA_card, hA_lim, hA_cov, fun α β hlt ↦ ?_⟩
  exact (hclCov_sub (A α)).trans
    (biUnion_subset_biUnion_left ((subset_union_right.trans subset_union_left).trans
      (by rw [← hA_succ α]; exact hA_mono (Order.succ_le_of_lt hlt))))

/-- Helper: in a regular-cardinal filtration by a point-countable open cover, the set of limit
stages whose boundary meets the closure of earlier boundary points is nonstationary. -/
private lemma regular_boundary_acc_nonstationary
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    {A : κ.ord.ToType → Set ι}
    (hA_mono : Monotone A)
    (hA_cov : (⋃ α, A α) = Set.univ)
    {S : Set κ.ord.ToType} {x : κ.ord.ToType → X} :
    ¬IsStationary {l : κ.ord.ToType | IsSuccLimit l ∧
      ((closure (⋃ i ∈ A l, U i) \ ⋃ i ∈ A l, U i) ∩ closure (x '' (S ∩ Iio l))).Nonempty} := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType hreg
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [hI_cof]; exact hκinf.ne'
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType hκinf.le
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  let T : Set I :=
    {l : I | IsSuccLimit l ∧ ((closure (V l) \ V l) ∩ closure (x '' (S ∩ Iio l))).Nonempty}
  change ¬IsStationary T
  intro hTstat
  have hpick : ∀ l : T, ∃ (y : X) (i : ι) (α : I),
      y ∈ closure (V l.val) \ V l.val ∧ y ∈ U i ∧ α ∈ S ∧ α < l.val ∧ x α ∈ U i := by
    intro l
    obtain ⟨y, hyB, hycl⟩ := l.property.2
    obtain ⟨i, hyi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ y)
    obtain ⟨_, hzU, α, ⟨hαS, hαl⟩, rfl⟩ := mem_closure_iff.1 hycl (U i) (hUo i) hyi
    exact ⟨y, i, α, hyB, hyi, hαS, hαl, hzU⟩
  choose yT iT αT hyTB hyTU hαTS hαTlt hxαU using hpick
  let reg : I → I := fun l ↦ if h : l ∈ T then αT ⟨l, h⟩ else ⊥
  obtain ⟨α₀, hα₀stat⟩ := exists_isStationary_preimage_singleton hI_cof_ne hTstat
    (f := reg) fun l hl ↦ by simp only [reg, hl, ↓reduceDIte]; exact hαTlt ⟨l, hl⟩
  let T' : Set I := T ∩ reg ⁻¹' {α₀}
  have hγ_ex : ∀ i : ι, ∃ γ : I, U i ⊆ V γ := fun i ↦ by
    obtain ⟨γ, hiγ⟩ := mem_iUnion.1 (hA_cov.symm ▸ mem_univ i)
    exact ⟨γ, subset_biUnion_of_mem hiγ⟩
  choose γU hγU using hγ_ex
  have hsub : T' ⊆ ⋃ i ∈ {i : ι | x α₀ ∈ U i}, Iic (γU i) := by
    intro l ⟨hlT, hregEq⟩
    have hEq : αT ⟨l, hlT⟩ = α₀ := by
      have : reg l = α₀ := hregEq
      simpa only [reg, hlT, ↓reduceDIte] using this
    have hx₀U : x α₀ ∈ U (iT ⟨l, hlT⟩) := hEq ▸ hxαU ⟨l, hlT⟩
    refine mem_iUnion₂.2 ⟨iT ⟨l, hlT⟩, hx₀U, ?_⟩
    change l ≤ γU (iT ⟨l, hlT⟩)
    by_contra hgt; push Not at hgt
    exact (hyTB ⟨l, hlT⟩).2 (hVmono hgt.le (hγU (iT ⟨l, hlT⟩) (hyTU ⟨l, hlT⟩)))
  have himg_lt : #(γU '' {i : ι | x α₀ ∈ U i}) < Order.cof I := by
    rw [hI_cof]
    exact (Cardinal.le_aleph0_iff_set_countable.2 ((hUpc (x α₀)).image γU)).trans_lt hκinf
  obtain ⟨M, hM⟩ := not_isCofinal_iff_bddAbove.1 fun hcof ↦ himg_lt.not_ge (Order.cof_le hcof)
  obtain ⟨l, hlT', hlM⟩ := hα₀stat (isClub_Ioi M)
  obtain ⟨i, hi, hle⟩ := mem_iUnion₂.1 (hsub hlT')
  exact (show M < l from hlM).not_ge (le_trans hle (hM ⟨i, hi, rfl⟩))

/-- Case 2 of Gruenhage and Koszmider: a stationary set of limit stages whose boundary points form
an injective closed discrete family is impossible under `SepProp κ`. -/
private lemma gk_case2_false
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X] [LocallyCompactSpace X]
    {ι : Type u} {U : ι → Set X} (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hml : IsMetaLindelof X) (hsep : SepProp κ X) {A : κ.ord.ToType → Set ι}
    (hA_card : ∀ α, #(A α) < κ) (hA_lim : ∀ l, IsSuccLimit l → A l = ⋃ β : Iio l, A β.val)
    {S' : Set κ.ord.ToType} (hS'stat : IsStationary S') (hS'lim : ∀ l ∈ S', IsSuccLimit l)
    {x : κ.ord.ToType → X}
    (hx_mem : ∀ l ∈ S', x l ∈ closure (⋃ i ∈ A l, U i) \ ⋃ i ∈ A l, U i)
    (hx_inj : InjOn x S') (hDc : IsClosed (x '' S')) (hDdisc : DiscreteTopology (x '' S')) :
    False := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType hreg
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [cof_ord_toType_eq hreg]; exact hκinf.ne'
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, (Cardinal.isSuccLimit_ord hκinf.le).bot_lt⟩⟩
  let := WellFoundedLT.toOrderBot I
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVlim (l : I) (hl : IsSuccLimit l) : V l = ⋃ α : Iio l, V α.val := by
    ext x
    simp only [V, hA_lim l hl, mem_iUnion]
    exact ⟨fun ⟨i, ⟨α, hi⟩, hxi⟩ ↦ ⟨α, i, hi, hxi⟩, fun ⟨α, i, hi, hxi⟩ ↦ ⟨i, ⟨α, hi⟩, hxi⟩⟩
  -- Case 2 of Gruenhage–Koszmider, with the closed discrete set `D` of boundary points
  let xs : S' → X := fun l ↦ x l.val
  have hxs_inj : Injective xs := fun a b h ↦ Subtype.ext (hx_inj a.property b.property h)
  have hrange : range xs = x '' S' := by
    ext z
    simp only [xs, mem_range, mem_image, Subtype.exists, exists_prop]
  obtain ⟨H, B, Y, hHc, hHd, hBc, hHB, hBH, hBpc, hYZ, hYc, hYi, hYG⟩ :=
    core_construction hml xs hxs_inj (hrange ▸ hDc) (hrange ▸ hDdisc) (fun l ↦ V l.val)
      (fun l ↦ (hx_mem l.val l.property).1) (fun l ↦ (hx_mem l.val l.property).2)
  let B' : I → Set X := fun α ↦ if h : α ∈ S' then B ⟨α, h⟩ else ∅
  let Y' : I → Set X := fun α ↦ if h : α ∈ S' then Y ⟨α, h⟩ else ∅
  have hB' : ∀ α (h : α ∈ S'), B' α = B ⟨α, h⟩ := fun α h ↦ by simp only [B', h, ↓reduceDIte]
  have hY' : ∀ α (h : α ∈ S'), Y' α = Y ⟨α, h⟩ := fun α h ↦ by simp only [Y', h, ↓reduceDIte]
  have hUnion : ∀ P : Set I, P ⊆ S' →
      ⋃ β ∈ P, B' β = ⋃ s ∈ (Subtype.val ⁻¹' P : Set S'), B s := by
    intro P hP
    ext z
    simp only [mem_iUnion, mem_preimage, exists_prop, Subtype.exists]
    constructor
    · rintro ⟨β, hβ, hz⟩
      exact ⟨β, hP hβ, hβ, by rwa [hB' β (hP hβ)] at hz⟩
    · rintro ⟨β, hβS, hβ, hz⟩
      exact ⟨β, hβ, by rwa [hB' β hβS]⟩
  obtain ⟨Ast, hAS, hAst, hA⟩ := hsep S' hS'stat B' Y'
    (fun α h ↦ by rw [hB' α h]; exact hBc _)
    (fun z ↦ by
      refine ((hBpc z).image Subtype.val).mono ?_
      rintro α ⟨h, hz⟩
      exact ⟨⟨α, h⟩, by rwa [hB' α h] at hz, rfl⟩)
    (fun α h ↦ by rw [hY' α h]; exact hYc _)
    (fun α h F hF ↦ by
      have hsub : (↑F : Set I) ⊆ S' := fun β hβ ↦ (hF β hβ).1
      have key := infinite_diff_of_core hBc hBH hYi hYG ⟨α, h⟩ (F.subtype (· ∈ S'))
        (by simp only [Finset.mem_subtype]; exact fun hα ↦ (hF α hα).2 rfl)
      have hEq : ⋃ β ∈ F, B' β = ⋃ s ∈ F.subtype (· ∈ S'), B s := by
        have := hUnion (↑F) hsub
        simp only [Finset.mem_coe] at this
        rw [this]
        ext z
        simp only [mem_iUnion, mem_preimage, Finset.mem_coe, Finset.mem_subtype, exists_prop]
      rw [hY' α h, hEq]
      exact key)
  let A' : Set S' := Subtype.val ⁻¹' Ast
  have hA' : ∀ t ∈ A', (Y t \ ⋃ s ∈ {s | s ∈ A' ∧ s ≠ t}, B s).Infinite := by
    intro t ht
    have h1 := hA t.val ht
    have hsub : {β | β ∈ Ast ∧ β ≠ t.val} ⊆ S' := fun β hβ ↦ hAS hβ.1
    rw [hUnion _ hsub, hY' t.val t.property] at h1
    have hset : {s | s ∈ A' ∧ s ≠ t} = Subtype.val ⁻¹' {β | β ∈ Ast ∧ β ≠ t.val} := by
      ext s
      simp only [A', mem_preimage, mem_ofPred_eq, ne_eq, Subtype.ext_iff]
    rw [hset]
    exact h1
  obtain ⟨y, hyY, hyinj, hyK⟩ := final_normality hHc hHd hHB hYG hA'
  -- pressing down
  have hpd : ∀ l (hl : l ∈ Ast), ∃ β < l,
      y ⟨⟨l, hAS hl⟩, hl⟩ ∈ V β := by
    intro l hl
    have hyV : y ⟨⟨l, hAS hl⟩, hl⟩ ∈ V l := hYZ _ (hyY ⟨⟨l, hAS hl⟩, hl⟩)
    rw [hVlim l (hS'lim l (hAS hl))] at hyV
    obtain ⟨⟨β, hβl⟩, hβ⟩ := mem_iUnion.1 hyV
    exact ⟨β, hβl, hβ⟩
  choose βf hβf hβV using hpd
  let reg : I → I := fun l ↦ if h : l ∈ Ast then βf l h else ⊥
  obtain ⟨β₀, hβ₀⟩ := exists_isStationary_preimage_singleton hI_cof_ne hAst (f := reg)
    fun l hl ↦ by simp only [reg, hl, ↓reduceDIte]; exact hβf l hl
  let A₀ : Set I := Ast ∩ reg ⁻¹' {β₀}
  have hmemV : ∀ l (hl : l ∈ A₀), y ⟨⟨l, hAS hl.1⟩, hl.1⟩ ∈ V β₀ := by
    intro l hl
    have h := hβV l hl.1
    have hreg : reg l = β₀ := hl.2
    simp only [reg, hl.1, ↓reduceDIte] at hreg
    rwa [hreg] at h
  have hpick : ∀ l : A₀, ∃ i : A β₀, y ⟨⟨l, hAS l.property.1⟩, l.property.1⟩ ∈ closure (U i) := by
    intro l
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (hmemV l l.property)
    exact ⟨⟨i, hi⟩, subset_closure hyi⟩
  choose f hf using hpick
  let emb : A₀ → A' := fun l ↦ ⟨⟨l, hAS l.property.1⟩, l.property.1⟩
  have hemb : Injective emb := fun a b h ↦ by
    simp only [emb, Subtype.mk.injEq] at h
    exact Subtype.ext h
  exact false_of_stationary_fiber_finite hκinf hreg hβ₀ (hA_card β₀) f fun i ↦
    ((hyK (closure (U i)) (hUcomp i)).preimage hemb.injOn).subset fun l hl ↦ by
      simp only [mem_preimage, mem_singleton_iff] at hl
      exact (show y (emb l) ∈ closure (U i) from hl ▸ hf l)

/-- Helper: generalized Fodor pressing-down shows the limit boundary set `S` is nonstationary. -/
private lemma regular_nonstationary_boundary
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X] [LocallyCompactSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hml : IsMetaLindelof X) (hsep : SepProp κ X)
    {A : κ.ord.ToType → Set ι}
    (hA_mono : Monotone A)
    (hA_card : ∀ α, #(A α) < κ)
    (hA_lim : ∀ l, IsSuccLimit l → A l = ⋃ β : Iio l, A β.val)
    (hA_cov : (⋃ α, A α) = Set.univ)
    (hVcl : ∀ α β, α < β → closure (⋃ i ∈ A α, U i) ⊆ ⋃ i ∈ A β, U i) :
    ¬IsStationary {l : κ.ord.ToType | IsSuccLimit l ∧
      (closure (⋃ i ∈ A l, U i) \ ⋃ i ∈ A l, U i).Nonempty} := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType hreg
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [hI_cof]; exact hκinf.ne'
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType hκinf.le
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVo (α : I) : IsOpen (V α) := isOpen_biUnion fun i _ ↦ hUo i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  have hVlim (l : I) (hl : IsSuccLimit l) : V l = ⋃ α : Iio l, V α.val := by
    ext x
    simp only [V, hA_lim l hl, mem_iUnion]
    exact ⟨fun ⟨i, ⟨α, hi⟩, hxi⟩ ↦ ⟨α, i, hi, hxi⟩, fun ⟨α, i, hi, hxi⟩ ↦ ⟨i, ⟨α, hi⟩, hxi⟩⟩
  have hVcov : (⋃ α : I, V α) = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨α, hiα⟩ := mem_iUnion.1 (hA_cov.symm ▸ mem_univ i)
    exact mem_iUnion.2 ⟨α, mem_iUnion₂.2 ⟨i, hiα, hxi⟩⟩
  let S : Set I := {l : I | IsSuccLimit l ∧ (closure (V l) \ V l).Nonempty}
  intro hSstat
  have hSne : ∀ l : S, (closure (V l.val) \ V l.val).Nonempty := fun l ↦ l.property.2
  let xS (l : S) : X := Classical.choose (hSne l)
  have hxS (l : S) : xS l ∈ closure (V l.val) \ V l.val := Classical.choose_spec (hSne l)
  have hXne : Nonempty X := by
    obtain ⟨l₀, hl₀, _⟩ := hSstat (isClub_Ioi ⊥)
    exact ⟨xS ⟨l₀, hl₀⟩⟩
  let x (l : I) : X := if h : l ∈ S then xS ⟨l, h⟩ else Classical.choice hXne
  have hx_mem : ∀ l ∈ S, x l ∈ closure (V l) \ V l := fun l hl ↦ by
    simp only [x, hl, ↓reduceDIte]; exact hxS ⟨l, hl⟩
  have hTnot := regular_boundary_acc_nonstationary hκinf hreg hUo hUpc hUcov hA_mono hA_cov
    (S := S) (x := x)
  obtain ⟨C₀, hC₀, hC₀disj⟩ := not_isStationary_iff.1 hTnot
  let C : Set I := C₀ ∩ {l : I | IsSuccLimit l}
  have hC : IsClub C := hC₀.inter hI_cof_ne (isClub_limitStages_ord hκinf hreg)
  let S' : Set I := S ∩ C
  have hS'stat : IsStationary S' := fun D hD ↦ by
    obtain ⟨α, hαS, hαC, hαD⟩ := hSstat (hC.inter hI_cof_ne hD)
    exact ⟨α, ⟨hαS, hαC⟩, hαD⟩
  have hcl_sub_V : ∀ μ ∈ C, closure (x '' (S' ∩ Iio μ)) ⊆ V μ := by
    intro μ hμC z hz
    have hsub1 : x '' (S' ∩ Iio μ) ⊆ V μ := by
      rintro _ ⟨α, ⟨⟨hαS, _⟩, hαμ⟩, rfl⟩; exact hVcl α μ hαμ (hx_mem α hαS).1
    have hzclV : z ∈ closure (V μ) := closure_mono hsub1 hz
    by_contra hznotV
    have hzcl2 : z ∈ closure (x '' (S ∩ Iio μ)) :=
      closure_mono (image_mono (inter_subset_inter_left _ inter_subset_left)) hz
    exact disjoint_left.1 hC₀disj ⟨hμC.2, ⟨z, ⟨hzclV, hznotV⟩, hzcl2⟩⟩ hμC.1
  have hx_inj : InjOn x S' := by
    intro α hα β hβ hEq
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact ((hx_mem β hβ.1).2 (hEq ▸ hVcl α β hlt (hx_mem α hα.1).1)).elim
    · rfl
    · exact ((hx_mem α hα.1).2 (hEq.symm ▸ hVcl β α hgt (hx_mem β hβ.1).1)).elim
  let D : Set X := x '' S'
  have hloc_one : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ (O ∩ D).Subsingleton := by
    intro z
    have hneC : {μ : I | μ ∈ C ∧ z ∈ V μ}.Nonempty := by
      obtain ⟨α, hα⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ z)
      obtain ⟨μ, hμC, hαμ⟩ := hC.isCofinal α
      exact ⟨μ, hμC, hVmono hαμ hα⟩
    let μ₀ : I := wellFounded_lt.min _ hneC
    have hμ₀ : μ₀ ∈ C ∧ z ∈ V μ₀ := wellFounded_lt.min_mem _ hneC
    have hμ₀_min : ∀ ν ∈ C, ν < μ₀ → z ∉ V ν := fun ν hνC hνlt hzV ↦
      wellFounded_lt.not_lt_min {μ : I | μ ∈ C ∧ z ∈ V μ} ⟨hνC, hzV⟩ hνlt
    by_cases hprev : (C ∩ Iio μ₀).Nonempty
    · obtain ⟨⟨β, hβlt⟩, hzVβ⟩ := mem_iUnion.1 ((hVlim μ₀ hμ₀.1.2) ▸ hμ₀.2)
      have hβmax : ∀ ν ∈ C, ν < μ₀ → ν ≤ β := fun ν hνC hνlt ↦
        le_of_not_gt fun hgt ↦ hμ₀_min ν hνC hνlt (hVmono hgt.le hzVβ)
      let Ubs : Set I := {γ : I | ∀ ν ∈ C, ν < μ₀ → ν ≤ γ}
      let μ₁ : I := wellFounded_lt.min Ubs ⟨β, hβmax⟩
      have hμ₁_ub : ∀ ν ∈ C, ν < μ₀ → ν ≤ μ₁ := wellFounded_lt.min_mem Ubs ⟨β, hβmax⟩
      have hμ₁_lt : μ₁ < μ₀ :=
        lt_of_le_of_lt (le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβmax)) hβlt
      have hμ₁C : μ₁ ∈ C := hC.isLUB_mem inter_subset_left hprev
        ⟨fun ν hν ↦ hμ₁_ub ν hν.1 hν.2,
         fun γ hγ ↦ le_of_not_gt
           (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
      let O : Set X := V μ₀ \ closure (x '' (S' ∩ Iio μ₁))
      refine ⟨O, (hVo μ₀).sdiff isClosed_closure,
        ⟨hμ₀.2, fun h ↦ hμ₀_min μ₁ hμ₁C hμ₁_lt (hcl_sub_V μ₁ hμ₁C h)⟩,
        fun a ⟨haO, α, hαS', hαeq⟩ b ⟨hbO, γ, hγS', hγeq⟩ ↦ ?_⟩
      have hEqμ₁ : ∀ δ ∈ S', x δ ∈ O → δ = μ₁ := fun δ hδS' hδO ↦ by
        have hδlt : δ < μ₀ := lt_of_not_ge fun hge ↦ (hx_mem δ hδS'.1).2 (hVmono hge hδO.1)
        rcases (hμ₁_ub δ hδS'.2 hδlt).eq_or_lt with rfl | hlt
        · rfl
        · exact (hδO.2 (subset_closure ⟨δ, ⟨hδS', hlt⟩, rfl⟩)).elim
      rw [← hαeq, ← hγeq, hEqμ₁ α hαS' (hαeq ▸ haO), hEqμ₁ γ hγS' (hγeq ▸ hbO)]
    · refine ⟨V μ₀, hVo μ₀, hμ₀.2, fun a ⟨haV, α, hαS', hαeq⟩ _ _ ↦ ?_⟩
      have hμ₀le : μ₀ ≤ α := le_of_not_gt fun hlt ↦ hprev ⟨α, hαS'.2, hlt⟩
      exact ((hx_mem α hαS'.1).2 (hVmono hμ₀le (hαeq ▸ haV))).elim
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro z hzD
    obtain ⟨O, hOo, hzO, hsub⟩ := hloc_one z
    by_cases hex : (O ∩ D).Nonempty
    · obtain ⟨w, hwO, hwD⟩ := hex
      exact Filter.mem_of_superset
        ((hOo.sdiff isClosed_singleton).mem_nhds ⟨hzO, fun h ↦ hzD (h ▸ hwD)⟩)
        fun y ⟨hyO, hyw⟩ hyD ↦ hyw (hsub ⟨hyO, hyD⟩ ⟨hwO, hwD⟩)
    · exact Filter.mem_of_superset (hOo.mem_nhds hzO) fun y hyO hyD ↦ hex ⟨y, hyO, hyD⟩
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro d
    obtain ⟨O, hOo, hdO, hsub⟩ := hloc_one d.val
    refine isOpen_induced_iff.2 ⟨O, hOo, ?_⟩
    ext e
    exact ⟨fun heO ↦ Subtype.ext (hsub ⟨heO, e.property⟩ ⟨hdO, d.property⟩), fun h ↦ h ▸ hdO⟩
  exact gk_case2_false hκinf hreg hUcomp hml hsep hA_card hA_lim hS'stat
    (fun l hl ↦ hl.2.2) (fun l hl ↦ hx_mem l hl.1) hx_inj hDc hDdisc

/-- **Regular-cardinal induction step**: for an uncountable regular cardinal `κ`, if a normal,
locally compact, metalindelöf `T₂` space `X` satisfying `SepProp κ` admits a point-countable open
cover `U : ι → Set X` of size `#ι ≤ κ` by sets with compact closures, with the closure of the union
of any `S` members covered by at most `max #S ℵ₀` members, and every closed subspace covered by
`< κ` members of `U` is paracompact, then `X` is paracompact. -/
private theorem regular_step
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X] [LocallyCompactSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hι : #ι ≤ κ)
    (hcl : ∀ S : Set ι, ∃ B : Set ι, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ B, U i ∧
      #B ≤ max #S (ℵ₀ : Cardinal.{u}))
    (hml : IsMetaLindelof X) (hsep : SepProp κ X)
    (hIH : ∀ (F : Set X), IsClosed F →
      ∀ (B : Set ι), #B < κ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F) :
    ParacompactSpace X := by
  classical
  let I := κ.ord.ToType
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [cof_ord_toType_eq hreg]; exact hκinf.ne'
  obtain ⟨A, hA_mono, hA_card, hA_lim, hA_cov, hVcl⟩ :=
    regular_filtration_exists hκinf hreg hι hcl
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVo (α : I) : IsOpen (V α) := isOpen_biUnion fun i _ ↦ hUo i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  have hVlim (l : I) (hl : IsSuccLimit l) : V l = ⋃ α : Iio l, V α.val := by
    ext x
    simp only [V, hA_lim l hl, mem_iUnion]
    exact ⟨fun ⟨i, ⟨α, hi⟩, hxi⟩ ↦ ⟨α, i, hi, hxi⟩, fun ⟨α, i, hi, hxi⟩ ↦ ⟨i, ⟨α, hi⟩, hxi⟩⟩
  have hVcov : (⋃ α : I, V α) = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨α, hiα⟩ := mem_iUnion.1 (hA_cov.symm ▸ mem_univ i)
    exact mem_iUnion.2 ⟨α, mem_iUnion₂.2 ⟨i, hiα, hxi⟩⟩
  have hSnot := regular_nonstationary_boundary hκinf hreg hUo hUcomp hUpc hUcov hml hsep
    hA_mono hA_card hA_lim hA_cov hVcl
  obtain ⟨C₀, hC₀, hC₀disj⟩ := not_isStationary_iff.1 hSnot
  let C : Set I := C₀ ∩ {l : I | IsSuccLimit l}
  have hC : IsClub C := hC₀.inter hI_cof_ne (isClub_limitStages_ord hκinf hreg)
  have hVclopen : ∀ δ ∈ C, IsClopen (V δ) := fun δ hδC ↦ by
    refine ⟨?_, hVo δ⟩
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hx ↦ ?_) subset_closure
    by_contra hxnot
    exact disjoint_left.1 hC₀disj ⟨hδC.2, ⟨x, hx, hxnot⟩⟩ hδC.1
  let prevC (δ : I) : Set X := ⋃ ν ∈ C ∩ Iio δ, V ν
  let P (δ : C) : Set X := V δ.val \ prevC δ.val
  have hPclopen : ∀ δ : C, IsClopen (P δ) := by
    intro δ
    by_cases hprev : (C ∩ Iio δ.val).Nonempty
    · by_cases hcof : ∀ β < δ.val, ∃ ν ∈ C, β < ν ∧ ν < δ.val
      · have hEq : prevC δ.val = V δ.val := by
          refine Subset.antisymm (iUnion₂_subset fun ν hν ↦ hVmono hν.2.le) ?_
          rw [hVlim δ.val δ.property.2]
          intro x hx
          obtain ⟨⟨β, hβlt⟩, hxVβ⟩ := mem_iUnion.1 hx
          obtain ⟨ν, hνC, hβν, hνδ⟩ := hcof β hβlt
          exact mem_iUnion₂.2 ⟨ν, ⟨hνC, hνδ⟩, hVmono hβν.le hxVβ⟩
        have hPemp : P δ = ∅ := Set.sdiff_eq_empty.2 hEq.symm.subset
        rw [hPemp]; exact isClopen_empty
      · push Not at hcof
        obtain ⟨β, hβlt, hβmax⟩ := hcof
        have hβub : ∀ ν ∈ C, ν < δ.val → ν ≤ β := fun ν hνC hνlt ↦
          le_of_not_gt fun hgt ↦ not_lt_of_ge (hβmax ν hνC hgt) hνlt
        let Ubs : Set I := {γ : I | ∀ ν ∈ C, ν < δ.val → ν ≤ γ}
        let μ : I := wellFounded_lt.min Ubs ⟨β, hβub⟩
        have hμ_ub : ∀ ν ∈ C, ν < δ.val → ν ≤ μ := wellFounded_lt.min_mem Ubs ⟨β, hβub⟩
        have hμ_lt : μ < δ.val :=
          lt_of_le_of_lt (le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβub)) hβlt
        have hμC : μ ∈ C := hC.isLUB_mem inter_subset_left hprev
          ⟨fun ν hν ↦ hμ_ub ν hν.1 hν.2,
           fun γ hγ ↦ le_of_not_gt
             (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
        have hEq : prevC δ.val = V μ :=
          Subset.antisymm (iUnion₂_subset fun ν hν ↦ hVmono (hμ_ub ν hν.1 hν.2))
            (subset_biUnion_of_mem ⟨hμC, hμ_lt⟩)
        change IsClopen (V δ.val \ prevC δ.val)
        rw [hEq]
        exact (hVclopen δ.val δ.property).diff (hVclopen μ hμC)
    · have hEq : prevC δ.val = ∅ := by
        ext x
        simp only [prevC, mem_iUnion, mem_empty_iff_false, iff_false, not_exists]
        intro ν hν _; exact hprev ⟨ν, hν⟩
      change IsClopen (V δ.val \ prevC δ.val)
      rw [hEq, sdiff_empty]
      exact hVclopen δ.val δ.property
  have hPdisj : Pairwise fun δ₁ δ₂ : C ↦ Disjoint (P δ₁) (P δ₂) := by
    intro δ₁ δ₂ hne
    rw [disjoint_left]
    intro x hx₁ hx₂
    rcases lt_or_gt_of_ne (fun h ↦ hne (Subtype.ext h)) with hlt | hgt
    · exact hx₂.2 (mem_iUnion₂.2 ⟨δ₁.val, ⟨δ₁.property, hlt⟩, hx₁.1⟩)
    · exact hx₁.2 (mem_iUnion₂.2 ⟨δ₂.val, ⟨δ₂.property, hgt⟩, hx₂.1⟩)
  have hPcov : (⋃ δ : C, P δ) = Set.univ := eq_univ_of_forall fun x ↦ by
    have hne : {δ : I | δ ∈ C ∧ x ∈ V δ}.Nonempty := by
      obtain ⟨α, hα⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ x)
      obtain ⟨δ, hδC, hαδ⟩ := hC.isCofinal α
      exact ⟨δ, hδC, hVmono hαδ hα⟩
    let δ₀ : I := wellFounded_lt.min _ hne
    have hδ₀ : δ₀ ∈ C ∧ x ∈ V δ₀ := wellFounded_lt.min_mem _ hne
    refine mem_iUnion.2 ⟨⟨δ₀, hδ₀.1⟩, hδ₀.2, fun hxprev ↦ ?_⟩
    obtain ⟨ν, ⟨hνC, hνlt⟩, hxVν⟩ := mem_iUnion₂.1 hxprev
    exact wellFounded_lt.not_lt_min {δ : I | δ ∈ C ∧ x ∈ V δ} ⟨hνC, hxVν⟩ hνlt
  exact paracompactSpace_of_clopen_paracompact_partition hPclopen hPdisj hPcov fun δ ↦
    hIH (P δ) (hPclopen δ).isClosed (A δ.val) (hA_card δ.val) sdiff_subset

/-- Helper: cofinal monotone decomposition of an index type of singular cardinality `≤ κ`. -/
private lemma singular_cofinal_decomp
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {ι : Type u} (hι : #ι ≤ κ) :
    ∃ (B₀ : κ.ord.cof.ord.ToType → Set ι) (μ : κ.ord.cof.ord.ToType → Cardinal.{u}),
      (⋃ ξ, B₀ ξ) = Set.univ ∧
      (∀ ξ, κ.ord.cof ≤ μ ξ) ∧
      (∀ ξ, ℵ₀ ≤ μ ξ) ∧
      (∀ ξ, μ ξ < κ) ∧
      Monotone μ ∧
      (∀ ξ, #(B₀ ξ) ≤ μ ξ) := by
  classical
  let lam : Cardinal.{u} := κ.ord.cof
  have hlam_lt : lam < κ := hsing.cof_ord_lt
  have hlimκ : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hlam_inf : ℵ₀ ≤ lam := (Cardinal.isRegular_cof hlimκ).aleph0_le
  let J := lam.ord.ToType
  have hJcard : #J = lam := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  let Iκ := κ.ord.ToType
  have hIκcard : #Iκ = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hIκ_cof : Order.cof Iκ = lam := Ordinal.cof_toType κ.ord
  obtain ⟨S₀, hS₀cof, hS₀card⟩ := Order.exists_cof_eq Iκ
  have hS₀_le_J : #S₀ ≤ #J := by rw [hS₀card, hIκ_cof, hJcard]
  have hS₀ne : S₀.Nonempty := by
    have : Nonempty Iκ := ⟨Ordinal.ToType.mk ⟨0, hlimκ.bot_lt⟩⟩
    obtain ⟨a, ha, _⟩ := hS₀cof (Classical.arbitrary Iκ)
    exact ⟨a, ha⟩
  have : Nonempty S₀ := hS₀ne.to_subtype
  obtain ⟨eS⟩ := (Cardinal.le_def _ _).1 hS₀_le_J
  let f₀ : J → S₀ := Function.invFun eS
  have hf₀surj : Surjective f₀ := fun y ↦ ⟨eS y, Function.leftInverse_invFun eS.injective y⟩
  let f : J → Iκ := fun ξ ↦ (f₀ ξ).val
  have : NoMaxOrder Iκ := noMaxOrder_ord_toType hκinf.le
  have hf_cof : ∀ α : Iκ, ∃ ξ : J, α ≤ f ξ := fun α ↦ by
    obtain ⟨β, hβS₀, hαβ⟩ := hS₀cof α
    obtain ⟨ξ, hξ⟩ := hf₀surj ⟨β, hβS₀⟩
    exact ⟨ξ, by simpa only [hξ, f] using hαβ⟩
  have hbdd_init : ∀ ξ : J, BddAbove (f '' Iic ξ) := fun ξ ↦ by
    by_contra hnb
    rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
    have hle : Order.cof Iκ ≤ #(f '' Iic ξ) := Order.cof_le hnb
    rw [hIκ_cof] at hle
    exact (Cardinal.mk_image_le.trans_lt (mk_Iic_ord_lt hlam_inf ξ)).not_ge hle
  let g (ξ : J) : Iκ := wellFounded_lt.min (upperBounds (f '' Iic ξ)) (hbdd_init ξ)
  have hg_ub (ξ : J) : g ξ ∈ upperBounds (f '' Iic ξ) :=
    wellFounded_lt.min_mem (upperBounds (f '' Iic ξ)) (hbdd_init ξ)
  have hg_mono : Monotone g := fun ξ₁ ξ₂ h ↦
    le_of_not_gt (wellFounded_lt.not_lt_min (upperBounds (f '' Iic ξ₁))
      fun _ ⟨η, hη, hfeq⟩ ↦ hfeq ▸ hg_ub ξ₂ ⟨η, le_trans hη h, rfl⟩)
  have hg_cof : ∀ α : Iκ, ∃ ξ : J, α < g ξ := fun α ↦ by
    obtain ⟨α', hαlt⟩ := exists_gt α
    obtain ⟨ξ, hξ⟩ := hf_cof α'
    exact ⟨ξ, lt_of_lt_of_le (lt_of_lt_of_le hαlt hξ) (hg_ub ξ ⟨ξ, mem_Iic.2 le_rfl, rfl⟩)⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (hIκcard ▸ hι : #ι ≤ #Iκ)
  let B₀ (ξ : J) : Set ι := {i : ι | e i < g ξ}
  let μ (ξ : J) : Cardinal.{u} := max lam #(Iio (g ξ) : Set Iκ)
  refine ⟨B₀, μ, eq_univ_of_forall fun i ↦ ?_, fun _ ↦ le_max_left _ _,
    fun ξ ↦ hlam_inf.trans (le_max_left _ _), fun ξ ↦ max_lt hlam_lt (mk_Iio_ord_lt (g ξ)),
    fun ξ₁ ξ₂ h ↦ max_le_max_left lam (Cardinal.mk_le_mk_of_subset (Iio_subset_Iio (hg_mono h))),
    fun ξ ↦ ?_⟩
  · obtain ⟨ξ, hξ⟩ := hg_cof (e i); exact mem_iUnion.2 ⟨ξ, hξ⟩
  · have hsub : e '' B₀ ξ ⊆ Iio (g ξ) := by rintro _ ⟨i, hi, rfl⟩; exact hi
    calc #(B₀ ξ) = #(e '' B₀ ξ) := (Cardinal.mk_image_eq_of_injOn _ _ e.injective.injOn).symm
      _ ≤ #(Iio (g ξ) : Set Iκ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ μ ξ := le_max_right _ _

/-- Helper: any closed paracompact subset covered by compact-closure open sets admits a discrete
partition into clopen-in-`F` pieces each covered by countably many members of `U`. -/
private lemma closed_paracompact_discrete_partition
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUcov : (⋃ i, U i) = Set.univ)
    {C : Set ι} {F : Set X} (hFc : IsClosed F) (hFC : F ⊆ ⋃ i ∈ C, U i)
    [ParacompactSpace F] :
    ∃ Pset : Set (Set X),
      (∀ P ∈ Pset, P ⊆ F ∧ IsClosed P ∧ ∃ W : Set X, IsOpen W ∧ P = W ∩ F) ∧
      (⋃₀ Pset = F) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {P : Pset | (P.val ∩ W).Nonempty}.Subsingleton) ∧
      (∀ P ∈ Pset, ∃ cov : Set ι, cov.Countable ∧ P ⊆ ⋃ i ∈ cov, U i) := by
  classical
  let UF : C → Set F := fun i ↦ Subtype.val ⁻¹' U i.val
  have hUFo : ∀ i, IsOpen (UF i) := fun i ↦ (hUo i.val).preimage continuous_subtypeVal
  have hUFc : ∀ i, IsCompact (closure (UF i)) := fun i ↦ by
    have hcl : IsClosed (Subtype.val '' closure (UF i)) :=
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
    exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
      ((hUcomp i.val).of_isClosed_subset hcl
        ((image_closure_subset_closure_image continuous_subtypeVal).trans
          (closure_mono (image_preimage_subset _ _))))
  have hUFcov : (⋃ i : C, UF i) = Set.univ := by
    ext ⟨x, hxF⟩
    simp only [UF, mem_iUnion, mem_preimage, mem_univ, iff_true]
    obtain ⟨i, hiC, hxi⟩ := mem_iUnion₂.1 (hFC hxF)
    exact ⟨⟨i, hiC⟩, hxi⟩
  obtain ⟨A, Q, Ksub, hQclopen, _, hQdisj, hQcov, hKcomp, hKcov⟩ :=
    clopen_sigmaCompact_partition_of_paracompact hUFo hUFc hUFcov
  let P (a : A) : Set X := Subtype.val '' Q a
  let Pset : Set (Set X) := range P
  refine ⟨Pset, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hQclopen a).isOpen
    refine ⟨Subtype.coe_image_subset F _,
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hQclopen a).isClosed, W, hWo, ?_⟩
    ext x
    constructor
    · rintro ⟨⟨y, hyF⟩, hyQ, rfl⟩
      have hyW : (⟨y, hyF⟩ : F) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hyQ
      exact ⟨hyW, hyF⟩
    · rintro ⟨hxW, hxF⟩
      exact ⟨⟨x, hxF⟩, hWeq ▸ hxW, rfl⟩
  · rw [sUnion_range, ← image_iUnion, hQcov, image_univ, Subtype.range_val]
  · intro x
    by_cases hxF : x ∈ F
    · obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hQcov.symm ▸ mem_univ (⟨x, hxF⟩ : F))
      obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hQclopen a₀).isOpen
      have hxW : x ∈ W := by
        have : (⟨x, hxF⟩ : F) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ ha₀; exact this
      refine ⟨W, hWo, hxW, ?_⟩
      rintro ⟨_, a₁, rfl⟩ ⟨_, ⟨z₁, hz₁Q, rfl⟩, hz₁W⟩ ⟨_, a₂, rfl⟩ ⟨_, ⟨z₂, hz₂Q, rfl⟩, hz₂W⟩
      have heq1 : a₁ = a₀ := by_contra fun h ↦ disjoint_left.1 (hQdisj h) hz₁Q (hWeq ▸ hz₁W)
      have heq2 : a₂ = a₀ := by_contra fun h ↦ disjoint_left.1 (hQdisj h) hz₂Q (hWeq ▸ hz₂W)
      exact Subtype.ext (by rw [heq1, heq2])
    · exact ⟨Fᶜ, hFc.isOpen_compl, hxF,
        fun ⟨_, _, rfl⟩ ⟨_, ⟨z, _, rfl⟩, hzc⟩ _ _ ↦ (hzc z.property).elim⟩
  · rintro _ ⟨a, rfl⟩
    have hfin : ∀ m : ℕ, ∃ t : Finset ι, Subtype.val '' Ksub a m ⊆ ⋃ i ∈ t, U i := fun m ↦
      ((hKcomp a m).image continuous_subtypeVal).elim_finite_subcover U hUo
        fun _ _ ↦ hUcov.symm ▸ mem_univ _
    choose t ht using hfin
    refine ⟨⋃ m : ℕ, (t m : Set ι), countable_iUnion fun m ↦ (t m).countable_toSet, ?_⟩
    rintro _ ⟨y, hyQ, rfl⟩
    obtain ⟨m, hym⟩ := mem_iUnion.1 ((hKcov a).symm ▸ hyQ)
    obtain ⟨i, hit, hyi⟩ := mem_iUnion₂.1 (ht m ⟨y, hym, rfl⟩)
    exact mem_iUnion₂.2 ⟨i, mem_iUnion.2 ⟨m, hit⟩, hyi⟩

/-- Helper: cardinality bound for one absorption stage in Shelah's singular compactness step. -/
private lemma singular_nextStage_card
    {lam : Cardinal.{u}} {X : Type u} [TopologicalSpace X] {ι : Type u} {U : ι → Set X}
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    {μ : lam.ord.ToType → Cardinal.{u}}
    (hμ_ge_lam : ∀ ξ, lam ≤ μ ξ) (hμ_inf : ∀ ξ, ℵ₀ ≤ μ ξ) (hμ_mono : Monotone μ)
    {clCov : Set ι → Set ι}
    (hclCov_sub : ∀ S, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i)
    (hclCov_card : ∀ S, #(clCov S) ≤ max #S ℵ₀)
    {n : ℕ} {cur : lam.ord.ToType → Set ι} (hcur : ∀ ξ, #(cur ξ) ≤ μ ξ)
    {mkP : Fin (n + 1) → lam.ord.ToType → Set (Set X)}
    (hmkP_disc : ∀ m ζ (x : X), ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {P : mkP m ζ | (P.val ∩ W).Nonempty}.Subsingleton)
    {covOf : Fin (n + 1) → lam.ord.ToType → Set X → Set ι}
    (hcovOf_cnt : ∀ m ζ P, (covOf m ζ P).Countable) (ξ : lam.ord.ToType) :
    #(cur ξ ∪ clCov (cur ξ) ∪ (⋃ η ∈ Iio ξ, cur η) ∪
      ⋃ (m : Fin (n + 1)) (ζ : lam.ord.ToType),
        ⋃ P ∈ {P ∈ mkP m ζ | (P ∩ closure (⋃ i ∈ cur ξ, U i)).Nonempty},
          covOf m ζ P : Set ι) ≤ μ ξ := by
  classical
  let J := lam.ord.ToType
  have hJcard : #J = lam := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hμinf' : (ℵ₀ : Cardinal.{u}) ≤ μ ξ := hμ_inf ξ
  have h1 : #(cur ξ) ≤ μ ξ := hcur ξ
  have h2 : #(clCov (cur ξ)) ≤ μ ξ := (hclCov_card (cur ξ)).trans (max_le h1 hμinf')
  have h3 : #(⋃ η ∈ Iio ξ, cur η : Set ι) ≤ μ ξ := by
    have hEq : (⋃ η ∈ Iio ξ, cur η) = ⋃ η : Iio ξ, cur η.val := by ext i; simp only [mem_Iio,
        mem_iUnion, exists_prop, iUnion_coe_set]
    rw [hEq]
    calc #(⋃ η : Iio ξ, cur η.val : Set ι)
        ≤ Cardinal.sum (fun η : Iio ξ ↦ #(cur η.val)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Iio ξ ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun η ↦ (hcur η.val).trans (hμ_mono η.property.le)
      _ = #(Iio ξ : Set J) * μ ξ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' ((mk_Iio_ord_lt ξ).le.trans (hμ_ge_lam ξ)) le_rfl
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  let Hit (m : Fin (n + 1)) (ζ : J) : Set (Set X) :=
    {P ∈ mkP m ζ | (P ∩ closure (⋃ i ∈ cur ξ, U i)).Nonempty}
  have hHit_le : ∀ (m : Fin (n + 1)) (ζ : J), #(Hit m ζ) ≤ μ ξ := fun m ζ ↦ by
    let Pset := mkP m ζ
    have hPlf : LocallyFinite (fun P : Pset ↦ P.val) := fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hmkP_disc m ζ x
      exact ⟨W, hWo.mem_nhds hxW, hsub.finite⟩
    have hsub : (Subtype.val ⁻¹' Hit m ζ : Set Pset) ⊆
        ⋃ i : clCov (cur ξ), {P : Pset | (closure (U i.val) ∩ P.val).Nonempty} := by
      rintro P ⟨_, x, hxP, hxF⟩
      obtain ⟨i, hiC, hxi⟩ := mem_iUnion₂.1 (hclCov_sub (cur ξ) hxF)
      exact mem_iUnion.2 ⟨⟨i, hiC⟩, x, subset_closure hxi, hxP⟩
    have hEqH : #(Hit m ζ) = #(Subtype.val ⁻¹' Hit m ζ : Set Pset) :=
      Cardinal.mk_congr
        { toFun := fun ⟨P, hP⟩ ↦ ⟨⟨P, hP.1⟩, hP⟩
          invFun := fun ⟨P, hP⟩ ↦ ⟨P.val, hP⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
    rw [hEqH]
    calc #(Subtype.val ⁻¹' Hit m ζ : Set Pset)
        ≤ #(⋃ i : clCov (cur ξ),
            {P : Pset | (closure (U i.val) ∩ P.val).Nonempty} : Set Pset) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.sum (fun i : clCov (cur ξ) ↦
            #({P : Pset | (closure (U i.val) ∩ P.val).Nonempty} : Set Pset)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : clCov (cur ξ) ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun i ↦ Cardinal.le_aleph0_iff_set_countable.2
            (locallyFinite_finite_inter_compact hPlf (hUcomp i.val)).countable
      _ = #(clCov (cur ξ)) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' h2 hμinf'
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have hpiece : ∀ (m : Fin (n + 1)) (ζ : J),
      #(⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) ≤ μ ξ := fun m ζ ↦ by
    have hEq : (⋃ P ∈ Hit m ζ, covOf m ζ P) = ⋃ P : Hit m ζ, covOf m ζ P.val := by ext i; simp
    rw [hEq]
    calc #(⋃ P : Hit m ζ, covOf m ζ P.val : Set ι)
        ≤ Cardinal.sum (fun P : Hit m ζ ↦ #(covOf m ζ P.val)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Hit m ζ ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun P ↦
            Cardinal.le_aleph0_iff_set_countable.2 (hcovOf_cnt m ζ P.val)
      _ = #(Hit m ζ) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' (hHit_le m ζ) hμinf'
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have hpair : #(ULift.{u} (Fin (n + 1)) × J) ≤ μ ξ := by
    rw [Cardinal.mk_prod, Cardinal.mk_uLift, Cardinal.lift_id, Cardinal.lift_id, hJcard]
    have hfin : #(Fin (n + 1)) ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_le_aleph0
    calc Cardinal.lift.{u, 0} #(Fin (n + 1)) * lam
        ≤ (ℵ₀ : Cardinal.{u}) * lam := by
          rw [← Cardinal.lift_aleph0.{u, 0}]
          exact mul_le_mul' (Cardinal.lift_le.2 hfin) le_rfl
      _ ≤ μ ξ * μ ξ := mul_le_mul' hμinf' (hμ_ge_lam ξ)
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have h4 : #(⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) ≤ μ ξ := by
    have hEqAll : (⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P) =
        ⋃ p : ULift.{u} (Fin (n + 1)) × J, ⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P := by
      ext i; simp only [mem_iUnion, exists_prop, Prod.exists, ULift.exists]
    rw [hEqAll]
    calc #(⋃ p : ULift.{u} (Fin (n + 1)) × J,
            ⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P : Set ι)
        ≤ Cardinal.sum (fun p : ULift.{u} (Fin (n + 1)) × J ↦
            #(⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P : Set ι)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ULift.{u} (Fin (n + 1)) × J ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun p ↦ hpiece p.1.down p.2
      _ = #(ULift.{u} (Fin (n + 1)) × J) * μ ξ := by simp only [sum_const, lift_eq_id, mk_prod,
          mk_fintype, Fintype.card_ulift, Fintype.card_fin, Nat.cast_add, Nat.cast_one, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' hpair le_rfl
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  calc #(cur ξ ∪ clCov (cur ξ) ∪ (⋃ η ∈ Iio ξ, cur η) ∪
        ⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι)
      ≤ #(cur ξ ∪ clCov (cur ξ) ∪ ⋃ η ∈ Iio ξ, cur η : Set ι) +
        #(⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) :=
        Cardinal.mk_union_le _ _
    _ ≤ ((#(cur ξ) + #(clCov (cur ξ))) + #(⋃ η ∈ Iio ξ, cur η : Set ι)) + μ ξ :=
        add_le_add ((Cardinal.mk_union_le _ _).trans
          (add_le_add (Cardinal.mk_union_le _ _) le_rfl)) h4
    _ ≤ ((μ ξ + μ ξ) + μ ξ) + μ ξ := add_le_add (add_le_add (add_le_add h1 h2) h3) le_rfl
    _ = μ ξ := by simp only [Cardinal.add_eq_self hμinf']

/-- **Shelah-style singular compactness for paracompactness**: for a singular cardinal `κ`, if a
space `X` admits an open cover `U : ι → Set X` of size `#ι ≤ κ` by sets with compact closures, with
the closure of the union of any `S` members covered by at most `max #S ℵ₀` members, and every
closed subspace covered by `< κ` members of `U` is paracompact, then `X` is paracompact. -/
private theorem singular_step
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUcov : (⋃ i, U i) = Set.univ)
    (hι : #ι ≤ κ)
    (hcl : ∀ S : Set ι, ∃ B : Set ι, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ B, U i ∧
      #B ≤ max #S (ℵ₀ : Cardinal.{u}))
    (hIH : ∀ (F : Set X), IsClosed F →
      ∀ (B : Set ι), #B < κ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F) :
    ParacompactSpace X := by
  classical
  let lam : Cardinal.{u} := κ.ord.cof
  let J := lam.ord.ToType
  obtain ⟨B₀, μ, hB₀_cov, hμ_ge_lam, hμ_inf, hμ_lt, hμ_mono, hB₀_card⟩ :=
    singular_cofinal_decomp hκinf hsing hι
  let clCov (S : Set ι) : Set ι :=
    Classical.choose (hcl S)
  have hclCov_sub (S : Set ι) : closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i :=
    (Classical.choose_spec
      (hcl S)).1
  have hclCov_card (S : Set ι) : #(clCov S) ≤ max #S ℵ₀ :=
    (Classical.choose_spec
      (hcl S)).2
  let Stage : Type u := {f : J → Set ι // ∀ ξ : J, #(f ξ) ≤ μ ξ}
  have hpart_ex : ∀ (st : Stage) (ξ : J),
      ∃ Pset : Set (Set X),
        (∀ P ∈ Pset, P ⊆ closure (⋃ i ∈ st.val ξ, U i) ∧ IsClosed P ∧
          ∃ W : Set X, IsOpen W ∧ P = W ∩ closure (⋃ i ∈ st.val ξ, U i)) ∧
        (⋃₀ Pset = closure (⋃ i ∈ st.val ξ, U i)) ∧
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {P : Pset | (P.val ∩ W).Nonempty}.Subsingleton) ∧
        (∀ P ∈ Pset, ∃ cov : Set ι, cov.Countable ∧ P ⊆ ⋃ i ∈ cov, U i) := fun st ξ ↦ by
    have hC : #(clCov (st.val ξ)) < κ := (hclCov_card (st.val ξ)).trans_lt
      (max_lt ((st.property ξ).trans_lt (hμ_lt ξ)) hκinf)
    have : ParacompactSpace (closure (⋃ i ∈ st.val ξ, U i)) :=
      hIH _ isClosed_closure _ hC (hclCov_sub (st.val ξ))
    exact closed_paracompact_discrete_partition hUo hUcomp hUcov isClosed_closure
      (hclCov_sub (st.val ξ))
  let mkPart (st : Stage) (ξ : J) : Set (Set X) := Classical.choose (hpart_ex st ξ)
  have hmkPart_spec (st : Stage) (ξ : J) := Classical.choose_spec (hpart_ex st ξ)
  let covOf (st : Stage) (ζ : J) (P : Set X) : Set ι :=
    if h : P ∈ mkPart st ζ then Classical.choose ((hmkPart_spec st ζ).2.2.2 P h) else ∅
  have hcovOf_cnt (st : Stage) (ζ : J) (P : Set X) : (covOf st ζ P).Countable := by
    dsimp only [covOf]
    split_ifs with h
    · exact (Classical.choose_spec ((hmkPart_spec st ζ).2.2.2 P h)).1
    · exact countable_empty
  have hcovOf_sub (st : Stage) (ζ : J) {P : Set X} (hP : P ∈ mkPart st ζ) :
      P ⊆ ⋃ i ∈ covOf st ζ P, U i := by
    simp only [covOf, hP, ↓reduceDIte]
    exact (Classical.choose_spec ((hmkPart_spec st ζ).2.2.2 P hP)).2
  let Hist (n : ℕ) : Type u := Fin (n + 1) → Stage
  let initHist : Hist 0 := fun _ ↦ ⟨B₀, hB₀_card⟩
  let nextStage : ∀ (n : ℕ), Hist n → Stage := fun n hist ↦
    ⟨fun ξ ↦ (hist (Fin.last n)).val ξ ∪ clCov ((hist (Fin.last n)).val ξ) ∪
        (⋃ η ∈ Iio ξ, (hist (Fin.last n)).val η) ∪
        ⋃ (m : Fin (n + 1)) (ζ : J),
          ⋃ P ∈ {P ∈ mkPart (hist m) ζ |
              (P ∩ closure (⋃ i ∈ (hist (Fin.last n)).val ξ, U i)).Nonempty},
            covOf (hist m) ζ P,
      fun ξ ↦ singular_nextStage_card hUcomp hμ_ge_lam hμ_inf hμ_mono hclCov_sub hclCov_card
        (hist (Fin.last n)).property (fun m ζ ↦ (hmkPart_spec (hist m) ζ).2.2.1)
        (fun m ζ P ↦ hcovOf_cnt (hist m) ζ P) ξ⟩
  let build : ∀ n : ℕ, Hist n := Nat.rec initHist fun n hist ↦
    Fin.snoc (α := fun _ ↦ Stage) hist (nextStage n hist)
  let st (n : ℕ) : Stage := build n (Fin.last n)
  have hst_succ (n : ℕ) : st (n + 1) = nextStage n (build n) :=
    Fin.snoc_last (α := fun _ ↦ Stage) (nextStage n (build n)) (build n)
  have hbuild_zero : ∀ n : ℕ, build n 0 = st 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have h0 : (0 : Fin (n + 2)) = (0 : Fin (n + 1)).castSucc := rfl
      rw [h0]
      change Fin.snoc (α := fun _ ↦ Stage) (build n) (nextStage n (build n))
        (0 : Fin (n + 1)).castSucc = st 0
      rw [Fin.snoc_castSucc (α := fun _ ↦ Stage)]
      exact ih
  have hst_absorb : ∀ (n : ℕ) (ξ ζ : J) {P : Set X}, P ∈ mkPart (st 0) ζ →
      (P ∩ closure (⋃ i ∈ (st n).val ξ, U i)).Nonempty →
      covOf (st 0) ζ P ⊆ (st (n + 1)).val ξ := by
    intro n ξ ζ P hP hne
    have h0 : build n 0 = st 0 := hbuild_zero n
    have hP' : P ∈ mkPart (build n 0) ζ := h0 ▸ hP
    have hcovEq : covOf (build n 0) ζ P = covOf (st 0) ζ P := by rw [h0]
    rw [← hcovEq, hst_succ n]
    refine subset_trans ?_ subset_union_right
    exact subset_iUnion_of_subset (0 : Fin (n + 1)) <|
      subset_iUnion_of_subset ζ <|
        subset_biUnion_of_mem ⟨hP', hne⟩
  -- Define `Aall ξ := ⋃ n, (st n).val ξ` and `H ξ := ⋃ i ∈ Aall ξ, U i`.
  let Aall (ξ : J) : Set ι := ⋃ n : ℕ, (st n).val ξ
  have hAall_card (ξ : J) : #(Aall ξ) < κ := by
    have hEq : Aall ξ = ⋃ n : ULift.{u} ℕ, (st n.down).val ξ := by ext i; simp only [mem_iUnion,
        ULift.exists, Aall]
    rw [hEq]
    calc #(⋃ n : ULift.{u} ℕ, (st n.down).val ξ : Set ι)
        ≤ Cardinal.sum (fun n : ULift.{u} ℕ ↦ #((st n.down).val ξ)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ULift.{u} ℕ ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun n ↦ (st n.down).property ξ
      _ = #(ULift.{u} ℕ) * μ ξ := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq]
      _ = ℵ₀ * μ ξ := by rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
      _ ≤ μ ξ * μ ξ := mul_le_mul' (hμ_inf ξ) le_rfl
      _ = μ ξ := Cardinal.mul_eq_self (hμ_inf ξ)
      _ < κ := hμ_lt ξ
  let H (ξ : J) : Set X := ⋃ i ∈ Aall ξ, U i
  have hHo (ξ : J) : IsOpen (H ξ) := isOpen_biUnion fun i _ ↦ hUo i
  have hHcov : (⋃ ξ : J, H ξ) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨ξ, hiξ⟩ := mem_iUnion.1 (hB₀_cov.symm ▸ mem_univ i)
    exact mem_iUnion.2 ⟨ξ, mem_iUnion₂.2 ⟨i, mem_iUnion.2 ⟨0, hiξ⟩, hxi⟩⟩
  -- Key Shelah closure property: for EVERY `S : Set J`, `⋃ ξ ∈ S, H ξ` is closed in `X`!
  have hH_union_closed (S : Set J) : IsClosed (⋃ ξ ∈ S, H ξ) := by
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hxcl ↦ ?_) subset_closure
    obtain ⟨i₀, hxi₀⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨ζ, hi₀ζ⟩ := mem_iUnion.1 (hB₀_cov.symm ▸ mem_univ i₀)
    let U₀ : Set X := ⋃ i ∈ (st 0).val ζ, U i
    have hU₀o : IsOpen U₀ := isOpen_biUnion fun i _ ↦ hUo i
    have hxU₀ : x ∈ U₀ := mem_iUnion₂.2 ⟨i₀, hi₀ζ, hxi₀⟩
    have hxF₀ : x ∈ closure U₀ := subset_closure hxU₀
    obtain ⟨P₀, hP₀mem, hxP₀⟩ := mem_sUnion.1 ((hmkPart_spec (st 0) ζ).2.1.symm ▸ hxF₀)
    obtain ⟨_, _, W, hWo, hP₀eq⟩ := (hmkPart_spec (st 0) ζ).1 P₀ hP₀mem
    have hPWo : IsOpen (W ∩ U₀) := hWo.inter hU₀o
    have hxPW : x ∈ W ∩ U₀ := ⟨(hP₀eq ▸ hxP₀).1, hxU₀⟩
    obtain ⟨y, hyPW, hyU⟩ := mem_closure_iff.1 hxcl (W ∩ U₀) hPWo hxPW
    have hyP₀ : y ∈ P₀ := hP₀eq.symm ▸ ⟨hyPW.1, subset_closure hyPW.2⟩
    obtain ⟨ξ, hξS, hyH⟩ := mem_iUnion₂.1 hyU
    obtain ⟨i, hiA, hyi⟩ := mem_iUnion₂.1 hyH
    obtain ⟨n, hin⟩ := mem_iUnion.1 hiA
    have hne : (P₀ ∩ closure (⋃ j ∈ (st n).val ξ, U j)).Nonempty :=
      ⟨y, hyP₀, subset_closure (mem_iUnion₂.2 ⟨i, hin, hyi⟩)⟩
    have hsub := hst_absorb n ξ ζ hP₀mem hne
    obtain ⟨j, hjcov, hxj⟩ := mem_iUnion₂.1 (hcovOf_sub (st 0) ζ hP₀mem hxP₀)
    exact mem_iUnion₂.2 ⟨ξ, hξS, mem_iUnion₂.2 ⟨j, mem_iUnion.2 ⟨n + 1, hsub hjcov⟩, hxj⟩⟩
  have hH_clopen (S : Set J) : IsClopen (⋃ ξ ∈ S, H ξ) :=
    ⟨hH_union_closed S, isOpen_biUnion fun ξ _ ↦ hHo ξ⟩
  let Q (ξ : J) : Set X := H ξ \ ⋃ η ∈ Iio ξ, H η
  have hQclopen (ξ : J) : IsClopen (Q ξ) := by
    have hEq : H ξ = ⋃ η ∈ ({ξ} : Set J), H η := by simp only [mem_singleton_iff,
        iUnion_iUnion_eq_left]
    exact (hEq ▸ hH_clopen {ξ}).diff (hH_clopen (Iio ξ))
  have hQdisj : Pairwise fun ξ₁ ξ₂ : J ↦ Disjoint (Q ξ₁) (Q ξ₂) := by
    intro ξ₁ ξ₂ hne
    rw [disjoint_left]
    intro x hx₁ hx₂
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hx₂.2 (mem_iUnion₂.2 ⟨ξ₁, hlt, hx₁.1⟩)
    · exact hx₁.2 (mem_iUnion₂.2 ⟨ξ₂, hgt, hx₂.1⟩)
  have hQcov : (⋃ ξ : J, Q ξ) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hne : {ξ : J | x ∈ H ξ}.Nonempty := by
      obtain ⟨ξ, hξ⟩ := mem_iUnion.1 (hHcov.symm ▸ mem_univ x)
      exact ⟨ξ, hξ⟩
    let ξ₀ : J := wellFounded_lt.min _ hne
    have hξ₀ : x ∈ H ξ₀ := wellFounded_lt.min_mem _ hne
    refine mem_iUnion.2 ⟨ξ₀, hξ₀, fun hxprev ↦ ?_⟩
    obtain ⟨η, hηlt, hxHη⟩ := mem_iUnion₂.1 hxprev
    exact wellFounded_lt.not_lt_min {ξ : J | x ∈ H ξ} hxHη hηlt
  exact paracompactSpace_of_clopen_paracompact_partition hQclopen hQdisj hQcov fun ξ ↦
    hIH (Q ξ) (hQclopen ξ).isClosed (Aall ξ) (hAall_card ξ) sdiff_subset

section Induction

/-- A closed subspace of a metalindelöf space is metalindelöf. -/
theorem isMetaLindelof_of_isClosed {X : Type u} [TopologicalSpace X] (hml : IsMetaLindelof X)
    {F : Set X} (hF : IsClosed F) : IsMetaLindelof F := by
  classical
  intro 𝒰 hUo hcov
  have hext : ∀ U : Set F, ∃ W : Set X, IsOpen U → IsOpen W ∧ Subtype.val ⁻¹' W = U := by
    intro U
    by_cases hU : IsOpen U
    · obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.1 hU
      exact ⟨W, fun _ ↦ ⟨hW, hWU⟩⟩
    · exact ⟨∅, fun h ↦ absurd h hU⟩
  choose ext hext using hext
  let 𝒰X : Set (Set X) := insert Fᶜ (ext '' 𝒰)
  have hUXo : ∀ W ∈ 𝒰X, IsOpen W := by
    rintro W (rfl | ⟨U, hU, rfl⟩)
    · exact hF.isOpen_compl
    · exact (hext U (hUo U hU)).1
  have hUXcov : ⋃₀ 𝒰X = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ F
    · obtain ⟨U, hU, hzU⟩ := mem_sUnion.1 (hcov.symm ▸ Set.mem_univ (⟨z, hz⟩ : F))
      refine mem_sUnion.2 ⟨ext U, Or.inr ⟨U, hU, rfl⟩, ?_⟩
      have : (⟨z, hz⟩ : F) ∈ Subtype.val ⁻¹' ext U := by rw [(hext U (hUo U hU)).2]; exact hzU
      exact this
    · exact mem_sUnion.2 ⟨Fᶜ, Or.inl rfl, hz⟩
  obtain ⟨ι, V, hVpc, hVref, hVcov⟩ := hml 𝒰X hUXo hUXcov
  let ι' : Type u := {i : ι // ∃ U ∈ 𝒰, V i ⊆ ext U}
  refine ⟨ι', fun i ↦ Subtype.val ⁻¹' V i.val, ?_, ?_, ?_⟩
  · intro z
    exact (hVpc z.val).preimage Subtype.val_injective
  · intro i
    obtain ⟨U, hU, hVU⟩ := i.property
    refine ⟨(hVref i.val).1.preimage continuous_subtypeVal, U, hU, ?_⟩
    intro z hz
    have : z ∈ Subtype.val ⁻¹' ext U := hVU hz
    rwa [(hext U (hUo U hU)).2] at this
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨i, hzi⟩ := mem_iUnion.1 (hVcov.symm ▸ Set.mem_univ z.val)
    obtain ⟨-, W, hW, hVW⟩ := hVref i
    rcases hW with rfl | ⟨U, hU, rfl⟩
    · exact absurd z.property (hVW hzi)
    · exact mem_iUnion.2 ⟨⟨i, U, hU, hVW⟩, hzi⟩

/-- Restricting a point-countable open cover with compact closures to a closed subspace. -/
theorem restrict_cover {X : Type u} [TopologicalSpace X] {ι ι' : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i)) (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable) {F : Set X} (hFc : IsClosed F)
    (f : ι' → ι) (hf : Injective f) (hFB : F ⊆ ⋃ j, U (f j)) :
    (∀ j, IsOpen (Subtype.val ⁻¹' U (f j) : Set F)) ∧
      (∀ j, IsCompact (closure (Subtype.val ⁻¹' U (f j) : Set F))) ∧
      (∀ x : F, {j | x ∈ (Subtype.val ⁻¹' U (f j) : Set F)}.Countable) ∧
      ⋃ j, (Subtype.val ⁻¹' U (f j) : Set F) = Set.univ := by
  refine ⟨fun j ↦ (hUo (f j)).preimage continuous_subtypeVal, fun j ↦ ?_,
    fun x ↦ (hUpc x.val).preimage hf, ?_⟩
  · have hcl : IsClosed (Subtype.val '' closure (Subtype.val ⁻¹' U (f j) : Set F)) :=
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
    exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
      ((hUcomp (f j)).of_isClosed_subset hcl
        ((image_closure_subset_closure_image continuous_subtypeVal).trans
          (closure_mono (image_preimage_subset _ _))))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hFB x.property)
    exact mem_iUnion.2 ⟨j, hj⟩

/-- Every point has an open neighbourhood meeting a discrete closed set in at most one point. -/
theorem exists_nhds_inter_subsingleton {X : Type u} [TopologicalSpace X] {D : Set X}
    (hDc : IsClosed D) [DiscreteTopology D] (z : X) :
    ∃ W : Set X, IsOpen W ∧ z ∈ W ∧ (W ∩ D).Subsingleton := by
  by_cases hz : z ∈ D
  · obtain ⟨W, hWo, hWeq⟩ := exists_isOpen_inter_eq_singleton hz
    refine ⟨W, hWo, (show z ∈ W ∩ D by rw [hWeq]; rfl).1, ?_⟩
    rw [hWeq]
    exact subsingleton_singleton
  · refine ⟨Dᶜ, hDc.isOpen_compl, hz, ?_⟩
    rw [compl_inter_self]
    exact subsingleton_empty

/-- The hypothesis supplied by the cardinal induction: spaces with small covers are paracompact. -/
def SmallCoverParacompact (κ : Cardinal.{u}) : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] [NormalSpace Y] [T2Space Y] [LocallyCompactSpace Y]
    {ι : Type u} {U : ι → Set Y}, (∀ i, IsOpen (U i)) → (∀ i, IsCompact (closure (U i))) →
    (∀ x : Y, {i : ι | x ∈ U i}.Countable) → (⋃ i, U i) = Set.univ → #ι < κ →
    IsMetaLindelof Y → ParacompactSpace Y

/-- A closed discrete set of fewer than `κ` points is separated, given `SmallCoverParacompact κ`. -/
theorem separate_small_closedDiscrete {X : Type u} [TopologicalSpace X] [NormalSpace X]
    [T2Space X] [LocallyCompactSpace X] {ι : Type u} {U : ι → Set X} {κ : Cardinal.{u}}
    (hgen : SmallCoverParacompact κ) (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i))) (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ) (hml : IsMetaLindelof X) {D : Set X} (hDc : IsClosed D)
    [DiscreteTopology D] (hD : #D < κ) :
    ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
      Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := by
  classical
  have hcov : ∀ d : D, ∃ i, d.val ∈ U i := fun d ↦ mem_iUnion.1 (hUcov.symm ▸ Set.mem_univ _)
  choose i hi using hcov
  let B : Set ι := range i
  have hB : #B < κ := Cardinal.mk_range_le.trans_lt hD
  have hDB : D ⊆ ⋃ j ∈ B, U j := fun d hd ↦ mem_iUnion₂.2 ⟨i ⟨d, hd⟩, mem_range_self _, hi _⟩
  obtain ⟨G, hGo, hDG, hGcl⟩ :=
    normal_exists_closure_subset hDc (isOpen_biUnion fun j _ ↦ hUo j) hDB
  let F := closure G
  have hFc : IsClosed F := isClosed_closure
  have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
  have : LocallyCompactSpace F := hFc.isClosedEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨h1, h2, h3, h4⟩ := restrict_cover hUo hUcomp hUpc hFc (Subtype.val : B → ι)
    Subtype.val_injective fun x hx ↦ by
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hGcl hx)
      exact mem_iUnion.2 ⟨⟨j, hj⟩, hxj⟩
  have : ParacompactSpace F := hgen F h1 h2 h3 h4 hB (isMetaLindelof_of_isClosed hml hFc)
  have : CollectionwiseNormalSpace F := collectionwiseNormalSpace_of_paracompactSpace
  let pt : D → F := fun d ↦ ⟨d.val, subset_closure (hDG d.property)⟩
  have hdisc : IsDiscreteFamily fun d : D ↦ ({pt d} : Set F) := by
    intro z
    obtain ⟨W, hWo, hzW, hWD⟩ := exists_nhds_inter_subsingleton hDc z.val
    refine ⟨Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, hzW, ?_⟩
    rintro d₁ d₂ ⟨y₁, hy₁W, hy₁⟩ ⟨y₂, hy₂W, hy₂⟩
    rw [mem_singleton_iff] at hy₁ hy₂
    subst hy₁ hy₂
    exact Subtype.ext (hWD ⟨hy₁W, d₁.property⟩ ⟨hy₂W, d₂.property⟩)
  obtain ⟨O', hO'o, hO'pt, hO'disj⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun d : D ↦ ({pt d} : Set F)) (fun _ ↦ isClosed_singleton) hdisc
  have hext : ∀ d, ∃ t : Set X, IsOpen t ∧ Subtype.val ⁻¹' t = O' d :=
    fun d ↦ isOpen_induced_iff.1 (hO'o d)
  choose t ht hteq using hext
  refine ⟨fun d ↦ G ∩ t d, fun d ↦ hGo.inter (ht d), fun d ↦ ⟨hDG d.property, ?_⟩, ?_⟩
  · have : pt d ∈ Subtype.val ⁻¹' t d := by rw [hteq]; exact hO'pt d rfl
    exact this
  · intro d₁ d₂ hne
    refine disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
    let p : F := ⟨x, subset_closure hx₁.1⟩
    have hp₁ : p ∈ O' d₁ := by rw [← hteq]; exact hx₁.2
    have hp₂ : p ∈ O' d₂ := by rw [← hteq]; exact hx₂.2
    exact disjoint_left.1 (hO'disj hne) hp₁ hp₂

/-- A closed discrete subset of the closure of fewer than `κ` cover members has fewer than `κ`
points. -/
theorem card_closedDiscrete_closure_lt {X : Type u} [TopologicalSpace X] [NormalSpace X]
    [T2Space X] [LocallyCompactSpace X] (hml : IsMetaLindelof X)
    (hsep : ∀ κ' : Cardinal.{u}, ℵ₀ < κ' → κ'.IsRegular → SepProp κ' X)
    {ι : Type u} {U : ι → Set X} (hUcomp : ∀ i, IsCompact (closure (U i)))
    {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) {S : Set ι} (hS : #S < κ) {D : Set X} (hDc : IsClosed D)
    [DiscreteTopology D] (hDV : D ⊆ closure (⋃ i ∈ S, U i)) : #D < κ := by
  classical
  let μ : Cardinal.{u} := max #S ℵ₀
  have hμ : ℵ₀ ≤ μ := le_max_right _ _
  have hμl : μ < Order.succ μ := Order.lt_succ μ
  have hl : ℵ₀ < Order.succ μ := hμ.trans_lt hμl
  have hSl : #S < Order.succ μ := (le_max_left _ _).trans_lt hμl
  let V := ⋃ i ∈ S, U i
  have hD2 := isClosed_discrete_of_subset hDc (show D \ V ⊆ D from sdiff_subset)
  have : DiscreteTopology ↥(D \ V) := hD2.2
  have h2 : #↥(D \ V) < Order.succ μ :=
    card_closedDiscrete_frontier_lt (X := X) hml hl (Cardinal.isRegular_succ hμ)
      (hsep _ hl (Cardinal.isRegular_succ hμ)) (fun j : S ↦ closure (U j.val))
      (fun j ↦ hUcomp j.val) hSl
      (fun x hx ↦ by
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨⟨j, hj⟩, subset_closure hxj⟩)
      hD2.1 fun x hx ↦ ⟨hDV hx.1, hx.2⟩
  have hcov : ∀ d : ↥(D ∩ V), ∃ j : S, d.val ∈ U j.val := fun d ↦ by
    obtain ⟨j, hj, hdj⟩ := mem_iUnion₂.1 d.property.2
    exact ⟨⟨j, hj⟩, hdj⟩
  choose f hf using hcov
  have h1 : #↥(D ∩ V) ≤ #S * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le f fun j ↦ by
    have hfin : (D ∩ closure (U j.val)).Finite := by
      have := isClosed_discrete_of_subset hDc (show D ∩ closure (U j.val) ⊆ D from
        inter_subset_left)
      exact ((hUcomp j.val).inter_left hDc).finite ⟨this.2⟩
    refine Cardinal.le_aleph0_iff_set_countable.2 ((hfin.preimage
      Subtype.val_injective.injOn).subset fun d hd ↦ ?_).countable
    simp only [mem_preimage, mem_singleton_iff] at hd
    exact ⟨d.property.1, subset_closure (hd ▸ hf d)⟩
  have h1' : #↥(D ∩ V) < Order.succ μ :=
    (h1.trans ((mul_le_mul' (le_max_left _ _) hμ).trans (Cardinal.mul_eq_self hμ).le)).trans_lt
      hμl
  have hD : #D < Order.succ μ := by
    calc #D = #↥(D ∩ V ∪ D \ V) := by rw [inter_union_sdiff]
      _ ≤ #↥(D ∩ V) + #↥(D \ V) := Cardinal.mk_union_le _ _
      _ < Order.succ μ := Cardinal.add_lt_of_lt hl.le h1' h2
  exact hD.trans_le (Order.succ_le_of_lt (max_lt hS hκ))

/-- The cardinal induction: a normal, locally compact, metalindelöf `T₂` space with a
point-countable open cover of size at most `κ` by sets with compact closures is paracompact,
assuming `SepProp` for every regular uncountable cardinal. -/
theorem gk_induction
    (hsepAll : ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y] (κ' : Cardinal.{u}),
      ℵ₀ < κ' → κ'.IsRegular → SepProp κ' Y) (κ : Cardinal.{u}) :
    ∀ {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X] [LocallyCompactSpace X]
      {ι : Type u} {U : ι → Set X},
      (∀ i, IsOpen (U i)) → (∀ i, IsCompact (closure (U i))) →
      (∀ x : X, {i : ι | x ∈ U i}.Countable) → (⋃ i, U i) = Set.univ → #ι ≤ κ →
      IsMetaLindelof X → ParacompactSpace X := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro X _ _ _ _ ι U hUo hUcomp hUpc hUcov hι hml
    by_cases hcnt : κ ≤ (ℵ₀ : Cardinal.{u})
    · have : Countable ι := Cardinal.mk_le_aleph0_iff.1 (hι.trans hcnt)
      have hLind : LindelofSpace X := isLindelof_univ_iff.1 <| by
        have hEq : (⋃ i : ι, closure (U i)) = Set.univ :=
          eq_univ_of_forall fun x ↦ by
            obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ Set.mem_univ x)
            exact mem_iUnion.2 ⟨i, subset_closure hi⟩
        rw [← hEq]
        exact isLindelof_iUnion_isCompact hUcomp
      exact TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
    · have hκinf : (ℵ₀ : Cardinal.{u}) < κ := lt_of_not_ge hcnt
      have hgen : SmallCoverParacompact κ := fun Y _ _ _ _ ι' U' h1 h2 h3 h4 h5 h6 ↦
        ih #ι' h5 h1 h2 h3 h4 le_rfl h6
      have hIH : ∀ (F : Set X), IsClosed F →
          ∀ (B : Set ι), #B < κ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F := by
        intro F hFc B hB hFB
        have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
        have : LocallyCompactSpace F := hFc.isClosedEmbedding_subtypeVal.locallyCompactSpace
        obtain ⟨h1, h2, h3, h4⟩ := restrict_cover hUo hUcomp hUpc hFc (Subtype.val : B → ι)
          Subtype.val_injective fun x hx ↦ by
            obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hFB hx)
            exact mem_iUnion.2 ⟨⟨j, hj⟩, hxj⟩
        exact hgen F h1 h2 h3 h4 hB (isMetaLindelof_of_isClosed hml hFc)
      have hcl : ∀ S : Set ι, ∃ B : Set ι, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ B, U i ∧
          #B ≤ max #S (ℵ₀ : Cardinal.{u}) := by
        intro S
        by_cases hS : #S < κ
        · let F := closure (⋃ i ∈ S, U i)
          have hFc : IsClosed F := isClosed_closure
          have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
          have : LocallyCompactSpace F := hFc.isClosedEmbedding_subtypeVal.locallyCompactSpace
          obtain ⟨h1, h2, h3, h4⟩ := restrict_cover hUo hUcomp hUpc hFc id injective_id
            fun x _ ↦ hUcov.symm ▸ Set.mem_univ x
          have hmlF := isMetaLindelof_of_isClosed hml hFc
          have hdense : closure (⋃ i ∈ S, (Subtype.val ⁻¹' U (id i) : Set F)) = Set.univ := by
            refine eq_univ_of_forall fun x ↦ closure_subtype.2 (closure_mono ?_ x.property)
            intro y hy
            obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hy
            exact ⟨⟨y, subset_closure hy⟩, mem_iUnion₂.2 ⟨j, hj, hyj⟩, rfl⟩
          have hcwhF : ∀ D : Set F, IsClosed D → DiscreteTopology D →
              ∃ O : D → Set F, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
                Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := fun D hDc _ ↦
            separate_small_closedDiscrete hgen h1 h2 h3 h4 hmlF hDc
              (card_closedDiscrete_closure_lt hmlF (hsepAll F) h2 hκinf hS hDc
                (hdense.symm ▸ Set.subset_univ _))
          obtain ⟨B, hB, hBc⟩ := normal_metalindelof_closure_cover_le_of_cwh h1 h2 h3 h4 hcwhF S
          refine ⟨B, fun x hx ↦ ?_, hBc⟩
          have hxF : (⟨x, hx⟩ : F) ∈ closure (⋃ i ∈ S, (Subtype.val ⁻¹' U (id i) : Set F)) :=
            hdense.symm ▸ Set.mem_univ _
          obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hB hxF)
          exact mem_iUnion₂.2 ⟨i, hi, hxi⟩
        · refine ⟨Set.univ, fun x _ ↦ ?_, ?_⟩
          · obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ Set.mem_univ x)
            exact mem_iUnion₂.2 ⟨i, Set.mem_univ i, hi⟩
          · rw [Cardinal.mk_univ]
            exact (hι.trans (le_of_not_gt hS)).trans (le_max_left _ _)
      rcases Cardinal.isRegular_or_isSingular hκinf.le with hreg | hsing
      · exact regular_step hκinf hreg hUo hUcomp hUpc hUcov hι hcl
          hml (hsepAll X κ hκinf hreg) hIH
      · exact singular_step hκinf hsing hUo hUcomp hUcov hι hcl hIH

end Induction

end TopologyByExample.MaMetaLindelof

end
end _Consolidated_003

-- Source: MaMetaLindelof/Separation.lean
section _Consolidated_004

/-!
# The separation property `SepProp`

Gruenhage and Koszmider proved that under `MA(ℵ₁)` every normal, locally compact, metalindelöf
Hausdorff space is paracompact. This file supplies the separation property `SepProp κ` for every
regular uncountable `κ` (from `MA(ℵ₁)` at `κ = ℵ₁`, and in ZFC above `ℵ₁`) and feeds it to the
cardinal induction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Ordinal Order TopologyByExample.OpenProblems TopologyByExample.SetTheory

namespace TopologyByExample.MaMetaLindelof

universe u

/-- A colouring of a stationary set with a stationary colour class whose members are good gives the
conclusion of `SepProp`. -/
theorem sepProp_conclusion_of_coloring {κ : Cardinal.{u}} {X : Type*} {T : Set κ.ord.ToType}
    (B Y : κ.ord.ToType → Set X) {C : Type*} (c : T → C)
    (hfib : ∃ n, IsStationary (Subtype.val '' (c ⁻¹' {n})))
    (hgood : ∀ t : T, (Y t \ ⋃ s ∈ {s : T | s ≠ t ∧ c s = c t}, B s).Infinite) :
    ∃ A ⊆ T, IsStationary A ∧ ∀ α ∈ A, (Y α \ ⋃ β ∈ {β | β ∈ A ∧ β ≠ α}, B β).Infinite := by
  obtain ⟨n, hn⟩ := hfib
  refine ⟨Subtype.val '' (c ⁻¹' {n}), ?_, hn, ?_⟩
  · rintro _ ⟨t, _, rfl⟩
    exact t.property
  rintro _ ⟨t, htn, rfl⟩
  refine (hgood t).mono (sdiff_subset_sdiff_right ?_)
  intro x hx
  obtain ⟨_, ⟨⟨s, hsn, rfl⟩, hne⟩, hxs⟩ := mem_iUnion₂.1 hx
  simp only [mem_preimage, mem_singleton_iff] at hsn htn
  exact mem_iUnion₂.2 ⟨s, ⟨fun h ↦ hne (h ▸ rfl), hsn.trans htn.symm⟩, hxs⟩

/-- A stationary set split into fewer colour classes than `cof` has a stationary class. -/
theorem exists_isStationary_fiber {α : Type u} [LinearOrder α] [WellFoundedLT α]
    (hα : Order.cof α ≠ ℵ₀) {T : Set α} (hT : IsStationary T) {C : Type u} (c : T → C)
    (hC : #C < Order.cof α) : ∃ n, IsStationary (Subtype.val '' (c ⁻¹' {n})) := by
  have hU : T = ⋃ n, Subtype.val '' (c ⁻¹' {n}) := by
    ext x
    simp only [mem_iUnion, mem_image, mem_preimage, mem_singleton_iff]
    exact ⟨fun hx ↦ ⟨_, ⟨x, hx⟩, rfl, rfl⟩, fun ⟨_, t, _, ht⟩ ↦ ht ▸ t.property⟩
  rw [hU] at hT
  exact (isStationary_iUnion_iff hα (by simpa only [lift_eq_id, id_eq] using hC)).1 hT

/-- In ZFC, `SepProp κ` holds for every regular `κ > ℵ₁`. -/
theorem sepProp_of_aleph1_lt {κ : Cardinal.{u}} (hκ : ℵ₁ < κ) (hreg : κ.IsRegular)
    (X : Type u) [TopologicalSpace X] : SepProp κ X := by
  intro T hT B Y _ hBpc hYc hY
  have hcof : Order.cof κ.ord.ToType = κ := by rw [Ordinal.cof_toType, hreg.cof_ord]
  obtain ⟨C, c, hC, hdisj⟩ := exists_aleph1_coloring_of_pointCountable
    (fun t : T ↦ B t.val) (fun t : T ↦ Y t.val)
    (fun x ↦ ((hBpc x).preimage Subtype.val_injective).mono fun t ht ↦
      (show t.val ∈ {α | α ∈ T ∧ x ∈ B α} from ⟨t.property, ht⟩)) (fun t ↦ hYc t.val t.property)
  refine sepProp_conclusion_of_coloring B Y c
    (exists_isStationary_fiber (by rw [hcof]; exact (aleph0_lt_aleph_one.trans hκ).ne') hT c
      (by rw [hcof]; exact hC.trans_lt hκ)) fun t ↦ ?_
  have hYi : (Y t).Infinite := by
    simpa using hY t.val t.property ∅ (by simp)
  convert hYi using 1
  refine sdiff_eq_left.2 (disjoint_iUnion₂_right.2 fun s hs ↦ ?_)
  exact (hdisj s t hs.1 hs.2).symm

/-- Under `MA(ℵ₁)`, `SepProp ℵ₁` holds for every Hausdorff space. -/
theorem sepProp_aleph1_of_martinsAxiom (hMA : MartinsAxiomKappa (ℵ₁ : Cardinal.{0}))
    (X : Type) [TopologicalSpace X] [T2Space X] : SepProp (ℵ₁ : Cardinal.{0}) X := by
  classical
  intro T hT B Y hBc hBpc hYc hY
  have hcof : Order.cof (ℵ₁ : Cardinal.{0}).ord.ToType = ℵ₁ := by
    rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  have hTc : #T ≤ ℵ₁ := (Cardinal.mk_set_le T).trans (Cardinal.mk_ord_toType _).le
  obtain ⟨c, hc⟩ := exists_nat_coloring_of_martinsAxiom hMA hTc
    (fun t : T ↦ B t.val) (fun t : T ↦ Y t.val) (fun t : T ↦ hBc t.val t.property)
    (fun x ↦ ((hBpc x).preimage Subtype.val_injective).mono fun (t : T) ht ↦
      (show t.val ∈ {α | α ∈ T ∧ x ∈ B α} from ⟨t.property, ht⟩))
    (fun t : T ↦ hYc t.val t.property)
    (fun (t : T) F htF ↦ by
      have h := hY t.val t.property (F.map (Function.Embedding.subtype _)) (by
        intro β hβ
        obtain ⟨s, hs, rfl⟩ := Finset.mem_map.1 hβ
        exact ⟨s.property, fun h ↦ htF (Subtype.ext h ▸ hs)⟩)
      convert h using 2
      ext x
      simp)
  have hcne : Order.cof (ℵ₁ : Cardinal.{0}).ord.ToType ≠ ℵ₀ := by
    rw [hcof]; exact aleph0_lt_aleph_one.ne'
  refine sepProp_conclusion_of_coloring B Y c ?_ hc
  have hU : T = ⋃ n, Subtype.val '' (c ⁻¹' {n}) := by
    ext x
    simp only [mem_iUnion, mem_image, mem_preimage, mem_singleton_iff]
    exact ⟨fun hx ↦ ⟨_, ⟨x, hx⟩, rfl, rfl⟩, fun ⟨_, t, _, ht⟩ ↦ ht ▸ t.property⟩
  rw [hU] at hT
  exact (isStationary_iUnion_iff_of_countable hcne).1 hT

/-- Under `MA(ℵ₁)`, `SepProp κ` holds for every regular uncountable `κ`. -/
theorem sepProp_of_martinsAxiom (hMA : MartinsAxiomKappa (ℵ₁ : Cardinal.{0}))
    (X : Type) [TopologicalSpace X] [T2Space X] (κ : Cardinal.{0}) (hκ : ℵ₀ < κ)
    (hreg : κ.IsRegular) : SepProp κ X := by
  rcases (show ℵ₁ ≤ κ from succ_aleph0 ▸ Order.succ_le_of_lt hκ).eq_or_lt with h | h
  · subst h
    exact sepProp_aleph1_of_martinsAxiom hMA X
  · exact sepProp_of_aleph1_lt h hreg X

end TopologyByExample.MaMetaLindelof

end
end _Consolidated_004
