/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Interpret
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DensePull
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LastDense
public import TopologyByExample.Forcing.Model.Elements

/-!
# Reflecting quotient assertions to a prefix cone

A ground predicate holding everywhere in the quotient holds on a
neighbourhood of the prefix generic. In particular, when a last entry
stands for a fixed condition in some presentation of the quotient,
forcing on that condition is forcing on the entry above an appropriate
member of the prefix generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Iter

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f T E t e b : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A definable assertion on the quotient holds throughout a cone
above one member of the prefix generic. -/
theorem reflect_quotient (J : C.Iter f j) (I : C.Iter f i) (hg : IsGeneric I.poset G)
    {R : ZFSet.{u} → Prop} (hd : Definable1 M.carrier R)
    (h : ∀ p ∈ (J.quotient I hg).P, R p) :
    ∃ u ∈ G, ∀ p ∈ J.poset.P, I.poset.Le (restrict p i) u → R p := by
  let Good u := ∀ p ∈ J.poset.P, restrict p i = u → R p
  have hi := I.mem
  have hp := J.poset.P_mem
  have hd' : Definable1 M.carrier Good := by unfold Good; zfdef [hd]
  obtain ⟨u, hu, hu'⟩ := eventually_below hg hd' fun _ hv p hp he ↦
    h _ ((J.mem_quotient I hg).mpr ⟨J.mem_iff.mp hp, he.symm ▸ hv⟩)
  exact ⟨u, hu, fun p hp hl ↦ hu' _ hl.mem_left hl _ hp rfl⟩

/-- Forcing on a fixed label in the last forcing is equivalent to
forcing in the successor order over a member of the prefix generic. -/
theorem forces_push (J : C.Iter f (insert j j)) (hg : IsGeneric J.prev.poset G)
    {Q : ForcingPoset (M.extend _ hg).carrier} {π : ZFSet.{u} → ZFSet.{u}}
    (D : DenseMap (J.quotient J.prev hg) Q π) (he : e ∈ entries M.carrier wide)
    (hb : ∀ u ∈ G, π (push j u e) = b)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.poset T E) :
    CaptureEvents.Forces Q (D.pull T E) b t ↔
      ∃ u ∈ G, CaptureEvents.Forces J.poset E (push j u e) t := by
  have ht' := trans hT ht
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  rw [CaptureEvents.forces_iff (M := M.extend _ hg) (D.pull_code (hv hT) (hv hE.mem)) (hv ht')]
  constructor
  · intro h
    let p₀ := push j J.prev.poset.one e
    have h₀ := J.prev.mem_iff.mp J.prev.poset.one_mem_P
    have hp₀ : p₀ ∈ M.carrier := (h₀.push J.last_mem he).mem
    have he' := hE.mem
    have hd : Definable1 M.carrier fun p ↦ J.poset.Le p p₀ → ¬ Refutes J.poset E p t := by
      zfdef [definable_le J.poset, def_refutes J.poset]
    obtain ⟨u, hu, hu'⟩ := J.reflect_quotient J.prev hg hd fun p hp hl hr ↦ by
      obtain ⟨K, hk, hpk⟩ := exists_generic (M.extend _ hg) Q (D.mem _ hp)
      have ha := J.from_quotient J.prev (subset_insert_self _) hg (D.inverse_generic hk)
      have hpa : p ∈ D.inverse K := ⟨hp, hpk⟩
      have hbK : b ∈ K := hb _ hg.one_mem ▸ (ha.upward hpa hl.mem_right hl).2
      exact hr.false hE ha.toIsFilter hpa ((D.happens_pull hk ht).mp (h K hk hbK))
    refine ⟨u, hu, ?_⟩
    by_contra hn
    obtain ⟨p, hp, hl, hr⟩ := refute_of_not hn
    have hle := J.cut_le J.prev hl
    rw [push_cut (J.prev.mem_iff.mp (hg.subset hu))] at hle
    exact hu' p hp hle (hl.trans (J.push_mono (J.prev.poset.le_one u (hg.subset hu)) he)) hr
  rintro ⟨u, hu, hf⟩ K hk hbk
  refine (D.happens_pull hk ht).mpr (hf.truth hE.mem ht'
    (J.from_quotient J.prev (subset_insert_self _) hg (D.inverse_generic hk))
    ⟨Link.push_mem (I := J) hg hu he, ?_⟩)
  rw [hb _ hu]
  exact hbk

end TopologyByExample.Forcing.CaptureIteration.Plan.Iter
