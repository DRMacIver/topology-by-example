/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.AlignLimit.Result
public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Successor
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Conclusion
public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Last
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Advance

/-!
# The second uncountable chain condition for the mixed iteration

Alignment at each proper common cut is enough. At the last cut
an antichain is pulled back to conditions in boundedly many
coordinates at a time. Isomorphic models then supply a pair of
compatible members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignLimit

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing CaptureAlignment CaptureFlow

variable {Λ : Layout M} {κ : ZFSet.{u}}

variable {s₀ : Setup Λ X}

/-- The limit step in the alignment induction. -/
theorem law_limit (hu : s₀.Common i) (hl : Limit i) (ht : Λ.Transfer X hu.mem)
    (hb : Λ.Bounded X hu.mem) (ih : ∀ j ∈ i, ∀ hj : s₀.Common j, Law s₀ hj.mem) :
    Law s₀ hu.mem := by
  apply law_of_lt
  intro G hg a ha hai
  let σ := ZFSet.sUnion (s₀.K ∩ i)
  have ho := Λ.ord.mem hu.mem
  have hσo : σ.IsOrdinal := isOrdinal_sUnion fun _ hj ↦ ho.mem (ZFSet.mem_inter.mp hj).2
  have hsi : σ ⊆ i := by
    intro j hj
    obtain ⟨k, hk, he⟩ := ZFSet.mem_sUnion.mp hj
    exact ho.mem_trans he (ZFSet.mem_inter.mp hk).2
  have hσ := hσo.mem_of_subset_of_mem Λ.ord hsi hu.mem
  have hk := s₀.pair.iso.model₁
  have hc : s₀.K ∩ i ⊆ σ := by
    intro j hj
    obtain ⟨hj, hji⟩ := ZFSet.mem_inter.mp hj
    have h' := elemSubmodel_insert_mem hk.mem hk.regular hk.omega hk.elem.2.2 hj hj
    exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_inter.mpr ⟨h', hl.succ ho hji⟩, ZFSet.mem_insert j j⟩
  obtain ⟨η, hη, h0, hco⟩ := model_ladder hk hu.left ho hl ha.left hai
  obtain ⟨hv, hv', hs, Z, hz, hz', he⟩ := duties hu hg hl hb hσ hsi hc rfl
  have hZ : (Λ.order hg).P ∩ Λ.view hg s₀.K ∈ Z :=
    (he _).mpr ⟨_, (s₀.current hg hu).points, fun _ h ↦ h, fun _ h ↦ ⟨_, h, .refl h⟩, rfl⟩
  obtain ⟨D, hd, hm, hm'⟩ := enumerate hz hz' hZ
  let s : Site s₀ := ⟨i, hu, hl, G, hg, σ, hσ, hsi, hc, hv, η, hη, hco, hv', hs,
    D, hd, fun z ↦ Iff.trans ⟨by rintro ⟨n, rfl⟩; exact hm n, hm' z⟩ (he _), ht, ih⟩
  subst a
  exact s.extend

/-- Alignment at every common cut of the chosen models. -/
theorem law (h : Λ.Guided X)
    (hp : ∀ i, ∀ hi : i ∈ Λ.δ, i ∈ aleph2In M.carrier → Λ.Preserved hi)
    (hu : s₀.Common i) : Law s₀ hu.mem := by
  induction i using ZFSet.inductionOn with
  | h i ih =>
    rcases CaptureStages.split (Λ.ord.mem hu.mem) with rfl | ⟨j, rfl, -⟩ | hl
    · exact law_zero _ hu.mem
    · have hj := prev hu
      have hf := hp j hj.mem hj.lt
      exact law_succ hu hj (h.transfer_next hu.mem hf) (h.marked hf)
        (fun _ hg ↦ hf.quiet hg) (ih _ (ZFSet.mem_insert j j) hj)
    have ht := h.transfer_at hu.mem fun j hj ↦ hp j _ (isOrdinal_aleph2In.mem_trans hj hu.lt)
    exact law_limit hu hl ht (h.toContext.bounded h.unions hu.mem) ih

/-- The vertical orders at all cuts up to and including the second uncountable
ordinal have the second uncountable chain condition. -/
theorem chain_at (h : Λ.Guided X) (hc : CHIn M.carrier) (hκ : aleph2In M.carrier ∈ Λ.δ)
    (hd : Small Λ)
    (hp : ∀ i, ∀ hi : i ∈ Λ.δ, i ∈ aleph2In M.carrier → Λ.Preserved hi)
    {ha : a ∈ Λ.δ} (hs : a ⊆ aleph2In M.carrier) (hg : IsGeneric (Λ.hor ha) G) :
    HasKappaCC (Λ.world hg).carrier (Λ.order hg) (aleph2In M.carrier) :=
  CapturePairing.chain_at h.toContext hc hκ hd h.unions
    (CaptureAlignment.compatible fun _ _ _ hu ↦ law h hp hu) hs hg

end TopologyByExample.Forcing.CaptureAlignLimit
