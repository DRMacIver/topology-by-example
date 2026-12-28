/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideCaught
public import TopologyByExample.Forcing.HechlerIteration.Cond
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Iterations of large posets that preserve catching with labels

Let the rows of a relation `r` on `ω₁ × I` catch a family `E` with labels. We show that this is
preserved by finite support ccc iterations of posets on a set `W ⊇ ω₁` in which each iterand

* has a clustered colouring, or
* is a padded order on `ω₁` with a linked colouring with labels, or
* is a padded ccc order on `ω₁` with countable traces.

The set `W` may have size larger than `ℵ₁`, and the continuum of the first model may be large.

* `FSFrame.IsTempered`: the condition on the stages.
* `FSFrame.catchesLabelled_extend`: the preservation theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration HechlerSouslin

/-- A preorder on `ω₁` with bounded antichains is ccc. -/
theorem BoundedPreorder.relCCC {N : Set ZFSet.{u}} [TransitiveModel N] {R : ZFSet.{u}}
    (h : BoundedPreorder N (aleph1In N) R) : FSFrame.RelCCC N (aleph1In N) R := by
  intro A hA hAW hAa
  obtain ⟨α, hα, hb⟩ := h.bounded A hA fun p hp ↦ ⟨hAW hp, hAa p hp⟩
  have hα' := isLimitOrdinal_aleph1In.2.2 α hα
  refine isCountableIn_of_subset hA (TransitiveModel.trans aleph1In_mem hα') (fun ξ hξ ↦ ?_)
    (isCountableIn_of_mem_aleph1In hα')
  rcases (isOrdinal_aleph1In.mem (hAW hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hα) with
    h1 | h1 | h1
  · exact ZFSet.mem_insert_of_mem _ h1
  · exact h1 ▸ ZFSet.mem_insert _ _
  · exact (hb ξ hξ h1).elim

namespace FSFrame

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- The iterand at each stage has a clustered colouring, or is a padded order on `ω₁` which has a
linked colouring with labels or is ccc with countable traces. -/
@[expose] def IsTempered (d : EscapeData.{u}) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), I.Good β (I.le book β) (apply book β) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      (∃ c ∈ (M.extend _ hK).carrier, Clustered (M.extend _ hK).carrier I.W
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) c) ∨
      ∃ S ∈ (M.extend _ hK).carrier, S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        I.eval (apply book β) (genericSet (I.before hb hbf hβ) K) =
          pad (aleph1In M.carrier) S I.W ∧
        ((∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier, Linked d S c e) ∨
          RelCCC (M.extend _ hK).carrier (aleph1In M.carrier) S ∧
            CountableTraces (aleph1In M.carrier) S)

variable {I hb hbf}

/-- A stage keeps the property. -/
private theorem catchesLabelled_succ_of_tempered {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F) {X r E : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier (ZFSet.prod X d.F))
    (hWI : aleph1In M.carrier ⊆ I.W) (hB : I.IsTempered hb hbf d) (hr : r ∈ M.carrier)
    (hE : E ∈ M.carrier) (hEX : ∀ e ∈ E, e ⊆ X)
    (hs : Spined M.carrier (aleph1In M.carrier) X r E) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hα : insert β β ∈ insert I.L I.L) (hccc : HasCCC M.carrier (I.before hb hbf hβ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hK).carrier) :
    CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  obtain ⟨hgood, hB⟩ := hB β hβ
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hF := apply_mem_codomain hbf hβ
  obtain ⟨R, hRe⟩ : ∃ R, R = I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β)) :=
    ⟨_, rfl⟩
  have hR : R ∈ (M.extend _ hK).carrier := hRe ▸
    I.eval_mem_ext hMK hF (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, htop, htr⟩ := (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ) hF).mp
    (I.good_preorder hgood) _ hK
  have hB := hB _ hK
  change ∀ ξ ∈ I.W, ZFSet.pair ξ ξ ∈ I.eval (apply book β)
    (genericSet (I.before hb hbf hβ) (I.res G β)) at hrefl
  change ∀ ξ ∈ I.W, ZFSet.pair ξ ∅ ∈ I.eval (apply book β)
    (genericSet (I.before hb hbf hβ) (I.res G β)) at htop
  change ∀ ξ η ζ, ZFSet.pair ξ η ∈ I.eval (apply book β) (genericSet (I.before hb hbf hβ)
    (I.res G β)) → ZFSet.pair η ζ ∈ I.eval (apply book β) (genericSet (I.before hb hbf hβ)
    (I.res G β)) → ZFSet.pair ξ ζ ∈ I.eval (apply book β) (genericSet (I.before hb hbf hβ)
    (I.res G β)) at htr
  rw [← hRe] at hrefl htop htr hB
  refine catchesLabelled_succ hd.Z hd.F hβ hα hgood hG hK (hMK hr) (hMK hE) hRe
    fun T hT hTd η hη ↦ ?_
  rcases hB with ⟨c, hc, hcol⟩ | ⟨S, hS, hSs, hRS, hcase⟩
  · exact hcol.exists_covers_or_bounds (hMK I.W_mem) h1.symm (hMK hd.Z) (hMK hr) hR hT hc hFb hFs
      hrefl htr hTd (hs.mono hMK) h hη
  · have hSm {a b : ZFSet.{u}} (ha : a ∈ aleph1In M.carrier) (hb : b ∈ aleph1In M.carrier) :
        ZFSet.pair a b ∈ R ↔ ZFSet.pair a b ∈ S := by
      rw [hRS, pair_mem_pad h0, ret_of_mem ha, ret_of_mem hb]
      exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hWI ha, hWI hb, h⟩⟩
    have hrefl' (ζ) (hζ : ζ ∈ aleph1In M.carrier) : ZFSet.pair ζ ζ ∈ S :=
      (hSm hζ hζ).mp (hrefl ζ (hWI hζ))
    rw [hRS] at hTd ⊢
    rcases hcase with ⟨c, hc, e, he, hL⟩ | ⟨hSc, hSt⟩
    · have := hL.covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hW.symm ▸ hWI) (hMK hj) hJ hS
        (hW.symm ▸ hSs) hT hc he (hW.symm ▸ hrefl') (hW.symm ▸ hTd) (hW.symm ▸ h) hη
      rwa [hW] at this
    · have := CountableTraces.covers_or_bounds (N := (M.extend _ hK).carrier) (r := r) (E := E)
        (h1.symm ▸ hWI) (hMK hd.Z) (hMK hd.F) (hMK hX) (hXc.in_larger_model hMK) (hMK hr) hEX hS
        (h1.symm ▸ hSs) (h1.symm ▸ hrefl')
        (h1.symm ▸ fun ζ hζ ↦ (hSm hζ h0).mp (htop ζ (hWI hζ)))
        (fun a b c hab hbc ↦ by
          obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hSs hab)
          have hc := (ZFSet.pair_mem_prod.mp (hSs hbc)).2
          exact (hSm ha hc).mp (htr _ _ _ ((hSm ha hb).mpr hab) ((hSm hb hc).mpr hbc)))
        (h1.symm ▸ hSc) (h1.symm ▸ hSt) hT (h1.symm ▸ hTd) (h1.symm ▸ h) hη
      rwa [h1] at this

/-- **Preservation of catching with labels.** If the rows of `r` catch a family `E` with spines in
the first model, with labels, then they do so in the extension by each stage of a ccc iteration with
tempered iterands. -/
theorem catchesLabelled_extend {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F) {X r E : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier (ZFSet.prod X d.F))
    (hWI : aleph1In M.carrier ⊆ I.W) (hB : I.IsTempered hb hbf d)
    (hccc : ∀ (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L),
      HasCCC M.carrier (I.poset book hb hbf α hα))
    (hr : r ∈ M.carrier) (hE : E ∈ M.carrier) (hEX : ∀ e ∈ E, e ⊆ X)
    (hs : Spined M.carrier (aleph1In M.carrier) X r E)
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E M.carrier) (α : ZFSet.{u}) :
    ∀ (hα : α ∈ insert I.L I.L) (G : Set ZFSet.{u})
      (hG : IsGeneric (I.poset book hb hbf α hα) G),
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier :=
  fun hα G hG ↦ catchesLabelled_extend_of_succ (ι := Unit) hccc hd.Z hd.F hX hXc (fun _ ↦ hr)
    (fun _ ↦ hE) (fun _ ↦ hEX) (fun _ ↦ h) (fun β hβ _ ih hα _ hG _ ↦
      have hK := I.iter_generic_restrict hb hbf hα (ZFSet.mem_insert_of_mem _ hβ)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
      catchesLabelled_succ_of_tempered hd hW hj hJ hFb hFs hX hXc hWI hB hr hE hEX hs hβ hα
        (hccc β _) hG hK (ih β (fun _ h ↦ h) _ _ hK ())) α hα G hG ()

end FSFrame

end TopologyByExample.Forcing
