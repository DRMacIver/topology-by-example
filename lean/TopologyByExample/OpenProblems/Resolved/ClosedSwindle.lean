/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.PointwiseExtender

/-!
# Metrizable spaces which contain infinitely many copies of each other

Let `X` and `Y` be metrizable spaces such that `ℕ × Y` is homeomorphic to a closed subspace of `X`
and `ℕ × X` is homeomorphic to a closed subspace of `Y`. Then `C_p(X)` and `C_p(Y)` are
homeomorphic. By Dugundji's extension theorem `C_p(X)` is the product of `C_p(ℕ × Y)`, which is a
countable power of `C_p(Y)`, and another space; hence `C_p(Y) × C_p(X)` is homeomorphic to `C_p(X)`,
and by symmetry also to `C_p(Y)`. This is the decomposition method of Pełczyński.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ClosedSwindle

open PointwiseExtender

/-- The values of a function depend continuously on the function. -/
theorem continuous_eval {X : Type*} [TopologicalSpace X] (x : X) :
    Continuous fun f : CpSpace X ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A map into `C_p(X)` is continuous if all values are. -/
theorem continuous_mk {T X : Type*} [TopologicalSpace T] [TopologicalSpace X] {g : T → X → ℝ}
    (hg : ∀ x, Continuous fun t ↦ g t x) (h : ∀ t, Continuous (g t)) :
    Continuous fun t ↦ (⟨g t, h t⟩ : CpSpace X) :=
  Continuous.subtype_mk (continuous_pi hg) h

/-- The continuous functions which vanish on the range of `j`. -/
private abbrev Vanishing {A X : Type*} [TopologicalSpace X] (j : A → X) : Type _ :=
  {f : CpSpace X // ∀ a, f.val (j a) = 0}

/-- The function space of a metrizable space splits off the function space of a closed subspace. -/
private theorem exists_split {A X : Type*} [TopologicalSpace A] [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] {j : A → X} (hj : IsClosedEmbedding j) :
    Nonempty (CpSpace X ≃ₜ CpSpace A × Vanishing j) := by
  classical
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨e, he, hec, heb⟩ := exists_extender hj.isClosed_range
  have he0 (f : X → ℝ) (hf : ∀ a, f (j a) = 0) : e f = 0 := funext fun x ↦ abs_nonpos_iff.1
    (heb f 0 le_rfl (by rintro _ ⟨a, rfl⟩; rw [hf, abs_zero]) x)
  have hee (f g : X → ℝ) (h : ∀ a, f (j a) = g (j a)) : e f = e g := by
    rw [← sub_eq_zero, ← map_sub]
    exact he0 _ fun a ↦ sub_eq_zero.2 (h a)
  let ext : (A → ℝ) → (X → ℝ) := fun u ↦ extend j u fun _ ↦ 0
  have hext (u : A → ℝ) (a : A) : ext u (j a) = u a := hj.injective.extend_apply u _ a
  have hextc (u : A → ℝ) (hu : Continuous u) : ContinuousOn (ext u) (range j) := by
    rintro _ ⟨a, rfl⟩
    have h1 : 𝓝[range j] (j a) = Filter.map j (𝓝 a) := (hj.isInducing.map_nhds_eq a).symm
    rw [ContinuousWithinAt, h1, Filter.tendsto_map'_iff, hext]
    exact (hu.tendsto a).congr fun z ↦ (hext u z).symm
  have hextcont : Continuous ext := continuous_pi fun x ↦ by
    by_cases h : ∃ a, j a = x
    · obtain ⟨a, rfl⟩ := h
      simp only [hext]
      exact continuous_apply a
    · have h2 (u : A → ℝ) : ext u x = 0 := extend_apply' u _ x h
      simp only [h2]
      exact continuous_const
  refine ⟨{
    toFun := fun f ↦ (⟨f.val ∘ j, f.property.comp hj.continuous⟩,
      ⟨⟨f.val - e f.val, f.property.sub (hec _ f.property.continuousOn)⟩, fun a ↦ by
        change f.val (j a) - e f.val (j a) = 0
        rw [he _ _ (mem_range_self a), sub_self]⟩)
    invFun := fun p ↦ ⟨e (ext p.1.val) + p.2.val.val,
      (hec _ (hextc _ p.1.property)).add p.2.val.property⟩
    left_inv := fun f ↦ Subtype.ext ?_
    right_inv := fun p ↦ Prod.ext (Subtype.ext ?_) (Subtype.ext (Subtype.ext ?_))
    continuous_toFun := ?_
    continuous_invFun := ?_ }⟩
  · change e (ext (f.val ∘ j)) + (f.val - e f.val) = f.val
    have h1 : e (ext (f.val ∘ j)) = e f.val := hee _ _ fun a ↦ hext _ a
    rw [h1, add_sub_cancel]
  · funext a
    change e (ext p.1.val) (j a) + p.2.val.val (j a) = p.1.val a
    rw [he _ _ (mem_range_self a), hext, p.2.property, add_zero]
  · change e (ext p.1.val) + p.2.val.val - e (e (ext p.1.val) + p.2.val.val) = p.2.val.val
    have h1 : e (e (ext p.1.val) + p.2.val.val) = e (ext p.1.val) := hee _ _ fun a ↦ by
      change e (ext p.1.val) (j a) + p.2.val.val (j a) = _
      rw [he _ _ (mem_range_self a), p.2.property, add_zero]
    rw [h1]
    exact add_sub_cancel_left _ _
  · exact (continuous_mk (fun a ↦ continuous_eval (j a)) _).prodMk (Continuous.subtype_mk
      (continuous_mk (fun x ↦ (continuous_eval x).sub ((continuous_apply x).comp
        (e.continuous.comp continuous_subtypeVal))) _) _)
  · exact continuous_mk (fun x ↦ ((continuous_apply x).comp (e.continuous.comp (hextcont.comp
      (continuous_subtypeVal.comp continuous_fst)))).add ((continuous_eval x).comp
        (continuous_subtypeVal.comp continuous_snd))) _

/-- Functions on `ℕ × Y` are sequences of functions on `Y`. -/
private def curryNat (Y : Type*) [TopologicalSpace Y] : CpSpace (ℕ × Y) ≃ₜ (ℕ → CpSpace Y) where
  toFun f n := ⟨fun y ↦ f.val (n, y), f.property.comp (Continuous.prodMk_right n)⟩
  invFun g := ⟨fun p ↦ (g p.1).val p.2, continuous_prod_of_discrete_left.2 fun n ↦ (g n).property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun n ↦ continuous_mk (fun y ↦ continuous_eval (n, y)) _
  continuous_invFun := continuous_mk (fun p : ℕ × Y ↦
    (continuous_eval p.2).comp (continuous_apply p.1)) _

/-- A countable power absorbs one more factor. -/
private def consNat (C : Type*) [TopologicalSpace C] : C × (ℕ → C) ≃ₜ (ℕ → C) where
  toFun p n := Nat.casesOn n p.1 p.2
  invFun g := (g 0, fun n ↦ g (n + 1))
  left_inv _ := rfl
  right_inv g := funext fun n ↦ by cases n <;> rfl
  continuous_toFun := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_fst
    | succ n => exact (continuous_apply n).comp continuous_snd
  continuous_invFun := (continuous_apply 0).prodMk (continuous_pi fun n ↦ continuous_apply (n + 1))

private theorem exists_absorb {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace X] {f : ℕ × Y → X} (hf : IsClosedEmbedding f) :
    Nonempty (CpSpace Y × CpSpace X ≃ₜ CpSpace X) := by
  obtain ⟨s⟩ := exists_split hf
  let t := s.trans ((curryNat Y).prodCongr (.refl _))
  exact ⟨((Homeomorph.refl _).prodCongr t).trans ((Homeomorph.prodAssoc _ _ _).symm.trans
    (((consNat _).prodCongr (.refl _)).trans t.symm))⟩

/-- Metrizable spaces which contain closed copies of infinitely many disjoint copies of each other
have homeomorphic function spaces. -/
theorem nonempty_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.MetrizableSpace Y]
    {f : ℕ × Y → X} (hf : IsClosedEmbedding f) {g : ℕ × X → Y} (hg : IsClosedEmbedding g) :
    Nonempty (CpSpace X ≃ₜ CpSpace Y) := by
  obtain ⟨s⟩ := exists_absorb hf
  obtain ⟨t⟩ := exists_absorb hg
  exact ⟨s.symm.trans ((Homeomorph.prodComm _ _).trans t)⟩

end TopologyByExample.OpenProblems.Resolved.ClosedSwindle
