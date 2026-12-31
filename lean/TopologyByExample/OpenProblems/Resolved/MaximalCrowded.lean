/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.OpenProblems.Resolved.MeasurableUniverse
public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable

/-!
# Pseudocharacter in a maximal crowded space

We prove the measurable lower bound in El'kin's theorem. In a maximal crowded
space all crowded subsets are open. It follows that every punctured
neighbourhood filter is an ultrafilter. If some singleton is not a Gδ then
the corresponding ultrafilter is countably complete.
Conversely, declaring the members of a free countably complete ultrafilter to
be the nonempty open sets gives the T₁ example. This space is not Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MaximalCrowded

open Opit2Ch01To17

variable {X : Type} [t : TopologicalSpace X]

private def Maximal (t : TopologicalSpace X) : Prop :=
  ∀ t' : TopologicalSpace X, t' ≤ t → @IsCrowded X t' → t' = t

/-- Adjoin one open set to the topology. -/
@[instance_reducible]
private def adj (A : Set X) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ V ∈ 𝓝 x, ∀ y ∈ V, (x ∈ A → y ∈ A) → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, univ_mem, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hw x hx := by
    obtain ⟨V, hv, hV⟩ := hu x hx.1
    obtain ⟨W, hw, hW⟩ := hw x hx.2
    exact ⟨V ∩ W, inter_mem hv hw, fun y hy ha ↦ ⟨hV y hy.1 ha, hW y hy.2 ha⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨V, hv, hV⟩ := h U hu x hx
    exact ⟨V, hv, fun y hy ha ↦ mem_sUnion.mpr ⟨U, hu, hV y hy ha⟩⟩

private lemma open_of_crowded (hc : IsCrowded X) (hm : Maximal t) {A : Set X}
    (hd : ∀ x ∈ A, ∀ U ∈ 𝓝 x, ∃ y ∈ U, y ∈ A ∧ y ≠ x) : IsOpen A := by
  have hn (x : X) : (𝓝[≠] x).NeBot := by
    rw [neBot_iff, ne_eq, ← isOpen_singleton_iff_punctured_nhds]
    exact hc x
  have he : adj A = t := by
    apply hm
    · exact fun _ hu x hx ↦ ⟨_, hu.mem_nhds hx, fun _ hy _ ↦ hy⟩
    intro x ho
    obtain ⟨V, hv, hV⟩ := ho x rfl
    by_cases hx : x ∈ A
    · obtain ⟨y, hy, ha, hne⟩ := hd x hx V hv
      exact hne (hV y hy fun _ ↦ ha)
    · obtain ⟨y, hy, hne⟩ := Filter.nonempty_of_mem
        (inter_mem (mem_nhdsWithin_of_mem_nhds hv : V ∈ 𝓝[≠] x) self_mem_nhdsWithin)
      exact hne (hV y hy fun h ↦ (hx h).elim)
  have ha : IsOpen[adj A] A :=
    fun _ hx ↦ ⟨univ, univ_mem, fun _ _ h ↦ h hx⟩
  rwa [he] at ha

private lemma dense_open [T1Space X] (hc : IsCrowded X) (hm : Maximal t)
    {D : Set X} (hd : Dense D) : IsOpen D := by
  apply open_of_crowded hc hm
  intro x _ U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have he : (V \ {x}).Nonempty := by
    by_contra h
    have hV : V = {x} := Subset.antisymm (fun y hy ↦ by
      by_contra hh
      exact h ⟨y, hy, hh⟩) (singleton_subset_iff.mpr hx)
    exact hc x (hV ▸ ho)
  obtain ⟨y, hd, hy⟩ := hd.exists_mem_open (ho.sdiff isClosed_singleton) he
  exact ⟨y, hv hy.1, hd, hy.2⟩

private lemma punctured [T1Space X] (hc : IsCrowded X) (hm : Maximal t)
    {x : X} {u : Ultrafilter X} (hu : (u : Filter X) ≤ 𝓝[≠] x)
    {A : Set X} (ha : A ∈ u) : IsOpen (insert x (interior A)) := by
  have hd : Dense ((A \ interior A)ᶜ ∪ {x}) := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    by_contra h
    have hs : V ⊆ A \ interior A := by
      intro y hy
      by_contra h'
      exact h ⟨y, hy, .inl h'⟩
    obtain ⟨y, hy⟩ := hn
    exact (hs hy).2 (interior_maximal (hs.trans sdiff_subset) hv hy)
  have ho := dense_open hc hm hd
  have hi : interior A ∈ u := by
    have h' := hu (mem_nhdsWithin_of_mem_nhds (ho.mem_nhds (.inr rfl)))
    refine mem_of_superset (inter_mem ha (inter_mem h' (hu self_mem_nhdsWithin))) ?_
    rintro y ⟨hy, (hy' | hy'), hne⟩
    · exact by_contra fun hh ↦ hy' ⟨hy, hh⟩
    · exact (hne hy').elim
  apply open_of_crowded hc hm
  intro y hy V hv
  rcases hy with rfl | hy
  · obtain ⟨z, hz, hzA, hne⟩ := Filter.nonempty_of_mem
      (inter_mem (hu (mem_nhdsWithin_of_mem_nhds hv)) (inter_mem hi (hu self_mem_nhdsWithin)))
    exact ⟨z, hz, .inr hzA, hne⟩
  · have : (𝓝[≠] y).NeBot := by
      rw [neBot_iff, ne_eq, ← isOpen_singleton_iff_punctured_nhds]
      exact hc y
    obtain ⟨z, ⟨hz, hzA⟩, hne⟩ := Filter.nonempty_of_mem
      (inter_mem (mem_nhdsWithin_of_mem_nhds (inter_mem hv (isOpen_interior.mem_nhds hy)) :
        V ∩ interior A ∈ 𝓝[≠] y) self_mem_nhdsWithin)
    exact ⟨z, hz, .inr hzA, hne⟩

private lemma small [T1Space X] (hc : IsCrowded X) (hm : Maximal t) (hb : BelowMeasurable X) :
    topPseudocharacter X ≤ ℵ₀ := by
  refine ciSup_le' fun x ↦ ?_
  have : (𝓝[≠] x).NeBot := by
    rw [neBot_iff, ne_eq, ← isOpen_singleton_iff_punctured_nhds]
    exact hc x
  let u := Ultrafilter.of (𝓝[≠] x)
  have hu : (u : Filter X) ≤ 𝓝[≠] x := Ultrafilter.of_le _
  have hn : ¬CountableInterFilter (u : Filter X) := by
    intro h
    obtain ⟨y, hy⟩ := hb.out u h
    have hy' : ({y} : Set X)ᶜ ∈ u := by
      by_cases he : x = y
      · subst y
        exact hu self_mem_nhdsWithin
      exact hu (mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds he))
    exact Ultrafilter.compl_mem_iff_notMem.mp hy' hy
  have hh : ∃ F : Set (Set X), F.Countable ∧ (∀ V ∈ F, V ∈ u) ∧ ⋂₀ F ∉ u := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨F, hf, hF, he⟩ := hh
  let G := insert (⋂₀ F)ᶜ F
  let W (A : Set X) := insert x (interior A)
  refine le_trans ?_ (((hf.insert (⋂₀ F)ᶜ).image W).le_aleph0)
  refine csInf_le' ⟨W '' G, ?_, ?_, rfl⟩
  · rintro _ ⟨A, (ha | ha), rfl⟩
    · subst A
      exact punctured hc hm hu (Ultrafilter.compl_mem_iff_notMem.mpr he)
    · exact punctured hc hm hu (hF A ha)
  · refine Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)
    · intro y hy
      by_contra he
      have hall (A : Set X) (ha : A ∈ G) : y ∈ A :=
        interior_subset ((hy _ ⟨A, ha, rfl⟩).resolve_left he)
      exact hall _ (.inl rfl) (fun V hv ↦ hall V (.inr hv))
    · rintro _ ⟨A, _, rfl⟩
      exact .inl rfl

/-- TBE-OP-1825, the negative consistency direction of El'kin's bound. -/
public theorem not_op1825 (h : ¬∃ U : ZFSet.{0}, LeastUniverse.IsUniverseIn univ U) :
    ¬ PavlovMaximalSpaceUncountablePseudocharacter := by
  rintro ⟨X, t, ht, hc, hp, hm⟩
  have hb : BelowMeasurable X := by
    by_contra hn
    exact h (MeasurableUniverse.exists_universe hn)
  exact hp.not_ge (small hc hm hb)

section Example

variable {A : Type}

@[instance_reducible]
private def top (u : Ultrafilter A) : TopologicalSpace A where
  IsOpen V := V.Nonempty → V ∈ u
  isOpen_univ := fun _ ↦ univ_mem
  isOpen_inter _ _ hv hw := fun ⟨x, hx⟩ ↦ inter_mem (hv ⟨x, hx.1⟩) (hw ⟨x, hx.2⟩)
  isOpen_sUnion _ h := by
    rintro ⟨x, V, hv, hx⟩
    exact mem_of_superset (h V hv ⟨x, hx⟩) (subset_sUnion_of_mem hv)

/-- The example is homogeneous, since all transpositions preserve a free ultrafilter. -/
public theorem homogeneous_example (u : Ultrafilter A) (hu : CountableInterFilter (u : Filter A))
    (hf : ∀ x : A, {x} ∉ u) :
    ∃ t : TopologicalSpace A, @HomogeneousSpace A t ∧ @T1Space A t ∧
      @IsCrowded A t ∧ ℵ₀ < @topPseudocharacter A t ∧
        ∀ t' : TopologicalSpace A, t' ≤ t → @IsCrowded A t' → t' = t := by
  classical
  let t := top u
  have ho (V : Set A) : IsOpen V ↔ (V.Nonempty → V ∈ u) := Iff.rfl
  have ht : T1Space A := ⟨fun x ↦ ⟨(ho _).mpr fun _ ↦
    Ultrafilter.compl_mem_iff_notMem.mpr (hf x)⟩⟩
  refine ⟨t, ⟨fun x y ↦ ?_⟩, ht, fun x h ↦ hf x ((ho _).mp h (singleton_nonempty x)), ?_, ?_⟩
  · have hcont : Continuous (Equiv.swap x y) := by
      rw [continuous_def]
      intro V hv
      apply (ho _).mpr
      rintro ⟨z, hz⟩
      have hV := (ho V).mp hv ⟨_, hz⟩
      have hx := Ultrafilter.compl_mem_iff_notMem.mpr (hf x)
      have hy := Ultrafilter.compl_mem_iff_notMem.mpr (hf y)
      refine mem_of_superset (inter_mem hV (inter_mem hx hy)) fun w hw ↦ ?_
      simpa only [mem_preimage, Equiv.swap_apply_of_ne_of_ne
        (show w ≠ x from hw.2.1) (show w ≠ y from hw.2.2)] using hw.1
    let f : A ≃ₜ A :=
      { toEquiv := Equiv.swap x y
        continuous_toFun := hcont
        continuous_invFun := by simpa [Equiv.symm_swap] using hcont }
    exact ⟨f, Equiv.swap_apply_left x y⟩
  · obtain ⟨x, -⟩ := Filter.nonempty_of_mem (univ_mem : (Set.univ : Set A) ∈ (u : Filter A))
    let S := {κ : Cardinal.{0} | ∃ F : Set (Set A),
      (∀ U ∈ F, IsOpen U) ∧ ⋂₀ F = {x} ∧ #F = κ}
    have hs : S.Nonempty := by
      refine ⟨_, {U | IsOpen U ∧ x ∈ U}, fun _ h ↦ h.1, ?_, rfl⟩
      refine Subset.antisymm ?_ (singleton_subset_iff.mpr fun _ h ↦ h.2)
      intro y hy
      by_contra hn
      exact hy {y}ᶜ ⟨isOpen_compl_singleton, Ne.symm hn⟩ rfl
    by_contra! hp
    have hp' : sInf S ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small x).trans hp
    obtain ⟨F, hF, he, hc⟩ := csInf_mem hs
    apply hf x
    rw [← he]
    refine (countable_sInter_mem (le_aleph0_iff_set_countable.mp (hc.trans_le hp'))).mpr
      fun V hv ↦ (ho V).mp (hF V hv) ⟨x, ?_⟩
    exact mem_sInter.mp (show x ∈ ⋂₀ F by rw [he]; exact rfl) V hv
  · intro t' hle hc
    refine le_antisymm hle fun V hv ↦ (ho V).mpr ?_
    rintro ⟨x, hx⟩
    by_contra hn
    have hop : IsOpen[t'] (insert x Vᶜ) := hle _ ((ho _).mpr fun _ ↦
      mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hn) (subset_insert _ _))
    apply hc x
    have he : V ∩ insert x Vᶜ = {x} :=
      Subset.antisymm (fun _ h ↦ h.2.resolve_right fun h' ↦ h' h.1)
        (singleton_subset_iff.mpr ⟨hx, .inl rfl⟩)
    exact he ▸ @IsOpen.inter _ t' _ _ hv hop

/-- TBE-OP-1825. The T₁ existence question is equivalent to the existence of
a set carrying a free countably complete ultrafilter. -/
public theorem op1825_iff : PavlovMaximalSpaceUncountablePseudocharacter ↔
    ∃ A : Type, ¬BelowMeasurable A := by
  constructor
  · rintro ⟨Y, t, ht, hc, hp, hm⟩
    exact ⟨Y, fun hb ↦ hp.not_ge (small hc hm hb)⟩
  · rintro ⟨A, ha⟩
    have : ∃ u : Ultrafilter A, CountableInterFilter (u : Filter A) ∧ ∀ x : A, {x} ∉ u := by
      by_contra! h
      exact ha ⟨h⟩
    obtain ⟨u, hu, hf⟩ := this
    obtain ⟨t, -, ht⟩ := homogeneous_example u hu hf
    exact ⟨A, t, ht⟩

/-- TBE-OP-1825, the positive consistency direction relative to a supercompact cardinal. -/
public theorem op1825 (h : ∃ κ : ZFSet.{0}, Forcing.IsSupercompactIn univ κ) :
    PavlovMaximalSpaceUncountablePseudocharacter := by
  obtain ⟨κ, hκ⟩ := h
  exact op1825_iff.mpr (SupercompactMeasurable.exists_not_belowMeasurable hκ)

end Example

end TopologyByExample.OpenProblems.Resolved.MaximalCrowded
