/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Restriction

/-!
# Compactifying complex spaces with scalar group action

A character acts on a finite-dimensional complex space by scalars and
fixes infinity in the one-point compactification. The compactification
of a direct sum is the quotient of the two compactifications obtained
by collapsing the axes at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

variable {V W U : Type}
  [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W]
  [NormedAddCommGroup U] [NormedSpace ℂ U] [FiniteDimensional ℂ U]

/-- Compactified space with scalar action. -/
abbrev cap (χ : G →* Circle) (V : Type)
    [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V] : Base G where
  carrier := OnePoint V
  hausdorff := by
    have := FiniteDimensional.proper ℂ V
    infer_instance
  act g := OnePoint.map (fun v ↦ (χ g : ℂ) • v)
  cont g := (Homeomorph.smulOfNeZero (χ g : ℂ) (χ g).coe_ne_zero
    (α := V)).onePointCongr.continuous
  unit v := by
    induction v using OnePoint.rec
    · rfl
    · simp
  mul g h v := by
    induction v using OnePoint.rec
    · rfl
    · simp [mul_smul]

/-- The section at infinity. -/
abbrev infinity (X : Base G) (χ : G →* Circle) (V : Type)
    [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V] :=
  X.sectionAt (Y := cap χ V) (y := ∞) (fun _ ↦ rfl)

/-- The zero section. -/
abbrev origin (X : Base G) (χ : G →* Circle) (V : Type)
    [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V] :=
  X.sectionAt (Y := cap χ V) (y := OnePoint.some (0 : V))
    (fun g ↦ congrArg OnePoint.some (smul_zero (χ g : ℂ)))

theorem infinity_line (X : Base G) (χ : G →* Circle) : infinity X χ ℂ = north X χ :=
  Base.Map.ext fun x ↦ (north_apply x).symm

theorem origin_line (X : Base G) (χ : G →* Circle) : origin X χ ℂ = south X χ :=
  Base.Map.ext fun x ↦ (south_apply x).symm

section Join

variable {A B C : Type} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace C]

/-- Collapse the axes at infinity in two compactified spaces. -/
def join (e : A × B ≃ₜ C) (q : OnePoint A × OnePoint B) : OnePoint C :=
  q.1.elim ∞ (fun v ↦ q.2.elim ∞ (fun w ↦ e (v,w)))

theorem join_fst (e : A × B ≃ₜ C) (w : OnePoint B) : join e (∞, w) = ∞ := rfl

theorem join_snd (e : A × B ≃ₜ C) (v : OnePoint A) : join e (v, ∞) = ∞ := by
  induction v using OnePoint.rec <;> rfl

theorem join_some (e : A × B ≃ₜ C) (v : A) (w : B) :
    join e (v,w) = OnePoint.some (e (v,w)) := rfl

theorem join_onto (e : A × B ≃ₜ C) : Surjective (join e) := by
  intro z
  induction z using OnePoint.rec with
  | infty => exact ⟨(∞,∞), rfl⟩
  | coe z =>
    obtain ⟨⟨v,w⟩, rfl⟩ := e.surjective z
    exact ⟨(v,w), rfl⟩

theorem join_infty (e : A × B ≃ₜ C) (p : OnePoint A × OnePoint B) :
    join e p = ∞ ↔ p.1 = ∞ ∨ p.2 = ∞ := by
  rcases p with ⟨v,w⟩
  induction v using OnePoint.rec
  · exact iff_of_true rfl (.inl rfl)
  induction w using OnePoint.rec
  · exact iff_of_true rfl (.inr rfl)
  exact iff_of_false (OnePoint.coe_ne_infty _) (not_or.mpr
    ⟨OnePoint.coe_ne_infty _, OnePoint.coe_ne_infty _⟩)

theorem join_eq (e : A × B ≃ₜ C) (p q : OnePoint A × OnePoint B) (h : join e p = join e q) :
    p = q ∨ join e p = ∞ := by
  by_cases hp : join e p = ∞
  · exact .inr hp
  have hp' := not_or.mp (mt (join_infty e p).mpr hp)
  have hq' := not_or.mp (mt (join_infty e q).mpr (fun e ↦ hp (h.trans e)))
  rcases p with ⟨v,w⟩
  rcases q with ⟨u,t⟩
  obtain ⟨v, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show v ≠ ∞ from hp'.1)
  obtain ⟨w, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show w ≠ ∞ from hp'.2)
  obtain ⟨u, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show u ≠ ∞ from hq'.1)
  obtain ⟨t, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show t ≠ ∞ from hq'.2)
  exact .inl (congrArg (Prod.map OnePoint.some OnePoint.some)
    (show (v,w) = (u,t) from e.injective (OnePoint.coe_injective h)))

theorem join_preimage (e : A × B ≃ₜ C) {S : Set (OnePoint C)} (h : ∞ ∉ S) :
    join e ⁻¹' S = Prod.map OnePoint.some OnePoint.some '' (e ⁻¹' (OnePoint.some ⁻¹' S)) := by
  ext ⟨v,w⟩
  constructor
  · intro hv
    induction v using OnePoint.rec with
    | infty => exact (h hv).elim
    | coe v =>
      induction w using OnePoint.rec with
      | infty => exact (h hv).elim
      | coe w => exact ⟨(v,w), hv, rfl⟩
  · rintro ⟨⟨v,w⟩, hv, e⟩
    rw [← e]
    exact hv

theorem continuous_join [T2Space A] [T2Space B] [LocallyCompactSpace A]
    [LocallyCompactSpace B] (e : A × B ≃ₜ C) : Continuous (join e) := by
  apply continuous_def.mpr
  intro S h
  by_cases hi : ∞ ∈ S
  · rw [← isClosed_compl_iff, ← preimage_compl, join_preimage e (notMem_compl_iff.mpr hi)]
    have hc := ((OnePoint.isOpen_iff_of_mem hi).mp h).2
    exact ((e.isClosedEmbedding.isCompact_preimage hc).image
      (OnePoint.continuous_coe.prodMap OnePoint.continuous_coe)).isClosed
  · rw [join_preimage e hi]
    exact (OnePoint.isOpenMap_coe.prodMap OnePoint.isOpenMap_coe) _
      (e.continuous.isOpen_preimage _ ((OnePoint.isOpen_iff_of_notMem hi).mp h))

end Join

end TopologyByExample.MaltsevCompact.K
