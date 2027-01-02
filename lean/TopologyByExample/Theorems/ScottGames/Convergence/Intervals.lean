/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Pair

/-!
# Diagonal selection fails along the double arrow

Rows approach single diagonal points from the left. A convergent
transversal would produce intervals with point-finite interiors.
A dense set of right endpoints repeated infinitely often prevents this.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence.Split

open ScottSequences.Split Topology.WithUpper DoubleArrow WAnchors.Add

attribute [local instance] complete

/-- Interior points of the ordinary interval. -/
abbrev J := Ioo (0 : unitInterval) 1

/-- Choose the right endpoints, making every tail dense. -/
theorem endpoints : ∃ r : ℕ → J, ∀ U : Set unitInterval, IsOpen U → U.Nonempty →
    ∀ N : ℕ, ∃ n ≥ N, (r n).val ∈ U := by
  have : Nonempty J := (nonempty_Ioo.mpr zero_lt_one).to_subtype
  have hd : DenseRange (Subtype.val : J → unitInterval) := by
    rw [denseRange_subtypeVal]
    change Dense (Ioo (0 : unitInterval) 1)
    rw [dense_iff_closure_eq, closure_Ioo zero_ne_one]
    exact eq_univ_of_forall fun _ ↦ ⟨unitInterval.nonneg', unitInterval.le_one'⟩
  have he := hd.comp (denseRange_denseSeq J) continuous_subtypeVal
  refine ⟨fun n ↦ denseSeq J (Nat.unpair n).1, fun U ho hu N ↦ ?_⟩
  obtain ⟨_, h, i, rfl⟩ := dense_iff_inter_open.mp he U ho hu
  exact ⟨Nat.pair i N, Nat.right_le_pair _ _, by simpa using h⟩

theorem recurrent {r : ℕ → J} (hd : ∀ U : Set unitInterval, IsOpen U → U.Nonempty →
    ∀ N : ℕ, ∃ n ≥ N, (r n).val ∈ U) {l : ℕ → unitInterval}
    (hl : ∀ n, l n < (r n).val) :
    ∃ t : J, ∀ N : ℕ, ∃ n ≥ N, t.val ∈ Ioo (l n) (r n).val := by
  let W N := ⋃ n ≥ N, Ioo (l n) (r n).val
  have ho N : IsOpen (W N) := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo
  have he N : Dense (W N) := by
    refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
    obtain ⟨n, hn, hr⟩ := hd U hu hne N
    have hc : (r n).val ∈ closure (Ioo (l n) (r n).val) := by
      rw [closure_Ioo (hl n).ne]
      exact ⟨(hl n).le, le_rfl⟩
    obtain ⟨z, hz, h⟩ := mem_closure_iff.mp hc _ hu hr
    exact ⟨z, hz, mem_iUnion₂.mpr ⟨n, hn, h⟩⟩
  obtain ⟨t, ht, h⟩ := dense_iff_inter_open.mp (dense_iInter_of_isOpen ho he)
    _ isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  refine ⟨⟨t, ht⟩, fun N ↦ ?_⟩
  obtain ⟨n, hn, hnl⟩ := mem_iUnion₂.mp (mem_iInter.mp h N)
  exact ⟨n, hn, hnl⟩

/-- A row approaching the lower copy of its right endpoint. -/
def row (r : J) : Set Space :=
  {p | ∃ a : DoubleArrow, a.proj < r.val ∧ incl K (pt a (lower r.val r.property.1)) = p}

theorem closure_row (r : J) : root ∈ closure (row r) := by
  let b := lower r.val r.property.1
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  have hb : pt b b ∈ incl K ⁻¹' U := ho.2 _ hu (mem_range_self b)
  obtain ⟨V, W, hv, _, h, hw, hs⟩ := isOpen_prod_iff.mp ho.1 _ _ hb
  have he : ∃ a : DoubleArrow, a.proj < r.val ∧ toUpper a ∈ V := by
    rcases (IsUpper.isTopologicalSpace_basis V).mp hv with rfl | ⟨c, rfl⟩
    · exact ⟨upper 0 zero_lt_one, by simpa using r.property.1, mem_univ _⟩
    have hc : ofUpper c < b := lt_of_not_ge (show ¬b ≤ ofUpper c from h)
    have hlt : (ofUpper c).proj < r.val := by
      unfold b at hc
      generalize ofUpper c = d at hc ⊢
      induction d using DoubleArrow.induction with
      | lower t ht => exact lower_lt_lower.mp hc
      | upper t ht => exact upper_lt_lower.mp hc
    obtain ⟨z, hz, he⟩ := exists_between hlt
    refine ⟨lower z (unitInterval.nonneg'.trans_lt hz), he, fun hle ↦ ?_⟩
    exact hz.not_ge (monotone_proj
      (show lower z (unitInterval.nonneg'.trans_lt hz) ≤ ofUpper c from hle))
  obtain ⟨a, ha, he⟩ := he
  exact ⟨_, hs (show pt a b ∈ V ×ˢ W from ⟨he, hw⟩), a, ha, rfl⟩

/-- A single jump gives a neighbourhood of the whole diagonal. -/
def test (t : J) : Set Pair :=
  Prod.fst ⁻¹' Ioi (toUpper (lower t.val t.property.1)) ∪
  Prod.snd ⁻¹' Ioi (toUpper (OrderDual.toDual (upper t.val t.property.2)))

theorem test_open (t : J) : IsOpen (test t) :=
  (isOpen_Ioi.preimage continuous_fst).union (isOpen_Ioi.preimage continuous_snd)

theorem test_contains (t : J) : K ⊆ test t := by
  rintro _ ⟨a, rfl⟩
  change lower t.val t.property.1 < a ∨ a < upper t.val t.property.2
  exact or_iff_not_imp_left.mpr fun h ↦ (le_of_not_gt h).trans_lt lower_covBy_upper.lt

theorem excludes {t r : J} {a : DoubleArrow} (ha : a.proj < t.val) (hr : t.val < r.val) :
    pt a (lower r.val r.property.1) ∉ test t := by
  rintro (h | h)
  · exact ha.not_ge (monotone_proj (show lower t.val t.property.1 < a from h).le)
  exact hr.not_ge (monotone_proj
    (show lower r.val r.property.1 < upper t.val t.property.2 from h).le)

/-- The obstruction is at a single point of the extension. -/
theorem no_transversal : ∃ A : ℕ → Set Space, (∀ n, root ∈ closure (A n)) ∧
    ¬∃ u : ℕ → Space, (∀ n, u n ∈ A n) ∧ Tendsto u atTop (𝓝 root) := by
  obtain ⟨r, hd⟩ := endpoints
  refine ⟨fun n ↦ row (r n), fun _ ↦ closure_row _, ?_⟩
  rintro ⟨u, hu, ht⟩
  choose a ha he using hu
  obtain ⟨t, h⟩ := recurrent hd (l := fun i ↦ (a i).proj) ha
  have ho : IsOpen (insert root (incl K '' test t)) := open_one (test_open t) (test_contains t)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht.eventually (ho.mem_nhds (mem_insert _ _)))
  obtain ⟨n, hN, hl, hr⟩ := h N
  have hx := hn n hN
  rw [← he n] at hx
  apply excludes (t := t) (r := r n) (a := a n) hl hr
  simpa [incl, root, apex] using hx

theorem not_strict : ¬StrictlyFrechetUrysohn Space := by
  obtain ⟨A, h, he⟩ := no_transversal
  exact fun hs ↦ he (hs A root h)

end TopologyByExample.ScottGame.Convergence.Split
