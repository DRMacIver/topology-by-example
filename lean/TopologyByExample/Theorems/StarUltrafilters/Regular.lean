/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Reserve

/-!
# A regular good ultrafilter at each infinite regular cardinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

open Order

/-- For regular κ the same ultrafilter both refines arbitrary families
of κ demands and includes the sets specified by finite lists. -/
theorem regular_good {κ : Cardinal.{0}} (hr : κ.IsRegular) :
    ∃ p : Ultrafilter (Index κ), Good p (Index κ) ∧
      ∃ H : Index κ → Finset (Index κ), ∀ i, {j | i ∈ H j} ∈ p := by
  classical
  let I := Set (Index κ)
  have hi : #I = 2 ^ κ := mk_set.trans (congrArg (fun c ↦ 2 ^ c) (mk_index κ))
  have hlarge := (hr.aleph0_le.trans_lt (cantor κ)).trans_eq hi.symm
  have ho : #(Option I) ≤ 2 ^ κ := by
    rw [mk_option, add_eq_max hlarge.le, max_eq_left (one_le_aleph0.trans hlarge.le), hi]
  obtain ⟨A, ha⟩ := independent_matrix hr ho (mk_index κ)
    ((mk_index κ).le.trans (le_succ κ)) (mk_index κ).le (id : Hat (Index κ) (Index κ))
  obtain ⟨F, hf, hact, hl⟩ := regular_start ha hr
  obtain ⟨e⟩ := index_embedding
    ((mk_requirements hr.aleph0_le (mk_index κ) (mk_index κ).le).trans_eq hi.symm)
  obtain ⟨G, hg, hn, ht⟩ := Construction.resolve_all hact (rows_independent ha)
    hlarge (invFun e)
  obtain ⟨p, hp⟩ := exists_ultrafilter_iff.mpr hn
  have hpf : (p : Filter (Index κ)) ≤ F := hp.trans hg
  let u : Uniform (Index κ) κ :=
    ⟨p, uniform_of_le hr (mk_index κ) (hpf.trans hf)⟩
  refine ⟨p, ?_, A.tag none, fun i ↦ hpf (hl i)⟩
  intro B hb
  obtain ⟨a, rfl⟩ := invFun_surjective e.injective B
  obtain ⟨D, hd, he⟩ := ht a p hp p.neBot hb
  exact exact_refinement (p := u) hr D hd _ he

end

end TopologyByExample.StarUltrafilters
