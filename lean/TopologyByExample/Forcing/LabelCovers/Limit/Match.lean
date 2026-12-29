/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Limit.Available
import TopologyByExample.Forcing.HechlerIteration.Cond

/-!
# Amalgamating a matching term at the limit

Attach the tail at the chosen index to its strengthened prefix. For a
further extension, exclude the finitely many indices whose tails meet
its support. A remaining match has a compatible restriction and a disjoint
tail, hence is compatible at the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Limit

open TransitiveModel

variable {M : CTM.{u}} {T : Book M} {α β J I L p H n f : ZFSet.{u}}
  {hβ : T.Index β} {K : Set ZFSet.{u}} {hK : IsGeneric (T.poset hβ) K}
  {S : ZFSet.{u} → ZFSet.{u} → Prop}

theorem Active.hit (h : Active T hβ p I L K hK) (hα : T.Index α) (hb : β ∈ α)
    (hd : Separate I p β) (hS : Definable2 M.carrier S) (hI : I ∈ M.carrier)
    (hij : I ⊆ J) (hj : J ⊆ aleph1In M.carrier)
    (hp : p ∈ M.carrier) (hpf : ZFSet.IsFunc J (T.poset hα).P p)
    (hH : H ∈ M.carrier) (hn : n ∈ ZFSet.omega) (hf : f ∈ M.carrier)
    (hs : Many (M.extend _ hK).carrier S H n L f) : Hit (T.poset hα) S H n J f p := by
  obtain ⟨i, hi, ξ, hξ, q, hq, hqi, hh⟩ := h.available hS hI hp hH hn hf hs
  have hpi := apply_mem_codomain hpf (hij hi)
  have hsub := T.subset_of_mem hα hb
  obtain ⟨hr, hrβ, _, hri⟩ := fsIter_compat_of_le_restrict (M := M.carrier) (book := T.f)
    hα hβ hsub hpi hq hqi
  refine ⟨i, hij hi, _, hr, hri, ξ, hξ, fun t ht htr D hD hu ↦ ?_⟩
  have hle := fsIter_le_restrict (M := M.carrier) (book := T.f) hα hβ hsub htr
  rw [hrβ] at hle
  obtain ⟨F, hF, he⟩ := hd.conflicts hα (fun _ h ↦ hj (hij h)) ht
  obtain ⟨j, hj', hjξ, hs', hn', ha, r, hr', hrt, hrj⟩ :=
    hh _ (Book.restrict_mem_domain hα hβ hsub ht) hle D hD hu F hF
  exact ⟨j, hij hj', hjξ, hs', ha, FSCond.compat_of_restrict
    (hb := T.mem) (hbf := T.func) (hα := hα) hsub hβ ht
    (apply_mem_codomain hpf (hij hj')) (he j hj' hn') hr' hrt hrj⟩

end TopologyByExample.Forcing.LabelCovers.Limit
