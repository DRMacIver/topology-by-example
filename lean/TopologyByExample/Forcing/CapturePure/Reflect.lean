/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.Pull

/-!
# Reflecting an answer by the last tree to a condition at the successor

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

variable {G H K : Set ZFSet.{u}} {I : C.Iter f (insert j j)}

namespace Link

variable (L : Link I m U X)

/-- An answer forced by a tree in the extension is forced in the successor order
by its name over one condition in the prefix generic. -/
theorem reflect (hG : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier wide)
    (ht : t ∈ M.carrier) (hE : Code I.poset T E)
    (h : ∀ K, IsGeneric (L.system hG).poset K → val G (apply X e) ∈ K →
      Happens E (L.assemble hG K) t) :
    ∃ u ∈ G, CaptureEvents.Forces I.poset E (push j u e) t := by
  let p₀ := push j I.prev.poset.one e
  let Good u := ∀ p ∈ I.poset.P, restrict p j = u → I.poset.Le p p₀ → ¬ Refutes I.poset E p t
  have h₀ := I.prev.mem_iff.mp I.prev.poset.one_mem_P
  have hp₀ : p₀ ∈ M.carrier := (h₀.push I.last_mem he).mem
  have hj := I.prev.mem
  have hm := I.poset.P_mem
  have he' := hE.mem
  have hd : Definable1 M.carrier Good := by
    unfold Good
    zfdef [le_def I.poset, def_refutes I.poset]
  have hgood : ∀ u ∈ G, Good u := by
    rintro u hu p hp rfl hl hr
    have hp' := I.mem_iff.mp hp
    obtain ⟨K, hK, hk⟩ := exists_generic (M.extend _ hG) (L.system hG).poset (L.tree_mem hG hp')
    have hA := L.assemble_generic hG hK
    have hpa := (L.mem_assemble hG).mpr ⟨hp', hu, hk⟩
    have hp₀a := hA.upward hpa hl.mem_right hl
    have heK := ((L.mem_assemble hG).mp hp₀a).2.2
    rw [show p₀ = push j I.prev.poset.one e from rfl, lastTree_push h₀ I.last_mem he] at heK
    exact hr.false hE hA.toIsFilter hpa (h K hK heK)
  obtain ⟨u, hu, hu'⟩ := eventually_below hG hd hgood
  refine ⟨u, hu, ?_⟩
  by_contra hn
  obtain ⟨p, hp, hl, hr⟩ := refute_of_not hn
  have hle := I.cut_le I.prev hl
  rw [push_cut (I.prev.mem_iff.mp (hG.subset hu))] at hle
  exact hu' _ hle.mem_left hle p hp rfl
    (hl.trans (I.push_mono (I.prev.poset.le_one u (hG.subset hu)) he)) hr

/-- Forcing the pulled event at the last tree is equivalent to forcing the original
event above some condition in the prefix filter with the given last entry. -/
theorem forces_pull (hG : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier wide)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.poset T E) :
    CaptureEvents.Forces (L.system hG).poset (L.pull hG T E) (val G (apply X e)) t ↔
      ∃ u ∈ G, CaptureEvents.Forces I.poset E (push j u e) t := by
  have ht' := trans hT ht
  have hv : t ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem ht'
  rw [CaptureEvents.forces_iff (M := M.extend _ hG) (L.pull_code hG hT hE.mem) hv]
  constructor
  · exact fun h ↦ L.reflect hG he ht' hE fun K hK hk ↦
      (L.happens_pull hG hK ht).mp (h K hK hk)
  rintro ⟨u, hu, hf⟩ K hK hk
  have hp := I.prev.mem_iff.mp (hG.subset hu)
  refine (L.happens_pull hG hK ht).mpr
    (hf.truth hE.mem ht' (L.assemble_generic hG hK) ((L.mem_assemble hG).mpr
      ⟨hp.push I.last_mem he, ?_, ?_⟩))
  · rw [push_cut hp]
    exact hu
  rw [lastTree_push hp I.last_mem he]
  exact hk

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
