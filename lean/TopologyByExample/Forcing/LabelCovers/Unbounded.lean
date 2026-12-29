/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.BlocksCover

/-!
# A term approximated by compatible tails

If every term failed, choose a strengthening and a tail witnessing each failure. Take the
closed sets of tuples approximated by the compatible parts of those tails. Their complements
provide an ω-cover, which gives a pair of compatible strengthenings contradicting the
failure at the earlier term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R B H J n p q f γ : ZFSet.{u}}

/-- The part of a tail with conditions compatible with `q`. -/
def compatibleTail (P : ForcingPoset V) (J p q γ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun j ↦ γ ∈ j ∧ P.Compat q (apply p j)) J

theorem compatibleTail_mem {P : ForcingPoset V} (hJ : J ∈ V) (hp : p ∈ V) (hq : q ∈ V)
    (hγ : γ ∈ V) : compatibleTail P J p q γ ∈ V := by
  have hd : Definable2 V P.Compat := (P.delta0_compat 0 1).toDefinable
  exact sep_mem_of_definable (by zfdef [hd]) hJ

/-- Some term is approximated by all later compatible lists, even after strengthening
its condition. -/
theorem Good.compatible_tails (h : Good V B H) (hR : R ∈ V) (ht : Blocks V R)
    (hn : n ∈ ZFSet.omega) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V J) (hf : f ∈ V) (hff : ∀ i ∈ J, apply f i ∈ funsIn V n B)
    (hp : p ∈ V) :
    ∃ i ∈ J, ∀ q ∈ (poset hR).P, (poset hR).Le q (apply p i) →
      ∀ γ ∈ aleph1In V, Approx V H n f (compatibleTail (poset hR) J p q γ) (apply f i) := by
  by_contra! hno
  have hd : Definable2 V (poset hR).Compat := ((poset hR).delta0_compat 0 1).toDefinable
  have hle := definable_le (poset hR)
  have hnV := trans (omega_mem (M := V)) hn
  have ha := def_approx h.marks hnV
  let U (i q γ : ZFSet.{u}) :=
    ¬ Approx V H n f (compatibleTail (poset hR) J p q γ) (apply f i)
  have hU : Definable3 V U := by unfold U compatibleTail; zfdef [ha, hd]
  obtain ⟨t, htV, htf, hti⟩ := exists_selector_of_definable hJ (poset hR).P_mem
    (P := fun i q ↦ (poset hR).Le q (apply p i) ∧ ∃ γ ∈ aleph1In V, U i q γ)
    (by zfdef [hle, hU]) hno
  obtain ⟨g, hg, hgf, hgi⟩ := exists_selector_of_definable hJ aleph1In_mem
    (P := fun i γ ↦ U i (apply t i) γ) (by zfdef [hU]) fun i hi ↦ (hti i hi).2
  obtain ⟨I, hIJ, r, k, he⟩ := exists_petals hJ hs hu htV htf (R := R)
    fun _ hi ↦ apply_mem_codomain htf hi
  let K (i b : ZFSet.{u}) :=
    Approx V H n f (compatibleTail (poset hR) J p (apply t i) (apply g i)) b
  have hK : Definable2 V K := by unfold K compatibleTail; zfdef [ha, hd]
  have hc (i) (hi : i ∈ I) : Closed V B H n (K i) :=
    closed_approx h.marks hnV hf (compatibleTail_mem hJ hp
      (apply_mem htV (trans he.mem hi)) (apply_mem hg (trans he.mem hi)))
  obtain ⟨L, hL, hLI, hlu, hw⟩ := h.together hn he.mem he.sub he.cofinal hf
    (fun i hi ↦ hff i (hIJ hi)) hK hc fun i hi ↦ hgi i (hIJ hi)
  obtain ⟨i, hi, j, hj, hlt, hnot, hc⟩ :=
    he.compat_cover hR ht hg (fun _ hi ↦ apply_mem_codomain hgf (hIJ hi))
      (U := fun i j ↦ ¬ K i (apply f j)) (by zfdef [hK]) hL hLI hlu hw
  have hcom : (poset hR).Compat (apply t i) (apply p j) := by
    obtain ⟨u, hu, hui, huj⟩ := hc
    exact ⟨u, hu, hui, huj.trans (hti j (hIJ hj)).1⟩
  exact hnot (Approx.of_mem (fun _ hy ↦ hs (ZFSet.mem_sep.mp hy).1)
    (ZFSet.mem_sep.mpr ⟨hIJ hj, hlt, hcom⟩))

end TopologyByExample.Forcing.LabelCovers
