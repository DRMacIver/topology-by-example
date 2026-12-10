/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined

/-!
# TBE-OP-4925: a compact T₁ space whose homeomorphism group is not compact-open topological

We disprove `ImplicationCompactT1CompactOpenHomeoGroup`: the Hausdorff hypothesis cannot be
weakened to T₁ in Arens's theorem `HomeoGroups.compact_t2_compactOpenHomeoGroup`. The space is
the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose neighbourhoods contain
all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose neighbourhoods are
cofinite. It is compact and T₁. Translating row `n` by one step is a homeomorphism `fₙ`, and
`fₙ` tends to the identity in the compact-open topology as `n → ∞`, but `fₙ⁻¹` never maps the
compact open half grid `{apex} ∪ ℕ × ℕ` into itself, so inversion is not continuous.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4925

private inductive Point where
  | apex
  | infinity
  | cell (row : ℕ) (column : ℤ)
  deriving DecidableEq

open Point

private def half : Set Point := ofPred fun
  | apex => True
  | infinity => False
  | cell _ j => 0 ≤ j

private instance : TopologicalSpace Point where
  IsOpen U := (infinity ∈ U → Uᶜ.Finite) ∧ (apex ∈ U → (half \ U).Finite)
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    constructor
    · intro ⟨hu, hv⟩
      simpa only [compl_inter] using (hU.1 hu).union (hV.1 hv)
    · intro ⟨hu, hv⟩
      exact ((hU.2 hu).union (hV.2 hv)).subset (by grind)
  isOpen_sUnion F hF := by
    constructor
    · rintro ⟨U, hUF, hi⟩
      exact ((hF U hUF).1 hi).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hUF))
    · rintro ⟨U, hUF, ha⟩
      exact ((hF U hUF).2 ha).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUF))

private instance : T1Space Point where
  t1 x := isOpen_compl_iff.mp
    ⟨fun _ ↦ by simp, fun _ ↦ (finite_singleton x).subset (by grind)⟩

private theorem half_open : IsOpen half := ⟨False.elim, fun _ ↦ by simp⟩

/-- A point whose neighborhoods miss only finitely many points of a set makes it compact. -/
private theorem compact_of_cofinite_at {K : Set Point} {p : Point} (hp : p ∈ K)
    (h : ∀ U : Set Point, IsOpen U → p ∈ U → (K \ U).Finite) : IsCompact K := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hp)
  obtain ⟨t, ht⟩ := (h _ (ho i) hi).isCompact.elim_finite_subcover U ho
    ((sdiff_subset : K \ U i ⊆ K).trans hcov)
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self .., hxi⟩
  · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

private instance : CompactSpace Point :=
  ⟨compact_of_cofinite_at (mem_univ infinity) fun U hU hi ↦ by
    simpa only [← compl_eq_univ_sdiff] using hU.1 hi⟩

private theorem half_compact : IsCompact half :=
  compact_of_cofinite_at (p := apex) trivial fun _ hU ha ↦ hU.2 ha

private theorem isolated_compact_finite {K : Set Point} (hK : IsCompact K)
    (hi : infinity ∉ K) (ha : apex ∉ K) : K.Finite := by
  apply hK.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  have hxo : IsOpen ({x} : Set Point) :=
    ⟨fun h ↦ (hi (mem_singleton_iff.mp h ▸ hx)).elim,
      fun h ↦ (ha (mem_singleton_iff.mp h ▸ hx)).elim⟩
  exact ⟨{x}, hxo, by simp [hx]⟩

private def shift (n : ℕ) (d : ℤ) : Point → Point
  | apex => apex
  | infinity => infinity
  | cell i j => cell i (if i = n then j + d else j)

private def rowEquiv (n : ℕ) (d : ℤ) : Point ≃ Point where
  toFun := shift n d
  invFun := shift n (-d)
  left_inv := by rintro (_ | _ | ⟨i, j⟩) <;> simp [shift]; split <;> simp_all
  right_inv := by rintro (_ | _ | ⟨i, j⟩) <;> simp [shift]; split <;> simp_all

private theorem shift_half (n : ℕ) : MapsTo (shift n 1) half half := by
  intro x hx
  cases x with
  | apex => trivial
  | infinity => exact hx
  | cell i j =>
    change 0 ≤ j at hx
    change 0 ≤ (if i = n then j + 1 else j)
    split <;> omega

private theorem continuous_shift (n : ℕ) (d : ℤ) (hd : d = 1 ∨ d = -1) :
    Continuous (shift n d) := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · intro hi
    exact (hU.1 hi).preimage (rowEquiv n d).injective.injOn
  · intro ha
    have hfin := (hU.2 ha).preimage (rowEquiv n d).injective.injOn
    apply (hfin.insert (cell n 0)).subset
    rintro x ⟨hx, hxu⟩
    by_cases hs : shift n d x ∈ half
    · exact Or.inr ⟨hs, hxu⟩
    · left
      cases x with
      | apex => contradiction
      | infinity => contradiction
      | cell i j =>
        change 0 ≤ j at hx
        change ¬ 0 ≤ (if i = n then j + d else j) at hs
        split at hs <;> simp_all; omega

private def motion (n : ℕ) : Point ≃ₜ Point where
  toEquiv := rowEquiv n 1
  continuous_toFun := continuous_shift n 1 (Or.inl rfl)
  continuous_invFun := continuous_shift n (-1) (Or.inr rfl)

/-- All sufficiently late row translations fix a given finite set pointwise. -/
private theorem eventually_fix {F : Set Point} (hf : F.Finite) :
    ∀ᶠ n in atTop, ∀ x ∈ F, motion n x = x := by
  apply hf.eventually_all.mpr
  rintro (_ | _ | ⟨i, j⟩) _
  · exact Eventually.of_forall fun _ ↦ rfl
  · exact Eventually.of_forall fun _ ↦ rfl
  · filter_upwards [eventually_gt_atTop i] with n hn
    change cell i (if i = n then j + 1 else j) = cell i j
    simp [hn.ne]

private theorem eventually_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∀ᶠ n in atTop, MapsTo (motion n) K U := by
  by_cases hi : infinity ∈ K
  · filter_upwards [eventually_fix (hU.1 (hKU hi))] with n hn x hx
    by_contra h
    exact h (by rw [(motion n).injective (hn _ h)]; exact hKU hx)
  by_cases ha : apex ∈ K
  · have hfin := isolated_compact_finite (hK.inter_right half_open.isClosed_compl)
      (fun h ↦ hi h.1) (fun h ↦ h.2 (by trivial))
    filter_upwards [eventually_fix hfin, eventually_fix (hU.2 (hKU ha))] with n hn hm x hx
    by_cases hxh : x ∈ half
    · have hmhalf : motion n x ∈ half := shift_half n hxh
      by_contra h
      have he := (motion n).injective (hm _ ⟨hmhalf, h⟩)
      exact h (by rw [he]; exact hKU hx)
    · rw [hn x ⟨hx, hxh⟩]
      exact hKU hx
  · filter_upwards [eventually_fix (isolated_compact_finite hK hi ha)] with n hn x hx
    rw [hn x hx]
    exact hKU hx

private theorem inversion_fails : ¬ CompactOpenHomeoGroup Point := by
  intro h
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) :=
    .induced _
  have conv : Tendsto motion atTop (𝓝 (Homeomorph.refl Point)) := by
    rw [induced.tendsto_nhds_iff]
    exact ContinuousMap.tendsto_nhds_compactOpen.mpr fun _ hK _ hU hKU ↦
      eventually_maps hK hU hKU
  have invconv := h.continuous_symm.continuousAt.tendsto.comp conv
  rw [induced.tendsto_nhds_iff] at invconv
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp invconv half half_compact half half_open
    (fun _ hx ↦ hx)
  obtain ⟨n, hn⟩ := ev.exists
  have impossible := hn (x := cell n 0) (le_refl (0 : ℤ))
  change 0 ≤ (if n = n then (0 : ℤ) + -1 else 0) at impossible
  simp at impossible

/-- There is a compact T₁ space with discontinuous compact-open inversion. -/
theorem disproved : ¬ FrontierMined.ImplicationCompactT1CompactOpenHomeoGroup := by
  intro h
  exact inversion_fails (h Point inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4925
