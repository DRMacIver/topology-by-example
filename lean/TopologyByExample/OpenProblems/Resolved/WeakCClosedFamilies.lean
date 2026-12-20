/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.Theorems.LeafBundle023
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Closed systems with empty terms in the weak C-space questions

The catalogue's `IsEssentialClosedSystems` requires at least one family to be nonempty.
Put a disjoint pair of closed sets at index zero and empty families at every other
index. Any expanding cover must separate the two sets by a clopen partition.
Consequently both formal weak conditions force ultranormality. These arguments do
not apply to versions requiring each family in the sequence to be nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Resolved.WeakCClosedFamilies

open Opit2Ch57To70

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {m : ℕ}

private theorem discrete_finite {F : Set (Set X)} (hf : F.Finite)
    (hc : ∀ A ∈ F, IsClosed A) (hd : F.PairwiseDisjoint id) :
    OpenProblems.IsDiscreteFamily (fun A : F ↦ A.val) := by
  intro x
  let S := {A ∈ F | x ∉ A}
  have hs : IsClosed (⋃₀ S) := (hf.subset (show S ⊆ F from fun _ h ↦ h.1)).isClosed_sUnion
    (fun A h ↦ hc A h.1)
  refine ⟨_, hs.isOpen_compl, ?_, ?_⟩
  · rintro ⟨A, ha, hx⟩
    exact ha.2 hx
  · rintro A B ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    have hxA : x ∈ A.val := by
      by_contra hn
      exact ha ⟨A.val, ⟨A.property, hn⟩, ha'⟩
    have hxB : x ∈ B.val := by
      by_contra hn
      exact hb ⟨B.val, ⟨B.property, hn⟩, hb'⟩
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (hd A.property B.property hn) hxA hxB

private theorem ultra_of_weakM (hm : 2 ≤ m) (h : IsWeakMCSpace m X) :
    UltranormalSpace X := by
  classical
  constructor
  intro A B ha hb hd
  by_cases he : A = B
  · subst B
    exact ⟨univ, isClopen_univ, subset_univ _, fun _ hx _ ↦ disjoint_left.mp hd hx hx⟩
  let Φ : ℕ → Set (Set X) := fun n ↦ if n = 0 then {A, B} else ∅
  have hv (i : ℕ) : (∀ F ∈ Φ i, IsClosed F) ∧ (Φ i).PairwiseDisjoint id ∧
      (Φ i).Finite ∧ (Φ i).ncard ≤ m := by
    by_cases hi : i = 0
    · rw [show Φ i = {A, B} by simp [Φ, hi]]
      refine ⟨by simp [ha, hb], ?_, (finite_singleton B).insert A, ?_⟩
      · intro U hu V hv huv
        simp only [mem_insert_iff, mem_singleton_iff] at hu hv
        rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
        · exact (huv rfl).elim
        · exact hd
        · exact hd.symm
        · exact (huv rfl).elim
      · simpa [ncard_pair he] using hm
    · simp [Φ, hi]
  have hne : (Φ 0).Nonempty := ⟨A, by simp [Φ]⟩
  obtain ⟨O, ho, hcov⟩ := Classical.byContradiction fun hn ↦ h.2.2 Φ hv ⟨⟨0, hne⟩, hn⟩
  have ha' : A ∈ Φ 0 := by simp [Φ]
  have hb' : B ∈ Φ 0 := by simp [Φ]
  have hdis := (ho 0).2 ha' hb' he
  have hcomp : (O 0 A)ᶜ = O 0 B := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hy ↦ disjoint_left.mp hdis.symm hy⟩
    have hx' : x ∈ ⋃ n, ⋃ F ∈ Φ n, O n F := hcov.symm ▸ mem_univ x
    obtain ⟨n, F, hf, hxF⟩ := mem_iUnion.mp hx' |>.imp fun n hn ↦ mem_iUnion₂.mp hn
    by_cases hn : n = 0
    · subst n
      simp only [Φ, ite_true, mem_insert_iff, mem_singleton_iff] at hf
      rcases hf with rfl | rfl
      · exact (hx hxF).elim
      · exact hxF
    · simp [Φ, hn] at hf
  refine ⟨O 0 A, ⟨isOpen_compl_iff.mp ?_, ((ho 0).1 A ha').1⟩,
    ((ho 0).1 A ha').2, ?_⟩
  · rw [hcomp]
    exact ((ho 0).1 B hb').1
  · rw [hcomp]
    exact ((ho 0).1 B hb').2

private theorem ultra_of_weak [NormalSpace X] (h : IsWeakCSpace X) : UltranormalSpace X := by
  refine ultra_of_weakM (m := 2) le_rfl ⟨inferInstance, h.2.1, fun Φ hΦ ↦ h.2.2 Φ ?_⟩
  intro n
  exact ⟨(hΦ n).1, discrete_finite (hΦ n).2.2.1 (hΦ n).1 (hΦ n).2.1⟩

private theorem c_of_ultra [ParacompactSpace X] [UltranormalSpace X] : IsCSpace X := by
  intro U hU hneg
  have h : UltraparacompactSpace X := ultraparacompact_of_ultranormal
  choose V hv hd using fun n ↦ h.refineCover (U n) (hU n).1 (hU n).2
  apply hneg
  refine ⟨fun n ↦ V n 0, fun n ↦ ⟨fun W hw ↦ ⟨(hv n 0).isOpen W hw,
    (hv n 0).refines W hw⟩, ?_⟩, ?_⟩
  · intro A ha B hb hab
    exact disjoint_left.mpr fun x hx hy ↦ hab (hd n x ⟨ha, hx⟩ ⟨hb, hy⟩)
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨0, by rw [(hv 0 0).cover]; trivial⟩

/-- TBE-OP-2060. A disjoint open refinement exists for each cover separately. -/
public theorem paracompact : FedorchukParacompactWeakCIsC := by
  intro X _ _ _ hw
  have := ultra_of_weak hw
  exact c_of_ultra

/-- TBE-OP-1645. The compact metrizable case follows from the paracompact case. -/
public theorem compact : FedorchukCompactMetricWeakCIsC := by
  intro X _ _ _
  exact paracompact X inferInstance inferInstance

/-- TBE-OP-4022. Two members already suffice to force clopen separation. -/
public theorem bounded : FedorchukCompactMetricWeakMCIsMC := by
  intro m hm X _ _ _ hw
  have := ultra_of_weakM hm hw
  exact ⟨hw.1, hw.2.1, fun U hU ↦ c_of_ultra U fun n ↦ ⟨(hU n).1, (hU n).2.1⟩⟩

/-- TBE-OP-4219. Apply the bounded assertion at each finite bound. -/
public theorem allBounds : FedorchukCompactMetricOmegaCEqWeakOmegaC := by
  intro X _ hc ht hw m hm
  exact bounded m hm X hc ht (hw m hm)

private theorem td_of_ultra [T1Space X] (h : UltranormalSpace X) :
    TotallyDisconnectedSpace X := by
  have : TotallySeparatedSpace X := totallySeparatedSpace_iff_exists_isClopen.mpr (by
    intro a b hab
    obtain ⟨U, hu, ha, hb⟩ := h.out {a} {b} isClosed_singleton isClosed_singleton
      (by simp [hab])
    exact ⟨U, hu, ha rfl, hb rfl⟩)
  infer_instance

private theorem ultra_of_td [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  apply ha.isCompact.induction_on
    (p := fun S ↦ ∃ U : Set X, IsClopen U ∧ S ⊆ U ∧ B ⊆ Uᶜ)
  · exact ⟨∅, isClopen_empty, Subset.rfl, by simp⟩
  · rintro S T hst ⟨U, hu, ht, he⟩
    exact ⟨U, hu, hst.trans ht, he⟩
  · rintro S T ⟨U, hu, hs, ha⟩ ⟨V, hv, ht, hb⟩
    exact ⟨U ∪ V, hu.union hv, union_subset_union hs ht,
      fun x hx h ↦ h.elim (ha hx) (hb hx)⟩
  · intro x hx
    obtain ⟨U, hu, hU, he⟩ := exists_isClopen_mem_of_isOpen hb.isOpen_compl
      (show x ∈ Bᶜ from disjoint_left.mp hd hx)
    exact ⟨U, mem_nhdsWithin_of_mem_nhds (hu.isOpen.mem_nhds hU), U, hu,
      Subset.rfl, fun _ hy h ↦ he h hy⟩

private theorem cwn [ParacompactSpace X] [T2Space X] : IsCollectionwiseNormal X := by
  have : CollectionwiseNormalSpace X := collectionwiseNormalSpace_of_paracompactSpace
  intro ι F hc hd
  obtain ⟨U, ho, hs, he⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hc hd
  exact ⟨U, fun i ↦ ⟨ho i, hs i⟩, he⟩

private theorem expand [UltraparacompactSpace X] (F : Set (Set X))
    (hd : OpenProblems.IsDiscreteFamily (fun A : F ↦ A.val)) :
    ∃ O : Set X → Set X, ((∀ A ∈ F, IsOpen (O A) ∧ A ⊆ O A) ∧ F.PairwiseDisjoint O) ∧
      (F.Nonempty → ⋃ A ∈ F, O A = univ) := by
  classical
  by_cases h : F.Nonempty
  swap
  · rw [Set.not_nonempty_iff_eq_empty.mp h]
    exact ⟨id, by simp⟩
  let C : Set (Set X) := {U | IsOpen U ∧ ∃ B ∈ F, ∀ A ∈ F, (U ∩ A).Nonempty → A = B}
  have hc : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨U, hu, hx, he⟩ := hd x
    refine ⟨U, ⟨hu, ?_⟩, hx⟩
    by_cases hp : ∃ A ∈ F, (U ∩ A).Nonempty
    · obtain ⟨A, ha, hy⟩ := hp
      exact ⟨A, ha, fun B hb hz ↦ congrArg Subtype.val (he ⟨B, hb⟩ ⟨A, ha⟩ hz hy)⟩
    · exact ⟨h.choose, h.choose_spec, fun A ha hy ↦ (hp ⟨A, ha, hy⟩).elim⟩
  obtain ⟨V, hv, he⟩ := (inferInstance : UltraparacompactSpace X).refineCover C
    (fun _ hu ↦ hu.1) hc
  have aux (U : V 0) : ∃ B ∈ F, ∀ A ∈ F, (U.val ∩ A).Nonempty → A = B := by
    obtain ⟨W, hw, hs⟩ := (hv 0).refines U U.property
    obtain ⟨B, hb, he'⟩ := hw.2
    exact ⟨B, hb, fun A ha hh ↦ he' A ha (hh.mono (inter_subset_inter hs Subset.rfl))⟩
  choose b hb hb' using aux
  let O (A : Set X) := ⋃ U : V 0, ⋃ (_ : b U = A), U.val
  have cover (x : X) : ∃ U : V 0, x ∈ U.val := by
    obtain ⟨U, hU, hx⟩ := (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; trivial)
    exact ⟨⟨U, hU⟩, hx⟩
  refine ⟨O, ⟨fun A ha ↦ ⟨isOpen_iUnion fun U ↦ isOpen_iUnion fun _ ↦
    (hv 0).isOpen _ U.property, ?_⟩, ?_⟩, ?_⟩
  · intro x hx
    obtain ⟨U, hu⟩ := cover x
    exact mem_iUnion₂.mpr ⟨U, (hb' U A ha ⟨x, hu, hx⟩).symm, hu⟩
  · intro A _ B _ hab
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨U, hu, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨W, hw, hy⟩ := mem_iUnion₂.mp hy
    have huw : U = W := Subtype.ext (he x ⟨U.property, hx⟩ ⟨W.property, hy⟩)
    exact hab (hu.symm.trans ((congrArg b huw).trans hw))
  · intro _
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨U, hu⟩ := cover x
    exact mem_iUnion₂.mpr ⟨b U, hb U, mem_iUnion₂.mpr ⟨U, rfl, hu⟩⟩

private theorem inessential [UltraparacompactSpace X] (Φ : ℕ → Set (Set X))
    (hd : ∀ n, OpenProblems.IsDiscreteFamily (fun A : Φ n ↦ A.val)) :
    ¬ IsEssentialClosedSystems Φ := by
  choose O ho hc using fun n ↦ expand (Φ n) (hd n)
  rintro ⟨⟨i, hi⟩, hn⟩
  exact hn ⟨O, ho, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨i, by rw [hc i hi]; trivial⟩⟩

private theorem weak_of_td [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    IsWeakCSpace X := by
  have : UltranormalSpace X := ultra_of_td
  have : UltraparacompactSpace X := ultraparacompact_of_ultranormal
  exact ⟨cwn, inferInstance, fun Φ hΦ ↦ inessential Φ fun n ↦ (hΦ n).2⟩

private theorem weakM_of_td [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    IsWeakMCSpace m X := by
  have : UltranormalSpace X := ultra_of_td
  have : UltraparacompactSpace X := ultraparacompact_of_ultranormal
  exact ⟨inferInstance, inferInstance, fun Φ hΦ ↦ inessential Φ fun n ↦
    discrete_finite (hΦ n).2.2.1 (hΦ n).1 (hΦ n).2.1⟩

private theorem light {f : X → Y} (hf : IsLightMap f) [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace X := by
  apply totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr
  intro x
  have hs : connectedComponent x ⊆ f ⁻¹' {f x} := by
    intro y hy
    exact (hf.1.image_connectedComponent_eq_singleton x) ▸
      (show f y ∈ f '' connectedComponent x from mem_image_of_mem f hy)
  exact totallyDisconnectedSpace_subtype_iff.mp (hf.2 (f x)) _ hs
    isPreconnected_connectedComponent

/-- TBE-OP-3350. Total disconnectedness passes to products. -/
public theorem product : FedorchukProductWeakCCompacta := by
  intro X Y _ _ _ _ _ _ hx hy
  have := td_of_ultra (ultra_of_weak hx)
  have := td_of_ultra (ultra_of_weak hy)
  exact weak_of_td

/-- TBE-OP-4221. The same reduction works for every bound of at least three. -/
public theorem productBounded : FedorchukProductWeakMCCompacta := by
  intro m hm X Y _ _ _ _ _ _ hx hy
  have := td_of_ultra (ultra_of_weakM (by omega) hx)
  have := td_of_ultra (ultra_of_weakM (by omega) hy)
  exact weakM_of_td

/-- TBE-OP-4025. The connected components are contained in single fibers. -/
public theorem lightMap : FedorchukLightMapOntoWeakCCompacta := by
  intro X Y _ _ _ _ _ _ f hf _ hy
  have := td_of_ultra (ultra_of_weak hy)
  have := light hf
  exact weak_of_td

/-- TBE-OP-4460. The conclusion holds with the original finite bound. -/
public theorem lightMapBounded : FedorchukLightMapOntoWeakMCCompacta := by
  intro m hm X Y _ _ _ _ _ _ f hf _ hy
  have := td_of_ultra (ultra_of_weakM (by omega) hy)
  have := light hf
  exact weakM_of_td

/-- TBE-OP-3632. The connected unit interval has covering dimension at most one
and cannot satisfy the formal weak condition. -/
public theorem not_finiteDim : ¬ FedorchukCollectionwiseNormalFiniteDimIsWeakC := by
  intro h
  have hd : OpenProblems.CoveringDimLe 1 unitInterval := by
    intro k U ho hu
    obtain ⟨V, hv, hs, hc, he⟩ := PolishSpaces.unitInterval_dimAtMostOne.out k U ho hu
    exact ⟨k, V, fun j ↦ ⟨hv j, j, hs j⟩, hc, he⟩
  have := td_of_ultra (ultra_of_weak (h unitInterval cwn inferInstance ⟨1, hd⟩))
  exact not_subsingleton unitInterval subsingleton_of_preconnected_totallyDisconnected

end TopologyByExample.OpenProblems.Resolved.WeakCClosedFamilies
