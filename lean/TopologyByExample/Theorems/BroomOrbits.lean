/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.FortSpaces

/-!
# Finite orbit decompositions for the brooms

Parametrize the closed broom by distance along the horizontal axis and
slope. The motion fixes the midpoint and preserves the missing half-open
segment of the infinite broom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped OnePoint unitInterval

namespace TopologyByExample.HomeoGroups

/-- Inside an open interval, any point can be moved to any other by a
homeomorphism of the line fixing the exterior pointwise. -/
theorem move_in_interval {a b x y : ℝ} (hx : x ∈ Ioo a b) (hy : y ∈ Ioo a b) :
    ∃ h : ℝ ≃ₜ ℝ, h x = y ∧ ∀ z, z ∉ Ioo a b → h z = z := by
  let J := Ioo a b
  let S := {t ∈ J | ∃ h : ℝ ≃ₜ ℝ, h x = t ∧ ∀ z, z ∉ J → h z = z}
  have hs : x ∈ S := ⟨hx,Homeomorph.refl _,rfl,fun _ _ ↦ rfl⟩
  have hlocal (t) (ht : t ∈ J) : ∃ U, IsOpen U ∧ t ∈ U ∧ U ⊆ J ∧
      ∀ u ∈ U, t ∈ S ↔ u ∈ S := by
    obtain ⟨U,ho,hu,hsu,h⟩ := real_slh.out t _ isOpen_Ioo ht
    refine ⟨U,ho,hu,hsu,fun u hU ↦ ?_⟩
    have hm (v) (hv : v ∈ U) (w) (hw : w ∈ U) (hvs : v ∈ S) : w ∈ S := by
      obtain ⟨f,hf,hf'⟩ := hvs.2
      obtain ⟨g,hg,hg'⟩ := h v hv w hw
      refine ⟨hsu hw,f.trans g,by simp [hf,hg],fun z hz ↦ ?_⟩
      exact (congrArg g (hf' z hz)).trans (hg' z (fun h' ↦ hz (hsu h')))
    exact ⟨hm t hu u hU,hm u hU t hu⟩
  have hso : IsOpen S := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U,ho,hu,_,h⟩ := hlocal t ht.1
    exact Filter.mem_of_superset (ho.mem_nhds hu) fun u hu ↦ (h u hu).mp ht
  have hco : IsOpen (J \ S) := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U,ho,hu,hsub,h⟩ := hlocal t ht.1
    exact Filter.mem_of_superset (ho.mem_nhds hu)
      fun u hu ↦ ⟨hsub hu,fun hh ↦ ht.2 ((h u hu).mpr hh)⟩
  by_cases h : y ∈ S
  · exact h.2
  obtain ⟨z,_,hz,_,hn⟩ := isPreconnected_Ioo S (J \ S) hso hco
    (fun t ht ↦ (em (t ∈ S)).imp_right (fun h ↦ ⟨ht,h⟩)) ⟨x,hx,hs⟩ ⟨y,hy,hy,h⟩
  exact (hn hz).elim

/-- A finite labelling whose fibres lie in orbits suffices. -/
theorem finite_orbits_of_labels {X A : Type*} [TopologicalSpace X] [Finite A] (c : X → A)
    (h : ∀ x y, c x = c y → ∃ e : X ≃ₜ X, e x = y) : FinitelyManyOrbitsSpace X := by
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦ c q.out) ?_⟩
  intro q r he
  exact q.out_eq.symm.trans ((Quotient.sound (h _ _ he)).trans r.out_eq)

private theorem descend {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (q : X → Y) (hq : IsQuotientMap q) (e : X ≃ₜ X)
    (hf : ∀ x y, q x = q y ↔ q (e x) = q (e y)) :
    ∃ g : Y ≃ₜ Y, ∀ x, g (q x) = q (e x) := by
  choose s hs using hq.surjective
  let F := q ∘ e ∘ s
  let G := q ∘ e.symm ∘ s
  have hF (x) : F (q x) = q (e x) := (hf _ _).mp (hs _)
  have hG (x) : G (q x) = q (e.symm x) := (hf _ _).mpr (by simp [hs])
  have hc : Continuous F := hq.continuous_iff.mpr
    ((hq.continuous.comp e.continuous).congr fun x ↦ (hF x).symm)
  have hd : Continuous G := hq.continuous_iff.mpr
    ((hq.continuous.comp e.symm.continuous).congr fun x ↦ (hG x).symm)
  refine ⟨⟨⟨F,G,?_,?_⟩,hc,hd⟩,hF⟩
  · intro y
    obtain ⟨x,rfl⟩ := hq.surjective y
    rw [hF,hG,e.symm_apply_apply]
  · intro y
    obtain ⟨x,rfl⟩ := hq.surjective y
    rw [hG,hF,e.apply_symm_apply]

namespace BroomOrbits

private noncomputable def code (x : I) : Fin 5 :=
  if x.val = 0 then 0 else if x.val < 1/2 then 1 else if x.val = 1/2 then 2
  else if x.val < 1 then 3 else 4

private theorem motion {x y : I} (h : code x = code y) :
    ∃ e : I ≃ₜ I, e x = y ∧ ∀ z, code (e z) = code z := by
  have hx := x.property
  have hy := y.property
  have hcases : x = y ∨ (x.val ∈ Ioo (0 : ℝ) (1/2) ∧ y.val ∈ Ioo 0 (1/2)) ∨
      (x.val ∈ Ioo (1/2 : ℝ) 1 ∧ y.val ∈ Ioo (1/2) 1) := by
    simp only [code] at h
    simp only [Subtype.ext_iff,mem_Ioo]
    split_ifs at h <;> norm_num at h <;> grind
  rcases hcases with rfl|hc
  · exact ⟨Homeomorph.refl _,rfl,fun _ ↦ rfl⟩
  have hm : ∃ J : Set ℝ, x.val ∈ J ∧ y.val ∈ J ∧
      (J = Ioo 0 (1/2) ∨ J = Ioo (1/2) 1) :=
    hc.elim (fun h ↦ ⟨_,h.1,h.2,Or.inl rfl⟩) (fun h ↦ ⟨_,h.1,h.2,Or.inr rfl⟩)
  obtain ⟨J,hxJ,hyJ,hJ⟩ := hm
  obtain ⟨f,hf,hs⟩ : ∃ f : ℝ ≃ₜ ℝ, f x = y.val ∧ ∀ z, z ∉ J → f z = z := by
    rcases hJ with rfl|rfl <;> exact move_in_interval hxJ hyJ
  have hsub : J ⊆ I := by
    rcases hJ with rfl|rfl <;> intro z hz <;> exact ⟨by linarith [hz.1],by linarith [hz.2]⟩
  have hm (z) (hz : z ∈ J) : f z ∈ J := by
    by_contra hn
    exact hn ((f.injective (hs _ hn)).symm ▸ hz)
  have he (z) : z ∈ I ↔ f z ∈ I := by
    by_cases hz : z ∈ J
    · exact iff_of_true (hsub hz) (hsub (hm _ hz))
    rw [hs _ hz]
  refine ⟨f.subtype he,Subtype.ext hf,fun z ↦ ?_⟩
  by_cases hz : z.val ∈ J
  · have hw := hm _ hz
    change (if f z = 0 then 0 else if f z < 1/2 then 1 else if f z = 1/2 then 2
      else if f z < 1 then 3 else 4 : Fin 5) = code z
    unfold code
    rcases hJ with rfl|rfl <;> simp only [mem_Ioo] at hz hw <;> split_ifs <;> grind
  · exact congrArg code (Subtype.ext (hs _ hz))


open Broom

private abbrev D := I × FortSpaces.harmonicSet

private noncomputable def q (p : D) : ClosedInfiniteBroom :=
  ⟨spread (p.1,p.2),closedInfiniteBroom_eq.symm.subset
    ⟨(p.1.val,p.2.val),⟨p.1.property,p.2.property⟩,rfl⟩⟩

private theorem quotient : IsQuotientMap q := by
  have : CompactSpace FortSpaces.harmonicSet :=
    isCompact_iff_compactSpace.mp FortSpaces.isCompact_harmonicSet
  have hc : Continuous q := (continuous_spread.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  refine hc.isClosedMap.isQuotientMap hc ?_
  intro x
  obtain ⟨⟨t,s⟩,⟨ht,hs⟩,he⟩ := closedInfiniteBroom_eq.subset x.property
  exact ⟨(⟨t,ht⟩,⟨s,hs⟩),Subtype.ext he⟩

private theorem code_zero (x : I) : code x = 0 ↔ x.val = 0 := by
  unfold code
  split_ifs <;> simp_all

private theorem fibres (p r : D) :
    q p = q r ↔ p = r ∨ code p.1 = 0 ∧ code r.1 = 0 := by
  rw [code_zero,code_zero]
  constructor
  · intro he
    have ht : p.1.val = r.1.val := congrArg (fun y ↦ y.val.1) he
    have hs : p.1.val * p.2.val = r.1.val * r.2.val := congrArg (fun y ↦ y.val.2) he
    by_cases hz : p.1.val = 0
    · exact Or.inr ⟨hz,ht.symm.trans hz⟩
    rw [← ht] at hs
    exact Or.inl (Prod.ext (Subtype.ext ht) (Subtype.ext (mul_left_cancel₀ hz hs)))
  · rintro (rfl|⟨hp,hr⟩)
    · rfl
    · exact Subtype.ext (by simp [q,spread,hp,hr])

private theorem slope_motion (s t : FortSpaces.harmonicSet) (he : s.val = 0 ↔ t.val = 0) :
    ∃ f : FortSpaces.harmonicSet ≃ₜ FortSpaces.harmonicSet, f s = t ∧
      ∀ z, (f z).val = 0 ↔ z.val = 0 := by
  obtain ⟨e,he0⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  have h (z : FortSpaces.harmonicSet) : e.symm z = ∞ ↔ z.val = 0 := by
    rw [e.symm_apply_eq,Subtype.ext_iff,he0]
  obtain ⟨g,hg,hg'⟩ : ∃ g : OnePoint ℕ ≃ₜ OnePoint ℕ, g (e.symm s) = e.symm t ∧ g ∞ = ∞ := by
    have h' := (h s).trans (he.trans (h t).symm)
    generalize e.symm s = x, e.symm t = y at *
    induction x using OnePoint.rec with
    | infty => exact ⟨Homeomorph.refl _, (h'.mp rfl).symm, rfl⟩
    | coe a =>
      induction y using OnePoint.rec with
      | infty => exact (OnePoint.coe_ne_infty a (h'.mpr rfl)).elim
      | coe b =>
        let f := (Equiv.swap a b).toHomeomorphOfContinuousOpen continuous_of_discreteTopology
          (fun _ _ ↦ isOpen_discrete _)
        exact ⟨f.onePointCongr,congrArg (fun k : ℕ ↦ (k : OnePoint ℕ))
          (Equiv.swap_apply_left a b),rfl⟩
  refine ⟨(e.symm.trans g).trans e,by simp [hg],fun z ↦ ?_⟩
  change (e (g (e.symm z))).val = 0 ↔ _
  rw [← h, ← h z, e.symm_apply_apply]
  exact ⟨fun hz ↦ g.injective (hz.trans hg'.symm),fun hz ↦ hz.symm ▸ hg'⟩

private noncomputable def label (x : D) := (code x.1,decide (x.2.val = 0))

private theorem finite_restriction (S : Set ClosedInfiniteBroom)
    (hS : ∀ p r, label p = label r → (q p ∈ S ↔ q r ∈ S)) :
    FinitelyManyOrbitsSpace S := by
  choose s hs using quotient.surjective
  refine finite_orbits_of_labels (fun x : S ↦ label (s x.val)) ?_
  intro x y h
  obtain ⟨f,hf,hfc⟩ := motion (congrArg Prod.fst h :
    code (s x.val).1 = code (s y.val).1)
  obtain ⟨g,hg,hgc⟩ := slope_motion (s x.val).2 (s y.val).2
    (by simpa [label] using congrArg Prod.snd h)
  let F : D ≃ₜ D := f.prodCongr g
  have hl (p) : label p = label (F p) :=
    Prod.ext (hfc _).symm (by simp [label,F,hgc])
  have he (p r) : q p = q r ↔ q (F p) = q (F r) := by
    rw [fibres,fibres,F.injective.eq_iff]
    exact or_congr Iff.rfl (by simp [F,hfc])
  obtain ⟨H,hH⟩ := descend q quotient F he
  have hsub (z) : z ∈ S ↔ H z ∈ S := by
    obtain ⟨p,rfl⟩ := quotient.surjective z
    rw [hH]
    exact hS _ _ (hl p)
  refine ⟨H.subtype hsub,Subtype.ext ?_⟩
  change H x.val = y.val
  have hq : F (s x.val) = s y.val := Prod.ext hf hg
  exact (congrArg H (hs x.val)).symm.trans ((hH _).trans
    ((congrArg q hq).trans (hs y.val)))

private theorem half_code (x : I) : 1/2 < x.val ↔ code x = 3 ∨ code x = 4 := by
  unfold code
  split_ifs <;> norm_num <;> grind

private theorem mem_infinite (p : D) :
    (q p).val ∈ infiniteBroom ↔
      (code p.1 = 3 ∨ code p.1 = 4) ∨ p.2.val ≠ 0 ∨ code p.1 = 0 := by
  rw [← half_code,code_zero,infiniteBroom_eq]
  refine (and_iff_right (q p).property).trans ?_
  change ((1/2 < p.1.val ∨ p.1.val * p.2.val ≠ 0) ∨ p.1.val ≤ 0) ↔ _
  rw [mul_ne_zero_iff,show p.1.val ≤ 0 ↔ p.1.val = 0 from
    ⟨fun h ↦ le_antisymm h p.1.property.1,fun h ↦ h.le⟩]
  tauto

/-- The closed infinite broom has finitely many homeomorphism orbits. -/
theorem closed_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosedInfiniteBroom :=
  (Homeomorph.finitelyManyOrbitsSpace_iff (Homeomorph.Set.univ _)).mp
    (finite_restriction univ (by simp))

/-- The infinite broom has finitely many homeomorphism orbits. -/
theorem infinite_finitelyManyOrbits : FinitelyManyOrbitsSpace InfiniteBroom := by
  let S := {x : ClosedInfiniteBroom | x.val ∈ infiniteBroom}
  let e : S ≃ₜ InfiniteBroom :=
    { toFun := fun x ↦ ⟨x.val.val,x.property⟩
      invFun := fun x ↦ ⟨⟨x.val,infiniteBroom_subset x.property⟩,x.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  refine (Homeomorph.finitelyManyOrbitsSpace_iff e).mp (finite_restriction S ?_)
  intro p r h
  simp only [label,Prod.mk.injEq,decide_eq_decide] at h
  simp only [S,mem_ofPred_eq,mem_infinite,h.1,ne_eq,h.2]

end BroomOrbits

end TopologyByExample.HomeoGroups
