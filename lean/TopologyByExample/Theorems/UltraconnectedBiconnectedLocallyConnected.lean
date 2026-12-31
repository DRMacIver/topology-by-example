/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion

/-!
# Ultraconnected locally connected biconnected and dispersion spaces

In an ultraconnected locally connected space with a dispersion point `p` and at least three
points, `{p}ᶜ` is nontrivial and totally disconnected. Hence every point specializes to `p`,
and `p` cannot specialize to any point `x ≠ p` (otherwise `{x, y}` would be connected for every
`y ∈ {p}ᶜ`). Local connectedness isolates every `x ≠ p` inside an open neighbourhood avoiding `p`,
giving the excluded point topology at `p`. Consequently the space is door, Alexandrov-discrete,
spectral, and of Cantor–Bendixson rank at most `2`. Combining this with the finiteness of
non-`T₁` biconnected spaces without dispersion points shows that every ultraconnected biconnected
locally connected space is Alexandrov-discrete and fails the countable chain condition when
uncountable.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem nontrivial_compl_singleton_of_three_le {p : X} (h3 : 3 ≤ #X) :
    Nontrivial ({p}ᶜ : Set X) := by
  by_contra hnt
  rw [not_nontrivial_iff_subsingleton] at hnt
  have h1 : #({p}ᶜ : Set X) ≤ 1 := Cardinal.mk_le_one_iff_set_subsingleton.mpr fun _ ha _ hb ↦
    congrArg Subtype.val (@Subsingleton.elim ({p}ᶜ : Set X) hnt ⟨_, ha⟩ ⟨_, hb⟩)
  have huniv : (univ : Set X) = insert p ({p}ᶜ : Set X) := by
    ext x
    simp only [mem_univ, mem_insert_iff, mem_compl_iff, mem_singleton_iff, true_iff]
    exact eq_or_ne x p
  have hle : #X ≤ 2 := by
    calc #X = #(univ : Set X) := Cardinal.mk_univ.symm
      _ = #(insert p ({p}ᶜ : Set X) : Set X) := congrArg (fun s : Set X ↦ #s) huniv
      _ ≤ #({p}ᶜ : Set X) + 1 := Cardinal.mk_insert_le
      _ ≤ 1 + 1 := add_le_add h1 le_rfl
      _ = 2 := by norm_num
  exact (by norm_num : ¬ (3 : Cardinal) ≤ 2) (h3.trans hle)

/-- Every ultraconnected locally connected space with a dispersion point and at least three points
carries the excluded point topology. -/
theorem exists_excludedPoint_of_ultraconnected_dispersion_locallyConnected
    [UltraconnectedSpace X] [HasDispersionPoint X] [LocallyConnectedSpace X] (h3 : 3 ≤ #X) :
    ∃ p : X, ∀ U : Set X, IsOpen U ↔ U = univ ∨ p ∉ U := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hnt : Nontrivial ({p}ᶜ : Set X) := nontrivial_compl_singleton_of_three_le h3
  have hpair {a b : X} (h : a ⤳ b) : IsPreconnected ({a, b} : Set X) :=
    isPreconnected_singleton.subset_closure (singleton_subset_iff.mpr (Or.inl rfl))
      (insert_subset (subset_closure (mem_singleton a))
        (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp h)))
  have hspec (x : X) : x ⤳ p := by
    by_cases hxp : x = p
    · exact hxp ▸ specializes_rfl
    obtain ⟨y, hy⟩ := exists_ne (⟨x, hxp⟩ : ({p}ᶜ : Set X))
    have hyp : y.val ≠ p := y.property
    have hyx : y.val ≠ x := fun h ↦ hy (Subtype.ext h)
    obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y.val
    by_contra hnp
    have hzp : z ≠ p := fun h ↦ hnp (h ▸ hxz)
    have hconn : IsPreconnected ({x, z} ∪ {y.val, z} : Set X) :=
      (hpair hxz).union z (Or.inr rfl) (Or.inr rfl) (hpair hyz)
    have hsub : {x, z} ∪ {y.val, z} ⊆ ({p}ᶜ : Set X) := by
      rintro w ((rfl | rfl) | (rfl | rfl)) <;> assumption
    exact hyx (hp _ hsub hconn (Or.inr (Or.inl rfl)) (Or.inl (Or.inl rfl)))
  have hiso (x : X) (hxp : x ≠ p) : IsOpen ({x} : Set X) := by
    have hnpx : ¬ (p ⤳ x) := by
      intro hpx
      obtain ⟨y, hy⟩ := exists_ne (⟨x, hxp⟩ : ({p}ᶜ : Set X))
      have hyp : y.val ≠ p := y.property
      have hyx : y.val ≠ x := fun h ↦ hy (Subtype.ext h)
      have hypx : y.val ⤳ x := (hspec y.val).trans hpx
      exact hyx (hp {y.val, x} (insert_subset hyp (singleton_subset_iff.mpr hxp))
        (hpair hypx) (Or.inl rfl) (Or.inr rfl))
    obtain ⟨W, hWo, hxW, hpW⟩ := not_specializes_iff_exists_open.mp hnpx
    have hCo : IsOpen (connectedComponentIn W x) := hWo.connectedComponentIn
    have hCsub : connectedComponentIn W x ⊆ ({p}ᶜ : Set X) := fun z hz heq ↦
      hpW (heq ▸ connectedComponentIn_subset W x hz)
    have hCsubsingleton := hp _ hCsub isPreconnected_connectedComponentIn
    have heq : connectedComponentIn W x = {x} :=
      hCsubsingleton.eq_singleton_of_mem (mem_connectedComponentIn hxW)
    exact heq ▸ hCo
  refine ⟨p, fun U ↦ ⟨fun hUo ↦ ?_, ?_⟩⟩
  · by_cases hpU : p ∈ U
    · exact Or.inl (eq_univ_of_forall fun x ↦ (hspec x).mem_open hUo hpU)
    · exact Or.inr hpU
  · rintro (rfl | hpU)
    · exact isOpen_univ
    · have huniv : U = ⋃ x ∈ U, ({x} : Set X) := (biUnion_of_singleton U).symm
      rw [huniv]
      exact isOpen_biUnion fun x hx ↦ hiso x fun h ↦ hpU (h ▸ hx)

/-- Every ultraconnected locally connected space with a dispersion point and at least three points
is a door space. -/
theorem doorSpace_of_ultraconnected_dispersion_locallyConnected
    [UltraconnectedSpace X] [HasDispersionPoint X] [LocallyConnectedSpace X] (h3 : 3 ≤ #X) :
    DoorSpace X := by
  obtain ⟨p, hp⟩ := exists_excludedPoint_of_ultraconnected_dispersion_locallyConnected h3
  refine ⟨fun s ↦ ?_⟩
  rw [← isOpen_compl_iff, hp, hp]
  by_cases hps : p ∈ s
  · exact Or.inr (Or.inr fun h ↦ h hps)
  · exact Or.inl (Or.inr hps)

/-- Every ultraconnected locally connected space with a dispersion point and at least three points
has finite Cantor–Bendixson rank (at most `2`). -/
theorem finiteCBRank_of_ultraconnected_dispersion_locallyConnected
    [UltraconnectedSpace X] [HasDispersionPoint X] [LocallyConnectedSpace X] (h3 : 3 ≤ #X) :
    FiniteCantorBendixsonRankSpace X := by
  obtain ⟨p, hp⟩ := exists_excludedPoint_of_ultraconnected_dispersion_locallyConnected h3
  refine ⟨2, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have h1 : cbDerivedSet (univ : Set X) ⊆ {p} := by
    intro y hy
    by_contra hyp
    have hyo : IsOpen ({y} : Set X) := (hp {y}).mpr (Or.inr (Ne.symm hyp))
    obtain ⟨z, hzy, -, hzne⟩ := mem_closure_iff_nhds.mp hy.2 {y} (hyo.mem_nhds rfl)
    exact hzne (mem_singleton_iff.mp hzy)
  have hx1 : x ∈ cbDerivedSet (univ : Set X) := hx.1
  obtain ⟨y, hy⟩ : ∃ y, y ∈ (cbDerivedSet (univ : Set X) \ {x}) :=
    mem_closure_iff_nhds.mp hx.2 univ Filter.univ_mem |> fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩
  exact hy.2 ((mem_singleton_iff.mp (h1 hy.1)).trans (mem_singleton_iff.mp (h1 hx1)).symm)

/-- Every ultraconnected locally connected space with a dispersion point and at least three points
is spectral. -/
theorem spectralSpace_of_ultraconnected_dispersion_locallyConnected
    [UltraconnectedSpace X] [HasDispersionPoint X] [LocallyConnectedSpace X] (h3 : 3 ≤ #X) :
    SpectralSpace X := by
  obtain ⟨p, hp⟩ := exists_excludedPoint_of_ultraconnected_dispersion_locallyConnected h3
  have : DoorSpace X := doorSpace_of_ultraconnected_dispersion_locallyConnected h3
  have : T0Space X := DoorSpace.t0
  have hp_nhds : ∀ U ∈ 𝓝 p, U = univ := fun U hU ↦ by
    obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.mp hU
    have hV : V = univ := ((hp V).mp hVo).resolve_right (not_not.mpr hpV)
    exact eq_univ_of_univ_subset (hV ▸ hVU)
  have : CompactSpace X := ⟨isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
    exact ⟨{i}, fun x _ ↦ mem_iUnion₂.mpr
      ⟨i, Finset.mem_singleton_self i, (hp_nhds _ ((hUo i).mem_nhds hi)).symm ▸ mem_univ x⟩⟩⟩
  have : QuasiSober X := ⟨fun {F} hi hc ↦ by
    obtain ⟨x, hxF⟩ := hi.nonempty
    by_cases hFp : F ⊆ {p}
    · refine ⟨p, isGenericPoint_def.mpr ?_⟩
      have heq : F = {p} := subset_antisymm hFp
        (singleton_subset_iff.mpr ((mem_singleton_iff.mp (hFp hxF)) ▸ hxF))
      simpa only [heq, closure_singleton] using hc.closure_eq
    · obtain ⟨y, hyF, hyp⟩ := not_subset.mp hFp
      have hpc : IsClosed (closure ({y} : Set X)) := isClosed_closure
      have hyoc : IsClosed ({y}ᶜ : Set X) := ((hp {y}).mpr (Or.inr (Ne.symm hyp))).isClosed_compl
      have hsub : F ⊆ closure ({y} : Set X) ∪ ({y}ᶜ : Set X) := fun z _ ↦
        (eq_or_ne z y).elim (fun h ↦ Or.inl (subset_closure h)) (fun h ↦ Or.inr h)
      rcases isPreirreducible_iff_isClosed_union_isClosed.1 hi.isPreirreducible
          (closure ({y} : Set X)) ({y}ᶜ) hpc hyoc hsub with h | h
      · refine ⟨y, isGenericPoint_def.mpr ?_⟩
        exact Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hyF) hc) h
      · exact (h hyF rfl).elim⟩
  have hcomp_iff (K : Set X) (hKp : p ∉ K) : IsCompact K ↔ K.Finite := by
    refine ⟨fun hK ↦ ?_, Set.Finite.isCompact⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : K ↦ ({x.val} : Set X))
      (fun x ↦ (hp _).mpr (Or.inr fun h ↦ hKp (h ▸ x.property)))
      (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, rfl⟩)
    exact (t.finite_toSet.image Subtype.val).subset fun x hx ↦
      let ⟨y, hyt, hxy⟩ := mem_iUnion₂.mp (ht hx)
      ⟨y, hyt, (mem_singleton_iff.mp hxy).symm⟩
  have : PrespectralSpace X :=
    PrespectralSpace.of_isTopologicalBasis (B := {U : Set X | IsOpen U ∧ IsCompact U})
      (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hxU hUo ↦ by
        by_cases hxp : x = p
        · have hUu : U = univ := ((hp U).mp hUo).resolve_right (not_not.mpr (hxp ▸ hxU))
          exact ⟨univ, ⟨isOpen_univ, isCompact_univ⟩, mem_univ x, hUu ▸ Subset.rfl⟩
        · exact ⟨{x}, ⟨(hp _).mpr (Or.inr (Ne.symm hxp)), isCompact_singleton⟩, rfl,
            singleton_subset_iff.mpr hxU⟩)
      (fun _ h ↦ h.2)
  have : QuasiSeparatedSpace X := ⟨fun U V hUo hUc hVo hVc ↦ by
    by_cases hpU : p ∈ U
    · rw [((hp U).mp hUo).resolve_right (not_not.mpr hpU), univ_inter]
      exact hVc
    · exact ((hcomp_iff U hpU).mp hUc).subset inter_subset_left |>.isCompact⟩
  exact {}

/-- Every ultraconnected biconnected locally connected space is Alexandrov-discrete. -/
theorem alexandrovDiscrete_of_ultraconnected_biconnected_locallyConnected
    [UltraconnectedSpace X] [BiconnectedSpace X] [LocallyConnectedSpace X] :
    AlexandrovDiscrete X := by
  rcases finite_or_infinite X with hfin | hinf
  · exact Finite.toAlexandrovDiscrete
  have ht1 : ¬ T1Space X := by
    intro ht1
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
    exact hxy ((hxz.eq).trans hyz.eq.symm)
  have hdisp : HasDispersionPoint X := by
    by_contra hnd
    have : Finite X := finite_of_not_t1_biconnected_not_dispersion ht1 hnd
    exact hinf.false
  have h3 : 3 ≤ #X := (by norm_num : (3 : Cardinal) ≤ ℵ₀).trans (Cardinal.aleph0_le_mk X)
  obtain ⟨p, hp⟩ := exists_excludedPoint_of_ultraconnected_dispersion_locallyConnected h3
  refine ⟨fun S hS ↦ (hp _).mpr ?_⟩
  by_cases hpS : p ∈ ⋂₀ S
  · left
    exact eq_univ_of_forall fun x ↦ mem_sInter.mpr fun U hU ↦
      (((hp U).mp (hS U hU)).resolve_right (not_not.mpr (mem_sInter.mp hpS U hU))).symm ▸ mem_univ x
  · exact Or.inr hpS

/-- Every uncountable ultraconnected biconnected locally connected space fails the countable
chain condition. -/
theorem not_countableChainCondition_of_ultraconnected_biconnected_locallyConnected
    [UltraconnectedSpace X] [BiconnectedSpace X] [LocallyConnectedSpace X] (hunc : ¬ Countable X) :
    ¬ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  have : Uncountable X := ⟨hunc⟩
  have ht1 : ¬ T1Space X := by
    intro ht1
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
    exact hxy ((hxz.eq).trans hyz.eq.symm)
  have hdisp : HasDispersionPoint X := by
    by_contra hnd
    have : Finite X := finite_of_not_t1_biconnected_not_dispersion ht1 hnd
    exact hunc inferInstance
  have h3 : 3 ≤ #X := (by norm_num : (3 : Cardinal) ≤ ℵ₀).trans (Cardinal.aleph0_le_mk X)
  obtain ⟨p, hp⟩ := exists_excludedPoint_of_ultraconnected_dispersion_locallyConnected h3
  let S : Set (Set X) := (fun x : ({p}ᶜ : Set X) ↦ ({x.val} : Set X)) '' univ
  have hSc : S.Countable := hccc S
    (by
      rintro _ ⟨x, -, rfl⟩
      exact ⟨(hp _).mpr (Or.inr (Ne.symm x.property)), singleton_nonempty _⟩)
    (by
      rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hne
      exact disjoint_singleton.mpr fun h ↦ hne (congrArg singleton h))
  have hcompl : ({p}ᶜ : Set X).Countable := by
    have hinj : Function.Injective (fun x : ({p}ᶜ : Set X) ↦ ({x.val} : Set X)) :=
      fun x y h ↦ Subtype.ext (singleton_injective h)
    have himg : (univ : Set ({p}ᶜ : Set X)).Countable :=
      (hSc.preimage hinj).mono (subset_preimage_image _ univ)
    exact countable_univ_iff.mp himg
  exact hunc (countable_univ_iff.mp ((hcompl.insert p).mono (fun x _ ↦
    (eq_or_ne x p).elim Or.inl Or.inr)))

end TopologyByExample
