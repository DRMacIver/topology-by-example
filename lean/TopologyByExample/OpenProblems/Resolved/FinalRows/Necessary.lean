/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Tree
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Extend

/-!
# Algebraic restrictions imposed by countable compactness

Each infinite image of a countably compact group remains infinite on
every nonempty open set. Apply the tree construction to the factorial
powers simultaneously, then recursively select a free family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology Additive

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open MixedGroups Opit2Ch38To55

variable {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CountablyCompactSpace G]

theorem infinite_on_open {T : Type} [Group T] (f : G →* T)
    (h : (range f).Infinite) {U : Set G} (hu : IsOpen U) (hne : U.Nonempty) :
    (f '' U).Infinite := by
  let y := h.natEmbedding
  choose s hs using fun n ↦ (y n).property
  obtain ⟨x, -, hx⟩ := isClosed_univ.isCountablyCompact.seq_clusterPt s (by simp)
  obtain ⟨b, hb⟩ := hne
  let g (z : G) := b * (x⁻¹ * z)
  have hg : Continuous g := continuous_const.mul (continuous_const.mul continuous_id)
  have hm : g ⁻¹' U ∈ 𝓝 x := hg.continuousAt (hu.mem_nhds (by simpa [g] using hb))
  have hfre := mapClusterPt_iff_frequently.mp hx _ hm
  rw [← Nat.cofinite_eq_atTop, frequently_cofinite_iff_infinite] at hfre
  have hi : Injective (fun n ↦ f (g (s n))) := by
    intro i j he
    simp only [g, map_mul, mul_right_inj, hs] at he
    exact y.injective (Subtype.ext he)
  apply Set.Infinite.mono _ (hfre.image (f := fun n ↦ f (g (s n))) hi.injOn)
  rintro _ ⟨n, hn, he⟩
  exact ⟨g (s n), hn, he⟩

theorem branches_card : #(ℕ → Bool) = 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

variable [T2Space G]

theorem large [Infinite G] : 𝔠 ≤ #G := by
  have h : (range (MonoidHom.id G)).Infinite :=
    infinite_range_of_injective injective_id
  obtain ⟨g, hg⟩ := Tree.separated (fun _ : ℕ ↦ id : ℕ → G → G)
    (fun _ ↦ continuous_id) (fun _ _ ↦ infinite_on_open _ h)
  have hi : Injective g := by
    intro a b he
    by_contra hn
    obtain ⟨_, hh⟩ := (hg a b hn).exists
    exact hh he
  exact branches_card.ge.trans (mk_le_of_injective hi)

theorem cc_needed : SatisfiesCC G := by
  intro m n _ _
  let f := powMonoidHom (α := G) m
  let H := f.range ⊓ (powMonoidHom n).ker
  change (H : Set G).Finite ∨ 𝔠 ≤ #(H : Set G)
  rcases (H : Set G).finite_or_infinite with h | h
  · exact Or.inl h
  right
  let S := {x : G | (x ^ m) ^ n = 1}
  have hc : IsClosed S := isClosed_eq ((continuous_id.pow m).pow n) continuous_const
  have he : (H : Set G) = f '' S := by
    ext x
    constructor
    · rintro ⟨⟨y, rfl⟩, hy⟩
      exact ⟨y, hy, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨⟨y, rfl⟩, hy⟩
  have hh : IsCountablyCompact (H : Set G) := by
    rw [he]
    exact hc.isCountablyCompact.image (continuous_id.pow _)
  have : CountablyCompactSpace H := isCountablyCompact_iff_countablyCompactSpace.mp hh
  have : Infinite H := h.to_subtype
  exact large (G := H)

omit [TopologicalSpace G] [IsTopologicalGroup G] [CountablyCompactSpace G] [T2Space G] in
theorem pow_infinite (hu : ¬ ∃ n : ℕ, 0 < n ∧ ∀ x : G, x ^ n = 1)
    {m : ℕ} (hm : 0 < m) : (range (powMonoidHom (α := G) m)).Infinite := by
  intro hf
  let H := (powMonoidHom (α := G) m).range
  have : Finite H := hf.to_subtype
  refine hu ⟨m * Nat.card H, Nat.mul_pos hm Nat.card_pos, fun x ↦ ?_⟩
  rw [pow_mul]
  exact orderOf_dvd_iff_pow_eq_one.mp (H.orderOf_dvd_natCard ⟨x, rfl⟩)

theorem supply_from_unbounded (hu : ¬ ∃ n : ℕ, 0 < n ∧ ∀ x : G, x ^ n = 1) :
    Supply (Additive G) 𝔠 0 := by
  obtain ⟨g, hg⟩ := Tree.separated (fun n ↦ ⇑(powMonoidHom (α := G) (Nat.factorial n)))
    (fun n ↦ continuous_id.pow _)
    (fun n _ ↦ infinite_on_open _ (pow_infinite hu (Nat.factorial_pos n)))
  refine supply_of_family aleph0_lt_continuum branches_card.ge (by decide)
    (fun i ↦ ofMul (g i)) (fun _ ↦ zero_smul _ _) ?_
  intro q hq i j he
  by_contra hne
  change q • ofMul (g i) = q • ofMul (g j) at he
  have hp : 0 < q.natAbs := Int.natAbs_pos.mpr (by simpa using hq)
  obtain ⟨n, hn, hneq⟩ := ((eventually_ge_atTop q.natAbs).and (hg i j hne)).exists
  have heq : q.natAbs • ofMul (g i) = q.natAbs • ofMul (g j) := by
    rw [← natCast_zsmul, ← natCast_zsmul, Int.natCast_natAbs]
    rcases abs_choice q with h | h
    · rw [h]; exact he
    · rw [h, neg_smul, neg_smul, he]
  obtain ⟨k, hk⟩ := Nat.dvd_factorial hp hn
  apply hneq
  change g i ^ Nat.factorial n = g j ^ Nat.factorial n
  apply ofMul.injective
  rw [ofMul_pow, ofMul_pow, hk, mul_comm, mul_smul, mul_smul, heq]


theorem free_rank {G : Type} [CommGroup G] (h : Supply (Additive G) 𝔠 0) :
    HasFreeRankGeContinuum G := by
  let J := (Cardinal.ord 𝔠).ToType
  have hj : #J = 𝔠 := by simp [J]
  let P (i : J) (u : ∀ j, j < i → Additive G) (x : Additive G) :=
    ∀ q : ℤ, q • x ∈ before i u → q = 0
  have hstep (i : J) (u : ∀ j, j < i → Additive G) : ∃ x, P i u x := by
    obtain ⟨x, -, -, hx⟩ := h _ (small_before ((mk_Iio_lt i (by simp [J])).trans_eq hj) u)
    exact ⟨x, fun q hq ↦ by simpa using hx q hq⟩
  obtain ⟨f, hf⟩ := recursive_choice P fun i u _ ↦ hstep i u
  have hi : Independent f := by
    intro i q hq
    rw [hf i q hq, zero_smul]
  refine ⟨J, fun i ↦ (f i).toMul, hj, fun F c he i hif ↦ ?_⟩
  have hs : ∑ j ∈ F, c j • f j = 0 := by
    simpa [ofMul_prod, ofMul_zpow] using congrArg ofMul he
  exact hf i _ (by rw [hi.trivial c F hs i hif]; exact AddSubgroup.zero_mem _)

theorem necessary (G : Type) [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [CountablyCompactSpace G] : SatisfiesPS G ∧ SatisfiesCC G := by
  refine ⟨?_, cc_needed⟩
  by_cases h : ∃ n : ℕ, 0 < n ∧ ∀ x : G, x ^ n = 1
  · exact Or.inr h
  · exact Or.inl (free_rank (supply_from_unbounded h))

end TopologyByExample.OpenProblems.Resolved.FinalRows
