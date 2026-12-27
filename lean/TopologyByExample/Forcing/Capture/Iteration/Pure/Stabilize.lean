/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Column
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Composition
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Follow

/-!
# Propagating an event to a cut with a pure answer

Use the active support of a cover at the final cut. A countable list
of intermediate cuts covering this support suffices even when there
is no countable cofinal sequence in the final ordinal. Fusion along
this list yields a point where the propagated event holds together
with the pure projection of one member of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f δ t T U E x : ZFSet.{u}} {K : C.Iter f δ} {G : Set ZFSet.{u}}

/-- A uniformly definable event code at every proper cut. -/
structure CutEvents (K : C.Iter f δ) (T : ZFSet.{u}) where
  /-- Codes as a function of the cut. -/
  atCut : ZFSet.{u} → ZFSet.{u}
  /-- The codes belong to the model. -/
  mem : ∀ i ∈ M.carrier, atCut i ∈ M.carrier
  /-- The coding is first-order over the ground model. -/
  defn : Definable2 M.carrier fun A i ↦ A = atCut i
  /-- At actual cuts the codes are open. -/
  code : ∀ i, ∀ hi : i ∈ δ, Code (K.stage i hi).augmented T (atCut i)

namespace CutEvents

variable (R : CutEvents K T)

/-- An event forces the pure truth of the next event for each pair of cuts. -/
def Propagates (t : ZFSet.{u}) :=
  ∀ i, ∀ hi : i ∈ δ, ∀ j ∈ δ, i ⊆ j →
    ∀ G, IsGeneric (K.stage i hi).augmented G → Happens (R.atCut i) G t →
      Happens (C.rho f i j T (R.atCut j)) G t

theorem thread (H : Cuts M.carrier i δ x) :
    Thread K i x T (fun n ↦ R.atCut (apply x n)) := by
  have hx := H.mem
  refine ⟨H, fun _ hn ↦ R.mem _ (apply_mem hx hn), ?_, fun n hn ↦ R.code _ (H.inside n hn)⟩
  zfdef [R.defn, R.mem, apply_def (V := M.carrier), apply_internal (V := M.carrier)]

/-- At a limit, a propagated event meets one projected column of any final cover. -/
theorem stabilize (B : Mixing K) (hc : C.Sound f δ) (hl : ∀ j ∈ δ, insert j j ∈ δ)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hr : R.Propagates t)
    (hU : U ∈ M.carrier) (hE : Code K.augmented U E)
    (hcover : ∀ L, IsGeneric K.augmented L → ∃ u, Happens E L u)
    (hi : i ∈ δ) (hg : IsGeneric (K.stage i hi).augmented G) (he : Happens (R.atCut i) G t) :
    ∃ j, ∃ hj : j ∈ δ, i ⊆ j ∧ ∃ H, IsGeneric (K.stage j hj).augmented H ∧
      Happens (R.atCut j) H t ∧ ∃ u ∈ U, Happens (C.rho f j δ U E) H u := by
  let I := K.stage i hi
  have h := K.ord.isTransitive i hi
  obtain ⟨G, L, hG, hL, rfl⟩ := split_generic hg
  have hs := pattern_of_generic (C := C) hL
  obtain ⟨q, hq, h₀⟩ := (I.seen_generic hL hg (trans hT ht) (R.code _ hi)).mpr he
  obtain ⟨A, D⟩ := K.decision hE.presence.mem (empty_mem _)
  obtain ⟨X, hm, hX, hxc, hu⟩ := D.active_support (hs.tail I.mem K.mem h) hc
  obtain ⟨x, H, hx⟩ := exists_cuts K.mem K.ord hl hi hm hX hxc
  have hstart : I.Supported (System.total hL) (R.atCut (apply x ∅)) q t := by
    rw [H.first]
    exact h₀
  have hm' := sdiff_mem hm I.mem
  have hsub := interval_sub (fun _ h ↦ h : i ⊆ i) hX
  have hcnt := isCountableIn_of_subset hm' hm (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) hxc
  obtain ⟨p, hp, -, hm, hd, ha⟩ := B.follow_events I h (R.thread H) hc hT ht hs
    hm' hsub hcnt (hG.subset hq) hstart (fun _ hn ↦ hr _ (H.inside _ hn) _
      (H.inside _ (next_nat hn)) (H.step _ hn))
  obtain ⟨F, hF, hpf⟩ := exists_generic M K.poset hp
  obtain ⟨n, hn, u, hU', hw⟩ := H.witness_column I K h hc D hE hcover hs hu hx hm hd hF hpf
  have hj := H.inside _ hn
  let J := K.stage _ hj
  have hjδ := K.ord.isTransitive _ hj
  have hjG := K.project_generic J hjδ hF
  have hsj := hs.tail I.mem J.mem (H.lower hn)
  have hw' := (J.seen_rho K hjδ hjG hsj (hc.cut hjδ) hU hU' hE.mem).mpr hw
  obtain ⟨N, hN, hn₁, hn₂⟩ := (ha _ hF hpf n hn).together hw' hjG hsj.fn
    (R.code _ hj).mem (J.rho_code K hU hE.mem).mem (trans hT ht) (trans hU hU')
  exact ⟨_, hj, H.lower hn, _, hN, hn₁, _, hU', hn₂⟩

end CutEvents

end TopologyByExample.Forcing.CaptureIteration.Plan
