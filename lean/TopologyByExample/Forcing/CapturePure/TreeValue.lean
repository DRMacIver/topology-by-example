/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.Reflect
public import TopologyByExample.Forcing.CaptureRank.Boolean

/-!
# Pure truth at a successor and the value at the last stem

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c U ξ e : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G : Set ZFSet.{u}} {I : C.Iter f (insert j j)}

/-- A last entry with the given number matches its prescribed coordinate. -/
theorem push_matches (hp : C.Valid j p) (hj : j ∈ C.κ) (hn : n ∈ C.indices)
    (hξ : ξ ∈ aleph1In M.carrier) (hs : ZFSet.pair j n ∈ s) :
    Matches j (insert j j) s (push j p (ZFSet.pair n ξ)) C.indices := by
  intro z hz
  obtain ⟨ha, k, hk, a, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hk, hkj⟩ := ZFSet.mem_sdiff.mp hk
  obtain rfl := (ZFSet.mem_insert_iff.mp hk).resolve_right hkj
  have he := mem_entries.mpr ⟨hn, hξ⟩
  obtain ⟨η, -, ht⟩ := ((hp.push hj he).guide_iff push_dom).mp ha
  rw [push_apply hp hj he] at ht
  rw [← (ZFSet.pair_inj.mp ht).1]
  exact hs

/-- Complete the last coordinate with the required pattern if it is not already present. -/
theorem Iter.push_matching (I : C.Iter f (insert j j)) (hp : C.Valid (insert j j) p)
    (hs : IsFunction s) (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hm : Matches j (insert j j) s p C.indices) :
    ∃ ξ ∈ aleph1In M.carrier, I.poset.Le (push j (restrict p j) (ZFSet.pair n ξ)) p := by
  by_cases h : j ∈ dom p
  · obtain ⟨m, -, ξ, hξ, hguide, he⟩ := hp.parts h
    have he' := hs.2 j m n (hm.entry (ZFSet.mem_insert _ _) (ZFSet.mem_irrefl j) hguide) hsn
    refine ⟨ξ, hξ, ?_⟩
    rw [← he', ← he, I.push_restrict hp h]
    exact .refl (I.mem_iff.mpr hp)
  have hξ : zfNat 0 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 0)
  have hu := hp.cut I.prev.mem
  exact ⟨_, hξ, (I.push_iff hu (mem_entries.mpr ⟨hn, hξ⟩) hp).mpr
    ⟨.refl (I.prev.mem_iff.mpr hu), fun h' ↦ (h h').elim⟩⟩

namespace Link

variable (L : Link I m U X)

/-- The pure value at the tree stem is existence of a matching successor condition
forcing the event with its prefix in the filter. -/
theorem value_iff (hG : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.poset T E) :
    CaptureRank.Value (L.system hG) (At (L.pull hG T E)) (apply m n) t ↔
    ∃ p ∈ I.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p C.indices ∧
      CaptureEvents.Forces I.poset E p t := by
  rw [CaptureRank.value_iff]
  constructor
  · rintro ⟨a, ha, hstem, hf⟩
    obtain ⟨ξ, hξ, rfl⟩ := L.table.tag hG hn ha hstem
    have he := mem_entries.mpr ⟨hn, hξ⟩
    obtain ⟨u, hu, hf'⟩ := (L.forces_pull hG he hT ht hE).mp hf
    have hp := I.prev.mem_iff.mp (hG.subset hu)
    exact ⟨_, I.mem_iff.mpr (hp.push I.last_mem he), by rw [push_cut hp]; exact hu,
      push_matches hp I.last_mem hn hξ hsn, hf'⟩
  rintro ⟨p, hp, hg, hm, hf⟩
  obtain ⟨ξ, hξ, hl⟩ := I.push_matching (I.mem_iff.mp hp) hs hn hsn hm
  obtain ⟨ha, hstem⟩ := L.table.tree hG hn hξ
  exact ⟨_, ha, hstem, (L.forces_pull hG (mem_entries.mpr ⟨hn, hξ⟩) hT ht hE).mpr
    ⟨_, hg, hf.mono hl⟩⟩

/-- A single old pattern covering a deciding antichain lets us compute the matching
witness test by taking a tree value in the prefix extension. -/
theorem value_slice (hG : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.augmented T E) (D : I.Decision E t A)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s) (hd : Spans (ran A) y) :
    CaptureRank.Value (L.system hG) (At (L.pull hG T (I.slice y T E))) (apply m n) t ↔
      I.Witness j G s E t := by
  rw [L.value_iff hG hs hn hsn hT ht (I.slice_code hy hT hE)]
  unfold Iter.Witness
  simp only [D.supported_slice hs hy hys hd hE ht]

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
