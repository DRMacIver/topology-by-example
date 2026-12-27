/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.OstaszewskiFull.Late
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.TreePoset.Model

/-!
# Posets with countable traces keep catching sequences

Let `r` be a relation between `ω₁` and a countable set `I` whose rows catch a family `E` of subsets
of `I`. We show that this remains true after forcing with a ccc poset which has countable traces.
Let `Y` be a name for an unbounded set and let `K` be a countable elementary submodel. By the
countable chain condition the conditions in `K` decide, for each `i ∈ I`, whether `i` belongs to a
row with index in `Y`. Uncountably many ordinals are forced into `Y` by conditions with the same
trace on `K`, and the rows of these ordinals cover some `e ∈ E`. Then each of these conditions
forces that `e` is covered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit SubOstaszewski

/-- In a countable elementary submodel each condition of a set `D` in the submodel is compatible
with a condition of `D` in the submodel, if the poset is ccc. -/
theorem exists_compat_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hccc : HasCCC V Q) {θ K D d : ZFSet.{u}} (hK : Model V θ K) (hP : Q.P ∈ K) (hle : Q.le ∈ K)
    (hA : antichainsIn V Q ∈ K) (hD : D ∈ K) (hDP : D ⊆ Q.P) (hd : d ∈ D) :
    ∃ a ∈ D, a ∈ K ∧ Q.Compat d a := by
  obtain ⟨A, hAK, hAa, hAD, hAm⟩ := hK.witness hA
    (P := fun A ↦ (∀ a ∈ A, a ∈ D) ∧ ∀ d ∈ D, ∃ a ∈ A, ∃ w ∈ Q.P, ZFSet.pair w d ∈ Q.le ∧
      ZFSet.pair w a ∈ Q.le)
    (R := fun ρ ↦ (∀ a ∈ ρ 0, a ∈ ρ 1) ∧ ∀ d ∈ ρ 1, ∃ a ∈ ρ 0, ∃ w ∈ ρ 2, ZFSet.pair w d ∈ ρ 3 ∧
      ZFSet.pair w a ∈ ρ 3)
    ((PureDelta0.ball 0 (.mem 0 2)).and (.ball 1 (.bex 1 (.bex 4 ((PureDelta0.pair_mem 0 2 6).and
      (.pair_mem 0 1 6)))))) [D, Q.P, Q.le] (by simp [hD, hP, hle]) (fun _ _ ↦ Iff.rfl) (by
        obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset Q (hK.trans hD) hDP
        exact ⟨A, hA, fun _ h ↦ hAD h, hAm⟩)
  obtain ⟨hAV, hAa⟩ := (mem_antichainsIn Q).mp hAa
  obtain ⟨a, ha, w, hw, h1, h2⟩ := hAm d hd
  exact ⟨a, hAD a ha, hK.countable_subset hAK (hccc A hAV hAa) ha, w, hw, h1, h2⟩

section Table

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The condition `q` puts the index of a row containing `i` into the set given by the
table `T`. -/
private def Puts (W r T i q : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ W, ZFSet.pair q ξ ∈ T ∧ ZFSet.pair ξ i ∈ r

private theorem puts_def (W r T i q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Puts (ρ W) (ρ r) (ρ T) (ρ i) (ρ q)) :=
  PureDelta0.bex W ((PureDelta0.pair_mem (q + 1) 0 (T + 1)).and
    (PureDelta0.pair_mem 0 (i + 1) (r + 1)))

/-- Densely many conditions force that the set is bounded or that a member of `E` is covered. -/
private theorem exists_covers_or_bounds (Q : ForcingPoset N) (hccc : HasCCC N Q)
    (htr : HasCountableTraces N Q) {I r E T : ZFSet.{u}} (hI : I ∈ N) (hIc : IsCountableIn N I)
    (hr : r ∈ N) (hE : ∀ e ∈ E, e ⊆ I) (hT : IsFamily Q (aleph1In N) T)
    (h : Catches (aleph1In N) r E N) {η : ZFSet.{u}} (hη : η ∈ Q.P) :
    ∃ p ∈ Q.P, Q.Le p η ∧ ((∃ e ∈ E, ∀ i ∈ e, ∀ q ∈ Q.P, Q.Le q p → ∃ s ∈ Q.P, Q.Le s q ∧
      Puts (aleph1In N) r T i s) ∨ ∃ γ ∈ aleph1In N, ∀ q ∈ Q.P, Q.Le q p → ∀ ξ ∈ aleph1In N,
        ZFSet.pair q ξ ∈ T → γ ∉ ξ) := by
  have hW := aleph1In_mem (M := N)
  have hQ := Q.P_mem
  have hle := Q.le_mem
  have hTN := hT.mem
  have hηN := trans hQ hη
  obtain ⟨θ, K, hK, hKl⟩ := PartitionForcing.exists_model (V := N)
    (xs := [Q.P, Q.le, antichainsIn N Q, I, r, T]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hQ, hle, antichainsIn_mem Q, hI, hr, hTN⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hKl
  obtain ⟨hQK, hleK, hAK, hIK, hrK, hTK⟩ := hKl
  have hWK := hK.aleph1 hQK
  have hKN := hK.elem.1
  let C := ZFSet.sep (· ∈ K) Q.P
  have hC : C ∈ N := sep_mem_of_definable (by zfdef) hQ
  obtain ⟨L, hL, hLQ, hLc, hLt⟩ := htr C hC ZFSet.sep_subset
    (isCountableIn_of_subset hC hKN (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hK.elem.2.1)
  let A := ZFSet.sep (fun ξ ↦ ∃ z ∈ Q.P, ZFSet.pair z η ∈ Q.le ∧ ZFSet.pair z ξ ∈ T) (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) hW
  by_cases hu : ∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ
  swap
  · push Not at hu
    obtain ⟨γ, hγ, hb⟩ := hu
    exact ⟨η, hη, Q.le_refl η hη, .inr ⟨γ, hγ, fun q hq hqη ξ hξ hqξ ↦
      hb ξ (ZFSet.mem_sep.mpr ⟨hξ, q, hq, hqη, hqξ⟩)⟩⟩
  -- one trace is enough
  have hRd : Definable2 N (fun n ξ ↦ ∃ z ∈ Q.P, (∀ k ∈ C, (∃ w ∈ Q.P, ZFSet.pair w k ∈ Q.le ∧
      ZFSet.pair w z ∈ Q.le) ↔ ∃ w ∈ Q.P, ZFSet.pair w k ∈ Q.le ∧ ZFSet.pair w n ∈ Q.le) ∧
        ZFSet.pair z η ∈ Q.le ∧ ZFSet.pair z ξ ∈ T) := by
    generalize C = C at hC
    zfdef
  obtain ⟨n, hn, hnu⟩ := exists_unbounded_piece hL hLc hA hRd hu ZFSet.sep_subset fun ξ hξ ↦ by
    obtain ⟨-, z, hz, h1, h2⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨n, hn, h⟩ := hLt z hz
    exact ⟨n, hn, z, hz, h, h1, h2⟩
  have hnN := trans hL hn
  obtain ⟨ξ₀, hξ₀, -⟩ := hu ∅ (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))
  obtain ⟨-, -, ⟨p, hp, hpn, hpη, -⟩, -⟩ := hnu ξ₀ (ZFSet.mem_sep.mp hξ₀).1
  obtain ⟨e, he, hcov⟩ := h _ (sep_mem_of_definable (.of_iff (hRd.spec hnN) fun _ _ ↦ Iff.rfl) hA)
    (fun _ h ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).1) fun β hβ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hnu β hβ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩
  refine ⟨p, hp, hpη, .inl ⟨e, he, fun i hi q hq hqp ↦ ?_⟩⟩
  have hiK := hK.countable_subset hIK hIc (hE e he hi)
  -- the conditions which decide whether `i` is covered
  let D := ZFSet.sep (fun q ↦ Puts (aleph1In N) r T i q ∨
    ∀ s ∈ Q.P, ZFSet.pair s q ∈ Q.le → ¬ Puts (aleph1In N) r T i s) Q.P
  have hD : D ∈ K := hK.sep hQK ((puts_def 1 2 3 4 0).or (.ball 5 ((PureDelta0.pair_mem 0 1 7).imp
    (puts_def 2 3 4 5 0).not))) [aleph1In N, r, T, i, Q.P, Q.le]
      (by simp [hWK, hrK, hTK, hiK, hQK, hleK]) fun _ _ ↦ Iff.rfl
  obtain ⟨d, hd, hdq⟩ : ∃ d ∈ D, Q.Le d q := by
    by_cases h : ∃ s ∈ Q.P, Q.Le s q ∧ Puts (aleph1In N) r T i s
    · obtain ⟨s, hs, hsq, h⟩ := h
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl h⟩, hsq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr fun s hs hsq h' ↦ h ⟨s, hs, hsq, h'⟩⟩, Q.le_refl q hq⟩
  obtain ⟨k, hk, hkK, w, hw, hwd, hwk⟩ :=
    exists_compat_mem_model hccc hK hQK hleK hAK hD ZFSet.sep_subset hd
  obtain ⟨hkQ, hk⟩ := ZFSet.mem_sep.mp hk
  have hkC : k ∈ C := ZFSet.mem_sep.mpr ⟨hkQ, hkK⟩
  rcases hk with ⟨ξ, hξ, h1, h2⟩ | hno
  · exact ⟨w, hw, hwd.trans hdq, ξ, hξ, hT.down h1 hwk, h2⟩
  · obtain ⟨ξ, hξ, hri⟩ := hcov i hi
    obtain ⟨hξA, z, hz, hzn, -, hzT⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨s, hs, hsk, hsz⟩ := (hzn k hkC).mpr
      ((hpn k hkC).mp ⟨w, hw, hwk, hwd.trans (hdq.trans hqp)⟩)
    exact (hno s hs hsk ⟨ξ, (ZFSet.mem_sep.mp hξA).1, hT.down hzT hsz, hri⟩).elim

end Table

/-- **Catching is kept.** A ccc poset with countable traces keeps every family which is caught by
the rows of `r`. -/
theorem catches_extend_of_traces {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hccc : HasCCC N.carrier Q) (htr : HasCountableTraces N.carrier Q) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) {I r E : ZFSet.{u}} (hI : I ∈ N.carrier) (hIc : IsCountableIn N.carrier I)
    (hr : r ∈ N.carrier) (hE : E ∈ N.carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (h : Catches (aleph1In N.carrier) r E N.carrier) :
    Catches (aleph1In N.carrier) r E (N.extend Q hH).carrier := by
  intro Y hY hYW hu
  have hW := aleph1In_mem (M := N.carrier)
  obtain ⟨T, hT, hTY⟩ := exists_isFamily hW hH hY hYW
  have hP := Q.P_mem
  have hTN := hT.mem
  have hle := Q.le_mem
  have hd : Definable2 N.carrier (Q.Le) := by
    unfold ForcingPoset.Le
    zfdef
  obtain ⟨p, hp, h', -⟩ := hH.meets_definable_denseBelow hH.one_mem
    (Q := fun p ↦ (∃ e ∈ E, ∀ i ∈ e, ∀ q ∈ Q.P, Q.Le q p → ∃ s ∈ Q.P, Q.Le s q ∧
      Puts (aleph1In N.carrier) r T i s) ∨ ∃ γ ∈ aleph1In N.carrier, ∀ q ∈ Q.P, Q.Le q p →
        ∀ ξ ∈ aleph1In N.carrier, ZFSet.pair q ξ ∈ T → γ ∉ ξ)
    (by unfold Puts; zfdef [hd]) fun η hη _ ↦
      exists_covers_or_bounds Q hccc htr hI hIc hr hEI hT h hη
  rcases h' with ⟨e, he, hcov⟩ | ⟨γ, hγ, hb⟩
  · refine ⟨e, he, fun i hi ↦ ?_⟩
    have hiN := trans (trans hE he) hi
    obtain ⟨s, hs, ⟨ξ, hξ, h1, h2⟩, -⟩ := hH.meets_definable_denseBelow hp
      (Q := fun s ↦ Puts (aleph1In N.carrier) r T i s) (by unfold Puts; zfdef)
        fun q hq hqp ↦ hcov i hi q hq hqp
    exact ⟨ξ, (hTY ξ).mpr ⟨s, hs, h1⟩, h2⟩
  · obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
    obtain ⟨q, hq, hqξ⟩ := (hTY ξ).mp hξ
    obtain ⟨s, hs, hsp, hsq⟩ := hH.directed hp hq
    exact (hb s (hH.subset hs) hsp ξ (hYW hξ) (hT.down hqξ hsq) hγξ).elim

assert_standard_axioms catches_extend_of_traces

end TopologyByExample.Forcing
