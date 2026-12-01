/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinChainLimit

/-!
# Rudin's downward cone lemma

An open set containing a tail cone in stratum `n+1` contains one in stratum `n`,
for positive `n`. Otherwise its complement contains a strict chain whose limit
lies in the prescribed cone, contradicting openness. This is the argument of
Lemma 1 of Section II, expressed as recursion of a prescribed regular length
rather than a maximal well-ordered chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- An open set containing a strict tail cone at one stratum contains a cone
at the preceding stratum. -/
theorem exists_cone_below {n : ℕ} (hn : 1 ≤ n) {U : Set Space} (hU : IsOpen U)
    {f : Space} (hf : f ∈ stratum (n + 1))
    (hcone : ∀ x ∈ stratum (n + 1), TailLT (n + 1) f.coord x.coord → x ∈ U) :
    ∃ g ∈ stratum n, ∀ x ∈ stratum n, TailLT n g.coord x.coord → x ∈ U := by
  classical
  by_contra! h
  let S : Set Space := stratum n \ U
  have hcofinal : ∀ g ∈ stratum n, ∃ x ∈ S, TailLT n g.coord x.coord := by
    intro g hg
    obtain ⟨x, hx, hgx, hxU⟩ := h g hg
    exact ⟨x, ⟨hx, hxU⟩, hgx⟩
  let lower : Ambient := Function.update f.coord n (zero n)
  have hlower : ∀ k, n ≤ k → lower k < top k := by
    intro k hk
    by_cases hkn : k = n
    · subst k
      simpa only [lower, Function.update_self, zero, top, ← ordinal_lt_ordinal,
        ordinal_coordinate] using Ordinal.omega_pos (n + 1)
    · simpa only [lower, Function.update_of_ne hkn] using hf.2 k (by omega)
  obtain ⟨c, hclower, hcstrict⟩ := exists_strict_tail_chain hn (S := S)
    (fun _ hx ↦ hx.1) hcofinal lower hlower
  obtain ⟨x, hx, hxord, hxcl⟩ := exists_strict_tail_chain_limit
    (fun a ↦ (c a).val) (fun a ↦ (c a).property.1) hcstrict
  have hfx : TailLT (n + 1) f.coord x.coord := by
    intro k hk
    let a : Index n := Classical.choice inferInstance
    have hfl : f.coord k < (c a).val.coord k := by
      simpa only [lower, Function.update_of_ne (show k ≠ n by omega)] using
        hclower a k (by omega)
    apply hfl.trans_le
    apply ordinal_le_ordinal.1
    rw [hxord]
    exact Ordinal.le_iSup (fun a ↦ ordinal ((c a).val.coord k)) a
  have hxU : x ∈ U := hcone x hx hfx
  have hxnotU : x ∈ Uᶜ := (closure_minimal (by
    rintro _ ⟨a, rfl⟩
    exact (c a).property.2) hU.isClosed_compl) hxcl
  exact hxnotU hxU

/-- Finitely many applications of the cone lemma descend to the first stratum. -/
theorem exists_cone_at_one {U : Set Space} (hU : IsOpen U) (m : ℕ)
    (hcone : ∃ f ∈ stratum (m + 1),
      ∀ x ∈ stratum (m + 1), TailLT (m + 1) f.coord x.coord → x ∈ U) :
    ∃ f ∈ stratum 1, ∀ x ∈ stratum 1, TailLT 1 f.coord x.coord → x ∈ U := by
  induction m with
  | zero => exact hcone
  | succ m ih =>
    obtain ⟨f, hf, hfc⟩ := hcone
    exact ih (exists_cone_below (by omega : 1 ≤ m + 1) hU hf hfc)

/-- An open neighbourhood of a closed tail contains a cone in the first stratum. -/
theorem exists_cone_of_closedTail {U : Set Space} (hU : IsOpen U) (n : ℕ)
    (hDU : closedTail n ⊆ U) :
    ∃ f ∈ stratum 1, ∀ x ∈ stratum 1, TailLT 1 f.coord x.coord → x ∈ U := by
  apply exists_cone_at_one hU n
  obtain ⟨f, hf⟩ := stratum_nonempty (by omega : 1 ≤ n + 1)
  exact ⟨f, hf, fun x hx _ ↦ hDU (stratum_succ_subset_closedTail n hx)⟩

end TopologyByExample.RudinDowker
