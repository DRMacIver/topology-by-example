/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Trim

/-!
# A criterion for keeping weighted hits

A downward closed table gives a name for a family of masses. For each tolerance, it suffices to
settle the tables that name unbounded families under all conditions. The supports and the heavy
sets of a given mass are unchanged when the first uncountable ordinal is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
    {T Y x n p q D : ZFSet.{u}} {Q : ForcingPoset V} {k : ℕ}

section Transfer

variable (h1 : aleph1In N = aleph1In V)
include h1

theorem masses_congr : masses N = masses V :=
  ZFSet.ext fun _ ↦ by rw [mem_masses, mem_masses, h1]

theorem wNear_congr : WNear N k T x n Y ↔ WNear V k T x n Y := by
  unfold WNear
  rw [finSets_congr h1]

theorem wUnbdd_congr : WUnbdd N T Y ↔ WUnbdd V T Y := by
  unfold WUnbdd
  simp only [codes_congr h1, miss_congr h1]

theorem wHasLimits_congr : WHasLimits N k T Y ↔ WHasLimits V k T Y := by
  unfold WHasLimits
  simp only [h1, wNear_congr h1]

end Transfer

/-- A table forces an unbounded family below `p`. -/
@[expose] def WLateFam (T : ZFSet.{u}) (Q : ForcingPoset V) (D p : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, Q.Le r p → ∀ c ∈ codes V, ∃ s ∈ Q.P, Q.Le s r ∧
    ∃ F ∈ masses V, Miss V T c (support F) ∧ ZFSet.pair s F ∈ D

theorem WLateFam.mono (h : WLateFam T Q D p) (hq : Q.Le q p) : WLateFam T Q D q :=
  fun r hr hrq ↦ h r hr (hrq.trans hq)

/-- Below `p` the points beyond `β` are limits at precision `k`. -/
@[expose] def WSettledFam (k : ℕ) (T : ZFSet.{u}) (Q : ForcingPoset V)
    (D p β : ZFSet.{u}) : Prop :=
  ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ Q.P, Q.Le r p →
    ∃ s ∈ Q.P, Q.Le s r ∧ ∃ F ∈ masses V, WNear V k T a n F ∧ ZFSet.pair s F ∈ D

theorem exists_wSettledFam_of_late (hD : IsFamily Q (masses V) D) (hp : p ∈ Q.P)
    (hl : WLateFam T Q D p) (h : ∀ D, IsFamily Q (masses V) D → (∀ q ∈ Q.P, WLateFam T Q D q) →
      ∃ q, Q.Le q p ∧ ∃ β ∈ aleph1In V, WSettledFam k T Q D q β) :
    ∃ q, Q.Le q p ∧ ∃ β ∈ aleph1In V, WSettledFam k T Q D q β := by
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hDV := hD.mem
  have hpV := trans hP hp
  let D' := ZFSet.pairSep (fun s F ↦ ZFSet.pair s F ∈ D ∨ ∀ r ∈ Q.P,
    ZFSet.pair r s ∈ Q.le → ¬ ZFSet.pair r p ∈ Q.le) Q.P (masses V)
  have hD' : IsFamily Q (masses V) D' := by
    refine ⟨pairSep_mem (by zfdef) hP masses_mem, fun z hz ↦ ?_, fun {s t F} hs hts ↦ ?_⟩
    · obtain ⟨s, hs, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩
    · obtain ⟨-, hF, h⟩ := pair_mem_pairSep.mp hs
      exact pair_mem_pairSep.mpr ⟨hts.mem_left, hF, h.imp (hD.down · hts)
        fun h r hr hrt ↦ h r hr (ForcingPoset.Le.trans (poset := Q) hrt hts)⟩
  obtain ⟨q, hqp, β, hβ, hq⟩ := h D' hD' fun _ _ r hr _ c hc ↦ by
    by_cases hrp : ∃ s ∈ Q.P, ZFSet.pair s r ∈ Q.le ∧ ZFSet.pair s p ∈ Q.le
    · obtain ⟨s, hs, hsr, hsp⟩ := hrp
      obtain ⟨t, ht, hts, F, hF, hcF, htF⟩ := hl s hs hsp c hc
      exact ⟨t, ht, hts.trans hsr, F, hF, hcF, pair_mem_pairSep.mpr ⟨ht, hF, .inl htF⟩⟩
    · push Not at hrp
      obtain ⟨-, -, -, F, hF, hcF, -⟩ := hl p hp (.refl hp) c hc
      exact ⟨r, hr, .refl hr, F, hF, hcF, pair_mem_pairSep.mpr ⟨hr, hF, .inr hrp⟩⟩
  refine ⟨q, hqp, β, hβ, fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨s, hs, hsr, F, hF, haF, hsF⟩ := hq a ha hβa n hn r hr hrq
  exact ⟨s, hs, hsr, F, hF, haF, (pair_mem_pairSep.mp hsF).2.2.resolve_right fun h ↦
    h s hs (Q.le_refl s hs) (hsr.trans (hrq.trans hqp))⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- If the table gives an unbounded family, some condition of the filter forces this. -/
theorem exists_wLateFam (hT : T ∈ M.carrier) (hD : IsFamily P (masses M.carrier) D)
    (hG : IsGeneric P G) (h : ∀ c ∈ codes M.carrier, ∃ p ∈ G, ∃ F ∈ masses M.carrier,
      Miss M.carrier T c (support F) ∧ ZFSet.pair p F ∈ D) : ∃ p ∈ G, WLateFam T P D p := by
  have hC := codes_mem (N := M.carrier)
  have hA := masses_mem (V := M.carrier)
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  have hm := definable_miss_support hT
  obtain ⟨p, hp, h' | h', -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ (∃ c ∈ codes M.carrier, ∀ s ∈ P.P, P.Le s p → ∀ F ∈ masses M.carrier,
      Miss M.carrier T c (support F) → ZFSet.pair s F ∉ D) ∨ WLateFam T P D p)
    (by unfold WLateFam; zfdef [hle, hm]) fun q hq _ ↦ by
      by_cases hl : WLateFam T P D q
      · exact ⟨q, hq, .refl hq, .inr hl⟩
      · unfold WLateFam at hl
        push Not at hl
        obtain ⟨r, hr, hrq, c, hc, h⟩ := hl
        exact ⟨r, hr, hrq, .inl ⟨c, hc, h⟩⟩
  · obtain ⟨c, hc, h'⟩ := h'
    obtain ⟨r, hr, F, hF, hcF, hrF⟩ := h c hc
    obtain ⟨s, hs, hsp, hsr⟩ := hG.directed hp hr
    exact (h' s (hG.subset hs) hsp F hF hcF (hD.down hrF hsr)).elim
  · exact ⟨p, hp, h'⟩

/-- It suffices to settle each table at every precision. -/
theorem isWeightedIn_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ k : ℕ, ∀ D, IsFamily P (masses M.carrier) D → ∀ p ∈ P.P, WLateFam T P D p →
      ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, WSettledFam k T P D q β) :
    IsWeightedIn (M.extend P hG).carrier T := by
  intro k Y hY hYs hu
  rw [masses_congr h1] at hYs
  rw [wUnbdd_congr h1] at hu
  rw [wHasLimits_congr h1]
  have hA := masses_mem (V := M.carrier)
  obtain ⟨D, hD, hDY⟩ := exists_isFamily hA hG hY hYs
  obtain ⟨p, hp, hl⟩ := exists_wLateFam hT hD hG fun c hc ↦ by
    obtain ⟨F, hF, hcF⟩ := hu c hc
    obtain ⟨p, hp, h⟩ := (hDY F).mp hF
    exact ⟨p, hp, F, hYs hF, hcF, h⟩
  have h2 := aleph1In_mem (M := M.carrier)
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  have hnb := definable_wNear hT k
  obtain ⟨q, hq, ⟨β, hβ, hs⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ β ∈ aleph1In M.carrier, WSettledFam k T P D q β)
    (by unfold WSettledFam; zfdef [hle, hnb]) fun r hr hrp ↦ by
      obtain ⟨q, hq, β, hβ, h⟩ := h k D hD r hr (hl.mono hrp)
      exact ⟨q, hq.mem_left, hq, β, hβ, h⟩
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  have haM := trans h2 ha
  have hnM : n ∈ M.carrier := trans omega_mem hn
  obtain ⟨s, hs, ⟨F, -, hF, hsF⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ ∃ F ∈ masses M.carrier, WNear M.carrier k T a n F ∧ ZFSet.pair s F ∈ D)
    (by zfdef [hnb]) fun r hr hrq ↦ hs a ha hβa n hn r hr hrq
  exact ⟨F, (hDY F).mpr ⟨s, hs, hsF⟩, hF⟩

/-- One may assume that the family is unbounded below all conditions. -/
theorem isWeightedIn_extend_of_late (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ k : ℕ, ∀ D, IsFamily P (masses M.carrier) D → (∀ q ∈ P.P, WLateFam T P D q) →
      ∀ p ∈ P.P, ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, WSettledFam k T P D q β) :
    IsWeightedIn (M.extend P hG).carrier T :=
  isWeightedIn_extend hG h1 hT fun k _ hD p hp hl ↦
    exists_wSettledFam_of_late hD hp hl fun D hD hl ↦ h k D hD hl p hp

end TopologyByExample.Forcing.SubOstaszewski.Weighted
