/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import Mathlib.Order.Filter.Cocardinal
import all TopologyByExample.Theorems.FixedMore

/-!
# An uncountable set with an ultrafilter of open sets

Let `p` be an ultrafilter on the real numbers that contains all sets with countable complement, and
let the nonempty open sets be the members of `p`. Any two nonempty open sets meet, and no countable
set is dense. A map without fixed points has a finite colouring that it changes at every point, and
one colour class belongs to `p`, so every autohomeomorphism has a fixed point. A permutation that
moves finitely many points is a homeomorphism, which gives strong local homogeneity. Compact sets
are finite, so the homeomorphisms `y ↦ x ↦ z ↦ y` converge to the identity as `y` leaves every
finite set and `z` runs along `p`. The inverses send `x` to `y` and need not converge.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterOpens

private instance : (cocountable : Filter ℝ).NeBot :=
  neBot_iff.2 fun h ↦ not_countable_univ (α := ℝ) <| by
    simpa using mem_cocountable.1 (empty_mem_iff_bot.2 h)

private noncomputable def p : Ultrafilter ℝ := Ultrafilter.of cocountable

private theorem mem_of_countable {s : Set ℝ} (h : s.Countable) : sᶜ ∈ p :=
  Ultrafilter.of_le _ (mem_cocountable.2 (by rwa [compl_compl]))

/-- The real numbers as a set. -/
private def Space : Type := ℝ

private instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → U ∈ p
  isOpen_univ := fun _ ↦ univ_mem
  isOpen_inter _ _ hU hV h := inter_mem (hU h.left) (hV h.right)
  isOpen_sUnion S hS := by
    rintro ⟨x, U, hU, hx⟩
    exact mem_of_superset (hS U hU ⟨x, hx⟩) (subset_sUnion_of_mem hU)

private theorem isOpen_iff {U : Set Space} : IsOpen U ↔ (U.Nonempty → U ∈ p) := Iff.rfl

private theorem isClosed_of_countable {s : Set Space} (h : s.Countable) : IsClosed s :=
  ⟨fun _ ↦ mem_of_countable h⟩

private instance : T1Space Space := ⟨fun x ↦ isClosed_of_countable (countable_singleton x)⟩

private instance : PreirreducibleSpace Space where
  isPreirreducible_univ U V hU hV := by
    rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨z, hz⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hU ⟨x, hx⟩) (hV ⟨y, hy⟩))
    exact ⟨z, mem_univ _, hz⟩

private theorem fixed : HomeomorphismFixedPointProperty Space where
  out h := by
    by_contra! hf
    obtain ⟨c, hc⟩ := UltrafilterTopology.exists_coloring hf
    obtain ⟨i, hi⟩ : ∃ i, {x | c x = i} ∈ p := by
      obtain ⟨i, hi⟩ := (Ultrafilter.eventually_exists_iff (f := p)
        (P := fun i x ↦ c x = i)).mp (Eventually.of_forall fun x ↦ ⟨c x, rfl⟩)
      exact ⟨i, hi⟩
    have ho : IsOpen (h ⁻¹' {x | c x = i}) := (isOpen_iff.2 fun _ ↦ hi).preimage h.continuous
    obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem hi
    obtain ⟨y, hy, hy'⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem hi (ho ⟨h.symm x, (congrArg c (h.apply_symm_apply x)).trans hx⟩))
    exact hc y (Eq.trans hy' (Eq.symm hy))

private theorem isOpen_preimage {e : Space ≃ Space} {S : Set Space} (hS : S.Finite)
    (he : ∀ x, x ∉ S → e x = x) {U : Set Space} (hU : IsOpen U) : IsOpen (e ⁻¹' U) := by
  rintro ⟨x, hx⟩
  refine mem_of_superset (inter_mem (hU ⟨e x, hx⟩) (mem_of_countable hS.countable)) ?_
  rintro y ⟨hy, hyS⟩
  change e y ∈ U
  rwa [he y hyS]

/-- A permutation that moves finitely many points is a homeomorphism. -/
private def homeo (e : Space ≃ Space) (S : Set Space) (hS : S.Finite)
    (he : ∀ x, x ∉ S → e x = x) : Space ≃ₜ Space where
  toEquiv := e
  continuous_toFun := continuous_def.2 fun _ ↦ isOpen_preimage hS he
  continuous_invFun := continuous_def.2 fun _ ↦ isOpen_preimage (e := e.symm) hS fun x hx ↦ by
    rw [Equiv.symm_apply_eq, he x hx]

private theorem slh : StronglyLocallyHomogeneousSpace Space where
  out x W hW hx := by
    classical
    refine ⟨W, hW, hx, Subset.rfl, fun a ha b hb ↦
      ⟨homeo (Equiv.swap a b) {a, b} (toFinite _) fun y hy ↦ ?_, Equiv.swap_apply_left a b,
        fun z hz ↦ ?_⟩⟩
    · simp only [mem_insert_iff, mem_singleton_iff, not_or] at hy
      exact Equiv.swap_apply_of_ne_of_ne hy.1 hy.2
    · exact Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (h ▸ ha)) fun h ↦ hz (h ▸ hb)

private theorem not_dense {D : Set Space} (hc : D.Countable) : ¬Dense D := by
  intro h
  obtain ⟨y, hy⟩ := Ultrafilter.nonempty_of_mem (mem_of_countable hc)
  obtain ⟨z, hz, hz'⟩ := h.inter_open_nonempty Dᶜ (isClosed_of_countable hc).isOpen_compl ⟨y, hy⟩
  exact hz hz'

private theorem finite_of_isCompact {K : Set Space} (hK : IsCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨J, hJK, hJc, hJ⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun j : Space ↦ (J \ {j})ᶜ)
    (fun j ↦ (isClosed_of_countable (hJc.mono sdiff_subset)).isOpen_compl) fun x _ ↦
      mem_iUnion.2 ⟨x, fun h ↦ h.2 rfl⟩
  refine hJ (t.finite_toSet.subset fun j hj ↦ ?_)
  obtain ⟨i, hi, hji⟩ := mem_iUnion₂.1 (ht (hJK hj))
  have : j = i := by
    by_contra hne
    exact hji ⟨hj, hne⟩
  exact this ▸ hi

private theorem exists_nhd : ∃ U : Set ℝ, IsOpen (X := Space) U ∧ (0 : ℝ) ∈ U ∧ Uᶜ.Infinite := by
  rcases p.mem_or_compl_mem (Ici 0) with h | h
  · refine ⟨Ici (0 : ℝ), fun _ ↦ h, le_refl (0 : ℝ), ?_⟩
    have : (Ici (0 : ℝ))ᶜ.Infinite := by
      rw [compl_Ici]
      exact Iio_infinite 0
    exact this
  · refine ⟨Iic (0 : ℝ), fun _ ↦ mem_of_superset h fun x hx ↦ (not_le.1 hx).le,
      le_refl (0 : ℝ), ?_⟩
    have : (Iic (0 : ℝ))ᶜ.Infinite := by
      rw [compl_Iic]
      exact Ioi_infinite 0
    exact this

private theorem not_group : ¬CompactOpenHomeoGroup Space := by
  classical
  intro hG
  obtain ⟨U, hU, h0, hi⟩ :
    ∃ U : Set Space, IsOpen U ∧ (0 : ℝ) ∈ U ∧ Uᶜ.Infinite := exists_nhd
  let x : Space := (0 : ℝ)
  let e (q : Space × Space) : Space ≃ Space := (Equiv.swap x q.1).trans (Equiv.swap q.1 q.2)
  have he (q : Space × Space) (w : Space) (hw : w ∉ ({x, q.1, q.2} : Set Space)) : e q w = w := by
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hw
    change Equiv.swap q.1 q.2 (Equiv.swap x q.1 w) = w
    rw [Equiv.swap_apply_of_ne_of_ne hw.1 hw.2.1, Equiv.swap_apply_of_ne_of_ne hw.2.1 hw.2.2]
  let h (q : Space × Space) : Space ≃ₜ Space := homeo (e q) {x, q.1, q.2} (toFinite _) (he q)
  have hx (q : Space × Space) : h q x = q.2 := by
    change Equiv.swap q.1 q.2 (Equiv.swap x q.1 x) = _
    rw [Equiv.swap_apply_left, Equiv.swap_apply_left]
  have hy (q : Space × Space) (h₁ : x ≠ q.1) (h₂ : x ≠ q.2) : (h q).symm x = q.1 := by
    rw [Homeomorph.symm_apply_eq]
    change _ = Equiv.swap q.1 q.2 (Equiv.swap x q.1 q.1)
    rw [Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne h₁ h₂]
  let l : Filter (Space × Space) := (cofinite ⊓ 𝓟 Uᶜ) ×ˢ (p : Filter ℝ)
  have : (cofinite ⊓ 𝓟 Uᶜ).NeBot := hi.cofinite_inf_principal_neBot
  have : l.NeBot := prod_neBot.2 ⟨this, p.neBot⟩
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  have hl : Tendsto h l (𝓝 (Homeomorph.refl Space)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK V hV hKV
    have hf := finite_of_isCompact hK
    rcases K.eq_empty_or_nonempty with rfl | ⟨k, hk⟩
    · exact Eventually.of_forall fun _ ↦ mapsTo_empty _ _
    have h₁ : ∀ᶠ q in l, q.1 ∈ Kᶜ := tendsto_fst.eventually
      (mem_inf_of_left hf.compl_mem_cofinite)
    have h₂ : ∀ᶠ q in l, q.2 ∈ V ∩ Kᶜ := tendsto_snd.eventually
      (inter_mem (hV ⟨k, hKV hk⟩) (mem_of_countable hf.countable))
    filter_upwards [h₁, h₂] with q hq₁ hq₂ w hw
    change h q w ∈ V
    by_cases hwx : w = x
    · rw [hwx, hx]
      exact hq₂.1
    · have : h q w = w := he q w (by
        simp only [mem_insert_iff, mem_singleton_iff, not_or]
        exact ⟨hwx, fun h ↦ hq₁ (h ▸ hw), fun h ↦ hq₂.2 (h ▸ hw)⟩)
      rw [this]
      exact hKV hw
  have hs := (hG.continuous_symm.tendsto (Homeomorph.refl Space)).comp hl
  have hev : Continuous fun f : Space ≃ₜ Space ↦ f x :=
    (ContinuousEvalConst.continuous_eval_const (F := C(Space, Space)) x).comp
      (continuous_induced_dom (f := Homeomorph.toContinuousMap))
  have h₁ := ((hev.tendsto _).comp hs).eventually_mem (hU.mem_nhds h0)
  have h₂ : ∀ᶠ q in l, q.1 ∈ Uᶜ ∧ q.1 ≠ x := tendsto_fst.eventually
    (inter_mem (mem_inf_of_right (mem_principal_self _))
      (mem_inf_of_left (finite_singleton x).compl_mem_cofinite))
  have h₃ : ∀ᶠ q in l, q.2 ≠ x := tendsto_snd.eventually
    (mem_of_countable (countable_singleton x))
  obtain ⟨q, hq₁, hq₂, hq₃⟩ := (h₁.and (h₂.and h₃)).exists
  refine hq₂.1 ?_
  rw [← hy q hq₂.2.symm hq₃.symm]
  exact hq₁

open FrontierMined in
/-- The space of real numbers with the members of an ultrafilter as nonempty open sets. -/
theorem op11559 : HomeomorphismObstructionRowMUA11559 :=
  ⟨Space, inferInstance, inferInstance, not_group, fixed, slh,
    ⟨fun _ _ hc hd ↦ (not_dense hc hd).elim⟩, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.UltrafilterOpens
