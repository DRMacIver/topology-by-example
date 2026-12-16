/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Paths in Scott spaces and a power of the Sierpiński space

The path components of an open set are Scott-open. A power indexed by subsets
of the naturals contains the ultrafilters and supports a fan of sequences with
no convergent diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- Path components of open sets are open for the Scott topology. -/
theorem ScottTopologySpace.locallyPathConnected {X : Type*} [TopologicalSpace X]
    [ScottTopologySpace X] : LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U hu ↦ ?_
  apply (isOpen_iff_isScottOpenSpec _).mpr
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
  · intro y hy z hyz
    have hyu : y ∈ U := pathComponentIn_subset hy
    have hzu := specLE_iff_forall_isOpen.mp hyz U hu hyu
    exact JoinedIn.trans hy ((specLE_iff_specializes.mp hyz).joinedIn hzu hyu).symm
  · intro D hne hd s hs hsu
    have hsU : s ∈ U := pathComponentIn_subset hsu
    obtain ⟨z, hz, hzu⟩ := ((isOpen_iff_isScottOpenSpec U).mp hu).2 D hne hd s hs hsU
    exact ⟨z, hz, JoinedIn.trans hsu
      ((specLE_iff_specializes.mp (hs.1 z hz)).joinedIn hsU hzu)⟩

namespace SierpinskiPower

/-- The coordinates are indexed by subsets of the natural numbers. -/
abbrev Space := Set ℕ → Prop

private theorem spec {x y : Space} : SpecLE x y ↔ ∀ i, x i → y i := by
  refine ⟨fun h i hi ↦ specLE_iff_forall_isOpen.mp h {z : Space | z i}
    (continuous_Prop.mp (continuous_apply i)) hi, fun h ↦ ?_⟩
  rw [specLE_iff_specializes, specializes_pi]
  intro i
  by_cases hx : x i
  · simp [hx, h i hx, Specializes]
  · simp [hx, Specializes]

private theorem basic {U : Set Space} (hu : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ F : Finset (Set ℕ), (fun i ↦ i ∈ F ∧ x i) ∈ U := by
  classical
  let f (F : Finset (Set ℕ)) : Space := fun i ↦ i ∈ F ∧ x i
  have ht : Tendsto f atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset (Set ℕ))] with F hF
    exact ⟨hF (Finset.mem_singleton_self _), hi⟩
  exact (ht.eventually (hu.eventually_mem hx)).exists

/-- The points of finite support generate a basis of open principal upper sets. -/
theorem bSpace : BSpace Space where
  exists_open_saturation U hu x hx := by
    classical
    obtain ⟨F, hf⟩ := basic hu hx
    refine ⟨_, hf, ?_, ?_⟩
    · rw [saturation_singleton_eq]
      have he : {z : Space | SpecLE (fun i ↦ i ∈ F ∧ x i) z} =
          ⋂ i ∈ (↑F : Set (Set ℕ)), {z : Space | x i → z i} := by
        ext z
        simp [spec, and_imp]
      rw [he]
      refine F.finite_toSet.isOpen_biInter fun i _ ↦ ?_
      by_cases hi : x i
      · simpa [hi] using (continuous_Prop.mp (continuous_apply i : Continuous fun z : Space ↦ z i))
      · simp [hi]
    · rw [saturation_singleton_eq]
      exact spec.mpr fun _ h ↦ h.2

/-- A directed family has its union as supremum and converges to it. -/
theorem dSpace : DSpace Space where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hd := by
    classical
    let x : Space := fun i ↦ ∃ f ∈ D, f i
    refine ⟨x, ⟨fun d h ↦ spec.mpr fun _ hv ↦ ⟨_, h, hv⟩, ?_⟩, ?_⟩
    · intro y hy
      exact spec.mpr fun i ⟨d, h, hv⟩ ↦ spec.mp (hy d h) i hv
    · rw [mem_closure_iff]
      intro U hu hx
      obtain ⟨F, hf⟩ := basic hu hx
      have aux (s : Finset (Set ℕ)) : ∃ d ∈ D, ∀ i ∈ s, x i → d i := by
        induction s using Finset.induction_on with
        | empty =>
          obtain ⟨d, h⟩ := hne
          exact ⟨d, h, by simp⟩
        | @insert i s _ ih =>
          obtain ⟨d, h, hds⟩ := ih
          by_cases hv : x i
          · obtain ⟨e, he, hev⟩ := hv
            obtain ⟨z, hz, hdz, hez⟩ := hd d h e he
            refine ⟨z, hz, fun j hj hjx ↦ ?_⟩
            rcases Finset.mem_insert.mp hj with rfl | hjs
            · exact spec.mp hez _ hev
            · exact spec.mp hdz _ (hds j hjs hjx)
          · exact ⟨d, h, fun j hj hjx ↦ hds j
              ((Finset.mem_insert.mp hj).resolve_left fun he ↦ hv (he ▸ hjx)) hjx⟩
      obtain ⟨d, h, hds⟩ := aux F
      exact ⟨d, specLE_iff_forall_isOpen.mp (spec.mpr fun i hi ↦ hds i hi.1 hi.2) U hu hf, h⟩

/-- The intersection of compact upper sets is their image under binary union. -/
theorem coherent : CoherentSpace Space where
  isCompact_inter K L hk hku hl hlu := by
    let f (p : Space × Space) : Space := fun i ↦ p.1 i ∨ p.2 i
    have hc : Continuous f := by
      refine continuous_pi fun i ↦ continuous_Prop.mpr ?_
      exact (continuous_Prop.mp ((continuous_apply i).comp continuous_fst)).union
        (continuous_Prop.mp ((continuous_apply i).comp continuous_snd))
    have he : f '' (K ×ˢ L) = K ∩ L := by
      ext z
      constructor
      · rintro ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩
        exact ⟨isSaturated_iff_forall_specLE.mp hku a ha _ (spec.mpr fun _ ↦ Or.inl),
          isSaturated_iff_forall_specLE.mp hlu b hb _ (spec.mpr fun _ ↦ Or.inr)⟩
      · exact fun hz ↦ ⟨(z, z), hz, funext fun i ↦ or_self _⟩
    exact he ▸ (hk.prod hl).image hc

/-- The tuple of all false propositions lies in no proper open set. -/
theorem compact : CompactSpace Space := by
  have h : saturation ({fun _ ↦ False} : Set Space) = univ := by
    rw [saturation_singleton_eq]
    exact eq_univ_of_forall fun _ ↦ spec.mpr fun _ ha ↦ ha.elim
  exact isCompact_univ_iff.mp (h ▸ isCompact_saturation_singleton _)

/-- Membership in subsets of the naturals gives all basic open sets of the ultrafilters. -/
theorem containsBeta : ContainsBetaNat Space := by
  let f (u : Ultrafilter ℕ) : Space := fun s ↦ s ∈ u
  have hc : Continuous f :=
    continuous_pi fun s ↦ continuous_Prop.mpr (ultrafilter_isOpen_basic s)
  refine ⟨f, isInducing_iff_nhds.mpr fun u ↦
    le_antisymm (map_le_iff_le_comap.mp hc.continuousAt) ?_, ?_⟩
  · intro V hV
    obtain ⟨_, ⟨s, rfl⟩, hu, hs⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hV
    exact mem_comap.mpr ⟨{z : Space | z s}, (continuous_Prop.mp
      (continuous_apply s : Continuous fun z : Space ↦ z s)).mem_nhds hu, hs⟩
  · intro u v h
    exact Ultrafilter.ext fun s ↦ Iff.of_eq (congrFun h s)

open Cardinal in
/-- Each diagonal misses the neighbourhood testing the coordinate that codes it. -/
theorem not_alphaFour : ¬Alpha.Space .four Space := by
  obtain ⟨c⟩ : Nonempty (Set ℕ ≃ (ℕ → ℕ)) := Cardinal.eq.mp (by
    simp [mk_set, aleph0_power_aleph0, two_power_aleph0])
  let p (n k : ℕ) : Space := fun i ↦ c i n ≠ k
  apply Alpha.not_four_of_fan (fun _ ↦ True) p
  · intro n m j k he
    obtain ⟨i, hi⟩ := c.surjective (fun _ ↦ j)
    have hjk : j = k := by simpa [p, hi] using congrFun he i
    refine ⟨?_, hjk⟩
    by_contra hn
    obtain ⟨l, hl⟩ := c.surjective (fun r ↦ if r = n then j else k + 1)
    simpa [p, hl, Ne.symm hn] using congrFun he l
  · intro n
    exact tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_true.mpr
      ((eventually_gt_atTop (c i n)).mono fun _ hk ↦ hk.ne)
  · intro d
    obtain ⟨i, hi⟩ := c.surjective d
    have ho : IsOpen {z : Space | z i} := continuous_Prop.mp (continuous_apply i)
    exact ⟨_, ho.mem_nhds (show (fun _ ↦ True) i from trivial), fun n hn ↦ hn (by rw [hi])⟩

end SierpinskiPower

end TopologyByExample
