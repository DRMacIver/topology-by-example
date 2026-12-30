/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StarUltrafilters.FortCover
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Cardinality, density and a thin Gδ in the Fort example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function

theorem many_columns : 2 ^ 𝔠 < #firstScale.Column := by
  rw [firstScale.mk_column_eq, firstScale.mk_atom]
  have h : 𝔠 ≤ (2 : Cardinal.{0}) ^ firstScale.κ := by
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero firstScale.unc.le
  exact (power_le_power_left two_ne_zero h).trans_lt (cantor firstScale.bound)

theorem large_example : ¬ #Example ≤ 2 ^ 𝔠 := by
  rw [show #Example = #firstScale.Column from by
    rw [firstScale.mk_column_eq, firstScale.mk_atom]
    exact mk_space code]
  exact many_columns.not_ge

theorem large_density : ¬ Cardinals.density Example ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hs⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  let b (i : firstScale.Column) (x : Example) := (eval code x).2 i
  have hb (i) : Continuous (b i) := (continuous_apply i).comp (eval_continuous code).snd
  have hi : Injective (fun i ↦ fun x : D ↦ b i x.val) := by
    intro i j hij
    have eq : b i = b j := (hb i).ext_on hd (hb j)
      fun x hx ↦ congrFun hij ⟨x, hx⟩
    by_contra hn
    have hm : #({i,j} : Set firstScale.Column) ≤ firstScale.bound :=
      (le_aleph0_iff_set_countable.mpr ((countable_singleton j).insert i)).trans
        firstScale.bound_infinite
    classical
    obtain ⟨x, -, hx⟩ := realize code OnePoint.infty _ hm (fun l ↦ decide (l = i))
    have h₁ : b i x = true := (hx i (mem_insert _ _)).trans (by simp)
    have h₂ : b j x = false := (hx j (by simp)).trans (by simp [Ne.symm hn])
    have : true = false := (h₁.symm.trans (congrFun eq x)).trans h₂
    contradiction
  apply many_columns.not_ge
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_bool]
  exact power_le_power_left two_ne_zero hs

theorem not_almost_p : ¬ AlmostPSpace Example := by
  classical
  let f := Infinite.natEmbedding firstScale.Column
  let A (n : ℕ) := {x : Example | (eval code x).2 (f n) = false}
  have ho (n) : IsOpen (A n) := (isOpen_discrete ({false} : Set Bool)).preimage
    ((continuous_apply (f n)).comp (eval_continuous code).snd)
  have hn : (⋂ n, A n).Nonempty := by
    obtain ⟨x, -, hx⟩ := realize code OnePoint.infty (range f)
      ((le_aleph0_iff_set_countable.mpr (countable_range _)).trans firstScale.bound_infinite)
      (fun _ ↦ false)
    exact ⟨x, mem_iInter.mpr fun n ↦ hx _ (mem_range_self n)⟩
  intro h
  obtain ⟨x, hx⟩ := h _ (IsGδ.iInter_of_isOpen ho) hn
  obtain ⟨V, hv, he⟩ := (inducing code).isOpen_iff.mp
    (isOpen_interior (s := ⋂ n, A n))
  obtain ⟨F, hf, hw⟩ := window hv (show eval code x ∈ V by
    change x ∈ eval code ⁻¹' V
    rwa [he])
  obtain ⟨n, hn⟩ := (hf.preimage f.injective.injOn).exists_notMem
  let b := Function.update (eval code x).2 (f n) true
  have hm : #(insert (f n) F : Set firstScale.Column) ≤ firstScale.bound :=
    (le_aleph0_iff_set_countable.mpr (hf.insert _).countable).trans firstScale.bound_infinite
  obtain ⟨y, hy, hp⟩ := realize code (eval code x).1 _ hm b
  have hy' : y ∈ interior (⋂ n, A n) := by
    rw [← he]
    exact hw _ hy fun j hj ↦ (hp j (mem_insert_of_mem _ hj)).trans
      (Function.update_of_ne (fun h : j = f n ↦ hn (show f n ∈ F from h ▸ hj)) _ _)
  have h₀ : (eval code y).2 (f n) = false := mem_iInter.mp (interior_subset hy') n
  rw [hp _ (mem_insert _ _), show b (f n) = true from Function.update_self ..] at h₀
  contradiction

end

end TopologyByExample.StarUltrafilters
