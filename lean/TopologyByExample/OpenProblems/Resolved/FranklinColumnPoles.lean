/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Theorems.SparseTwin009

/-!
# A totally disconnected countably compact space without total separation

Replace the interval in the construction of FranklinCylinderPoles by the
one-point compactification of two discrete columns. The common limit of
the columns makes the poles impossible to separate by clopen sets. The
ordinary points have compact clopen neighbourhoods missing both poles.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FranklinColumnPoles

private abbrev Y := FranklinRajagopalan
private abbrev Fort := OnePoint (ℕ × Bool)
private abbrev Cylinder := Y × Fort

private inductive X
  | pole (b : Bool)
  | point (x : Cylinder)
private def mid : Fort := OnePoint.infty

private def side (b : Bool) : Set Fort :=
  OnePoint.some '' {p : ℕ × Bool | p.2 = b}

private theorem meet (b : Bool) : mid ∈ closure (side b) := by
  rw [mem_closure_iff]
  intro U hu hm
  have hc := ((OnePoint.isOpen_iff_of_mem hm).mp hu).2.finite_of_discrete
  have hi : Function.Injective (fun n : ℕ ↦ (n, b)) := fun _ _ h ↦ (Prod.mk.inj h).1
  by_contra he
  apply infinite_range_of_injective hi
  refine hc.subset ?_
  rintro _ ⟨n, rfl⟩ h
  exact he ⟨_, h, (n, b), rfl, rfl⟩


private noncomputable def tail (b : Bool) (K : Set Y) : Set Cylinder := Kᶜ ×ˢ side b

private instance : TopologicalSpace X where
  IsOpen U := IsOpen (X.point ⁻¹' U) ∧
    ∀ b, X.pole b ∈ U → ∃ K : Set Y, IsCompact K ∧ tail b K ⊆ X.point ⁻¹' U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨∅, isCompact_empty, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun b hb ↦ ?_⟩
    obtain ⟨K, hk, hku⟩ := hu.2 b hb.1
    obtain ⟨L, hl, hlv⟩ := hv.2 b hb.2
    refine ⟨K ∪ L, hk.union hl, fun z hz ↦ ?_⟩
    exact ⟨hku ⟨fun h ↦ hz.1 (Or.inl h), hz.2⟩, hlv ⟨fun h ↦ hz.1 (Or.inr h), hz.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun b hb ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    obtain ⟨U, hu, hbu⟩ := mem_sUnion.mp hb
    obtain ⟨K, hk, hku⟩ := (h U hu).2 b hbu
    exact ⟨K, hk, hku.trans (preimage_mono (subset_sUnion_of_mem hu))⟩

private theorem point_cont : Continuous X.point := continuous_def.mpr fun _ h ↦ h.1

private theorem point_inj : Function.Injective X.point := fun _ _ h ↦ X.point.inj h

private theorem point_open : IsOpenMap X.point := by
  intro U hu
  refine ⟨by rwa [point_inj.preimage_image], ?_⟩
  rintro b ⟨x, _, h⟩
  cases h

private noncomputable def cap (b : Bool) (K : Set Y) := insert (X.pole b) (X.point '' tail b K)

private theorem cap_open (b : Bool) {K : Set Y} (hk : IsCompact K) : IsOpen (cap b K) := by
  have ht : X.point ⁻¹' cap b K = tail b K := by
    ext x
    simp [cap]
  have ho : IsOpen (side b) := OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
  refine ⟨ht.symm ▸ hk.isClosed.isOpen_compl.prod ho, fun c hc ↦ ?_⟩
  rcases hc with h | ⟨x, _, h⟩
  · cases h
    exact ⟨K, hk, ht.ge⟩
  · cases h

private theorem pole_point (b : Bool) (x : Cylinder) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ X.pole b ∈ U ∧ X.point x ∈ V ∧ Disjoint U V := by
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x.1
  refine ⟨cap b K, X.point '' (interior K ×ˢ univ), cap_open b hk,
    point_open _ (isOpen_interior.prod isOpen_univ), mem_insert _ _,
    mem_image_of_mem _ ⟨mem_interior_iff_mem_nhds.mpr hn, trivial⟩, disjoint_left.mpr ?_⟩
  rintro _ h ⟨z, hz, rfl⟩
  rcases h with h | ⟨y, hy, h⟩
  · cases h
  · cases point_inj h
    exact hy.1 (interior_subset hz.1)

private theorem hausdorff : T2Space X := by
  constructor
  rintro (a | x) (b | y) h
  · refine ⟨_, _, cap_open a isCompact_empty, cap_open b isCompact_empty, mem_insert _ _,
      mem_insert _ _, disjoint_left.mpr ?_⟩
    rintro z (ha | ⟨u, hu, rfl⟩) (hb | ⟨v, hv, e⟩)
    · exact h (ha.symm.trans hb)
    · cases ha.symm.trans e.symm
    · cases hb
    · cases point_inj e
      obtain ⟨p, hp, hu⟩ := hu.2
      obtain ⟨q, hq, hv⟩ := hv.2
      cases OnePoint.coe_injective (hu.trans hv.symm)
      exact h (congrArg X.pole ((show p.2 = a from hp).symm.trans hq))
  · exact pole_point a y
  · obtain ⟨U, V, hu, hv, hb, hx, hd⟩ := pole_point b x
    exact ⟨V, U, hv, hu, hx, hb, hd.symm⟩
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
      (show x ≠ y from fun e ↦ h (congrArg _ e))
    exact ⟨_, _, point_open _ hu, point_open _ hv, mem_image_of_mem _ hx,
      mem_image_of_mem _ hy, (disjoint_image_iff point_inj).mpr hd⟩

private theorem far {b : Bool} {U : Set X} (hu : U ∈ 𝓝 (X.pole b)) :
    ∃ K : Set Y, IsCompact K ∧ ∀ y ∉ K, X.point (y, mid) ∈ closure U := by
  obtain ⟨G, hg, ho, hb⟩ := mem_nhds_iff.mp hu
  obtain ⟨K, hk, hs⟩ := ho.2 b hb
  refine ⟨K, hk, fun y hy ↦ ?_⟩
  have hc : Continuous (fun t : Fort ↦ X.point (y, t)) :=
    point_cont.comp (continuous_const.prodMk continuous_id)
  have ha : side b ⊆ (fun t : Fort ↦ X.point (y, t)) ⁻¹' closure U :=
    fun t ht ↦ subset_closure (hg (hs ⟨hy, ht⟩))
  exact closure_minimal ha (isClosed_closure.preimage hc) (meet b)

private theorem failure : ¬ T25Space X := by
  intro h
  obtain ⟨U, hu, V, hv, hd⟩ :=
    exists_nhds_disjoint_closure (x := X.pole true) (y := X.pole false) (by simp)
  obtain ⟨K, hk, hU⟩ := far hu
  obtain ⟨L, hl, hV⟩ := far hv
  have hn : ¬ univ ⊆ K ∪ L := fun he ↦ FranklinRajagopalan.not_compactSpace
    (isCompact_univ_iff.mp ((hk.union hl).of_isClosed_subset isClosed_univ he))
  obtain ⟨y, -, hy⟩ := not_subset.mp hn
  exact disjoint_left.mp hd (hU y fun e ↦ hy (Or.inl e)) (hV y fun e ↦ hy (Or.inr e))

private theorem fort_disconnected : TotallyDisconnectedSpace Fort := by
  have cl (p : ℕ × Bool) : IsClopen ({OnePoint.some p} : Set Fort) := by
    refine ⟨isClosed_singleton, ?_⟩
    rw [← image_singleton]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
  have : TotallySeparatedSpace Fort := by
    refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y h ↦ ?_
    cases x with
    | some p => exact ⟨_, cl p, rfl, fun e ↦ h e.symm⟩
    | none =>
      cases y with
      | some p => exact ⟨_, (cl p).compl, fun e ↦ h e, fun e ↦ e rfl⟩
      | none => exact (h rfl).elim
  infer_instance

open FranklinRajagopalan in
private theorem compact_open (y : Y) : ∃ K : Set Y, IsOpen K ∧ IsCompact K ∧ y ∈ K := by
  cases y with
  | inl n => exact ⟨_, isOpen_singleton_nat n, isCompact_singleton, rfl⟩
  | inr i =>
    exact ⟨downSet i, (isClopen_basic _ _ _).isOpen, isCompact_basic _ _ _,
      index_mem_downSet_self i⟩

private theorem disconnected : TotallyDisconnectedSpace X := by
  have := hausdorff
  have := fort_disconnected
  refine ⟨fun S _ hs ↦ ?_⟩
  by_cases h : ∃ z, X.point z ∈ S
  · obtain ⟨z, hz⟩ := h
    obtain ⟨K, ho, hk, hm⟩ := compact_open z.1
    have hc : IsClopen (X.point '' (K ×ˢ univ)) :=
      ⟨((hk.prod isCompact_univ).image point_cont).isClosed,
        point_open _ (ho.prod isOpen_univ)⟩
    have hsub := hs.subset_isClopen hc ⟨_, hz, mem_image_of_mem _ ⟨hm, trivial⟩⟩
    have he := (IsOpenEmbedding.of_continuous_injective_isOpenMap point_cont point_inj
      point_open).isEmbedding
    exact he.isTotallyDisconnected_range.mpr inferInstance S
      (hsub.trans (image_subset_range _ _)) hs
  have hp : S ⊆ range X.pole := by
    rintro (b | x) hx
    · exact mem_range_self _
    · exact (h ⟨x, hx⟩).elim
  exact hs.isDiscrete_iff_subsingleton.mp ((finite_range X.pole).subset hp).isDiscrete

/-- TBE-OP-11715. The two columns at infinity obstruct total separation. -/
public theorem op11715 : FrontierMined.GeneralObstructionRowMUA11715 := by
  have cover : (univ : Set X) = range X.point ∪ range X.pole := by
    symm
    apply eq_univ_of_forall
    rintro (b | x)
    · exact Or.inr (mem_range_self _)
    · exact Or.inl (mem_range_self _)
  have : Countable Fort := inferInstanceAs (Countable (Option (ℕ × Bool)))
  have : SeqCompactSpace Fort := seqCompactSpace_of_compactSpace_of_countable
  refine ⟨X, inferInstance, hausdorff, disconnected, fun _ ↦ failure inferInstance,
    isSeparable_univ_iff.mp ?_, ⟨?_⟩⟩
  · rw [cover]
    exact (isSeparable_range point_cont).union (finite_range _).isSeparable
  · rw [cover, ← image_univ]
    exact (CountablyCompactSpace.isCountablyCompact_univ.image point_cont).union
      (finite_range _).isCompact.isCountablyCompact

end TopologyByExample.OpenProblems.Resolved.FranklinColumnPoles
