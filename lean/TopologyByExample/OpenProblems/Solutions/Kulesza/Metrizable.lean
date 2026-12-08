/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Defs

/-!
# Kulesza's space is metrizable and zero-dimensional

The basic neighbourhoods `nbhd m z` are clopen and form a base, so Kulesza's space is
zero-dimensional. The sets `V_m = ⋃_z N_m(z) × N_m(z)` form a basis of a uniformity inducing the
topology: the key point is the pairwise star refinement `V_{m+1} ○ V_{m+1} ⊆ V_m`, which uses
exactly the two coding conditions of the space (the code `a (k+1) = α + k` of a limit coordinate
and the `L + k` tails). A countably generated uniformity on a Hausdorff space is metrizable.

## Main results

* `metrizableSpace`: Kulesza's space is metrizable.
* `zeroDimensionalSpace`: Kulesza's space has a clopen base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order Uniformity

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

open TopologyByExample

/-! ### Elementary facts about basic neighbourhoods -/

/-- Membership in `nbhd n z` depends only on the first `n` coordinates of the point. -/
theorem mem_nbhd_of_eq {n : ℕ} {z v w : KuleszaSpace} (hv : v ∈ nbhd n z)
    (h : ∀ i < n, w.val i = v.val i) : w ∈ nbhd n z := by
  intro i hi
  rw [h i hi]
  exact hv i hi

/-- `nbhd n z` depends only on the first `n` coordinates of the centre. -/
theorem nbhd_congr {n : ℕ} {z z' : KuleszaSpace} (h : ∀ i < n, z.val i = z'.val i) :
    nbhd n z = nbhd n z' := by
  ext w
  constructor <;> intro hw i hi
  · rw [← h i hi]
    exact hw i hi
  · rw [h i hi]
    exact hw i hi

/-- At a non-limit coordinate below `n`, the points of `nbhd n z` agree with `z`. -/
theorem eq_of_mem_nbhd {n : ℕ} {z v : KuleszaSpace} (hv : v ∈ nbhd n z) {i : ℕ} (hi : i < n)
    (hz : ¬ IsSuccLimit (z.val i)) : v.val i = z.val i :=
  (hv i hi).2 hz

/-- A limit coordinate of a point of Kulesza's space is positive. -/
theorem pos_of_isSuccLimit (z : KuleszaSpace) {k : ℕ} (hk : IsSuccLimit (z.val k)) : 0 < k := by
  rcases k with - | k
  · exact absurd hk z.property.1
  · exact k.succ_pos

/-- The code coordinate after a limit coordinate `k` lies in `L + k`. -/
theorem limPlus_code (z : KuleszaSpace) {k : ℕ} (hk : IsSuccLimit (z.val k)) :
    LimPlus k (z.val (k + 1)) :=
  ⟨z.val k, hk, (z.property.2 k hk).2.1⟩

/-- The code coordinate after a limit coordinate is not a limit. -/
theorem not_isSuccLimit_code (z : KuleszaSpace) {k : ℕ} (hk : IsSuccLimit (z.val k)) :
    ¬ IsSuccLimit (z.val (k + 1)) :=
  not_isSuccLimit_of_limPlus (pos_of_isSuccLimit z hk) (limPlus_code z hk)

/-! ### Pairwise star refinement -/

/-- If `z₂` has no limit coordinate below `m` and `N_{m+1}(z₁)`, `N_{m+1}(z₂)` meet, then
`N_{m+1}(z₂) ⊆ N_m(z₁)`. -/
theorem nbhd_succ_subset_of_forall_not_isSuccLimit {m : ℕ} {z₁ z₂ w : KuleszaSpace}
    (hw₁ : w ∈ nbhd (m + 1) z₁) (hw₂ : w ∈ nbhd (m + 1) z₂)
    (h₂ : ∀ i < m, ¬ IsSuccLimit (z₂.val i)) : nbhd (m + 1) z₂ ⊆ nbhd m z₁ := by
  intro v hv
  refine mem_nbhd_of_eq (nbhd_antitone z₁ m.le_succ hw₁) fun i hi ↦ ?_
  rw [eq_of_mem_nbhd hv (by omega) (h₂ i hi), eq_of_mem_nbhd hw₂ (by omega) (h₂ i hi)]

/-- Two points whose neighbourhoods `N_{m+1}` meet cannot have limit coordinates `k₁ < k₂ < m`:
the coordinate `k₂ + 1` would lie in both `L + k₁` and `L + k₂`. -/
theorem not_lt_of_isSuccLimit {m : ℕ} {z₁ z₂ w : KuleszaSpace}
    (hw₁ : w ∈ nbhd (m + 1) z₁) (hw₂ : w ∈ nbhd (m + 1) z₂) {k₁ k₂ : ℕ} (hk : k₁ < k₂)
    (hk₂ : k₂ < m) (h₁ : IsSuccLimit (z₁.val k₁)) (h₂ : IsSuccLimit (z₂.val k₂)) : False := by
  have e₂ : w.val (k₂ + 1) = z₂.val (k₂ + 1) :=
    eq_of_mem_nbhd hw₂ (by omega) (not_isSuccLimit_code z₂ h₂)
  obtain ⟨d, hd⟩ : ∃ d, k₂ + 1 = k₁ + 2 + d := ⟨k₂ - k₁ - 1, by omega⟩
  have hL₁ : LimPlus k₁ (z₁.val (k₂ + 1)) := by
    rw [hd]
    exact (z₁.property.2 k₁ h₁).2.2 d
  have e₁ : w.val (k₂ + 1) = z₁.val (k₂ + 1) :=
    eq_of_mem_nbhd hw₁ (by omega) (not_isSuccLimit_of_limPlus (pos_of_isSuccLimit z₁ h₁) hL₁)
  have hL₂ := limPlus_code z₂ h₂
  rw [← e₂, e₁] at hL₂
  have := limPlus_injective hL₁ hL₂
  omega

/-- If both centres have a limit coordinate below `m` and `N_{m+1}(z₁)`, `N_{m+1}(z₂)` meet, the
two neighbourhoods are equal. -/
theorem nbhd_succ_eq_of_isSuccLimit {m : ℕ} {z₁ z₂ w : KuleszaSpace}
    (hw₁ : w ∈ nbhd (m + 1) z₁) (hw₂ : w ∈ nbhd (m + 1) z₂) {k₁ k₂ : ℕ} (hk₁ : k₁ < m)
    (hk₂ : k₂ < m) (h₁ : IsSuccLimit (z₁.val k₁)) (h₂ : IsSuccLimit (z₂.val k₂)) :
    nbhd (m + 1) z₁ = nbhd (m + 1) z₂ := by
  obtain rfl : k₁ = k₂ := by
    rcases lt_trichotomy k₁ k₂ with hk | hk | hk
    · exact (not_lt_of_isSuccLimit hw₁ hw₂ hk hk₂ h₁ h₂).elim
    · exact hk
    · exact (not_lt_of_isSuccLimit hw₂ hw₁ hk hk₁ h₂ h₁).elim
  have hα : z₁.val k₁ = z₂.val k₁ := by
    have e := (eq_of_mem_nbhd hw₁ (by omega) (not_isSuccLimit_code z₁ h₁)).symm.trans
      (eq_of_mem_nbhd hw₂ (by omega) (not_isSuccLimit_code z₂ h₂))
    rw [(z₁.property.2 k₁ h₁).2.1, (z₂.property.2 k₁ h₂).2.1] at e
    exact succ_injective.iterate k₁ e
  refine nbhd_congr fun i hi ↦ ?_
  by_cases hik : i = k₁
  · exact hik ▸ hα
  have n₁ : ¬ IsSuccLimit (z₁.val i) := fun h ↦ hik ((z₁.property.2 k₁ h₁).1 i h)
  have n₂ : ¬ IsSuccLimit (z₂.val i) := fun h ↦ hik ((z₂.property.2 k₁ h₂).1 i h)
  exact (eq_of_mem_nbhd hw₁ hi n₁).symm.trans (eq_of_mem_nbhd hw₂ hi n₂)

/-- Pairwise star refinement (the key combinatorial lemma; uses `a (k+1) = α + k` and the
`L + k` tails). -/
theorem nbhd_union_subset {m : ℕ} {z₁ z₂ : KuleszaSpace}
    (h : (nbhd (m + 1) z₁ ∩ nbhd (m + 1) z₂).Nonempty) :
    ∃ z₃ : KuleszaSpace, nbhd (m + 1) z₁ ∪ nbhd (m + 1) z₂ ⊆ nbhd m z₃ := by
  obtain ⟨w, hw₁, hw₂⟩ := h
  by_cases h₂ : ∀ i < m, ¬ IsSuccLimit (z₂.val i)
  · exact ⟨z₁, union_subset (nbhd_antitone z₁ m.le_succ)
      (nbhd_succ_subset_of_forall_not_isSuccLimit hw₁ hw₂ h₂)⟩
  by_cases h₁ : ∀ i < m, ¬ IsSuccLimit (z₁.val i)
  · exact ⟨z₂, union_subset (nbhd_succ_subset_of_forall_not_isSuccLimit hw₂ hw₁ h₁)
      (nbhd_antitone z₂ m.le_succ)⟩
  push Not at h₁ h₂
  obtain ⟨k₁, hk₁, l₁⟩ := h₁
  obtain ⟨k₂, hk₂, l₂⟩ := h₂
  refine ⟨z₁, ?_⟩
  rw [← nbhd_succ_eq_of_isSuccLimit hw₁ hw₂ hk₁ hk₂ l₁ l₂, union_self]
  exact nbhd_antitone z₁ m.le_succ

/-! ### Small stars -/

/-- Small stars: the union of the `N_{m'}(z')` containing `z` shrinks into `N_m(z)`. -/
theorem exists_star_subset (z : KuleszaSpace) (m : ℕ) :
    ∃ m', ∀ z' : KuleszaSpace, z ∈ nbhd m' z' → nbhd m' z' ⊆ nbhd m z := by
  by_cases hlim : ∃ k, IsSuccLimit (z.val k)
  · -- `z` has a limit coordinate `k`: a neighbourhood `N_{m'}(z')` containing `z` is `N_{m'}(z)`.
    obtain ⟨k, hk⟩ := hlim
    refine ⟨max m (k + 2), fun z' hz ↦ ?_⟩
    rw [nbhd_congr (z := z') (z' := z) fun i hi ↦ ?_]
    · exact nbhd_antitone z (le_max_left _ _)
    by_cases hi' : IsSuccLimit (z'.val i)
    · have hk' : IsSuccLimit (z'.val k) := by
        by_contra hn
        exact hn (eq_of_mem_nbhd hz (by omega) hn ▸ hk)
      obtain rfl : i = k := (z'.property.2 i hi').1 k hk' |>.symm
      have e : z.val (i + 1) = z'.val (i + 1) :=
        eq_of_mem_nbhd hz (by omega) (not_isSuccLimit_code z' hk')
      rw [(z.property.2 i hk).2.1, (z'.property.2 i hk').2.1] at e
      exact (succ_injective.iterate i e).symm
    · exact (eq_of_mem_nbhd hz hi hi').symm
  · -- `z` has no limit coordinate: for large `m'`, no `z'` with `z ∈ N_{m'}(z')` has a limit
    -- coordinate below `m`, by the code coordinate and the cofinality of the ladders.
    push Not at hlim
    let P : ℕ → ℕ → Prop := fun k M ↦ ∀ γ, IsSuccLimit γ → z.val (k + 1) = succ^[k] γ →
      z.val k < γ → z.val k < ladder γ M
    have hP : ∀ k, ∃ M, P k M := by
      intro k
      by_cases hex : ∃ γ, IsSuccLimit γ ∧ z.val (k + 1) = succ^[k] γ ∧ z.val k < γ
      · obtain ⟨γ, -, hc, hlt⟩ := hex
        obtain ⟨M, hM⟩ := exists_lt_ladder hlt
        refine ⟨M, fun γ' _ hc' _ ↦ ?_⟩
        obtain rfl : γ' = γ := succ_injective.iterate k (hc'.symm.trans hc)
        exact hM
      · exact ⟨0, fun γ hγ hc hlt ↦ absurd ⟨γ, hγ, hc, hlt⟩ hex⟩
    have hev : ∀ᶠ M in atTop, m + 1 ≤ M ∧ ∀ k ∈ Finset.range m, P k M := by
      refine (eventually_ge_atTop (m + 1)).and ((eventually_all_finset _).2 fun k _ ↦ ?_)
      obtain ⟨M, hM⟩ := hP k
      filter_upwards [eventually_ge_atTop M] with M' hM' γ hγ hc hlt
      exact (hM γ hγ hc hlt).trans_le ((ladder_strictMono γ).monotone hM')
    obtain ⟨M, hmM, hM⟩ := hev.exists
    refine ⟨M, fun z' hz ↦ ?_⟩
    have hnl : ∀ i < m, ¬ IsSuccLimit (z'.val i) := by
      intro i hi hl
      have hc : z.val (i + 1) = succ^[i] (z'.val i) := by
        rw [eq_of_mem_nbhd hz (by omega) (not_isSuccLimit_code z' hl)]
        exact (z'.property.2 i hl).2.1
      obtain ⟨h1, h2⟩ := (hz i (by omega)).1 hl
      have hlt : z.val i < z'.val i := lt_of_le_of_ne h2 fun e ↦ hlim i (e ▸ hl)
      exact lt_asymm h1 (hM i (Finset.mem_range.2 hi) _ hl hc hlt)
    intro v hv i hi
    refine ⟨fun h ↦ absurd h (hlim i), fun _ ↦ ?_⟩
    rw [eq_of_mem_nbhd hv (by omega) (hnl i hi), ← eq_of_mem_nbhd hz (by omega) (hnl i hi)]

/-! ### The uniformity -/

/-- The entourages `V_m = ⋃_z N_m(z) × N_m(z)`. -/
def entourage (m : ℕ) : Set (KuleszaSpace × KuleszaSpace) :=
  {p | ∃ z, p.1 ∈ nbhd m z ∧ p.2 ∈ nbhd m z}

/-- The entourages decrease. -/
theorem entourage_antitone : Antitone entourage := fun _ _ h _ ⟨z, h₁, h₂⟩ ↦
  ⟨z, nbhd_antitone z h h₁, nbhd_antitone z h h₂⟩

/-- The entourages form a basis of the filter they generate. -/
theorem hasBasis_entourage :
    (⨅ m, 𝓟 (entourage m)).HasBasis (fun _ ↦ True) entourage :=
  hasBasis_iInf_principal entourage_antitone.directed_ge

/-- The uniform structure generated by the entourages `V_m`. -/
noncomputable def uniformCore : UniformSpace.Core KuleszaSpace :=
  UniformSpace.Core.mk' (⨅ m, 𝓟 (entourage m))
    (fun r hr x ↦ by
      obtain ⟨m, -, hm⟩ := hasBasis_entourage.mem_iff.1 hr
      exact hm ⟨x, mem_nbhd_self m x, mem_nbhd_self m x⟩)
    (fun r hr ↦ by
      obtain ⟨m, -, hm⟩ := hasBasis_entourage.mem_iff.1 hr
      exact hasBasis_entourage.mem_iff.2 ⟨m, trivial, fun _ ⟨z, h₁, h₂⟩ ↦ hm ⟨z, h₂, h₁⟩⟩)
    (fun r hr ↦ by
      obtain ⟨m, -, hm⟩ := hasBasis_entourage.mem_iff.1 hr
      refine ⟨entourage (m + 1), hasBasis_entourage.mem_of_mem trivial, ?_⟩
      rintro ⟨x, y⟩ ⟨u, ⟨z₁, hx, hu⟩, ⟨z₂, hu', hy⟩⟩
      obtain ⟨z₃, hz₃⟩ := nbhd_union_subset ⟨u, hu, hu'⟩
      exact hm ⟨z₃, hz₃ (Or.inl hx), hz₃ (Or.inr hy)⟩)

/-- The entourages induce the topology of Kulesza's space. -/
theorem nhds_eq_comap_entourage (x : KuleszaSpace) :
    𝓝 x = comap (Prod.mk x) (⨅ m, 𝓟 (entourage m)) := by
  refine (nhds_hasBasis_nbhd x).ext (hasBasis_entourage.comap _) (fun m _ ↦ ?_) (fun m _ ↦ ?_)
  · obtain ⟨m', hm'⟩ := exists_star_subset x m
    exact ⟨m', trivial, fun y ⟨z, h₁, h₂⟩ ↦ hm' z h₁ h₂⟩
  · exact ⟨m, trivial, fun y hy ↦ ⟨x, mem_nbhd_self m x, hy⟩⟩

/-- The uniform structure on Kulesza's space generated by the entourages `V_m`, with the given
topology. -/
@[instance_reducible]
noncomputable def uniformSpace : UniformSpace KuleszaSpace :=
  .ofCoreEq uniformCore inferInstance <| TopologicalSpace.ext_nhds fun x ↦ by
    rw [uniformCore.nhds_toTopologicalSpace]
    exact nhds_eq_comap_entourage x

/-- Kulesza's space is metrizable. -/
theorem metrizableSpace : TopologicalSpace.MetrizableSpace KuleszaSpace := by
  let := uniformSpace
  have : IsCountablyGenerated (𝓤 KuleszaSpace) := hasBasis_entourage.isCountablyGenerated
  exact UniformSpace.metrizableSpace

/-- Kulesza's space is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace KuleszaSpace :=
  .of_hasBasis fun x ↦ ⟨ℕ, fun _ ↦ True, (nbhd · x), fun m _ ↦ isClopen_nbhd m x,
    nhds_hasBasis_nbhd x⟩

end TopologyByExample.OpenProblems.Solutions.Kulesza
