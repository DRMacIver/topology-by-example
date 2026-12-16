/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Collectionwise separation in subspaces and in Alexandrov spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Paracompact R₁ spaces have open point-star refinements. -/
theorem fullyT4_of_r1_paracompact [R1Space X] [ParacompactSpace X] : FullyT4Space X :=
  fullyT4Space_of_normalSpace_of_paracompactSpace

/-- The R₁ separation property is hereditary. -/
theorem hereditaryCollectionwise_of_r1_hereditaryParacompact [R1Space X]
    [HereditarilyParacompactSpace X] : HereditarilyCollectionwiseNormalSpace X where
  subspace S := by
    have := HereditarilyParacompactSpace.out S
    have := fullyT4_of_r1_paracompact (X := S)
    infer_instance

/-- A discrete family in any subspace has at most one member needing enlargement. -/
theorem hereditaryCollectionwise_of_almostDiscrete [AlmostDiscreteSpace X] :
    HereditarilyCollectionwiseNormalSpace X where
  subspace D := by
    classical
    obtain ⟨p, -, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
    constructor
    intro S hc hd
    have hex (s : S) (h : ¬ IsOpen s.val) : ∃ x ∈ s.val, x.val = p := by
      by_contra! hn
      refine h (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
      have ho : IsOpen ({x} : Set D) := by
        have he : ({x} : Set D) = Subtype.val ⁻¹' ({x.val} : Set X) := by
          ext y
          exact Subtype.ext_iff
        rw [he]
        exact (hp x.val (hn x hx)).preimage continuous_subtypeVal
      exact Filter.mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr hx)
    let W (s : S) := (⋃ t ∈ ({s} : Set S)ᶜ, t.val)ᶜ
    have hw {s t : S} (hne : s ≠ t) : Disjoint (W s) t.val :=
      disjoint_left.mpr fun _ hx hy ↦ hx (mem_iUnion₂.mpr ⟨t, hne.symm, hy⟩)
    refine ⟨fun s ↦ if IsOpen s.val then s.val else W s, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      split_ifs with h
      · exact h
      · exact (hd.isClosed_biUnion (fun i ↦ hc _ i.property) _).isOpen_compl
    · intro s
      dsimp only
      split_ifs
      · exact Subset.rfl
      · intro x hx h
        obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp h
        exact disjoint_left.mp (hd.pairwiseDisjoint (show t ≠ s from ht)) hxt hx
    · intro s t hst
      dsimp only
      split_ifs with hs ht ht
      · exact hd.pairwiseDisjoint hst
      · exact (hw hst.symm).symm
      · exact hw hst
      · obtain ⟨x, hx, he⟩ := hex s hs
        obtain ⟨y, hy, hf⟩ := hex t ht
        have hxy : x = y := Subtype.ext (he.trans hf.symm)
        exact (disjoint_left.mp (hd.pairwiseDisjoint hst) hx (hxy.symm ▸ hy)).elim

/-- Every point has a closed specialization in a locally relatively compact T₀ space. -/
theorem closed_specialization [LocallyRelativelyCompactSpace X] [T0Space X] (a : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ a ⤳ p := by
  obtain ⟨U, -, ha, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure a
  have hk := hc.of_isClosed_subset isClosed_closure (closure_mono (singleton_subset_iff.mpr ha))
  have := isCompact_iff_compactSpace.mp hk
  have : Nonempty ↥(closure ({a} : Set X)) := ⟨⟨a, subset_closure rfl⟩⟩
  obtain ⟨p, hp⟩ := (hasClosedPoint_of_compactSpace_t0Space
    (X := ↥(closure ({a} : Set X)))).exists_isClosed
  refine ⟨p.val, ?_, specializes_iff_mem_closure.mpr p.property⟩
  simpa using isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _ hp

/-- Separate disjoint closed sets by their least open neighbourhoods. -/
theorem normal_of_collectionwise_alexandrov [CollectionwiseHausdorffSpace X]
    [LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] [T0Space X] : NormalSpace X where
  normal A B ha hb hab := by
    refine ⟨nhdsKer A, nhdsKer B, isOpen_nhdsKer, isOpen_nhdsKer,
      subset_nhdsKer, subset_nhdsKer, disjoint_left.mpr ?_⟩
    intro z hza hzb
    obtain ⟨a, hA, hza⟩ := mem_nhdsKer_iff_specializes.mp hza
    obtain ⟨b, hB, hzb⟩ := mem_nhdsKer_iff_specializes.mp hzb
    obtain ⟨p, hp, hap⟩ := closed_specialization a
    obtain ⟨q, hq, hbq⟩ := closed_specialization b
    have hn : p ≠ q := fun e ↦ disjoint_left.mp hab (hap.mem_closed ha hA)
      (e.symm ▸ hbq.mem_closed hb hB)
    let D : Set X := {p, q}
    have hd : IsDiscrete D := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      intro x hx
      rcases (show x = p ∨ x = q from hx) with rfl | rfl
      · exact ⟨_, hq.isOpen_compl, by ext; simp [D]; grind⟩
      · exact ⟨_, hp.isOpen_compl, by ext; simp [D]; grind⟩
    obtain ⟨U, ho, hu, hu'⟩ := CollectionwiseHausdorffSpace.expand D (hp.union hq) hd
    let i : D := ⟨p, by simp [D]⟩
    let j : D := ⟨q, by simp [D]⟩
    exact disjoint_left.mp (hu' (show i ≠ j from fun e ↦ hn (congrArg Subtype.val e)))
      ((hza.trans hap).mem_open (ho i) (hu i)) ((hzb.trans hbq).mem_open (ho j) (hu j))

end TopologyByExample
