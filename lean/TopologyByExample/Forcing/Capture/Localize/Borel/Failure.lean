/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Borel.Invariant
public import TopologyByExample.Forcing.Capture.Localize.Borel.Later

/-!
# Failure of the solution rules out the entire join

Follow the failures along all cuts. In an actual generic through
the resulting condition, a positive answer would yield a member of
the family and hence a matching witness at one of the cuts. This
contradicts closure of the solution under immediate answers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}
variable {h : Cuts M.carrier i δ x} {ht : tuples M.carrier X m ∈ M.carrier}
  {hd : D ∈ M.carrier}

/-- A filter seeing failure everywhere cannot see the union. -/
theorem excludes (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (he : ∀ F ∈ D, Code K.augmented (tuples M.carrier X m) F)
    (ha : Solution (orders K h) X m (step K h internal_id ht hd) A)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hsup : ∀ F ∈ D, Depends K (tuples M.carrier X m) F U)
    (hs : C.Pattern i s) (ht' : t ∈ tuples M.carrier X m)
    (hg : IsGeneric K.poset G) (hf : (failures K h ht ha.mem).Along s t G) :
    ¬ K.Seen s (ZFSet.sUnion D) G t := by
  intro hh
  have h₀ := h.inside _ (zfNat_mem_omega 0)
  change apply x ∅ ∈ δ at h₀
  rw [h.first] at h₀
  have hδ := hs.tail (trans K.mem h₀) K.mem (K.ord.isTransitive _ h₀)
  obtain ⟨p, hp, b, hb, hbs, hv⟩ :=
    hh.direct hg hδ hc (trans ht ht') (sUnion_mem hd)
  obtain ⟨F, hF, hv⟩ := ZFSet.mem_sUnion.mp hv
  obtain ⟨n, hn, hw⟩ := later_witness h hs hu (hsup _ hF) ht' hg
    ⟨p, hp, b, hb, hbs, (he F hF).forces hv⟩
  have hi := h.inside n hn
  have I := K.stage _ hi
  have hij := K.ord.isTransitive _ hi
  have hG := K.project_generic I hij hg
  have hs' := hs.tail (trans K.mem h₀) I.mem (h.lower hn)
  obtain ⟨q, hq, hq'⟩ := (I.seen_rho K hij hG hs' hc ht ht' (he F hF).mem).mpr hw
  have hf' : I.Seen s (fails K h (tuples M.carrier X m) A n) (C.project (apply x n) G) t :=
    hf n hn
  rw [fails_eq _ _ hn] at hf'
  refine (I.seen_opposite hG hs' hc ht ht' (ha.good n hn).toCode).mp hf'
    ⟨_, hq, hq'.imp (trans ht ht') (I.rho_code K ht (he _ hF).mem) (ha.good n hn).toCode ?_⟩
  exact fun L hL h' ↦ ha.stable _ ht' n hn L hL (happens_step.mpr (.inl ⟨_, hF, h'⟩))

/-- A pure answer to the union implies the initial layer of the solution. -/
theorem complete (B : C.Built R Z d f δ) (I : C.Iter f i) (hi : i ⊆ δ)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (he : ∀ F ∈ D, Code B.iter.augmented (tuples M.carrier X m) F)
    (ha : Solution (orders B.iter h) X m (step B.iter h internal_id ht hd) A)
    (hu : ∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hsup : ∀ F ∈ D, Depends B.iter (tuples M.carrier X m) F U)
    (ht' : t ∈ tuples M.carrier X m) (hg : IsGeneric I.augmented G)
    (hv : Happens (C.rho f i δ (tuples M.carrier X m) (ZFSet.sUnion D)) G t) :
    Happens ((orders B.iter h).layer (tuples M.carrier X m) A ∅) G t := by
  by_contra hn
  obtain ⟨L, H, hl, hh, rfl⟩ := split_generic hg
  have hs := pattern_of_generic (C := C) hh
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have hfirst : (orders B.iter h).poset ∅ h₀ = I.augmented := by
    have h' := h.first
    subst i
    rfl
  have ha' := (ha.good _ h₀).toCode
  rw [hfirst] at ha'
  have hf : I.Seen (System.total hh) (fails B.iter h (tuples M.carrier X m) A ∅) L t := by
    have hf' : fails B.iter h (tuples M.carrier X m) A ∅ =
        opposite ((orders B.iter h).poset ∅ h₀) (tuples M.carrier X m)
          ((orders B.iter h).layer (tuples M.carrier X m) A ∅) :=
      fails_eq _ _ h₀
    rw [hf', hfirst, I.seen_opposite hl hs hc ht ht' ha', I.seen_generic hh hg (trans ht ht') ha']
    exact hn
  obtain ⟨q, hq, hf⟩ := hf
  obtain ⟨p, hp, heq, hm, -, hp'⟩ := B.follow I hi (failures B.iter h ht ha.mem) hc ht ht' hs
    (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty (hl.subset hq) hf
    (propagate B hc ha ht')
  have hw := (I.happens_rho B.iter hi hl hh ht').mp hv
  have hE := Code.union hd he
  refine I.witness_excludes B.iter hi hl hs.fn hE hw
    ⟨p, hp, heq.symm ▸ hq, hm, (B.iter.supported_iff hp (hs.tail I.mem B.iter.mem hi)
      hc (trans ht ht') (opposite_code _ ht hE.mem)).mpr ?_⟩
  intro P hP hpP
  exact (B.iter.seen_opposite hP (hs.tail I.mem B.iter.mem hi) hc ht ht' hE).mpr
    (excludes hc he ha hu hsup hs ht' hP (hp' _ hP hpP))

end TopologyByExample.Forcing.CaptureBorel
