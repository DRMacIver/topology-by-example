/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.DendriteSplit
import TopologyByExample.OpenProblems.Resolved.DendriteGluing

/-!
# The one-point union of two exactly `k`-to-one images of dendrites

Let `Y` be the union of two continua with one common point `p`, each of which is an exactly
`k`-to-one image of a dendrite. We split the first dendrite into `k` dendrites, each of which
contains exactly one of the `k` points over `p`, without changing the number of points of the
fibres (`exists_transversal`). Attaching these to the second dendrite at the `k` points over `p`
gives a dendrite with an exactly `k`-to-one map onto `Y` (`op3995`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.DendriteWedge

/-- There is an exactly `k`-to-one map of a forest such that every component contains exactly one
of the points over `p` with index in `S`. -/
def Transversal (k : ℕ) {Z : Type} [TopologicalSpace Z] (p : Z) (S : Finset (Fin k)) : Prop :=
  ∃ (F : Type) (_ : TopologicalSpace F) (f : F → Z) (a : Fin k → F), Forest F ∧ Continuous f ∧
    IsExactlyKToOne k f ∧ Function.Injective a ∧ range a = f ⁻¹' {p} ∧
    (∀ i ∈ S, ∀ j ∈ S, a j ∈ connectedComponent (a i) → i = j) ∧
    ∀ x, ∃ i ∈ S, a i ∈ connectedComponent x

theorem mem_component_comm {X : Type*} [TopologicalSpace X] {x y : X}
    (h : x ∈ connectedComponent y) : y ∈ connectedComponent x :=
  connectedComponent_eq h ▸ mem_connectedComponent

theorem transversal_insert {k : ℕ} (hk : 2 ≤ k) {Z : Type} [TopologicalSpace Z]
    [MetrizableSpace Z] {p : Z} {S : Finset (Fin k)} {j : Fin k} (hj : j ∉ S)
    (h : Transversal k p S) : Transversal k p (insert j S) := by
  classical
  let := metrizableSpaceMetric Z
  obtain ⟨F, _, f, a, hF, hf, hfk, ha, har, hsep, hcov⟩ := h
  obtain ⟨s, hs, hsj⟩ := hcov (a j)
  have hsj' : s ≠ j := fun h ↦ hj (h ▸ hs)
  have hjs : a j ∈ connectedComponent (a s) := mem_component_comm hsj
  obtain ⟨F', _, q, ρ, C, hq, hF', hfq, hρ, hC, hρq, hu, hv, hw⟩ := exists_split hF hf
    (fun x ↦ (hfk (f x)).1) (fun x ↦ by
      by_contra! h
      have h1 : f ⁻¹' {f x} ⊆ {x} := fun y hy ↦ by
        by_contra h2
        exact h y h2 hy
      have h2 := ncard_le_ncard h1
      rw [(hfk (f x)).2, ncard_singleton] at h2
      omega) (ha.ne hsj') hjs
  let e : F' ≃ F := Equiv.ofBijective q hq
  let a' : Fin k → F' := fun i ↦ e.symm (a i)
  have hqa : ∀ i, q (a' i) = a i := fun i ↦ e.apply_symm_apply (a i)
  have ha' : ∀ w i, q w = a i → w = a' i := fun w i h ↦ hq.1 (by rw [hqa, h])
  -- the marks which are not in the component to be split
  have hout : ∀ i ∈ S, i ≠ s → a i ∉ connectedComponent (a s) := fun i hi his h ↦
    his (hsep s hs i hi h).symm
  have hρa : ∀ i ∈ insert j S, ρ (a' i) = a i := by
    intro i hi
    rw [hρq _ ?_, hqa]
    rw [hqa]
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact Or.inr (Or.inr rfl)
    · rcases eq_or_ne i s with rfl | his
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl (hout i hi his)
  have hsC : a' j ∉ connectedComponent (a' s) := fun h ↦
    hv _ (hqa j) (hC.connectedComponent_subset (hu _ (hqa s)) h)
  refine ⟨F', inferInstance, f ∘ q, a', hF', hfq, fun y ↦ ?_, e.symm.injective.comp ha, ?_, ?_,
    fun w ↦ ?_⟩
  · have h1 : (f ∘ q) ⁻¹' {y} = e.symm '' (f ⁻¹' {y}) := by
      rw [e.image_symm_eq_preimage]
      rfl
    rw [h1, ncard_image_of_injective _ e.symm.injective]
    exact ⟨(hfk y).1.image _, (hfk y).2⟩
  · rw [preimage_comp, ← har]
    ext w
    constructor
    · rintro ⟨i, rfl⟩
      exact ⟨i, (hqa i).symm⟩
    · rintro ⟨i, hi⟩
      exact ⟨i, (ha' w i hi.symm).symm⟩
  · intro i hi i' hi' h
    have h1 : a i' ∈ connectedComponent (a i) := by
      have h2 := hρ.image_connectedComponent_subset (a' i) ⟨_, h, rfl⟩
      rwa [hρa i hi, hρa i' hi'] at h2
    rcases Finset.mem_insert.1 hi with rfl | hiS <;> rcases Finset.mem_insert.1 hi' with rfl | hiS'
    · rfl
    · have h2 : s = i' := hsep s hs i' hiS' (connectedComponent_eq hjs ▸ h1)
      subst h2
      exact absurd (mem_component_comm h) hsC
    · have h2 : i = s := hsep i hiS s hs (connectedComponent_eq h1 ▸ hsj)
      subst h2
      exact absurd h hsC
    · exact hsep i hiS i' hiS' h1
  · rcases hw w with ⟨w', h1, h2⟩ | ⟨w', h1, h2⟩ | ⟨h1, h2⟩
    · exact ⟨s, Finset.mem_insert_of_mem hs, ha' w' s h2 ▸ h1⟩
    · exact ⟨j, Finset.mem_insert_self _ _, ha' w' j h2 ▸ h1⟩
    · obtain ⟨i, hi, h3⟩ := hcov (ρ w)
      exact ⟨i, Finset.mem_insert_of_mem hi, h2 _ (by rwa [hqa])⟩

theorem exists_marks {k : ℕ} {X Z : Type*} {f : X → Z} (hf : IsExactlyKToOne k f) (p : Z) :
    ∃ a : Fin k → X, Function.Injective a ∧ range a = f ⁻¹' {p} := by
  have : Finite (f ⁻¹' {p}) := (hf p).1
  let e : f ⁻¹' {p} ≃ Fin k := Finite.equivFinOfCardEq (hf p).2
  refine ⟨fun i ↦ (e.symm i).val, Subtype.val_injective.comp e.symm.injective, ?_⟩
  rw [range_comp' Subtype.val e.symm, e.symm.range_eq_univ, image_univ, Subtype.range_coe]

/-- A dendrite with an exactly `k`-to-one map can be split into dendrites which contain one of the
points over `p` each. -/
theorem exists_transversal {k : ℕ} (hk : 2 ≤ k) {Z D : Type} [TopologicalSpace Z]
    [MetrizableSpace Z] [TopologicalSpace D] {f : D → Z} (hD : DendriteSpace D) (hf : Continuous f)
    (hfk : IsExactlyKToOne k f) (p : Z) : Transversal k p Finset.univ := by
  classical
  have h0 : Transversal k p {⟨0, by omega⟩} := by
    obtain ⟨a, ha, har⟩ := exists_marks hfk p
    have := hD.2.2.1
    refine ⟨D, inferInstance, f, a, ⟨hD.1, hD.2.1, hD.2.2.2.1, hD.2.2.2.2⟩, hf, hfk, ha, har,
      fun i hi j hj _ ↦ ?_, fun x ↦ ⟨_, Finset.mem_singleton_self _, ?_⟩⟩
    · rw [Finset.mem_singleton.1 hi, Finset.mem_singleton.1 hj]
    · rw [PreconnectedSpace.connectedComponent_eq_univ]
      exact mem_univ _
  have key : ∀ T : Finset (Fin k), Transversal k p (insert ⟨0, by omega⟩ T) := by
    intro T
    induction T using Finset.induction_on with
    | empty => exact h0
    | insert j T _ ih =>
      rw [Finset.insert_comm]
      by_cases h : j ∈ insert (⟨0, by omega⟩ : Fin k) T
      · rwa [Finset.insert_eq_of_mem h]
      · exact transversal_insert hk h ih
  simpa using key Finset.univ

theorem arm_congr {ι B F : Type*} {A : ι → Set F} {x : ι → B} {t : ∀ i, A i} {i j : ι} (h : i = j)
    {y : A i} {z : A j} (hyz : y.val = z.val) : arm x t i y = arm x t j z := by
  subst h
  rw [Subtype.ext hyz]

theorem arm_val_inj {ι B F : Type*} {A : ι → Set F} {x : ι → B} {t : ∀ i, A i} {i j : ι}
    {y : A i} {z : A j} (hy : y ≠ t i) (h : arm x t i y = arm x t j z) : y.val = z.val := by
  rcases eq_or_ne i j with rfl | hij
  · have := congrArg (fun w ↦ w.val.2 i) h
    simp only [arm_snd_self] at this
    rw [this]
  · have := congrArg (fun w ↦ w.val.2 i) h
    simp only [arm_snd_self, arm_snd_of_ne x t hij] at this
    exact absurd this hy

/-- The one-point union of two exactly `k`-to-one images of dendrites is an exactly `k`-to-one
image of a dendrite. -/
public theorem op3995 : HeathWedgeOfKToOneDendriteImagesIsKToOneDendriteImage := by
  intro k hk Y _ Y₁ Y₂ p hY hY₁ _ hY₂ _ hcup hcap ⟨D₁, _, f₁, hD₁, hf₁, hk₁⟩
    ⟨D₂, _, f₂, hD₂, hf₂, hk₂⟩
  have := hY.2
  let := metrizableSpaceMetric Y
  have hp : p ∈ Y₁ ∩ Y₂ := hcap ▸ mem_singleton p
  obtain ⟨F, _, f, a, hF, hf, hfk, ha, har, hsep, hcov⟩ :=
    exists_transversal hk hD₁ hf₁ hk₁ ⟨p, hp.1⟩
  obtain ⟨b, hb, hbr⟩ := exists_marks hk₂ (⟨p, hp.2⟩ : Y₂)
  have hfa : ∀ i, (f (a i)).val = p := fun i ↦
    congrArg Subtype.val (show a i ∈ f ⁻¹' {⟨p, hp.1⟩} from har ▸ mem_range_self i)
  have hfb : ∀ i, (f₂ (b i)).val = p := fun i ↦
    congrArg Subtype.val (show b i ∈ f₂ ⁻¹' {⟨p, hp.2⟩} from hbr ▸ mem_range_self i)
  let T : Fin k → Set F := fun i ↦ connectedComponent (a i)
  let t : ∀ i, T i := fun i ↦ ⟨a i, mem_connectedComponent⟩
  have hT : ∀ i, DendriteSpace (T i) := fun i ↦ hF.dendrite_component _
  -- the only point of a component over `p` is the mark
  have hTp : ∀ i (y : T i), (f y).val = p → y = t i := by
    intro i y hy
    have h1 : y.val ∈ f ⁻¹' {⟨p, hp.1⟩} := Subtype.ext hy
    rw [← har] at h1
    obtain ⟨j, hj⟩ := h1
    have h2 : i = j := hsep i (Finset.mem_univ _) j (Finset.mem_univ _) (hj ▸ y.property)
    exact Subtype.ext (by rw [← hj, ← h2])
  have := hD₂.1
  have := hD₂.2.1
  have := hD₂.2.2.1
  have := hD₂.2.2.2.1
  have := hF.metrizable
  have : ∀ i, CompactSpace (T i) := fun i ↦ (hT i).1
  have : ∀ i, ConnectedSpace (T i) := fun i ↦ (hT i).2.2.1
  have : ∀ i, LocallyConnectedSpace (T i) := fun i ↦ (hT i).2.2.2.1
  have : PreconnectedSpace (Glued b t) := preconnectedSpace_glued
  have : Nonempty (Glued b t) := ⟨base b t (Classical.arbitrary D₂)⟩
  refine ⟨Glued b t, inferInstance, glue (fun c ↦ (f₂ c).val) fun _ y ↦ (f y).val,
    ⟨compactSpace_glued, inferInstance, ⟨inferInstance⟩, locallyConnectedSpace_glued,
      noSimpleClosedCurve_glued hD₂.2.2.2.2 fun i ↦ (hT i).2.2.2.2⟩, ?_, fun y ↦ ?_⟩
  · refine continuous_glue (continuous_subtypeVal.comp hf₂)
      (fun i ↦ continuous_subtypeVal.comp (hf.comp continuous_subtypeVal))
      (fun i ↦ (hfa i).trans (hfb i).symm) fun ε _ ↦ ?_
    rw [cofinite_eq_bot]
    exact eventually_bot
  by_cases hy : y ∈ Y₂
  · have h1 : glue (fun c ↦ (f₂ c).val) (fun i (y : T i) ↦ (f y).val) ⁻¹' {y} =
        base b t '' (f₂ ⁻¹' {⟨y, hy⟩}) := by
      ext w
      constructor
      · intro hw
        rcases base_or_arm w with ⟨c, rfl⟩ | ⟨i, z, hz, rfl⟩
        · rw [mem_preimage, glue_base] at hw
          exact ⟨c, Subtype.ext hw, rfl⟩
        · rw [mem_preimage, glue_arm_of_ne _ _ hz, mem_singleton_iff] at hw
          have h2 : y ∈ Y₁ ∩ Y₂ := ⟨hw ▸ (f z).property, hy⟩
          rw [hcap] at h2
          exact absurd (hTp i z (hw.trans h2)) hz
      · rintro ⟨c, hc, rfl⟩
        rw [mem_preimage, glue_base]
        exact congrArg Subtype.val hc
    have hinj : Function.Injective (base b t) := fun c c' h ↦ congrArg (fun w ↦ w.val.1) h
    rw [h1, ncard_image_of_injective _ hinj]
    exact ⟨(hk₂ _).1.image _, (hk₂ _).2⟩
  · have hy₁ : y ∈ Y₁ := (hcup ▸ mem_univ y : y ∈ Y₁ ∪ Y₂).resolve_right hy
    have hyp : y ≠ p := fun h ↦ hy (h ▸ hp.2)
    choose idx _ hidx using hcov
    let φ : F → Glued b t := fun s ↦ arm b t (idx s) ⟨s, mem_component_comm (hidx s)⟩
    have hφt : ∀ s, (f s).val = y → (⟨s, mem_component_comm (hidx s)⟩ : T (idx s)) ≠ t (idx s) := by
      intro s hs h
      have h2 : s = a (idx s) := congrArg Subtype.val h
      rw [h2, hfa] at hs
      exact hyp hs.symm
    have h1 : glue (fun c ↦ (f₂ c).val) (fun i (y : T i) ↦ (f y).val) ⁻¹' {y} =
        φ '' (f ⁻¹' {⟨y, hy₁⟩}) := by
      ext w
      constructor
      · intro hw
        rcases base_or_arm w with ⟨c, rfl⟩ | ⟨i, z, hz, rfl⟩
        · rw [mem_preimage, glue_base, mem_singleton_iff] at hw
          exact absurd (hw ▸ (f₂ c).property) hy
        · rw [mem_preimage, glue_arm_of_ne _ _ hz, mem_singleton_iff] at hw
          refine ⟨z, Subtype.ext hw, arm_congr ?_ rfl⟩
          refine (hsep i (Finset.mem_univ _) _ (Finset.mem_univ _) ?_).symm
          rw [connectedComponent_eq z.property]
          exact hidx z
      · rintro ⟨s, hs, rfl⟩
        have h2 : (f s).val = y := congrArg Subtype.val hs
        rw [mem_preimage, glue_arm_of_ne _ _ (hφt s h2)]
        exact h2
    have hinj : InjOn φ (f ⁻¹' {⟨y, hy₁⟩}) := fun s hs s' _ h ↦
      arm_val_inj (hφt s (congrArg Subtype.val hs)) h
    rw [h1, hinj.ncard_image]
    exact ⟨(hfk _).1.image _, (hfk _).2⟩

end TopologyByExample.OpenProblems.Resolved.DendriteWedge
