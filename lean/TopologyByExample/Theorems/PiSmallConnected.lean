/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.SmallCardinalities

/-!
# Small cardinalities and biconnectedness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.SmallCardinalities

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem bound {n : ℕ} (h : ¬ (n : Cardinal) ≤ #X) : Finite X ∧ Nat.card X < n := by
  have hf : Finite X := mk_lt_aleph0_iff.mp ((lt_of_not_ge h).trans natCast_lt_aleph0)
  let := Fintype.ofFinite X
  exact ⟨hf, by simpa [Cardinal.mk_fintype, Nat.card_eq_fintype_card] using lt_of_not_ge h⟩

/-- A connected space with at most three points is biconnected. -/
theorem biconnected [PreconnectedSpace X] (h : ¬ 4 ≤ #X) : BiconnectedSpace X := by
  obtain ⟨hf, hc⟩ := bound (n := 4) (X := X) (by simpa using h)
  exact DispersionExamples.biconnected_of_card_le_three (by omega)

/-- Any point of a connected space with at most two points is a dispersion point. -/
theorem dispersion [PreconnectedSpace X] (h : ¬ 3 ≤ #X) (hne : ¬ IsEmpty X) :
    HasDispersionPoint X := by
  have := not_isEmpty_iff.mp hne
  obtain ⟨hf, hc⟩ := bound (n := 3) (X := X) (by simpa using h)
  exact DispersionExamples.dispersion_of_card_le_two (by omega)

/-- Biconnected spaces of cardinality at least four are Kolmogorov. -/
theorem kolmogorov [BiconnectedSpace X] (h : 4 ≤ #X) : T0Space X := by
  apply BiconnectedSpace.t0Space_of_four
  intro a b c
  by_contra! hn
  let f : Fin 3 → X := ![a,b,c]
  have hs : Function.Surjective f := by
    intro d
    by_cases ha : d = a
    · exact ⟨0, ha.symm⟩
    by_cases hb : d = b
    · exact ⟨1, hb.symm⟩
    exact ⟨2, (hn d ha hb).symm⟩
  have hl := lift_mk_le_lift_mk_of_surjective hs
  have he : #X ≤ 3 := by simpa using hl
  exact (by norm_num : ¬ (4 : Cardinal) ≤ 3) (h.trans he)

/-- A biconnected Alexandrov space with four or more points has a dispersion point. -/
theorem alexandrov_dispersion [BiconnectedSpace X] [AlexandrovDiscrete X] (h : 4 ≤ #X) :
    HasDispersionPoint X := by
  by_contra hn
  have ht : ¬ T1Space X := by
    intro ht
    have : DiscreteTopology X := by infer_instance
    exact not_subsingleton (three_of_four h) subsingleton_of_preconnected_totallyDisconnected
  have := finite_of_not_t1_biconnected_not_dispersion ht hn
  have hc := card_eq_three_of_not_t1_biconnected_not_dispersion ht hn
  let := Fintype.ofFinite X
  rw [Cardinal.mk_fintype, ← Nat.card_eq_fintype_card, hc] at h
  norm_num at h

private theorem closed_connected [UltraconnectedSpace X] {s : Set X} (hs : IsClosed s) :
    IsPreconnected s := by
  rintro U V hu hv hc ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
  rcases hc (hxz.mem_closed hs hx) with h | h
  · exact ⟨y, hy, hyz.mem_open hu h, hyv⟩
  · exact ⟨x, hx, hxu, hxz.mem_open hv h⟩

/-- A biconnected space which is both hyperconnected and ultraconnected has at most three points. -/
theorem extremes [PreirreducibleSpace X] [UltraconnectedSpace X] (h : 4 ≤ #X) :
    ¬ BiconnectedSpace X := by
  intro hb
  have : T0Space X := kolmogorov h
  let A := {x : X | IsOpen ({x} : Set X)}
  let B := {x : X | IsClosed ({x} : Set X)}
  have ha : A.Subsingleton := by
    intro x hx y hy
    exact (specializes_of_preirreducibleSpace_of_isOpen_singleton hx y).mem_open hy rfl
  have hc : B.Subsingleton := by
    intro x hx y hy
    obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
    exact (show z = x from hxz.mem_closed hx rfl).symm.trans (hyz.mem_closed hy rfl)
  have step {x y : X} (hx : x ∉ A ∪ B) (hy : y ∉ A ∪ B)
      {U : Set X} (ho : IsOpen U) (hu : x ∈ U) (hv : y ∉ U) : False := by
    have hp :=
      (PreirreducibleSpace.isPreirreducible_univ.open_subset ho (subset_univ _)).isPreconnected
    rcases hb.partition_subsingleton U Uᶜ hp (closed_connected ho.isClosed_compl)
        disjoint_compl_right (union_compl_self U) with hl | hr
    · exact hx (.inl (show IsOpen ({x} : Set X) from hl.eq_singleton_of_mem hu ▸ ho))
    · exact hy (.inr (show IsClosed ({y} : Set X) from
        hr.eq_singleton_of_mem hv ▸ ho.isClosed_compl))
  have hd : (A ∪ B)ᶜ.Subsingleton := by
    intro x hx y hy
    by_contra he
    obtain ⟨U, ho, hu⟩ := exists_isOpen_xor_mem he
    rcases hu with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · exact step hx hy ho h₁ h₂
    · exact step hy hx ho h₁ h₂
  have hl : #X ≤ 1 + 1 + 1 := by
    rw [← mk_univ, ← union_compl_self (A ∪ B)]
    exact (mk_union_le _ _).trans (add_le_add ((mk_union_le _ _).trans
      (add_le_add (mk_le_one_iff_set_subsingleton.mpr ha)
        (mk_le_one_iff_set_subsingleton.mpr hc))) (mk_le_one_iff_set_subsingleton.mpr hd))
  exact (by norm_num : ¬ (4 : Cardinal) ≤ 1 + 1 + 1) (h.trans hl)

end TopologyByExample.SmallCardinalities
