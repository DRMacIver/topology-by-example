/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Defeat

/-!
# Unpredictability in the variable ladder extension

Use a strip beyond the supports of both inputs. Each proposed
predictor and each closure function admit a dense family of failure
certificates below a condition of the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open CoherentNormality

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a E Q X Y A r f b c : ZFSet.{u}}
variable {G : Set ZFSet.{u}} {h : Run M D B}

theorem bits (h : Run M D B) (hG : IsGeneric h.order G) (ha : a ∈ aleph2In M.carrier) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ aleph1In M.carrier ∧ Bits (M := M) G a A := by
  obtain ⟨g, hg, _, he⟩ := h.valid.values h.book.mem aleph2In_mem hG ha
  have hw : aleph1In M.carrier ∈ (M.extend _ hG).carrier :=
    subset_genericExtension _ hG.one_mem (aleph1In_mem (M := M.carrier))
  have ho := zfNat_mem (M := (M.extend _ hG).carrier) 1
  let A := ZFSet.sep (fun e ↦ apply g e = zfNat 1) (aleph1In M.carrier)
  have hm : A ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hw
  refine ⟨A, hm, ZFSet.sep_subset, fun t ht e he' v hv ↦ ?_⟩
  unfold A
  rw [ZFSet.mem_sep, and_iff_right he', he _ ht _ _ hv]

theorem fails (hG : IsGeneric h.order G) (hs : IsStationaryIn (M.extend _ hG).carrier X)
    (hx : Reading h G a (aleph1In M.carrier) X E)
    (hq : Reading h G a (indices (aleph1In M.carrier)) Y Q)
    (hb : Bits (M := M) G a A) (hr : r ∈ (M.extend _ hG).carrier)
    (hrr : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) r)
    (hf : f ∈ (M.extend _ hG).carrier)
    (hff : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f) :
    FailsBelow (aleph1In M.carrier) ZFSet.omega X Y A r f := by
  have hw := aleph1In_mem (M := M.carrier)
  have hi := hasInjectionIn_refl hw
  obtain ⟨b, R, hR, u, hu, hru⟩ := h.values hG hw hi hw hi hr hrr
  obtain ⟨c, H, hH, v, hv, hhv⟩ := h.values hG hw hi hw hi hf hff
  obtain ⟨t, ht, he⟩ := hG.meets_of_refinements
    (fault_def h.order.P_mem hw (trans aleph2In_mem hx.index) hx.mem hq.mem hR.mem hH.mem)
    fun w hw ↦ by
      obtain ⟨q, hq', huq, hvq⟩ := h.combine hG hu hv
      obtain ⟨p, hp, hqp, hwp⟩ := h.combine hG hq' hw
      obtain ⟨t, ht, hpt, he⟩ := fault hG hs hx hq hR.mem hH.mem hp
        (hru.mono fun _ hx ↦ hqp (huq hx)) (hhv.mono fun _ hx ↦ hqp (hvq hx))
      exact ⟨t, ht, h.le.mpr ⟨ht, hG.subset hw, fun _ hx ↦ hpt (hwp hx)⟩, he⟩
  exact he.fails hG ht hx hq hR hH hrr hff hb

theorem unpredictable (h : Run M D B) (hG : IsGeneric h.order G) :
    UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  intro X hx hxs hst Y hy
  have hs := stationary hxs hst
  rw [h.aleph1 hG]
  have hw := aleph1In_mem (M := M.carrier)
  have hi := hasInjectionIn_refl hw
  have hu := smallIn_of_isCountableIn (omega_mem (M := M.carrier)) isCountableIn_omega
  obtain ⟨b, E, he⟩ := h.reading hG hw hi hx
  obtain ⟨c, Q, hq⟩ := h.reading hG (prod_mem (prod_mem hw omega_mem) (prod_mem hw hw))
    (smallIn_prod (prod_mem hw omega_mem) (prod_mem hw hw)
      (smallIn_prod hw omega_mem hi hu) (smallIn_prod hw hw hi hi)) hy
  have hb := he.index
  have hc := hq.index
  have ha : ∃ a ∈ aleph2In M.carrier, b ⊆ a ∧ c ⊆ a := by
    rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hc)
        with hlt | rfl | hgt
    · exact ⟨c, hc, (isOrdinal_aleph2In.mem hc).subset_of_mem hlt, fun _ hm ↦ hm⟩
    · exact ⟨b, hb, fun _ hm ↦ hm, fun _ hm ↦ hm⟩
    · exact ⟨b, hb, fun _ hm ↦ hm, (isOrdinal_aleph2In.mem hb).subset_of_mem hgt⟩
  obtain ⟨a, ha, hba, hca⟩ := ha
  obtain ⟨A, hA, hsub, hbits⟩ := h.bits hG ha
  exact ⟨A, hA, hsub, fun _ hr hrr _ hf hff ↦
    fails hG hs (he.larger ha hba) (hq.larger ha hca) hbits hr hrr hf hff⟩

end Run

end TopologyByExample.Forcing.VariableLadders
