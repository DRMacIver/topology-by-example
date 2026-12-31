/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Heavy

/-!
# Restrictions of masses

If a family can leave arbitrarily specified compact sets at a small cost, take all restrictions
whose discarded weight is at most that cost. The restrictions are strictly unbounded. Hits of
the restrictions give hits of the originals by allowing the same cost once more.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T F G E H c Y : ZFSet.{u}} {k : ℕ}

theorem count_pos (hF : F ∈ masses V) : 0 < count F :=
  (Set.ncard_pos (mem_masses.mp hF).2.1).mpr (mem_masses.mp hF).2.2

theorem count_cover {I J : ZFSet.{u}} (hi : {z | z ∈ I}.Finite) (hj : {z | z ∈ J}.Finite)
    (h : ∀ z ∈ F, z ∈ I ∨ z ∈ J) : count F ≤ count I + count J :=
  (Set.ncard_le_ncard (show {z | z ∈ F} ⊆ {z | z ∈ I} ∪ {z | z ∈ J} from h) (hi.union hj)).trans
    (Set.ncard_union_le _ _)

theorem portion_mem (hF : F ∈ masses V) {P : ZFSet.{u} → Prop}
    (h : ∃ z, z ∈ portion F P) : portion F P ∈ masses V := by
  obtain ⟨hs, hf, -⟩ := mem_masses.mp hF
  exact mem_masses.mpr ⟨fun _ hz ↦ hs (mem_portion.mp hz).1, finite_portion hf P, h⟩

theorem Heavy.restrict (h : Heavy (2 * k + 1) F E) (hF : F ∈ masses V) :
    portion F (· ∈ E) ∈ masses V := by
  refine portion_mem hF ?_
  by_contra! h'
  have he : portion F (· ∉ E) = F := ZFSet.ext fun z ↦ mem_portion.trans
    ⟨And.left, fun hz ↦ ⟨hz, fun hze ↦ h' z (mem_portion.mpr ⟨hz, hze⟩)⟩⟩
  have hm := h.2
  rw [he, Nat.add_mul, Nat.add_mul, Nat.mul_assoc] at hm
  have := count_pos hF
  omega

theorem Heavy.trans_restrict (h : Heavy (2 * k + 1) F E)
    (hi : Heavy (2 * k + 1) (portion F (· ∈ E)) H) : Heavy k F H := by
  have hs := count_mono (E := portion F (· ∈ E)) h.1 ZFSet.sep_subset
  have hb := count_cover (F := portion F (· ∉ H)) (finite_portion h.1 (· ∉ E))
    (finite_portion hi.1 (· ∉ H)) fun z hz ↦ by
      obtain ⟨hz, hH⟩ := mem_portion.mp hz
      by_cases he : fst z ∈ E
      · exact .inr (mem_portion.mpr ⟨mem_portion.mpr ⟨hz, he⟩, hH⟩)
      · exact .inl (mem_portion.mpr ⟨hz, he⟩)
  refine ⟨h.1, (Nat.mul_le_mul_left _ hb).trans ?_⟩
  have ha := h.2
  have hh := hi.2
  rw [show 2 * k + 1 + 1 = 2 * (k + 1) by omega, Nat.mul_assoc] at ha hh
  rw [Nat.mul_add]
  omega

/-- A fixed allowance on each compact test suffices for weighted hits. -/
theorem IsWeightedIn.hasLimits (hf : IsWeightedIn V T) (k : ℕ) (hY : Y ∈ V)
    (hYs : Y ⊆ masses V) (hu : ∀ c ∈ codes V, ∃ F ∈ Y, Light V (2 * (k + 1)) T c F) :
    WHasLimits V k T Y := by
  let Z := ZFSet.sep (fun G ↦ ∃ F ∈ Y, ∃ E ∈ finSets V, Heavy (2 * k + 1) F E ∧
    G = portion F (· ∈ E)) (masses V)
  have he := finSets_mem (N := V)
  have hp : Definable3 V fun G F E ↦ G = portion F (· ∈ E) :=
    DefinablePred.eq' (.var 0) (.sep (.var 1) (.mem' (defTerm_fst (.var 0)) (.var 3)))
  have hh := definable_heavy (V := V) (2 * k + 1)
  have hZ : Z ∈ V := sep_mem_of_definable (by zfdef [hp, hh]) masses_mem
  obtain ⟨β, hβ, hz⟩ := hf (2 * k + 1) Z hZ ZFSet.sep_subset fun c hc ↦ by
    obtain ⟨F, hF, hm⟩ := hu c hc
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by omega, light_iff (hYs hF) _] at hm
    obtain ⟨E, hE, hh, hmiss⟩ := hm
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hh.restrict (hYs hF), F, hF, E, hE, hh, rfl⟩, fun x hx ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    exact hmiss x (by simpa only [fst_pair] using (mem_portion.mp hb).2)
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨G, hG, E, hE, hh, hn⟩ := hz a ha hβa n hn
  obtain ⟨-, F, hF, H, -, hh', rfl⟩ := ZFSet.mem_sep.mp hG
  exact ⟨F, hF, E, hE, hh'.trans_restrict hh, hn⟩

end TopologyByExample.Forcing.SubOstaszewski.Weighted
