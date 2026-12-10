/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.GroupCompletion
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Tactic.Group

/-!
# A countably compact group is a dense subgroup of a compact group

`exists_compact_completion`: a countably compact Hausdorff topological group `G` embeds as a
dense topological subgroup of a compact Hausdorff group.

Two sequence arguments use only that every sequence in `G` has a cluster point.

* `exists_conj_mem_of_countablyCompact`: `G` has small invariant neighbourhoods. If some
  neighbourhood `U` of `1` contained no conjugation-invariant neighbourhood, one could choose
  `g n`, `v n` with `g n * v n * (g n)⁻¹ ∉ U`, where each `v m` is chosen so close to `1` that
  its conjugates by the earlier `g i` are small. Two terms `g i`, `g m` (`i < m`) close to a
  cluster point of `(g n)` then give a contradiction.
* `totallyBounded_univ_of_countablyCompact`: `G` is totally bounded.

With small invariant neighbourhoods the right uniformity makes `G` a uniform group; its
completion (taken additively, as in the library) is complete and totally bounded, hence
compact, and contains `G` as a dense uniformly embedded subgroup.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a countably compact topological group, every sequence has two terms `u i`, `u m` with
`i < m` such that both `(u i)⁻¹ * u m` and `u m * (u i)⁻¹` lie in a given neighbourhood of
`1`. -/
theorem exists_lt_mem_of_countablyCompact [CountablyCompactSpace G] (u : ℕ → G) {W : Set G}
    (hW : W ∈ 𝓝 (1 : G)) : ∃ i m, i < m ∧ (u i)⁻¹ * u m ∈ W ∧ u m * (u i)⁻¹ ∈ W := by
  obtain ⟨x, -, hx⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := G)).seq_clusterPt u
    (Eventually.of_forall fun _ => mem_univ _)
  have hc : Tendsto (fun p : G × G => (p.2⁻¹ * p.1, p.1 * p.2⁻¹)) (𝓝 (x, x))
      (𝓝 ((1 : G), (1 : G))) := by
    have := (show Continuous fun p : G × G => (p.2⁻¹ * p.1, p.1 * p.2⁻¹) by fun_prop).tendsto
      (x, x)
    simpa using this
  have h := hc (prod_mem_nhds hW hW)
  rw [nhds_prod_eq] at h
  obtain ⟨O, hO, hOO⟩ := mem_prod_self_iff.mp h
  have hfreq : ∃ᶠ n in atTop, u n ∈ O := hx.frequently hO
  obtain ⟨i, -, hi⟩ := frequently_atTop.mp hfreq 0
  obtain ⟨m, hm, hm'⟩ := frequently_atTop.mp hfreq (i + 1)
  have := hOO (mk_mem_prod hm' hi)
  exact ⟨i, m, by omega, this.1, this.2⟩

/-- A countably compact topological group has small invariant neighbourhoods: every
neighbourhood of `1` contains a neighbourhood of `1` all of whose conjugates lie in it. -/
theorem exists_conj_mem_of_countablyCompact [CountablyCompactSpace G] {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ V ∈ 𝓝 (1 : G), ∀ g v, v ∈ V → g * v * g⁻¹ ∈ U := by
  by_contra! hbad
  -- a neighbourhood `B` with `B * B * B⁻¹ ⊆ U`
  have hc : Tendsto (fun p : G × G × G => p.1 * p.2.1 * p.2.2⁻¹)
      (𝓝 1 ×ˢ (𝓝 1 ×ˢ 𝓝 1)) (𝓝 1) := by
    rw [← nhds_prod_eq, ← nhds_prod_eq]
    have := (show Continuous fun p : G × G × G => p.1 * p.2.1 * p.2.2⁻¹ by fun_prop).tendsto
      (1, 1, 1)
    simpa using this
  obtain ⟨B₁, hB₁, T, hT, hBT⟩ := mem_prod_iff.mp (hc hU)
  obtain ⟨B₂, hB₂, B₃, hB₃, hB23⟩ := mem_prod_iff.mp hT
  set B := B₁ ∩ B₂ ∩ B₃ with hBdef
  have hB : B ∈ 𝓝 (1 : G) := inter_mem (inter_mem hB₁ hB₂) hB₃
  have hBU : ∀ a ∈ B, ∀ b ∈ B, ∀ c ∈ B, a * b * c⁻¹ ∈ U := fun a ha b hb c hc =>
    hBT (mk_mem_prod ha.1.1 (hB23 (mk_mem_prod hb.1.2 hc.2)))
  choose g v hv hgv using hbad
  have hconj : ∀ c : G, Tendsto (fun y => c * y * c⁻¹) (𝓝 1) (𝓝 1) := fun c => by
    have := (show Continuous fun y : G => c * y * c⁻¹ by fun_prop).tendsto 1
    simpa using this
  let W : ℕ → {V : Set G // V ∈ 𝓝 (1 : G)} := fun n => Nat.rec ⟨B, hB⟩
    (fun _ w => ⟨w.val ∩ (fun y => g w.val w.property * y * (g w.val w.property)⁻¹) ⁻¹' B,
      inter_mem w.property (hconj _ hB)⟩) n
  let gs : ℕ → G := fun n => g (W n).val (W n).property
  let vs : ℕ → G := fun n => v (W n).val (W n).property
  have hanti : Antitone fun n => (W n).val :=
    antitone_nat_of_succ_le fun n => inter_subset_left
  have hkey : ∀ i m, i < m → gs i * vs m * (gs i)⁻¹ ∈ B := by
    intro i m him
    have h1 : vs m ∈ (W m).val := hv _ _
    have h2 := hanti (show i + 1 ≤ m by omega) h1
    exact h2.2
  obtain ⟨i, m, him, -, hclose⟩ := exists_lt_mem_of_countablyCompact gs hB
  apply hgv (W m).val (W m).property
  have := hBU _ hclose _ (hkey i m him) _ hclose
  have e : gs m * (gs i)⁻¹ * (gs i * vs m * (gs i)⁻¹) * (gs m * (gs i)⁻¹)⁻¹ =
      gs m * vs m * (gs m)⁻¹ := by group
  rw [e] at this
  exact this

/-- In a countably compact group, the right uniformity makes the group a uniform group. -/
theorem isUniformGroup_of_countablyCompact [CountablyCompactSpace G] :
    @IsUniformGroup G (IsTopologicalGroup.rightUniformSpace G) _ := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsRightUniformGroup G := { uniformity_eq := rfl }
  have _ : IsLeftUniformGroup G := by
    refine { uniformity_eq := ?_ }
    change comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 1) = comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 1)
    apply le_antisymm
    · intro S hS
      obtain ⟨U, hU, hUS⟩ := mem_comap.mp hS
      obtain ⟨V, hV, hVU⟩ := exists_conj_mem_of_countablyCompact hU
      refine mem_comap.mpr ⟨V, hV, fun p hp => hUS ?_⟩
      have := hVU p.1⁻¹ _ hp
      simp only [mem_preimage, inv_inv] at this ⊢
      convert this using 1
      group
    · intro S hS
      obtain ⟨U, hU, hUS⟩ := mem_comap.mp hS
      obtain ⟨V, hV, hVU⟩ := exists_conj_mem_of_countablyCompact hU
      refine mem_comap.mpr ⟨V, hV, fun p hp => hUS ?_⟩
      have := hVU p.1 _ hp
      simp only [mem_preimage] at this ⊢
      convert this using 1
      group
  exact IsUniformGroup.of_left_right

/-- A countably compact uniform group is totally bounded. -/
theorem totallyBounded_univ_of_countablyCompact {H : Type} [Group H] [UniformSpace H]
    [IsUniformGroup H] [CountablyCompactSpace H] : TotallyBounded (univ : Set H) := by
  rw [totallyBounded_iff_subset_finite_iUnion_nhds_one]
  intro U hU
  by_contra! h
  have h' : ∀ t : Set H, t.Finite → ∃ c, c ∉ ⋃ y ∈ t, y • U := fun t ht => by
    obtain ⟨c, -, hc⟩ := not_subset.mp (h t ht)
    exact ⟨c, hc⟩
  obtain ⟨u, hu⟩ := seq_of_forall_finite_exists h'
  obtain ⟨i, m, him, hclose, -⟩ := exists_lt_mem_of_countablyCompact u hU
  apply hu m
  refine mem_iUnion₂.mpr ⟨u i, ⟨i, him, rfl⟩, ?_⟩
  exact ⟨(u i)⁻¹ * u m, hclose, by simp⟩

/-- A countably compact Hausdorff topological group embeds as a dense topological subgroup of a
compact Hausdorff topological group. -/
theorem exists_compact_completion (G : Type) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CountablyCompactSpace G] :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_countablyCompact
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G => p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have htb : TotallyBounded (univ : Set C) := by
    have h0 : TotallyBounded (univ : Set (Additive G)) :=
      totallyBounded_univ_of_countablyCompact (H := G)
    have h1 := (h0.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe).closure_range] at h1
  have _ : CompactSpace C :=
    ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, isComplete_univ⟩⟩
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g => Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b => congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  refine ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, ?_, ?_⟩
  · exact (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  · exact UniformSpace.Completion.denseRange_coe

end TopologyByExample.OpenProblems.Solutions.TbeOp0898
