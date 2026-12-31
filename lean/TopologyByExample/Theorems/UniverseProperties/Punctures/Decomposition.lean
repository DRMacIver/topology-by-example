/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Boundary
public import TopologyByExample.Theorems.UniverseProperties.Punctures.Separation

/-!
# Partitioning the boundary and its complement

Any part of the puncture on which a club of initial segments is
relatively closed splits into clopen pieces inside σ-compact sets.
Use the cuts of the original chain on the complement of the boundary.
On the boundary, use the thinner club given by avoiding approaches from
earlier levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Γ X : Type} [TopologicalSpace X]

namespace Stages

variable (D : Stages Γ X)

/-- Find the consecutive cuts bracketing the first difference. -/
private theorem bracket (h : Ω → Ω) {x : X} (hx : x ∈ D.Y) :
    ∃ a, ClosedAt h a ∧ x ∉ D.U a ∧ x ∈ D.U (after h a) := by
  let A := D.r '' {i | D.e x i ≠ D.e D.t i}
  have hn : A.Nonempty := by
    by_contra h
    refine hx.2 (D.emb.injective (funext fun i ↦ ?_))
    exact by_contra fun he ↦ h ⟨D.r i, i, he, rfl⟩
  let b := wellFounded_lt.min A hn
  refine ⟨before h b, closedAt_before h b, ?_, ?_⟩
  · rintro ⟨i, hi, h'⟩
    exact wellFounded_lt.not_lt_min A ⟨i, h', rfl⟩ (hi.trans_le (before_le _ _))
  obtain ⟨i, hi, he⟩ := wellFounded_lt.min_mem A hn
  exact ⟨i, he.trans_lt (lt_after_before h b), hi⟩

/-- A club of relatively closed initial segments suffices. -/
private theorem pieces (h : Ω → Ω) {A : Set X} (ha : A ⊆ D.Y)
    (hc : ∀ a, ClosedAt h a → ∀ x ∈ A, x ∈ closure (A ∩ D.U a) → x ∈ D.U a) :
    Frame.Pieces D.t A := by
  choose f hf hl hu using fun x : A ↦ D.bracket h (ha x.property)
  refine ⟨Ω, by simp [Cardinal.mk_toType], f, fun a ↦ D.V (after h a),
    fun x ↦ ?_, fun _ ↦ D.sigma_V _, fun _ ↦ D.notMem_V _,
    fun x ↦ ⟨(ha x.property).1, hu x⟩⟩
  have hn : x.val ∉ closure (A ∩ D.U (f x)) :=
    mt (hc _ (hf x) x.val x.property) (hl x)
  have hU : ∀ᶠ y : A in 𝓝 x, y.val ∈ D.U (after h (f x)) :=
    continuous_subtypeVal.continuousAt ((D.open_U _).mem_nhds (hu x))
  have hL : ∀ᶠ y : A in 𝓝 x, y.val ∉ closure (A ∩ D.U (f x)) :=
    continuous_subtypeVal.continuousAt (isClosed_closure.isOpen_compl.mem_nhds hn)
  filter_upwards [hU, hL] with y hy hy'
  exact le_antisymm
    (le_of_not_gt fun h ↦ hl y (D.mono_U ((hf y).after_le h) hy))
    (le_of_not_gt fun h ↦ hy' (subset_closure
      ⟨y.property, D.mono_U ((hf x).after_le h) (hu y)⟩))

/-- The union of the boundaries is relatively closed in the puncture. -/
theorem closed_W : IsClosed ((↑) ⁻¹' D.W : Set D.Y) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨a, ha, hl, hu⟩ := D.bracket D.g x.property
  have hcl : x.val ∉ closure (D.V a) := fun h ↦ hx (mem_iUnion.mpr
    (show ∃ a, x.val ∈ D.level a from ⟨a, ha, x.property, h, hl⟩))
  have ho := (D.open_U (after D.g a)).sdiff (isClosed_closure (s := D.V a))
  refine mem_of_superset (continuous_subtypeVal.continuousAt
    (ho.mem_nhds (show x.val ∈ D.U _ \ closure (D.V a) from ⟨hu, hcl⟩))) ?_
  intro y hy hw
  obtain ⟨b, hb⟩ := mem_iUnion.mp (show y.val ∈ D.W from hw)
  have hba : b ≤ a := le_of_not_gt fun h ↦
    (lt_of_mem hb hy.1).not_ge (hb.1.after_le h)
  exact hy.2 (closure_mono (D.mono_V hba) hb.2.2.1)

theorem pieces_gaps : Frame.Pieces D.t (D.Y \ D.W) := by
  refine D.pieces D.g sdiff_subset fun a ha x hx hm ↦ ?_
  by_contra h
  have he : x ∈ closure (D.V a) :=
    closure_mono (show (D.Y \ D.W) ∩ D.U a ⊆ D.V a from fun _ h ↦ ⟨h.1.1.1, h.2⟩) hm
  exact hx.2 (mem_iUnion.mpr ⟨a, ha, hx.1, he, h⟩)

theorem pieces_boundary [T2Space X] [CompletelyNormalSpace X] (hF : FirstCountableCwh)
    (hG : HasPoints X) : Frame.Pieces D.t D.W := by
  obtain ⟨h, hh⟩ := D.cleared hF hG
  refine D.pieces h D.sub_W fun a ha x hx hm ↦ ?_
  have he : x ∈ closure (D.earlier a) := by
    refine closure_mono ?_ hm
    rintro y ⟨hy, hy'⟩
    obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    exact mem_iUnion₂.mpr ⟨b, lt_of_mem hb hy', hb⟩
  obtain ⟨b, hb⟩ := mem_iUnion.mp hx
  rcases (level_le (hh a ha).1 hb he).eq_or_lt with h | h
  · exact (disjoint_left.mp (hh a ha).2 (h ▸ hb) he).elim
  exact (earlier_sub (hh a ha).1 (mem_iUnion₂.mpr ⟨b, h, hb⟩)).2

end Stages

/-- Under first-countable separation, a compact puncture in a completely normal
Σ-product subspace of weight witnessed by at most `ℵ₁` coordinates splits. -/
theorem splits [T2Space X] [CompletelyNormalSpace X] (hF : FirstCountableCwh)
    (hG : HasPoints X) {e : X → Γ → ℝ} (he : IsEmbedding e)
    (hs : ∀ x, {i | e x i ≠ 0}.Countable) (hr : #Γ ≤ ℵ₁)
    (t : X) {B : Set X} (hb : IsCompact B) : Splits t B := by
  obtain ⟨r⟩ : Nonempty (Γ ↪ Ω) := by
    rw [← Cardinal.le_def]
    exact hr.trans (by simp [Cardinal.mk_toType])
  obtain ⟨g, hg⟩ := exists_growth hF hG he hs r hb t
  let D : Stages Γ X := ⟨e, r, t, B, g, he, hs, hb, hg⟩
  exact ⟨D.W, D.sub_W, D.closed_W, D.pieces_boundary hF hG, D.pieces_gaps⟩

end TopologyByExample.CoherentNormality.Punctures
