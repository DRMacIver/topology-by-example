/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThetaSpace
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.SmallClasses

/-!
# Two ultrafilter limits with shared and private sequences

The shared sequence prevents Hausdorff separation. Each limit has an additional
private sequence which allows the other limit to be excluded by a regular open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SharedUltrafilter

/-- Three rows of isolated points and two added limits. -/
inductive Space
  /-- The common row is labelled by none and the private rows by the limits. -/
  | dot (i : Option Bool) (n : ℕ)
  /-- A limit of the common row and the corresponding private row. -/
  | tip (b : Bool)

open Space

private def code : Space → Bool ⊕ (Option Bool × ℕ)
  | tip b => .inl b
  | dot i n => .inr (i, n)

instance : Countable Space := by
  apply Function.Injective.countable (f := code)
  rintro (_ | _) (_ | _) h <;> simp_all [code]

instance : Nontrivial Space := ⟨tip false, tip true, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ b, tip b ∈ U → ∀ i : Option Bool, i = none ∨ i = some b →
    dot i ⁻¹' U ∈ hyperfilter ℕ
  isOpen_univ _ _ _ _ := univ_mem
  isOpen_inter _ _ hu hv b h i hi := inter_mem (hu b h.1 i hi) (hv b h.2 i hi)
  isOpen_sUnion _ hu := by
    rintro b ⟨V, hv, hx⟩ i hi
    exact mem_of_superset (hu _ hv b hx i hi) (preimage_mono (subset_sUnion_of_mem hv))

private theorem isolated (i : Option Bool) (n : ℕ) : IsOpen ({dot i n} : Set Space) :=
  fun _ h ↦ by cases h

instance : T1Space Space := by
  constructor
  rintro (⟨i, n⟩ | b) <;> apply isOpen_compl_iff.mp <;> intro _ _ j _
  · apply hyperfilter_le_cofinite
    exact (eventually_cofinite_ne n).mono fun _ h e ↦ h (dot.inj e).2
  exact mem_of_superset univ_mem fun _ _ h ↦ by cases h

/-- The common row meets the intersection of any two neighbourhoods of the limits. -/
theorem not_t2 : ¬ T2Space Space := by
  intro _
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (show tip false ≠ tip true by simp)
  obtain ⟨n, hn, hm⟩ := Filter.nonempty_of_mem (inter_mem (hu _ hx none (.inl rfl))
    (hv _ hy none (.inl rfl)))
  exact disjoint_left.mp hd hn hm

instance : ParacompactSpace Space := by
  apply paracompactSpace_of_compact_and_isolated (finite_range tip).isCompact
  rintro (⟨i, n⟩ | b) h
  · exact isolated i n
  exact (h (mem_range_self _)).elim

instance : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ i n, dot i n ∈ S
  · obtain ⟨i, n, hn⟩ := h
    exact ⟨_, hn, _, (isolated i n).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨⟨i, n⟩ | b, hx⟩ := hs
  · exact (h ⟨i, n, hx⟩).elim
  refine ⟨_, hx, {tip (!b)}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds (by simp), ?_⟩
  rintro (⟨i, n⟩ | a) ⟨ha, hS⟩
  · exact (h ⟨i, n, hS⟩).elim
  cases a <;> cases b <;> simp_all

private def basic (b : Bool) (A : Set ℕ) : Set Space := {x | match x with
  | tip a => a = b
  | dot i n => (i = none ∨ i = some b) ∧ n ∈ A}

private theorem basic_open (b : Bool) {A : Set ℕ} (ha : A ∈ hyperfilter ℕ) :
    IsOpen (basic b A) := by
  intro a h i hi
  change a = b at h
  subst a
  exact mem_of_superset ha fun _ hn ↦ ⟨hi, hn⟩

private theorem dot_mem {i : Option Bool} {n : ℕ} {U : Set Space}
    (h : dot i n ∈ closure U) : dot i n ∈ U := by
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp h _ (isolated i n) rfl
  exact hx

instance : SemiregularSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ (show IsRegularOpen _ from h).isOpen) ?_⟩
  rintro (⟨i, n⟩ | b) U hx hu
  · refine ⟨{dot i n}, ?_, rfl, singleton_subset_iff.mpr hx⟩
    change interior (closure {dot i n}) = _
    rw [isClosed_singleton.closure_eq, (isolated i n).interior_eq]
  let A := dot none ⁻¹' U ∩ dot (some b) ⁻¹' U
  have ha : A ∈ hyperfilter ℕ := inter_mem (hu _ hx _ (.inl rfl)) (hu _ hx _ (.inr rfl))
  refine ⟨_, isRegularOpen_interior_closure (basic b A),
    (basic_open b ha).subset_interior_closure rfl, ?_⟩
  rintro (⟨j, m⟩ | a) h
  · obtain ⟨rfl | rfl, hl, hr⟩ : (j = none ∨ j = some b) ∧ m ∈ A := dot_mem (interior_subset h)
    · exact hl
    exact hr
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem
    ((show IsOpen (interior (closure (basic b A))) from isOpen_interior) a h (some a) (.inr rfl))
  have he : some a = none ∨ some a = some b := (dot_mem (interior_subset hn)).1
  have : a = b := by simpa using he
  exact this.symm ▸ hx

private def index : Space → ℕ
  | dot _ n => n
  | tip _ => 0

instance : AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hc : IsSeqCompact K := isSeqCompact_iff_seqCompactSpace.mpr
    seqCompactSpace_of_compactSpace_of_countable
  by_contra hi
  let e := (Set.Infinite.sdiff (show K.Infinite from hi) (finite_range tip)).natEmbedding
  let u : ℕ → Space := fun n ↦ e n
  obtain ⟨x, _, φ, hφ, ht⟩ := hc (x := u) (fun n ↦ (e n).property.1)
  cases x with
  | dot i n =>
    have hinj : Function.Injective (u ∘ φ) :=
      (Subtype.val_injective.comp e.injective).comp hφ.injective
    have he := (hinj.tendsto_cofinite.mono_left atTop_le_cofinite).eventually
      (finite_singleton (dot i n)).eventually_cofinite_notMem
    obtain ⟨_, h, h'⟩ := (he.and (ht.eventually ((isolated i n).eventually_mem rfl))).exists
    exact h h'
  | tip b =>
    apply ThetaSpace.not_tendsto_hyperfilter (index ∘ u ∘ φ)
    refine tendsto_def.mpr fun A ha ↦ ?_
    filter_upwards [ht.eventually ((basic_open b ha).eventually_mem rfl)] with n hn
    have h : (u ∘ φ) n ∉ range tip := (e (φ n)).property.2
    change index ((u ∘ φ) n) ∈ A
    generalize (u ∘ φ) n = x at h hn ⊢
    cases x with
    | tip a => exact (h (mem_range_self _)).elim
    | dot i m => exact hn.2

end TopologyByExample.SharedUltrafilter
