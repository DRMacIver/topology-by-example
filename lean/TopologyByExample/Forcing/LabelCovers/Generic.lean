/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Decisions

/-!
# Obtaining active labels from combinatorial witnesses

A strengthening witnessing the criterion can be found in the generic filter by density. For
an approximation, apply genericity again for each of the finite agreement tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {G : Set ZFSet.{u}}
  {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {S : ZFSet.{u} → ZFSet.{u} → Prop} {B H n J f : ZFSet.{u}}

theorem def_compat (P : ForcingPoset V) : Definable2 V P.Compat :=
  (P.delta0_compat 0 1).toDefinable

/-- An active term with countably many active approximations in the prescribed order. -/
theorem Decisions.hit (h : Decisions P G J f A) (hG : IsGeneric P G)
    (hB : B ∈ V) (hH : H ∈ V) (hn : n ∈ ZFSet.omega) (hs : J ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V J) (hff : ZFSet.IsFunc J (funsIn V n B) f)
    (hS : Definable2 V S) (hh : Hits P B H S) :
    ∃ i ∈ J, ∃ ξ ∈ aleph1In V,
      ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ ξ) →
        ∃ j ∈ J, j ∈ ξ ∧ S i j ∧ Agree H n D (apply f i) (apply f j) := by
  have hP := P.P_mem
  have hle := definable_le P
  have ha := def_agree hH (trans omega_mem hn)
  have hA := h.definable
  have hc := def_compat P
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  let Q (r : ZFSet.{u}) : Prop := ∃ I ∈ V, ∃ b ∈ V, ∃ p ∈ V,
    (∀ i ∈ I, A i (apply b i) (apply p i)) ∧
    ∃ i ∈ I, P.Le r (apply p i) ∧ ∃ ξ ∈ aleph1In V,
      ∀ t ∈ P.P, P.Le t r → ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ ξ) →
        ∃ j ∈ I, j ∈ ξ ∧ S i j ∧ Agree H n D (apply b i) (apply b j) ∧ P.Compat t (apply p j)
  have hQ : Definable1 V Q := by zfdef [hA, hle, hS, ha, hc]
  obtain ⟨r, hr, I, hI, b, hb, p, hp, hap, i, hi, hrp, ξ, hξ, hw⟩ :=
    hG.meets_of_refinements hQ fun q hq ↦ by
      obtain ⟨I, hI, his, hiu, b, hb, hbf, -, p, hp, hpf, hbp⟩ :=
        h.select hG (funsIn_mem (trans omega_mem hn) hB) hs hu hff
          (L := fun _ _ ↦ True) (by zfdef) (fun _ _ ↦ trivial) hq
      obtain ⟨i, hi, r, hr, hri, hw⟩ := hh n hn I hI his hiu b hb hbf p hp hpf
      exact ⟨r, hr, hri.trans (hbp i hi).1, I, hI, b, hb, p, hp,
        fun j hj ↦ (hbp j hj).2, i, hi, hri, hw⟩
  obtain ⟨hij, hie⟩ := h.active _ _ _ (hG.upward hr hrp.mem_right hrp) (hap i hi)
  refine ⟨i, hij, ξ, hξ, fun D hD hd ↦ ?_⟩
  have hiV := trans hI hi
  have hξV := trans (aleph1In_mem (M := V)) hξ
  have hDV := trans hfin hD
  let K (s : ZFSet.{u}) : Prop := ∃ j ∈ I, j ∈ ξ ∧ S i j ∧
    Agree H n D (apply b i) (apply b j) ∧ P.Le s (apply p j)
  have hK : Definable1 V K := by zfdef [hS, ha, hle]
  obtain ⟨s, hs, ⟨j, hj, hjξ, hij, hm, hsj⟩, -⟩ := hG.meets_definable_denseBelow hr hK
    fun t ht htr ↦ by
      obtain ⟨j, hj, hjξ, hij, hm, s, hs, hst, hsj⟩ := hw t ht htr D hD hd
      exact ⟨s, hs, hst, j, hj, hjξ, hij, hm, hsj⟩
  obtain ⟨hjJ, hje⟩ := h.active _ _ _ (hG.upward hs hsj.mem_right hsj) (hap j hj)
  rw [hie, hje] at hm
  exact ⟨j, hjJ, hjξ, hij, hm⟩

/-- A finite joint witness gives a finite cover by actual earlier labels. -/
theorem Decisions.cover (h : Decisions P G J f A) (hG : IsGeneric P G)
    (hB : B ∈ V) (hH : H ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hff : ZFSet.IsFunc J B f) (hh : ∀ i ∈ J, apply f i ⊆ apply H i)
    (hk : Keeps P B H) : HasCover V J f := by
  have hle := definable_le P
  have hA := h.definable
  have hc := def_covers (V := V)
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  let Q (r : ZFSet.{u}) : Prop := ∃ I ∈ V, ∃ b ∈ V, ∃ p ∈ V,
    (∀ i ∈ I, A i (apply b i) (apply p i)) ∧
    ∃ i ∈ I, ∃ F ∈ finSubsetsIn V (aleph1In V), F ⊆ I ∩ i ∧ Covers b F (apply b i) ∧
      P.Le r (apply p i) ∧ ∀ j ∈ F, P.Le r (apply p j)
  have hQ : Definable1 V Q := by zfdef [hA, hc, hle]
  obtain ⟨r, hr, I, -, b, -, p, -, hap, i, hi, F, hF, hfi, hcov, hrp, hw⟩ :=
    hG.meets_of_refinements hQ fun q hq ↦ by
      obtain ⟨I, hI, his, hiu, b, hb, hbf, hbh, p, hp, hpf, hbp⟩ :=
        h.select hG hB hs hu hff (L := fun i a ↦ a ⊆ apply H i) (by zfdef) hh hq
      obtain ⟨i, hi, F, hF, hfi, hc, r, hr, hri, hrf⟩ :=
        hk.cover I hI his hiu b hb hbf hbh p hp hpf
      exact ⟨r, hr, hri.trans (hbp i hi).1, I, hI, b, hb, p, hp,
        fun j hj ↦ (hbp j hj).2, i, hi, F, hF, hfi, hc, hri, hrf⟩
  obtain ⟨hij, hie⟩ := h.active _ _ _ (hG.upward hr hrp.mem_right hrp) (hap i hi)
  have he (j) (hj : j ∈ F) := h.active _ _ _
    (hG.upward hr (hw j hj).mem_right (hw j hj)) (hap j (ZFSet.mem_inter.mp (hfi hj)).1)
  refine ⟨i, hij, F, hF, fun j hj ↦ ZFSet.mem_inter.mpr
    ⟨(he j hj).1, (ZFSet.mem_inter.mp (hfi hj)).2⟩, fun x hx ↦ ?_⟩
  rw [hie] at hcov
  obtain ⟨j, hj, hxb⟩ := hcov x hx
  rw [(he j hj).2] at hxb
  exact ⟨j, hj, hxb⟩

end TopologyByExample.Forcing.LabelCovers
