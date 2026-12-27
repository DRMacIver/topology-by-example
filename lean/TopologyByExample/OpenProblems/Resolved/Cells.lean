/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
import TopologyByExample.OpenProblems.Resolved.Invariance
import Mathlib.Tactic

/-!
# Embedded cells with a common centre

A cell at the point `p` of a Hausdorff space is an injective continuous map of `ℝⁿ` which sends
`0` to `p`. A cell which is contained in another cell near its centre is a neighbourhood of the
centre in the other cell (`IsCell.eventually_mem_image`), by the invariance of domain. A cell `f`
is irreducible if near the centre each other cell at `p` either contains `f` or contains no open
piece of `f`. If finitely many cells cover an irreducible cell near its centre, then one of them
covers it (`IsIrr.exists_body`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {F F' : Type} [TopologicalSpace F] [TopologicalSpace F'] {n : ℕ}

/-- An injective continuous image of `ℝⁿ` with centre `p`. -/
public structure IsCell (f : (Fin n → ℝ) → F) (p : F) : Prop where
  /-- The cell is continuous. -/
  continuous : Continuous f
  /-- The cell is embedded. -/
  inj : Function.Injective f
  /-- The centre. -/
  zero : f 0 = p

/-- The image of the closed unit ball. -/
@[expose] public def body (f : (Fin n → ℝ) → F) : Set F := f '' closedBall 0 1

/-- The cell `f` is irreducible at its centre `p`. -/
@[expose] public def IsIrr (f : (Fin n → ℝ) → F) (p : F) : Prop :=
  IsCell f p ∧ ∀ g : (Fin n → ℝ) → F, IsCell g p →
    (∀ᶠ z in 𝓝 0, f z ∈ body g) ∨ ∀ᶠ z in 𝓝 0, ∃ᶠ w in 𝓝 z, f w ∉ body g

public theorem IsCell.map {f : (Fin n → ℝ) → F} {p : F} (h : IsCell f p) (e : F ≃ₜ F') :
    IsCell (e ∘ f) (e p) :=
  ⟨e.continuous.comp h.continuous, e.injective.comp h.inj, congrArg e h.zero⟩

public theorem body_map (f : (Fin n → ℝ) → F) (e : F ≃ₜ F') : body (e ∘ f) = e '' body f :=
  image_comp _ _ _

public theorem IsIrr.map {f : (Fin n → ℝ) → F} {p : F} (h : IsIrr f p) (e : F ≃ₜ F') :
    IsIrr (e ∘ f) (e p) := by
  refine ⟨h.1.map e, fun g hg ↦ ?_⟩
  have h1 := hg.map e.symm
  rw [e.symm_apply_apply] at h1
  have h2 : ∀ z, (e ∘ f) z ∈ body g ↔ f z ∈ body (e.symm ∘ g) := fun z ↦ by
    rw [body_map, e.symm.image_eq_preimage_symm]
    rfl
  simpa only [h2] using h.2 _ h1

public theorem isCompact_body {f : (Fin n → ℝ) → F} (h : Continuous f) : IsCompact (body f) :=
  (isCompact_closedBall _ _).image h

/-- Points of the cell near the centre have small coordinates. -/
public theorem IsCell.eventually_mem [T2Space F] {f : (Fin n → ℝ) → F} {p : F} (h : IsCell f p)
    {V : Set (Fin n → ℝ)} (hV : V ∈ 𝓝 0) : ∀ᶠ q in 𝓝 p, ∀ w ∈ closedBall 0 1, f w = q → w ∈ V := by
  have h1 : IsClosed (f '' (closedBall 0 1 \ interior V)) :=
    (((isCompact_closedBall _ _).diff isOpen_interior).image h.continuous).isClosed
  have h2 : p ∉ f '' (closedBall 0 1 \ interior V) := by
    rintro ⟨w, ⟨-, hw⟩, hwp⟩
    rw [h.inj (hwp.trans h.zero.symm)] at hw
    exact hw (mem_interior_iff_mem_nhds.2 hV)
  filter_upwards [h1.isOpen_compl.mem_nhds h2] with q hq w hw hwq
  by_contra h3
  exact hq ⟨w, ⟨hw, fun h4 ↦ h3 (interior_subset h4)⟩, hwq⟩

/-- A cell which is contained in another cell near the centre is a neighbourhood of the centre in
this cell. -/
public theorem IsCell.eventually_mem_image [T2Space F] {f g : (Fin n → ℝ) → F} {p : F}
    (hf : IsCell f p) (hg : IsCell g p) (h : ∀ᶠ z in 𝓝 0, f z ∈ body g) {V : Set (Fin n → ℝ)}
    (hV : V ∈ 𝓝 0) : ∀ᶠ w in 𝓝 0, g w ∈ f '' V := by
  obtain ⟨r, hr, hrV⟩ := Metric.mem_nhds_iff.1 (inter_mem h hV)
  let s : (Fin n → ℝ) → Fin n → ℝ := fun z ↦ (r / (1 + ‖z‖)) • z
  have hpos : ∀ z : Fin n → ℝ, 0 < 1 + ‖z‖ := fun z ↦ by positivity
  have hs : Continuous s :=
    (continuous_const.div (continuous_const.add continuous_norm) fun z ↦ (hpos z).ne').smul
      continuous_id
  have hsn : ∀ z, ‖s z‖ = r * (‖z‖ / (1 + ‖z‖)) := fun z ↦ by
    rw [norm_smul, Real.norm_of_nonneg (div_nonneg hr.le (hpos z).le)]
    ring
  have hsr : ∀ z, s z ∈ ball (0 : Fin n → ℝ) r := fun z ↦ by
    rw [mem_ball_zero_iff, hsn]
    have : ‖z‖ / (1 + ‖z‖) < 1 := (div_lt_one (hpos z)).2 (by linarith)
    nlinarith
  have hsi : Function.Injective s := fun z w h1 ↦ by
    have h2 := congrArg norm h1
    rw [hsn, hsn] at h2
    have h3 := mul_left_cancel₀ hr.ne' h2
    rw [div_eq_div_iff (hpos z).ne' (hpos w).ne'] at h3
    have h4 : ‖z‖ = ‖w‖ := by linarith
    have h5 : (r / (1 + ‖z‖)) • z = (r / (1 + ‖w‖)) • w := h1
    rw [h4] at h5
    exact smul_right_injective _ (div_pos hr (hpos w)).ne' h5
  let G : closedBall (0 : Fin n → ℝ) 1 → body g := fun w ↦ ⟨g w, mem_image_of_mem g w.property⟩
  have hG : Continuous G := (hg.continuous.comp continuous_subtypeVal).subtype_mk _
  have hGb : Function.Bijective G :=
    ⟨fun a b hab ↦ Subtype.ext (hg.inj (congrArg Subtype.val hab)),
      fun ⟨_, w, hw, hwq⟩ ↦ ⟨⟨w, hw⟩, Subtype.ext hwq⟩⟩
  have : CompactSpace (closedBall (0 : Fin n → ℝ) 1) :=
    isCompact_iff_compactSpace.1 (isCompact_closedBall _ _)
  let e := hG.homeoOfEquivCompactToT2 (f := Equiv.ofBijective G hGb)
  let H : (Fin n → ℝ) → Fin n → ℝ := fun z ↦ e.symm ⟨f (s z), (hrV (hsr z)).1⟩
  have hgH : ∀ z, g (H z) = f (s z) := fun z ↦
    congrArg Subtype.val (e.apply_symm_apply ⟨f (s z), (hrV (hsr z)).1⟩)
  have hH : Continuous H := continuous_subtypeVal.comp
    (e.symm.continuous.comp ((hf.continuous.comp hs).subtype_mk _))
  have hHi : Function.Injective H := fun a b hab ↦ hsi (hf.inj (by rw [← hgH, ← hgH, hab]))
  have hH0 : H 0 = 0 := hg.inj (by
    rw [hgH, hg.zero]
    simp only [s, smul_zero]
    exact hf.zero)
  have h1 := (Invariance.isOpenMap_of_injective hH hHi).range_mem_nhds 0
  rw [hH0] at h1
  filter_upwards [h1] with w hw
  obtain ⟨z, rfl⟩ := hw
  exact ⟨s z, (hrV (hsr z)).2, (hgH z).symm⟩

/-- A cell does not lie in a half of another cell with the same centre. -/
public theorem IsCell.not_eventually_half [T2Space F] {f g : (Fin n → ℝ) → F} {p : F}
    (hf : IsCell f p) (hg : IsCell g p) (i : Fin n) :
    ¬ ∀ᶠ z in 𝓝 0, ∃ w ∈ closedBall (0 : Fin n → ℝ) 1, f z = g w ∧ 0 ≤ w i := by
  intro h
  have h1 := hf.eventually_mem_image hg
    (h.mono fun z ⟨w, hw, hwz, _⟩ ↦ hwz ▸ mem_image_of_mem g hw) h
  have h2 : Tendsto (fun t : ℝ ↦ (Pi.single i (-t) : Fin n → ℝ)) (𝓝[>] 0) (𝓝 0) := by
    have h3 : Continuous fun t : ℝ ↦ (Pi.single i (-t) : Fin n → ℝ) :=
      (continuous_single i).comp continuous_neg
    have h4 := h3.tendsto 0
    rw [neg_zero, Pi.single_zero] at h4
    exact h4.mono_left nhdsWithin_le_nhds
  obtain ⟨t, ⟨z, ⟨w, -, hwz, hw⟩, hz⟩, ht⟩ := ((h2.eventually h1).and self_mem_nhdsWithin).exists
  rw [← hg.inj (hz.symm.trans hwz), Pi.single_eq_same] at hw
  have : (0 : ℝ) < t := ht
  linarith

/-- An open piece of a cell which contains no open piece in any of finitely many closed sets has
points outside these sets. -/
theorem exists_notMem {ι : Type} {f : (Fin n → ℝ) → F} (hf : Continuous f) (s : Finset ι)
    {B : ι → Set F} (hB : ∀ i, IsClosed (B i)) :
    ∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty →
      (∀ z ∈ U, ∀ i ∈ s, ∃ᶠ w in 𝓝 z, f w ∉ B i) → ∃ z ∈ U, ∀ i ∈ s, f z ∉ B i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact fun U _ ⟨z, hz⟩ _ ↦ ⟨z, hz, by simp⟩
  | insert i s _ ih =>
    intro U hU ⟨z, hz⟩ h
    obtain ⟨w, hw, hwU⟩ := ((h z hz i (Finset.mem_insert_self i s)).and_eventually
      (hU.mem_nhds hz)).exists
    obtain ⟨v, hv, hvs⟩ := ih (U ∩ f ⁻¹' (B i)ᶜ) (hU.inter ((hB i).isOpen_compl.preimage hf))
      ⟨w, hwU, hw⟩ fun z hz j hj ↦ h z hz.1 j (Finset.mem_insert_of_mem hj)
    exact ⟨v, hv.1, fun j hj ↦ (Finset.mem_insert.1 hj).elim (fun h1 ↦ h1 ▸ hv.2) (hvs j)⟩

/-- If finitely many cells cover an irreducible cell near its centre, then one of them covers
it. -/
public theorem IsIrr.exists_body [T2Space F] {ι : Type} [Finite ι] {f : (Fin n → ℝ) → F} {p : F}
    (hf : IsIrr f p) {g : ι → (Fin n → ℝ) → F} (hg : ∀ i, IsCell (g i) p)
    (h : ∀ᶠ z in 𝓝 0, ∃ i, f z ∈ body (g i)) : ∃ i, ∀ᶠ z in 𝓝 0, f z ∈ body (g i) := by
  have := Fintype.ofFinite ι
  by_contra hcon
  have h1 : ∀ᶠ z in 𝓝 0, ∀ i, ∃ᶠ w in 𝓝 z, f w ∉ body (g i) :=
    eventually_all.2 fun i ↦ (hf.2 (g i) (hg i)).resolve_left fun h2 ↦ hcon ⟨i, h2⟩
  obtain ⟨U, hU, hUo, h0⟩ := _root_.mem_nhds_iff.1 (inter_mem h h1)
  obtain ⟨z, hz, h2⟩ := exists_notMem hf.1.continuous Finset.univ
    (fun i ↦ (isCompact_body (hg i).continuous).isClosed) U hUo ⟨0, h0⟩
    fun z hz i _ ↦ (hU hz).2 i
  obtain ⟨i, hi⟩ := (hU hz).1
  exact h2 i (Finset.mem_univ i) hi

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
