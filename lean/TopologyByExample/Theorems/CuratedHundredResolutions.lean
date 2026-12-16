/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.WellFounded
public import Mathlib.Topology.Order.LowerUpperTopology
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SizeThreeGapResolutions

/-!
# High-leverage resolutions for the curated 100-property frontier

Elementary theorems and rigidity facts closing top-impact hubs in the curated 100-property
size $\le 3$ frontier:

* `TopologyByExample.subsingleton_rigidSpace`: every subsingleton space is rigid.
* `TopologyByExample.anticompact_injectivelyPathConnected_subsingleton`: an anticompact
arc-connected space
  is a subsingleton.
* `TopologyByExample.injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton`: an
  arc-connected space without a nontrivial convergent sequence is a subsingleton.
* `TopologyByExample.finite_wellFilteredSpace`: every finite topological space is well-filtered.
* `TopologyByExample.closedRayOmegaOne_rigidSpace`,
  `TopologyByExample.rightOrderOmegaOne_rigidSpace`,
  `TopologyByExample.leftRayOmegaOne_rigidSpace`: the closed-ray, right-order, and left-ray
  topologies on $\omega_1$ are rigid.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

universe u

/-- Every subsingleton topological space is rigid. -/
theorem subsingleton_rigidSpace {X : Type u} [TopologicalSpace X] [Subsingleton X] :
    RigidSpace X :=
  ⟨fun _ ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩

/-- Every anticompact injectively path connected space is a subsingleton. -/
theorem anticompact_injectivelyPathConnected_subsingleton {X : Type u} [TopologicalSpace X]
    [AnticompactSpace X] [InjectivelyPathConnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp_inj⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hfin : (range p).Finite :=
    AnticompactSpace.finite_of_isCompact (range p) (isCompact_range p.continuous)
  have hinf : (range p).Infinite := Set.infinite_range_of_injective hp_inj
  exact hinf hfin

/-- Every injectively path connected space with no nontrivial convergent sequence is a subsingleton.
-/
theorem injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton {X : Type u}
    [TopologicalSpace X] [InjectivelyPathConnectedSpace X]
        (hno : ¬ HasNontrivialConvergentSequence X) :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp_inj⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  apply hno
  let u : ℕ → unitInterval := fun n ↦
    ⟨1 / ((n : ℝ) + 1), by positivity, by
      rw [div_le_one (by positivity)]
      linarith⟩
  have hu_inj : Function.Injective u := by
    intro m n hmn
    have hval : (1 : ℝ) / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) := congrArg Subtype.val hmn
    have h1 : (m : ℝ) + 1 = (n : ℝ) + 1 := by
      have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
      have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      field_simp at hval
      linarith
    exact Nat.cast_injective (by linarith : (m : ℝ) = (n : ℝ))
  have hu_tend : Tendsto u atTop (𝓝 (0 : unitInterval)) := by
    rw [tendsto_subtype_rng]
    simpa [u] using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  refine ⟨p ∘ u, p 0, hp_inj.comp hu_inj, ?_⟩
  exact (p.continuous.tendsto 0).comp hu_tend

/-- Every finite topological space is well-filtered. -/
theorem finite_wellFilteredSpace {X : Type u} [TopologicalSpace X] [Finite X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir _ U _ hsub ↦ ?_⟩
  classical
  let s : Finset (Set X) := (Set.toFinite 𝒦).toFinset
  have hs_ne : s.Nonempty := by
    obtain ⟨K, hK⟩ := hne
    exact ⟨K, (Set.Finite.mem_toFinset _).mpr hK⟩
  have hs_sub : ∀ K ∈ s, K ∈ 𝒦 := fun K hK ↦ (Set.Finite.mem_toFinset _).mp hK
  obtain ⟨K₀, hK₀, hmin⟩ : ∃ K₀ ∈ 𝒦, ∀ K ∈ s, K₀ ⊆ K := by
    revert hs_ne hs_sub
    refine Finset.induction_on s (fun h _ ↦ absurd h Finset.not_nonempty_empty) ?_
    intro a t hat ih _ hsub_at
    have ha : a ∈ 𝒦 := hsub_at a (Finset.mem_insert_self a t)
    by_cases ht : t.Nonempty
    · obtain ⟨K₁, hK₁, hK₁min⟩ := ih ht (fun K hK ↦ hsub_at K (Finset.mem_insert_of_mem hK))
      obtain ⟨K₂, hK₂, hK₂a, hK₂1⟩ := hdir a ha K₁ hK₁
      refine ⟨K₂, hK₂, fun K hK ↦ ?_⟩
      rcases Finset.mem_insert.mp hK with rfl | hKt
      · exact hK₂a
      · exact hK₂1.trans (hK₁min K hKt)
    · refine ⟨a, ha, fun K hK ↦ ?_⟩
      rcases Finset.mem_insert.mp hK with rfl | hKt
      · exact Subset.rfl
      · exact absurd ⟨K, hKt⟩ ht
  refine ⟨K₀, hK₀, Subset.trans (fun x hx ↦ ?_) hsub⟩
  exact mem_sInter.mpr fun K hK ↦ hmin K ((Set.Finite.mem_toFinset _).mpr hK) hx

/-- Every order automorphism of a well-ordered type is the identity. -/
private theorem orderIso_eq_refl_of_wellFoundedLT {α : Type u} [LinearOrder α] [WellFoundedLT α]
    (e : α ≃o α) : ∀ x : α, e x = x := by
  have hle : ∀ (g : α ≃o α) (x : α), x ≤ g x := fun g x ↦ by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra h
      have hlt : g x < x := lt_of_not_ge h
      have h1 : g x ≤ g (g x) := ih (g x) hlt
      exact (not_le_of_gt hlt) (g.le_iff_le.mp h1)
  intro x
  exact le_antisymm (by simpa using hle e.symm (e x)) (hle e x)

/-- The closed-ray (upper-set Alexandrov) topology on `ω₁` is rigid. -/
theorem closedRayOmegaOne_rigidSpace :
    RigidSpace (Topology.WithUpperSet OmegaOne) := by
  have : WellFoundedLT (Topology.WithUpperSet OmegaOne) :=
    inferInstanceAs (WellFoundedLT OmegaOne)
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  have hmono : ∀ (g : Topology.WithUpperSet OmegaOne ≃ₜ Topology.WithUpperSet OmegaOne)
      (a b : Topology.WithUpperSet OmegaOne), a ≤ b → g a ≤ g b := by
    intro g a b hab
    have hUo : IsOpen (Ici (g a)) :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsUpperSet.Ici (g a))
    have hpre : IsOpen (g ⁻¹' Ici (g a)) := hUo.preimage g.continuous
    have ha : a ∈ g ⁻¹' Ici (g a) := mem_preimage.mpr (mem_Ici.mpr le_rfl)
    exact mem_Ici.mp (mem_preimage.mp ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hpre) hab ha))
  let e : Topology.WithUpperSet OmegaOne ≃o Topology.WithUpperSet OmegaOne :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} ↦
        ⟨fun hab ↦ by
          have h1 := hmono h.symm (h a) (h b) hab
          have ha : h.symm (h (a : Topology.WithLowerSet OmegaOne)) = a := h.symm_apply_apply _
          have hb : h.symm (h (b : Topology.WithLowerSet OmegaOne)) = b := h.symm_apply_apply _
          exact ha ▸ hb ▸ h1,
         hmono h a b⟩ }
  exact orderIso_eq_refl_of_wellFoundedLT e x

/-- The right-order topology on `ω₁` is rigid. -/
theorem rightOrderOmegaOne_rigidSpace :
    RigidSpace (Topology.WithUpper OmegaOne) := by
  have : WellFoundedLT (Topology.WithUpper OmegaOne) :=
    inferInstanceAs (WellFoundedLT OmegaOne)
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  have hmono : ∀ (g : Topology.WithUpper OmegaOne ≃ₜ Topology.WithUpper OmegaOne)
      (a b : Topology.WithUpper OmegaOne), a ≤ b → g a ≤ g b := by
    intro g a b hab
    by_contra hlt
    have hba : g b < g a := lt_of_not_ge hlt
    have hUo : IsOpen (Ioi (g b)) := isOpen_Ioi
    have hpre : IsOpen (g ⁻¹' Ioi (g b)) := hUo.preimage g.continuous
    have ha : a ∈ g ⁻¹' Ioi (g b) := mem_preimage.mpr (mem_Ioi.mpr hba)
    have hb_mem : b ∈ g ⁻¹' Ioi (g b) :=
      (Topology.IsUpper.isUpperSet_of_isOpen hpre) hab ha
    exact lt_irrefl (g b) (mem_Ioi.mp (mem_preimage.mp hb_mem))
  let e : Topology.WithUpper OmegaOne ≃o Topology.WithUpper OmegaOne :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} ↦
        ⟨fun hab ↦ by
          have h1 := hmono h.symm (h a) (h b) hab
          have ha : h.symm (h (a : Topology.WithLowerSet OmegaOne)) = a := h.symm_apply_apply _
          have hb : h.symm (h (b : Topology.WithLowerSet OmegaOne)) = b := h.symm_apply_apply _
          exact ha ▸ hb ▸ h1,
         hmono h a b⟩ }
  exact orderIso_eq_refl_of_wellFoundedLT e x

/-- The left-ray (lower-set Alexandrov) topology on `ω₁` is rigid. -/
theorem leftRayOmegaOne_rigidSpace : RigidSpace LeftRay := by
  change RigidSpace (Topology.WithLowerSet OmegaOne)
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  have hmono : ∀ (g : Topology.WithLowerSet OmegaOne ≃ₜ Topology.WithLowerSet OmegaOne)
      (a b : OmegaOne), a ≤ b →
      (g a : OmegaOne) ≤ (g b : OmegaOne) := by
    intro g a b hab
    have hUo : IsOpen (Iic (g b)) :=
      Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (_root_.IsLowerSet.Iic (g b))
    have hpre : IsOpen (g ⁻¹' Iic (g b)) := hUo.preimage g.continuous
    have hb : (b : Topology.WithLowerSet OmegaOne) ∈ g ⁻¹' Iic (g b) :=
      mem_preimage.mpr (mem_Iic.mpr le_rfl)
    exact mem_Iic.mp (mem_preimage.mp ((Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hpre) hab hb))
  let e : OmegaOne ≃o OmegaOne :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} ↦
        ⟨fun hab ↦ by
          have h1 := hmono h.symm (h a) (h b) hab
          have ha : h.symm (h (a : Topology.WithLowerSet OmegaOne)) = a := h.symm_apply_apply _
          have hb : h.symm (h (b : Topology.WithLowerSet OmegaOne)) = b := h.symm_apply_apply _
          exact ha ▸ hb ▸ h1,
         hmono h a b⟩ }
  exact orderIso_eq_refl_of_wellFoundedLT e x

end TopologyByExample
