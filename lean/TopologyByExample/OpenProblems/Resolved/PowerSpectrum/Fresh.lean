/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Hull

/-!
# Limits at unused labels

An ultrafilter outside a hull's label set cannot give a nonconstant limit in
that hull. Otherwise the simultaneous linear tests allow us to add an
equation declaring a fixed nonzero discrepancy at the new limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Submodule

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

variable {B I : Type}

namespace Labels

variable (P : Labels I) (D : Set I)

/-- A sequence that is never almost constant can serve as a single new
equation at an unused label. -/
theorem avoids_insert {E : Set (I × (ℕ → Cube B))} (hE : P.Valid D E)
    {i : I} (hi : i ∉ D) {u : ℕ → Cube B}
    (hu : ∀ v, ¬∀ᶠ n in (P.p i : Filter ℕ), u n = v) :
    Avoids P (insert (i, u) E) := by
  intro j t ht y hy
  refine Ultrafilter.eventually_not.mpr fun he ↦ ?_
  by_cases hj : j = i
  · subst j
    have hsub : {s | (i, s) ∈ insert (i, u) E} ⊆ {u} := by
      rintro s (h | h)
      · exact congrArg Prod.snd h
      · exact (hi (hE.2 _ h).1).elim
    obtain ⟨c, rfl⟩ := mem_span_singleton.mp (span_mono hsub ht)
    obtain ⟨n, hn⟩ := he.exists
    by_cases hc : c = 0
    · exact hy (by simpa [hc] using hn.symm)
    apply hu (u n)
    exact he.mono fun m hm ↦ smul_right_injective _ hc (hm.trans hn.symm)
  · have hnull : Null (P.p j) t := by
      refine null_span ?_ ht
      rintro s (h | h)
      · exact (hj (congrArg Prod.fst h)).elim
      · exact (hE.2 _ h).2
    apply hy
    funext a
    obtain ⟨n, hn, h0⟩ := (he.and (hnull a)).exists
    exact (congrFun hn.symm a).trans h0

/-- When the label is unused, a limit inside the hull is attained almost
everywhere along the ultrafilter. -/
theorem fresh {i : I} (hi : i ∉ D) {s : ℕ → Cube B}
    (hs : ∀ n, s n ∈ P.hull D B) (hx : ulim (P.p i) s ∈ P.hull D B) :
    ∀ᶠ n in (P.p i : Filter ℕ), s n = ulim (P.p i) s := by
  obtain ⟨E, hE, h⟩ := P.collect D hs
  obtain ⟨F, hF, hf⟩ := hx
  by_contra hne
  let x := ulim (P.p i) s
  let u n := s n - x + 1
  have hu : ∀ v, ¬∀ᶠ n in (P.p i : Filter ℕ), u n = v := by
    intro v hv
    obtain ⟨n, hn⟩ := hv.exists
    have he : ∀ᶠ m in (P.p i : Filter ℕ), s m = s n :=
      hv.mono fun m hm ↦ sub_left_inj.mp (add_right_cancel (hm.trans hn.symm))
    exact hne (by rwa [ulim_of_eq he])
  have hEF : P.Valid D (E ∪ F) :=
    ⟨hE.1.union hF.1, fun z hz ↦ hz.elim (hE.2 z) (hF.2 z)⟩
  obtain ⟨θ, hθ, he⟩ := solve (hEF.1.insert _) (P.avoids_insert D hEF hi hu)
    (one_ne_zero : (1 : Cube B) ≠ 0)
  obtain ⟨n, hn, heq⟩ := ((he (i, u) (mem_insert _ _)).and
    (ulim_coord (P.p i) s (fun b ↦ θ (ev b)))).exists
  have es := h θ (fun z hz ↦ he z (mem_insert_of_mem _ (.inl hz))) n
  have ex := hf θ fun z hz ↦ he z (mem_insert_of_mem _ (.inr hz))
  change θ (s n - ulim (P.p i) s + 1) = 0 at hn
  rw [map_add, map_sub, es.trans (heq.trans ex.symm), sub_self, zero_add] at hn
  exact hθ hn

end Labels

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
