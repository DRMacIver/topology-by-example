/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Regular

/-!
# Coding a coordinate of a continuous map on a subgroup

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups

variable {X : Type} [TopologicalSpace X] {d : ℕ → Coordinate → X} {D : Set (Set X)}

/-- A code gives a set of seed indices for each basic open set. -/
abbrev Code (D : Set (Set X)) := D → Set ℕ

omit [TopologicalSpace X] in
theorem code_bound (h : D.Countable) : #(Code D) ≤ 𝔠 := by
  have : Countable D := h.to_subtype
  rw [Code, mk_arrow, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0]
  exact (power_le_power_left (aleph0_lt_continuum.ne_bot) mk_le_aleph0).trans_eq
    continuum_power_aleph0

variable [Zero X]

open Classical in
/-- A value satisfying all the closed constraints, when one exists. -/
@[expose] def select (A : Set (Set X)) : X :=
  if h : ∃ y, ∀ u ∈ A, y ∈ closure u then h.choose else 0

/-- Total extension rule. Outside the domain the particular choice is immaterial. -/
@[expose] def decode (d : ℕ → Coordinate → X) (c : Code D) (x : Coordinate → X) : X :=
  select {U | ∃ b : D, b.val = U ∧ x ∈ hull d (c b)}

theorem decode_support (h : D.Countable) (hd : DenseRange d) (c : Code D) :
    ∃ J : Set Coordinate, J.Countable ∧ ∀ x y, EqOn x y J → decode d c x = decode d c y := by
  have : Countable D := h.to_subtype
  choose J hJ he using fun b : D ↦ hull_support hd (c b)
  refine ⟨_, countable_iUnion hJ, fun x y hxy ↦ congrArg select ?_⟩
  ext U
  simp only [mem_ofPred_eq]
  exact exists_congr fun b ↦ and_congr_right fun _ ↦
    he b x y (hxy.mono (subset_iUnion J b))

/-- A code for a continuous map to the factor space. -/
theorem encode [T3Space X] (hD : IsTopologicalBasis D) (hd : DenseRange d)
    {G : Set (Coordinate → X)} (he : ∀ n, d n ∈ G) {g : G → X} (hg : Continuous g) :
    ∃ c : Code D, ∀ x : G, decode d c x.val = g x := by
  let e (n) : G := ⟨d n, he n⟩
  let c (b : D) := {n | g (e n) ∈ b.val}
  refine ⟨c, fun x ↦ ?_⟩
  have h (b : D) := hull_image hd (e := e) (fun _ ↦ rfl) hg (hD.isOpen b.property) x
  let A := {U | ∃ b : D, b.val = U ∧ x.val ∈ hull d (c b)}
  have ha : ∃ y, ∀ u ∈ A, y ∈ closure u := by
    refine ⟨g x, ?_⟩
    rintro _ ⟨b,rfl,hb⟩
    exact (h b).2 hb
  change select A = g x
  rw [select, dite_eq_left ha]
  by_contra hn
  obtain ⟨u,hu,hx,hs⟩ := hD.exists_closure_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show g x ∈ {ha.choose}ᶜ from Ne.symm hn))
  exact hs (ha.choose_spec u ⟨⟨u,hu⟩,rfl,(h _).1 hx⟩) rfl

end TopologyByExample.BooleanLipham
