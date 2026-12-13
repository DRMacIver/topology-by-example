/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Trapping.Basic

/-!
# Subgroup trapping via a compact limit group

If arbitrarily small subgroups jointly generate escaping words, use an
ultrafilter of shrinking neighbourhoods. The limits of words whose lengths
are bounded by a fixed multiple of the first exit length form a relatively
compact subgroup. This is the compactness step of the proof of Proposition
1.5.13 in Tao, *Hilbert's Fifth Problem and Related Topics*, §1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace Trapping

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Limits of words of bounded relative length. -/
def limitGroup (f : Ultrafilter (Set G)) (U : Set G) : Subgroup G where
  carrier := {x | ∃ (u : Set G → G) (m : ℕ), Tendsto u f (𝓝 x) ∧
    ∀ᶠ V in f, u V ∈ pieces V ^ (m * firstExit U V)}
  one_mem' := ⟨fun _ => 1, 0, tendsto_const_nhds, Eventually.of_forall fun _ => by simp⟩
  mul_mem' := by
    rintro x y ⟨u, m, hu, hu'⟩ ⟨v, n, hv, hv'⟩
    refine ⟨fun V => u V * v V, m + n, hu.mul hv, ?_⟩
    filter_upwards [hu', hv'] with V h₁ h₂
    rw [Nat.add_mul, pow_add]
    exact mul_mem_mul h₁ h₂
  inv_mem' := by
    rintro x ⟨u, m, hu, hu'⟩
    exact ⟨fun V => (u V)⁻¹, m, hu.inv, hu'.mono fun _ hv => inv_mem_words hv⟩

variable [T2Space G]

omit [T2Space G] [IsTopologicalGroup G] in
private theorem bound (hw : Weighted G) {f : Ultrafilter (Set G)}
    (hf : ∀ᶠ V in f, V ∈ 𝓝 (1 : G)) (hf' : ∀ W ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ W)
    {U : Set G} (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) (m : ℕ) :
    ∀ᶠ V in f, pieces V ^ (m * firstExit U V) ⊆ U ^ 5 := by
  by_cases hm : m = 0
  · apply Eventually.of_forall
    intro V
    rw [hm, zero_mul, pow_zero]
    exact fun x hx => (Set.mem_one.mp hx).symm ▸ one_mem_pow (mem_of_mem_nhds hu)
  obtain ⟨W, hw', h⟩ := finite_trapping hw hc hu hs (Nat.pos_of_ne_zero hm)
  filter_upwards [hf, hf' W hw'] with V hV hVW
  exact h V hVW _ (exit_pos (mem_of_mem_nhds hu) (hex V hV)) (before_exit _ _)

private theorem bounded_limit (hw : Weighted G) {f : Ultrafilter (Set G)}
    (hf : ∀ᶠ V in f, V ∈ 𝓝 (1 : G)) (hf' : ∀ W ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ W)
    {U : Set G} (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) :
    (limitGroup f U : Set G) ⊆ U ^ 5 := by
  rintro x ⟨u, m, hu', hu''⟩
  apply (compact_set_pow hc 5).isClosed.mem_of_tendsto hu'
  filter_upwards [hu'', bound hw hf hf' hc hu hs hex m] with V h₁ h₂
  exact h₂ h₁

omit [T2Space G] [IsTopologicalGroup G] in
private theorem exists_escape {U : Set G}
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) :
    ∃ u : Set G → G, ∀ V ∈ 𝓝 (1 : G), u V ∈ pieces V ^ firstExit U V ∧ u V ∉ U := by
  have h (V : Set G) : ∃ x : G, V ∈ 𝓝 (1 : G) → x ∈ pieces V ^ firstExit U V ∧ x ∉ U := by
    by_cases hv : V ∈ 𝓝 (1 : G)
    · obtain ⟨x, hx⟩ := not_subset.mp (exit_spec (hex V hv))
      exact ⟨x, fun _ => hx⟩
    · exact ⟨1, fun h => (hv h).elim⟩
  exact Classical.axiomOfChoice h

private theorem powers_of_escape (hw : Weighted G) {f : Ultrafilter (Set G)}
    (hf : ∀ᶠ V in f, V ∈ 𝓝 (1 : G)) (hf' : ∀ W ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ W)
    {L : Set G} (hc : IsCompact L) (hl : L ∈ 𝓝 (1 : G)) (hs : L⁻¹ = L)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ L)
    {u : Set G → G} {x : G} (hu : Tendsto u f (𝓝 x))
    (hu' : ∀ᶠ V in f, u V ∈ pieces V ^ firstExit L V) (j : ℕ) : x ^ j ∈ L ^ 5 := by
  apply (compact_set_pow hc 5).isClosed.mem_of_tendsto (hu.pow j)
  filter_upwards [hu', bound hw hf hf' hc hl hs hex j] with V hv hv'
  apply hv'
  rw [Nat.mul_comm, pow_mul]
  exact pow_mem_pow hv

/-- Failure of trapping gives a compact subgroup in which every smaller compact
symmetric neighbourhood has a point escaping its interior, all of whose powers
are still in the fifth power of that neighbourhood. -/
theorem compact_obstruction (hw : Weighted G) {U : Set G}
    (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U)
    (hex : ∀ V ∈ 𝓝 (1 : G), ¬ (words V : Set G) ⊆ U) :
    ∃ H : Subgroup G, IsCompact (H : Set G) ∧
      ∀ L : Set G, IsCompact L → L ∈ 𝓝 (1 : G) → L⁻¹ = L → L ⊆ U →
        ∃ x : H, (x : G) ∉ interior L ∧ ∀ j : ℤ, (x : G) ^ j ∈ L ^ 5 := by
  obtain ⟨f, hf, hf'⟩ := exists_shrinking_ultrafilter G
  let H := (limitGroup f U).topologicalClosure
  have hH : (H : Set G) ⊆ U ^ 5 := closure_minimal (bounded_limit hw hf hf' hc hu hs hex)
    (compact_set_pow hc 5).isClosed
  refine ⟨H, (compact_set_pow hc 5).of_isClosed_subset
    (limitGroup f U).isClosed_topologicalClosure hH, ?_⟩
  intro L hcL hl hsL hle
  have hex' (V : Set G) (hV : V ∈ 𝓝 (1 : G)) : ¬ (words V : Set G) ⊆ L :=
    fun h => hex V hV (h.trans hle)
  obtain ⟨u, hu'⟩ := exists_escape hex'
  have ha : ∀ᶠ V in f, u V ∈ pieces V ^ firstExit L V :=
    hf.mono fun V hv => (hu' V hv).1
  have hb : (f.map u : Filter G) ≤ 𝓟 (L ^ 5) := by
    rw [Ultrafilter.coe_map, le_principal_iff, mem_map]
    filter_upwards [ha, bound hw hf hf' hcL hl hsL hex' 1] with V hv hv'
    rw [one_mul] at hv'
    exact hv' hv
  obtain ⟨x, _, hx⟩ := (compact_set_pow hcL 5).ultrafilter_le_nhds (f.map u) hb
  rw [Ultrafilter.coe_map] at hx
  have ht : Tendsto u f (𝓝 x) := hx
  have hxH : x ∈ limitGroup f U := by
    refine ⟨u, 1, ht, ?_⟩
    filter_upwards [hf, ha] with V hv hv'
    rw [one_mul]
    exact pow_subset_pow_right (one_mem_pieces (mem_of_mem_nhds hv))
      (exit_mono hle (hex V hv)) hv'
  refine ⟨⟨x, (limitGroup f U).le_topologicalClosure hxH⟩, ?_, ?_⟩
  · exact isOpen_interior.isClosed_compl.mem_of_tendsto ht (hf.mono fun V hv h =>
      (hu' V hv).2 (interior_subset h))
  · intro j
    cases j with
    | ofNat n =>
      rw [Int.ofNat_eq_natCast, zpow_natCast]
      exact powers_of_escape hw hf hf' hcL hl hsL hex' ht ha n
    | negSucc n =>
      rw [zpow_negSucc, ← inv_pow]
      exact powers_of_escape hw hf hf' hcL hl hsL hex' ht.inv
        (ha.mono fun _ hv => inv_mem_words hv) _

end Trapping

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
