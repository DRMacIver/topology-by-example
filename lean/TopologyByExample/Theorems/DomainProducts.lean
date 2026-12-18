/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.TypeStar

/-!
# Sobriety and well-filteredness of products and retracts

A continuous section and retraction transfer sobriety and well-filteredness to the
retract. In particular this applies to constant functions and evaluation.

For products, an irreducible closed set with generic points for its projected closures
has a generic point. To prove well-filteredness, we apply this to a minimal closed set
meeting every member of a filtered family of compact saturated sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract of a sober space is sober. -/
theorem soberSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s) (hr : Continuous r)
    (h : Function.LeftInverse r s) [SoberSpace Y] : SoberSpace X where
  toT0Space := t0Space_of_injective_of_continuous h.injective hs
  sober {F} hF hcl := by
    obtain ⟨y, hy⟩ := QuasiSober.sober (hF.image s hs.continuousOn).closure isClosed_closure
    refine ⟨r y, ?_⟩
    have e : r '' (s '' F) = F := by simp [image_image, h _]
    simpa only [closure_image_closure hr, e, hcl.closure_eq] using hy.image hr

/-- A retract of a well-filtered space is well-filtered. -/
theorem wellFilteredSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (h : Function.LeftInverse r s) [WellFilteredSpace Y] :
    WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 hn hd hk U ho hu := by
    let L := fun K ↦ saturation (s '' K)
    have mono : Monotone L := by
      intro A B hab y hy
      obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.mp hy
      exact mem_saturation_iff.mpr ⟨x, image_mono hab hx, hxy⟩
    have hd' : DirectedOn (· ⊇ ·) (L '' 𝒦) := by
      rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
      obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
      exact ⟨L C, ⟨C, hc, rfl⟩, mono hca, mono hcb⟩
    have hk' : ∀ K ∈ L '' 𝒦, IsCompact K ∧ IsSaturated K := by
      rintro _ ⟨A, ha, rfl⟩
      exact ⟨IsCompact.saturation ((hk A ha).1.image hs), isSaturated_saturation _⟩
    have hu' : ⋂₀ (L '' 𝒦) ⊆ r ⁻¹' U := by
      intro y hy
      apply hu
      intro K hK
      obtain ⟨_, ⟨x, hx, rfl⟩, hxy⟩ :=
        mem_saturation_iff.mp (hy (L K) ⟨K, hK, rfl⟩)
      apply isSaturated_iff_forall_specLE.mp (hk K hK).2 x hx
      simpa only [h x] using hxy.map hr
    obtain ⟨_, ⟨K, hK, rfl⟩, hsub⟩ :=
      WellFilteredSpace.exists_subset_of_sInter_subset _ (hn.image L) hd' hk' _
        (ho.preimage hr) hu'
    refine ⟨K, hK, fun x hx ↦ ?_⟩
    have hx' : r (s x) ∈ U := hsub (subset_saturation _ (mem_image_of_mem s hx))
    rwa [h x] at hx'

/-- Minimality among closed sets meeting every member of a filtered family of compact
saturated sets. -/
@[expose] def rudinClosed (A : Set X) : Prop :=
  ∃ 𝒦 : Set (Set X), 𝒦.Nonempty ∧ DirectedOn (· ⊇ ·) 𝒦 ∧
    (∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K) ∧
    Minimal (fun B ↦ IsClosed B ∧ ∀ K ∈ 𝒦, (K ∩ B).Nonempty) A

/-- The image of a minimal closed transversal in a well-filtered space has a generic point
in its closure. -/
private theorem generic_image_of_rudinClosed {A : Set X} (ha : rudinClosed A)
    [WellFilteredSpace Y] (f : X → Y) (hf : Continuous f) :
    ∃ y, IsGenericPoint y (closure (f '' A)) := by
  obtain ⟨𝒦, hn, hd, hk, hm⟩ := ha
  let L := fun K ↦ saturation (f '' (K ∩ A))
  have mono : Monotone L := by
    intro B C hbc y hy
    obtain ⟨_, ⟨x, ⟨hx, hxa⟩, rfl⟩, hxy⟩ := mem_saturation_iff.mp hy
    exact mem_saturation_iff.mpr ⟨_, ⟨x, ⟨hbc hx, hxa⟩, rfl⟩, hxy⟩
  have hd' : DirectedOn (· ⊇ ·) (L '' 𝒦) := by
    rintro _ ⟨B, hb, rfl⟩ _ ⟨C, hc, rfl⟩
    obtain ⟨D, hd, hdb, hdc⟩ := hd B hb C hc
    exact ⟨L D, ⟨D, hd, rfl⟩, mono hdb, mono hdc⟩
  have hk' : ∀ K ∈ L '' 𝒦, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨B, hb, rfl⟩
    exact ⟨IsCompact.saturation (((hk B hb).1.inter_right hm.prop.1).image hf),
      isSaturated_saturation _⟩
  have hne : (⋂₀ (L '' 𝒦) ∩ closure (f '' A)).Nonempty := by
    by_contra hempty
    have hsub : ⋂₀ (L '' 𝒦) ⊆ (closure (f '' A))ᶜ := fun y hy he ↦ hempty ⟨y, hy, he⟩
    obtain ⟨_, ⟨K, hK, rfl⟩, hbad⟩ :=
      WellFilteredSpace.exists_subset_of_sInter_subset _ (hn.image L) hd' hk' _
        isClosed_closure.isOpen_compl hsub
    obtain ⟨x, hx, hxa⟩ := hm.prop.2 K hK
    exact hbad (subset_saturation _ (mem_image_of_mem f ⟨hx, hxa⟩))
      (subset_closure (mem_image_of_mem f hxa))
  obtain ⟨y, hy, hy'⟩ := hne
  have hall : A ⊆ f ⁻¹' closure {y} := by
    have hmeet : ∀ K ∈ 𝒦, (K ∩ (A ∩ f ⁻¹' closure {y})).Nonempty := by
      intro K hK
      obtain ⟨_, ⟨x, ⟨hx, hxa⟩, rfl⟩, hxy⟩ :=
        mem_saturation_iff.mp (hy (L K) ⟨K, hK, rfl⟩)
      exact ⟨x, hx, hxa, hxy⟩
    exact (hm.2 ⟨hm.prop.1.inter (isClosed_closure.preimage hf), hmeet⟩
      inter_subset_left).trans inter_subset_right
  exact ⟨y, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hy') isClosed_closure)
    (closure_minimal (image_subset_iff.mpr hall) isClosed_closure)⟩

/-- For well-filteredness it suffices to find generic points for minimal closed transversals. -/
theorem wellFiltered_of_generic
    (h : ∀ A : Set X, rudinClosed A → IsIrreducible A → IsClosed A → ∃ x, IsGenericPoint x A) :
    WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 hn hd hk U ho hu := by
    by_contra hbad
    push Not at hbad
    let P : Set (Set X) := {B | IsClosed B ∧ ∀ K ∈ 𝒦, (K ∩ B).Nonempty}
    have hu' : Uᶜ ∈ P := by
      refine ⟨ho.isClosed_compl, fun K hK ↦ ?_⟩
      obtain ⟨x, hx, hy⟩ := not_subset.mp (hbad K hK)
      exact ⟨x, hx, hy⟩
    have hlb : ∀ c ⊆ P, IsChain (· ⊆ ·) c → c.Nonempty → ∃ B ∈ P, ∀ A ∈ c, B ⊆ A := by
      intro c hc hch hne
      refine ⟨⋂₀ c, ⟨isClosed_sInter fun A ha ↦ (hc ha).1, fun K hK ↦ ?_⟩,
        fun _ ha ↦ sInter_subset_of_mem ha⟩
      have : Nonempty c := hne.coe_sort
      by_contra hempty
      have hcover : K ⊆ ⋃ B : c, B.valᶜ := by
        intro x hx
        by_contra hmiss
        exact hempty ⟨x, hx, fun B hb ↦ by
          by_contra hnot
          exact hmiss (mem_iUnion.mpr ⟨⟨B, hb⟩, hnot⟩)⟩
      have hdir : Directed (· ⊆ ·) (fun B : c ↦ B.valᶜ) := by
        intro A B
        rcases hch.total A.property B.property with hab | hba
        · exact ⟨A, subset_rfl, compl_subset_compl.mpr hab⟩
        · exact ⟨B, compl_subset_compl.mpr hba, subset_rfl⟩
      obtain ⟨B, hb⟩ := (hk K hK).1.elim_directed_cover _ (fun B ↦
        (hc B.property).1.isOpen_compl) hcover hdir
      obtain ⟨x, hx, hxb⟩ := (hc B.property).2 K hK
      exact hb hx hxb
    obtain ⟨A, hau, hm⟩ := zorn_superset_nonempty P hlb _ hu'
    obtain ⟨B, hba, hbc, hbi, hbm⟩ :=
      exists_irreducible_closed_inter_nonempty hn hd hk hm.prop.1 hm.prop.2
    have hai : IsIrreducible A := (hm.eq_of_ge ⟨hbc, hbm⟩ hba).symm ▸ hbi
    obtain ⟨x, hx⟩ := h A ⟨𝒦, hn, hd, hk, hm⟩ hai hm.prop.1
    apply hau hx.mem
    apply hu
    intro K hK
    obtain ⟨y, hy, hya⟩ := hm.prop.2 K hK
    exact isSaturated_iff_forall_specLE.mp (hk K hK).2 y hy x
      (specLE_iff_specializes.mpr (hx.specializes hya))

/-- Binary products of well-filtered spaces are well-filtered. -/
theorem wellFilteredSpace_prod [WellFilteredSpace X] [WellFilteredSpace Y] :
    WellFilteredSpace (X × Y) := by
  apply wellFiltered_of_generic
  intro A ha hir hc
  obtain ⟨x, hx⟩ := generic_image_of_rudinClosed ha Prod.fst continuous_fst
  obtain ⟨y, hy⟩ := generic_image_of_rudinClosed ha Prod.snd continuous_snd
  have hxy : (x, y) ∈ A := by
    rw [← hc.closure_eq, mem_closure_iff]
    intro W hw hmem
    obtain ⟨U, V, hu, hv, hxu, hyv, hsub⟩ := isOpen_prod_iff.mp hw x y hmem
    obtain ⟨_, h₁, ⟨a, ha, rfl⟩⟩ := mem_closure_iff.mp hx.mem U hu hxu
    obtain ⟨_, h₂, ⟨b, hb, rfl⟩⟩ := mem_closure_iff.mp hy.mem V hv hyv
    obtain ⟨p, hp, hp₁, hp₂⟩ := hir.isPreirreducible _ _ (hu.preimage continuous_fst)
      (hv.preimage continuous_snd) ⟨a, ha, h₁⟩ ⟨b, hb, h₂⟩
    exact ⟨p, hsub ⟨hp₁, hp₂⟩, hp⟩
  refine ⟨(x, y), subset_antisymm (closure_minimal (singleton_subset_iff.mpr hxy) hc)
    (fun p hp ↦ ?_)⟩
  exact specializes_iff_mem_closure.mp (specializes_prod.mpr
    ⟨hx.specializes (subset_closure ⟨p, hp, rfl⟩), hy.specializes (subset_closure ⟨p, hp, rfl⟩)⟩)

section Pi

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

private theorem genericPoint_pi {F : Set (∀ i, Z i)} (hir : IsIrreducible F) (hc : IsClosed F)
    (x : ∀ i, Z i) (hx : ∀ i, IsGenericPoint (x i) (closure ((fun f ↦ f i) '' F))) :
    IsGenericPoint x F := by
  have hxF : x ∈ F := by
    rw [← hc.closure_eq, mem_closure_iff]
    intro U ho hu
    obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hu
    have hits : ∀ J : Finset ι, J ⊆ I → (F ∩ (J : Set ι).pi V).Nonempty := by
      classical
      intro J
      induction J using Finset.induction_on with
      | empty =>
        obtain ⟨f, hf⟩ := hir.nonempty
        exact fun _ ↦ ⟨f, hf, by simp⟩
      | @insert i J hi ih =>
        intro hJ
        have hj : J ⊆ I := Finset.Subset.trans (Finset.subset_insert i J) hJ
        obtain ⟨hoi, hxi⟩ := hv i (hJ (Finset.mem_insert_self i J))
        obtain ⟨_, hy, ⟨f, hf, rfl⟩⟩ := mem_closure_iff.mp (hx i).mem (V i) hoi hxi
        have hopen := isOpen_set_pi (s := V) J.finite_toSet (fun j h ↦ (hv j (hj h)).1)
        obtain ⟨g, hg, hgJ, hgi⟩ := hir.isPreirreducible _ _ hopen
          (hoi.preimage (continuous_apply i)) (ih hj) ⟨f, hf, hy⟩
        refine ⟨g, hg, fun j hj' ↦ ?_⟩
        rcases Finset.mem_insert.mp hj' with rfl | hj'
        · exact hgi
        · exact hgJ j hj'
    obtain ⟨f, hf, hf'⟩ := hits I (Finset.Subset.refl _)
    exact ⟨f, hsub hf', hf⟩
  refine subset_antisymm (closure_minimal (singleton_subset_iff.mpr hxF) hc) fun y hy ↦ ?_
  exact specializes_iff_mem_closure.mp
    (specializes_pi.mpr fun i ↦ (hx i).specializes (subset_closure ⟨y, hy, rfl⟩))

/-- Arbitrary products of sober spaces are sober. -/
theorem soberSpace_pi [∀ i, SoberSpace (Z i)] : SoberSpace (∀ i, Z i) where
  toT0Space := inferInstance
  sober {F} hir hc := by
    have h (i : ι) := hir.image (fun f ↦ f i) (continuous_apply i).continuousOn
    exact ⟨_, genericPoint_pi hir hc _ (fun i ↦ (h i).isGenericPoint_genericPoint_closure)⟩

/-- Arbitrary products of well-filtered spaces are well-filtered. -/
theorem wellFilteredSpace_pi [∀ i, WellFilteredSpace (Z i)] : WellFilteredSpace (∀ i, Z i) := by
  apply wellFiltered_of_generic
  intro A ha hir hc
  choose x hx using fun i ↦ generic_image_of_rudinClosed ha (fun f ↦ f i) (continuous_apply i)
  exact ⟨x, genericPoint_pi hir hc x hx⟩

end Pi

/-- A countable power is sober iff its base is sober. -/
theorem soberSpace_countablePower_iff : SoberSpace (ℕ → X) ↔ SoberSpace X :=
  ⟨fun _ ↦ soberSpace_of_retract (fun x _ ↦ x) (fun f ↦ f 0)
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply _) (fun _ ↦ rfl),
    fun _ ↦ soberSpace_pi⟩

/-- A well-filtered countable power has a well-filtered base. -/
theorem wellFilteredSpace_of_countablePower (h : WellFilteredSpace (ℕ → X)) :
    WellFilteredSpace X :=
  wellFilteredSpace_of_retract (fun x _ ↦ x) (fun f ↦ f (0 : ℕ))
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply _) (fun _ ↦ rfl)

/-- A countable power is well-filtered iff its base is well-filtered. -/
theorem wellFilteredSpace_countablePower_iff :
    WellFilteredSpace (ℕ → X) ↔ WellFilteredSpace X :=
  ⟨wellFilteredSpace_of_countablePower, fun _ ↦ wellFilteredSpace_pi⟩

namespace PointwiseFunctionSpace

private theorem continuous_cnst :
    Continuous (fun y : Y ↦ (⟨ContinuousMap.const X y⟩ : PointwiseFunctionSpace X Y)) :=
  continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id)

/-- Sobriety of the pointwise function space passes to the codomain on a nonempty domain. -/
theorem reflectSoberSpace [Nonempty X] (h : SoberSpace (PointwiseFunctionSpace X Y)) :
    SoberSpace Y :=
  soberSpace_of_retract _ (fun f ↦ f.toFun (Classical.arbitrary X)) continuous_cnst
    ((continuous_apply _).comp isEmbedding_toFun.continuous) (fun _ ↦ rfl)

/-- Well-filteredness passes to the target on a nonempty domain. -/
theorem reflectWellFilteredSpace [Nonempty X]
    (h : WellFilteredSpace (PointwiseFunctionSpace X Y)) : WellFilteredSpace Y :=
  wellFilteredSpace_of_retract _ (fun f ↦ f.toFun (Classical.arbitrary X)) continuous_cnst
    ((continuous_apply _).comp isEmbedding_toFun.continuous) (fun _ ↦ rfl)

end PointwiseFunctionSpace

end TopologyByExample
