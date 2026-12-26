/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TameFew
import Mathlib.Topology.Sequences
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# A coarse topology on the punctured Cantor group

The proper closed sets of the space `W` are the relatively closed sets of the punctured Cantor
group which, up to few points, are covered by finitely many translates of the generic sequences.
The homeomorphisms of `W` are exactly the restrictions of the homeomorphisms of the Cantor group
that fix `0` and move points by finitely many different amounts.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TamePieces

/-- The nonzero elements of the Cantor group, with their usual topology. -/
@[expose] public def Y : Type := {x : C // x ≠ 0}

public instance : TopologicalSpace Y := inferInstanceAs (TopologicalSpace {x : C // x ≠ 0})

/-- The inclusion. -/
@[expose] public def val (x : Y) : C := Subtype.val x

public theorem val_ne (x : Y) : val x ≠ 0 := Subtype.property x

public theorem val_injective : Injective val := Subtype.val_injective

public theorem continuous_val : Continuous val := continuous_subtypeVal

public theorem isOpenEmbedding_val : IsOpenEmbedding val :=
  isOpen_compl_singleton.isOpenEmbedding_subtypeVal

/-- The translates of sequences with indices in `J`. -/
@[expose] public def shifts (J : Set (Wild × C)) : Set C :=
  ⋃ j ∈ J, {w | w + j.2 ∈ range (seq j.1)}

/-- The closed sets that are covered by translates of sequences up to few points. -/
@[expose] public def Tame (E : Set Y) : Prop :=
  IsClosed E ∧ ∃ J : Set (Wild × C), J.Finite ∧ Few (val '' E \ shifts J)

public theorem Tame.subset {E E' : Set Y} (h : Tame E) (hE : E' ⊆ E) (hc : IsClosed E') :
    Tame E' := by
  obtain ⟨-, J, hJ, h⟩ := h
  exact ⟨hc, J, hJ, h.mono (sdiff_subset_sdiff_left (image_mono hE))⟩

public theorem tame_of_few {E : Set Y} (hc : IsClosed E) (h : Few (val '' E)) : Tame E :=
  ⟨hc, ∅, finite_empty, h.mono sdiff_subset⟩

public theorem Tame.union {E E' : Set Y} (h : Tame E) (h' : Tame E') : Tame (E ∪ E') := by
  obtain ⟨hc, J, hJ, h⟩ := h
  obtain ⟨hc', J', hJ', h'⟩ := h'
  refine ⟨hc.union hc', J ∪ J', hJ.union hJ', (h.union h').mono ?_⟩
  rintro x ⟨⟨y, hy, rfl⟩, hx⟩
  rw [shifts, biUnion_union] at hx
  rcases hy with hy | hy
  · exact .inl ⟨⟨y, hy, rfl⟩, fun h ↦ hx (.inl h)⟩
  · exact .inr ⟨⟨y, hy, rfl⟩, fun h ↦ hx (.inr h)⟩

public theorem tame_singleton (x : Y) : Tame {x} := by
  have : T1Space Y := inferInstanceAs (T1Space {x : C // x ≠ 0})
  exact tame_of_few isClosed_singleton (few_of_finite ((finite_singleton x).image _))

private theorem shifts_countable {J : Set (Wild × C)} (hJ : J.Finite) : (shifts J).Countable := by
  refine hJ.countable.biUnion fun j _ ↦ ?_
  exact (countable_range (seq j.1)).preimage (add_left_injective j.2)

public theorem Tame.countable {E : Set Y} (h : Tame E) : E.Countable := by
  obtain ⟨-, J, hJ, h⟩ := h
  refine (((h.countable.union (shifts_countable hJ)).mono ?_).preimage val_injective).mono
    (subset_preimage_image val E)
  intro x hx
  by_cases hxs : x ∈ shifts J
  · exact .inr hxs
  · exact .inl ⟨hx, hxs⟩

public theorem not_countable_univ : ¬ (univ : Set Y).Countable := by
  intro h
  have h1 : (univ : Set C).Countable := by
    refine ((h.image val).union (countable_singleton 0)).mono fun x _ ↦ ?_
    by_cases hx : x = 0
    · exact .inr hx
    · exact .inl ⟨⟨x, hx⟩, trivial, rfl⟩
  have h2 := h1.le_aleph0
  rw [Cardinal.mk_univ, mk_C] at h2
  exact h2.not_gt Cardinal.aleph0_lt_continuum

public theorem not_tame_univ : ¬ Tame univ := fun h ↦ not_countable_univ h.countable

/-- The space with the coarse topology. -/
@[expose] public def W : Type := Y

/-- The coarse topology. -/
public instance : TopologicalSpace W :=
  TopologicalSpace.ofClosed {E : Set Y | E = univ ∨ Tame E}
    (.inr (tame_of_few isClosed_empty (few_of_finite (finite_empty.image val))))
    (fun A hA ↦ by
      by_cases h : ∀ E ∈ A, E = univ
      · exact .inl (sInter_eq_univ.2 h)
      · push Not at h
        obtain ⟨E, hE, hEu⟩ := h
        refine .inr (((hA hE).resolve_left hEu).subset (sInter_subset_of_mem hE) ?_)
        refine isClosed_sInter fun D hD ↦ ?_
        rcases hA hD with rfl | h
        · exact isClosed_univ
        · exact h.1)
    (fun E hE D hD ↦ by
      rcases hE with rfl | hE
      · exact .inl (univ_union D)
      rcases hD with rfl | hD
      · exact .inl (union_univ E)
      · exact .inr (hE.union hD))

public theorem isClosed_iff {E : Set W} : IsClosed E ↔ E = univ ∨ Tame E :=
  isOpen_compl_iff.symm.trans (by
    change Eᶜᶜ ∈ {E : Set Y | E = univ ∨ Tame E} ↔ _
    rw [compl_compl]
    rfl)

/-! ### Homeomorphisms of the coarse space -/

open Classical in
/-- The extension of a permutation to the whole group that fixes `0`. -/
private noncomputable def ext (σ : Y ≃ Y) : C ≃ C where
  toFun x := if h : x = 0 then 0 else val (σ ⟨x, h⟩)
  invFun x := if h : x = 0 then 0 else val (σ.symm ⟨x, h⟩)
  left_inv x := by
    by_cases h : x = 0
    · simp [h]
    · have h1 : ¬ val (σ ⟨x, h⟩) = 0 := val_ne _
      simp only [h, h1, dite_false]
      exact congrArg val (σ.symm_apply_apply ⟨x, h⟩)
  right_inv x := by
    by_cases h : x = 0
    · simp [h]
    · have h1 : ¬ val (σ.symm ⟨x, h⟩) = 0 := val_ne _
      simp only [h, h1, dite_false]
      exact congrArg val (σ.apply_symm_apply ⟨x, h⟩)

private theorem ext_zero (σ : Y ≃ Y) : ext σ 0 = 0 := by simp [ext]

private theorem ext_val (σ : Y ≃ Y) (x : Y) : ext σ (val x) = val (σ x) := by
  have : ¬ val x = 0 := val_ne x
  simp only [ext, Equiv.coe_fn_mk, this, dite_false]
  rfl

private theorem ext_symm (σ : Y ≃ Y) : (ext σ).symm = ext σ.symm := rfl

/-- Limits of images of convergent sequences, when the limit is not `0`. -/
private theorem limit_eq {σ : Y ≃ Y} (h : ∀ E, Tame E → Tame (σ '' E)) {u : ℕ → C} {x z : C}
    (hu : Tendsto u atTop (𝓝 x)) (hz : Tendsto (fun n ↦ ext σ (u n)) atTop (𝓝 z)) (hz0 : z ≠ 0) :
    z = ext σ x := by
  have key : ∀ N, z ∈ ext σ '' (u '' Ici N ∪ {x}) := by
    intro N
    let T : Set C := u '' Ici N ∪ {x}
    have hT : IsClosed T := by
      have h1 : T = insert x (range fun n ↦ u (n + N)) := by
        ext w
        simp only [T, union_singleton, mem_insert_iff, mem_image, mem_Ici, mem_range]
        refine or_congr_right ⟨?_, ?_⟩
        · rintro ⟨n, hn, rfl⟩; exact ⟨n - N, by rw [Nat.sub_add_cancel hn]⟩
        · rintro ⟨n, rfl⟩; exact ⟨n + N, Nat.le_add_left _ _, rfl⟩
      rw [h1]
      exact ((tendsto_add_atTop_iff_nat N).2 hu).isCompact_insert_range.isClosed
    have h2 : Tame (val ⁻¹' T) := tame_of_few (hT.preimage continuous_val)
      ((few_of_tendsto hu N).mono (image_preimage_subset _ _))
    have h3 := (h _ h2).1
    have h4 : (⟨z, hz0⟩ : Y) ∈ closure (σ '' (val ⁻¹' T)) := by
      rw [isOpenEmbedding_val.isInducing.closure_eq_preimage_closure_image]
      refine mem_closure_of_tendsto hz ?_
      filter_upwards [hz.eventually (isOpen_compl_singleton.mem_nhds hz0), eventually_ge_atTop N]
        with n hn hnN
      have hn0 : u n ≠ 0 := fun h0 ↦ hn (by rw [h0, ext_zero]; rfl)
      exact ⟨σ ⟨u n, hn0⟩, ⟨⟨u n, hn0⟩, .inl ⟨n, hnN, rfl⟩, rfl⟩, (ext_val σ ⟨u n, hn0⟩).symm⟩
    rw [h3.closure_eq] at h4
    obtain ⟨y, hy, hyz⟩ := h4
    exact ⟨val y, hy, by rw [ext_val, hyz]; rfl⟩
  by_contra hne
  have hw : ∀ N, ∃ n ≥ N, u n = (ext σ).symm z := by
    intro N
    obtain ⟨w, hw | hw, hwz⟩ := key N
    · obtain ⟨n, hn, rfl⟩ := hw
      exact ⟨n, hn, by rw [← hwz, Equiv.symm_apply_apply]⟩
    · exact (hne (by rw [← hwz, hw])).elim
  have h5 : x = (ext σ).symm z := by
    by_contra h6
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hu.eventually (isOpen_compl_singleton.mem_nhds h6))
    obtain ⟨n, hn, hn'⟩ := hw N
    exact hN n hn hn'
  exact hne (by rw [h5, Equiv.apply_symm_apply])

private theorem continuous_ext {σ : Y ≃ Y} (h : ∀ E, Tame E → Tame (σ '' E))
    (h' : ∀ E, Tame E → Tame (σ.symm '' E)) : Continuous (ext σ) := by
  refine continuous_iff_seqContinuous.2 fun u x hu ↦ ?_
  refine tendsto_of_subseq_tendsto fun ns hns ↦ ?_
  obtain ⟨z, φ, hφ, hz⟩ := CompactSpace.tendsto_subseq fun n ↦ ext σ (u (ns n))
  refine ⟨φ, ?_⟩
  have hu' : Tendsto (fun n ↦ u (ns (φ n))) atTop (𝓝 x) :=
    (hu.comp hns).comp hφ.tendsto_atTop
  suffices z = ext σ x by rw [← this]; exact hz
  by_cases hz0 : z = 0
  · by_cases hx0 : x = 0
    · rw [hz0, hx0, ext_zero]
    · have h1 := limit_eq (σ := σ.symm) h' hz (z := x) (by
        rw [← ext_symm]
        simpa using hu') hx0
      rw [h1, ← ext_symm, Equiv.apply_symm_apply]
  · exact limit_eq h hu' hz hz0

/-- The homeomorphisms of the Cantor group that fix `0` and move points by finitely many
different amounts. -/
@[expose] public def Piecewise (g : C ≃ₜ C) : Prop :=
  g 0 = 0 ∧ (range fun x ↦ x + g x).Finite

private theorem tame_image (σ : W ≃ₜ W) {E : Set Y} (h : Tame E) : Tame (σ '' E) := by
  have h1 : IsClosed (σ '' E) := σ.isClosed_image.2 (isClosed_iff.2 (.inr h))
  refine (isClosed_iff.1 h1).resolve_left fun h2 ↦ ?_
  have h3 : E = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hyx⟩ := (h2 ▸ mem_univ (σ x) : σ x ∈ σ '' E)
    exact σ.injective hyx ▸ hy
  exact not_tame_univ (h3 ▸ h)

private theorem Tame.few_seq {E : Set Y} (h : Tame E) (s : Wild) :
    Few (s.val '' range (seq s) ∩ val '' E) := by
  obtain ⟨-, J, hJ, h⟩ := h
  refine (h.union (few_biUnion hJ fun j _ ↦ few_inter s j.1 j.2)).mono ?_
  rintro x ⟨hx, hxE⟩
  by_cases hxs : x ∈ shifts J
  · obtain ⟨j, hj, h2⟩ := mem_iUnion₂.1 hxs
    exact .inr (mem_iUnion₂.2 ⟨j, hj, hx, h2⟩)
  · exact .inl ⟨hxE, hxs⟩

/-- Every homeomorphism of the coarse space is the restriction of a piecewise translation. -/
public theorem exists_piecewise (σ : W ≃ₜ W) :
    ∃ g : C ≃ₜ C, Piecewise g ∧ ∀ x : W, val (σ x) = g (val x) := by
  let τ : Y ≃ Y := σ.toEquiv
  have h1 : ∀ E, Tame E → Tame (τ '' E) := fun E ↦ tame_image σ
  have h2 : ∀ E, Tame E → Tame (τ.symm '' E) := fun E ↦ tame_image σ.symm
  let g : C ≃ₜ C :=
    { ext τ with
      continuous_toFun := continuous_ext h1 h2
      continuous_invFun := by
        change Continuous (ext τ).symm
        rw [ext_symm]
        exact continuous_ext h2 h1 }
  have hg : ∀ x : Y, val (τ x) = g (val x) := fun x ↦ (ext_val τ x).symm
  have hg0 : g 0 = 0 := ext_zero τ
  refine ⟨g, ⟨hg0, ?_⟩, hg⟩
  by_contra hinf
  let s : Wild := ⟨g, hg0, hinf⟩
  let E : Set Y := val ⁻¹' closure (range (seq s))
  have hE : Tame E := by
    refine ⟨isClosed_closure.preimage continuous_val, {(s, 0)}, finite_singleton _,
      (few_closure_seq s).mono ?_⟩
    rintro x ⟨⟨y, hy, rfl⟩, hx⟩
    refine ⟨hy, fun h ↦ hx ?_⟩
    simpa [shifts] using h
  have h3 := ((h1 E hE).few_seq s).union (few_of_finite (finite_singleton 0))
  have h4 : Few (g '' range (seq s)) := by
    refine h3.mono ?_
    rintro _ ⟨x, hx, rfl⟩
    by_cases hx0 : x = 0
    · exact .inr (by rw [hx0, hg0]; rfl)
    · exact .inl ⟨⟨x, hx, rfl⟩, τ ⟨x, hx0⟩, ⟨⟨x, hx0⟩, subset_closure hx, rfl⟩, hg ⟨x, hx0⟩⟩
  refine not_few_seq s ((h4.image g.symm).mono fun x hx ↦ ⟨g x, ⟨x, hx, rfl⟩, ?_⟩)
  exact g.symm_apply_apply x

public theorem Piecewise.symm {g : C ≃ₜ C} (h : Piecewise g) : Piecewise g.symm := by
  refine ⟨by rw [← h.1, g.symm_apply_apply, h.1], h.2.subset ?_⟩
  rintro _ ⟨x, rfl⟩
  exact ⟨g.symm x, by simp only [g.apply_symm_apply]; exact add_comm _ _⟩

/-- The permutation of the punctured group induced by a homeomorphism that fixes `0`. -/
private def restr (g : C ≃ₜ C) (h : g 0 = 0) : Y ≃ₜ Y :=
  g.subtype fun x ↦ not_congr ⟨fun hx ↦ by rw [hx, h], fun hx ↦ g.injective (hx.trans h.symm)⟩

private theorem val_restr (g : C ≃ₜ C) (h : g 0 = 0) (x : Y) : val (restr g h x) = g (val x) := rfl

private theorem restr_tame {g : C ≃ₜ C} (h : Piecewise g) {E : Set Y} (hE : Tame E) :
    Tame (restr g h.1 '' E) := by
  obtain ⟨hc, J, hJ, hE⟩ := hE
  refine ⟨(restr g h.1).isClosed_image.2 hc,
    (fun p : (Wild × C) × C ↦ (p.1.1, p.1.2 + p.2)) '' (J ×ˢ range fun x ↦ x + g x),
    (hJ.prod h.2).image _, (hE.image g).mono ?_⟩
  rintro _ ⟨⟨_, ⟨x, hx, rfl⟩, rfl⟩, h1⟩
  refine ⟨val x, ⟨⟨x, hx, rfl⟩, fun h2 ↦ h1 ?_⟩, rfl⟩
  obtain ⟨j, hj, h3⟩ := mem_iUnion₂.1 h2
  refine mem_iUnion₂.2 ⟨_, ⟨(j, val x + g (val x)), ⟨hj, mem_range_self _⟩, rfl⟩, ?_⟩
  have h4 : g (val x) + (j.2 + (val x + g (val x))) = val x + j.2 := by
    rw [add_comm (val x) (g (val x)), add_left_comm, ← add_assoc (g (val x)), add_self, zero_add,
      add_comm]
  change val (restr g h.1 x) + (j.2 + (val x + g (val x))) ∈ range (seq j.1)
  rw [val_restr, h4]
  exact h3

/-- Every piecewise translation induces a homeomorphism of the coarse space. -/
public theorem exists_homeo {g : C ≃ₜ C} (h : Piecewise g) :
    ∃ σ : W ≃ₜ W, ∀ x : W, val (σ x) = g (val x) := by
  let τ : W ≃ W := (restr g h.1).toEquiv
  have h1 : ∀ E : Set W, IsClosed E → IsClosed (τ '' E) := by
    intro E hE
    rcases isClosed_iff.1 hE with rfl | hE
    · rw [image_univ, τ.range_eq_univ]; exact isClosed_univ
    · exact isClosed_iff.2 (.inr (restr_tame h hE))
  have h2 : ∀ E : Set W, IsClosed E → IsClosed (τ.symm '' E) := by
    intro E hE
    rcases isClosed_iff.1 hE with rfl | hE
    · rw [image_univ, τ.symm.range_eq_univ]; exact isClosed_univ
    · exact isClosed_iff.2 (.inr (restr_tame h.symm hE))
  refine ⟨⟨τ, continuous_iff_isClosed.2 fun E hE ↦ ?_, continuous_iff_isClosed.2 fun E hE ↦ ?_⟩,
    fun x ↦ rfl⟩
  · have := h2 E hE
    rwa [Equiv.image_symm_eq_preimage] at this
  · have := h1 E hE
    rwa [Equiv.image_eq_preimage_symm] at this

end TopologyByExample.OpenProblems.Resolved.TamePieces
