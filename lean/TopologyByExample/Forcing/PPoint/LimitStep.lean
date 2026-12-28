/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitGeneric
public import TopologyByExample.Forcing.PPoint.LimitMixture
public import TopologyByExample.Forcing.PPoint.LimitSetup

/-!
# Advancing by one interval in the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w F F' q' : ZFSet.{u}}

namespace Setup

variable (H : Setup S hβ U D k₀ p B θ N w)

include H

/-- The available next state can be specified by a single internal relation. -/
theorem step (i : ℕ) (hq : IsNGenericIn M.carrier (P S (H.index i)) N q)
    (hf : F ∈ Pool S hβ) (hv : Valid (P S hβ) D B N p (stage w i) (zfNat i) q F) :
    ∃ q' ∈ (P S hβ).P, ∃ F' ∈ Pool S hβ, Advance S hβ D B N p w (zfNat i) q F q' F' := by
  have ht := M.model.trans
  have hqM := ht (P S (H.index i)).P_mem hq.1
  have hD := def_next (P S hβ) H.colour.table.mem (H.point.mem_model H.diagonal.mem)
    H.model.elem.1 (H.model.trans H.start) (csIter_mem_M S (H.index i))
    (csIter_mem_M S (H.index (i+1))) (ht TransitiveModel.omega_mem (zfNat_mem_omega (i+1)))
    hqM (ht (pool_mem S hβ) hf)
  obtain ⟨A, hA, ha, hd, hlow, f, hf, hF, hn⟩ :=
    labelled_antichain hD (P S hβ).P_mem hq.1 fun _ hx ↦
      H.colour.next_dense H.point H.proper H.earlier H.model H.closed H.diagonal
        (H.info i).1 (H.info i).2 (H.info (i+1)).1 (H.info (i+1)).2
        (H.base _) (zfNat_mem_omega i) hq hv hx
  obtain ⟨e, he, heq, hb⟩ := mix_masters (H.grow i) (H.sub (i+1)) H.proper H.model H.power
    H.carrier H.order (H.info i).1 (H.info (i+1)).1 hq (H.index (i+1))
    hA ha hd hlow hf hF (fun a h ↦ (hn a h).2.2.1) (fun a h ↦ (hn a h).2.1)
  obtain ⟨F', hf', hv', hprog⟩ := record_labels (H.grow i) (H.sub (i+1)) hq.1 he.1 heq
    hA ha hd hf hF hn hb
  have hep := ((prefix_iff (S := S) (hβ := hβ) (H.index (i+1)) (H.sub _)).mp he.1).1
  exact ⟨e, hep, F', hf', _, zfNat_mem_omega (i+1), rfl, _, (H.info i).2, H.entry i,
    _, (H.info (i+1)).2, H.entry (i+1), heq.symm, ⟨_, he⟩, hv', hprog⟩

theorem unpack (i : ℕ) (h : Advance S hβ D B N p w (zfNat i) q F q' F') :
    restrict q' (stage w i) = q ∧ IsNGenericIn M.carrier (P S (H.index (i+1))) N q' ∧
      Valid (P S hβ) D B N p (stage w (i+1)) (zfNat (i+1)) q' F' ∧
        Progress (P S hβ) (stage w i) (stage w (i+1)) q F q' F' := by
  obtain ⟨m, -, rfl, k, -, hk, l, -, hl, he, ⟨_hl, hg⟩, hv, hp⟩ := h
  have he₁ : stage w i = k := apply_eq_of_mem (isFunction_of_isFunc H.func) hk
  have he₂ : stage w (i+1) = l := apply_eq_of_mem (isFunction_of_isFunc H.func) hl
  subst k l
  exact ⟨he.symm, hg, hv, hp⟩

end Setup

end TopologyByExample.Forcing.PPointLimit
