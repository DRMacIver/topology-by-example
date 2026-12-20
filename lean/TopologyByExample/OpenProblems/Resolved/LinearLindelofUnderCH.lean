/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Theorems.SparseTwin008
import TopologyByExample.Theorems.TinyBundle010

/-!
# Three consequences of linear Lindelöfness under CH

Under CH the Hausdorff first-countable theorem applies directly in the locally compact
case. A base of countable order gives the same conclusion by taking successively smaller
basic neighbourhoods. In the pseudocompact case, paracompactness then gives compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.LinearLindelofUnderCH

/-- The positive direction of TBE-OP-0362 follows without local compactness. -/
public theorem op0362 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit2Ch18To37.ArhangelskiiBuzyakovaLocallyCompactFirstCountableLinearlyLindelof := by
  intro X t h₂ _ hf hl
  exact LinearlyLindelof.lindelofSpace_of_ch h hl

/-- The example in TBE-OP-2592 would be Lindelöf, hence compact. -/
public theorem not_op2592 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ SetTheoreticFlagship.PseudocompactFirstCountableLinearlyLindelof := by
  rintro ⟨X, t, h₂, hr, hp, hf, hl, hn⟩
  have := LinearlyLindelof.lindelofSpace_of_ch h hl
  have : CountablyCompactSpace X :=
    countablyCompactSpace_of_pseudocompact_of_countablyParacompact
  exact hn compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- The positive direction of TBE-OP-1265, using a decreasing sequence in the given base. -/
public theorem op1265 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit2Ch18To37.ArhangelskiiBuzyakovaBaseOfCountableOrderLinearlyLindelof := by
  rintro X t hr h₁ hl ⟨B, hb, horder⟩
  suffices FirstCountableTopology X from LinearlyLindelof.lindelofSpace_of_ch h hl
  constructor
  intro x
  by_cases hx : IsOpen ({x} : Set X)
  · rw [(isOpen_singleton_iff_nhds_eq_pure x).1 hx]
    infer_instance
  let I := {U : Set X // U ∈ B ∧ x ∈ U}
  have smaller (U : I) : ∃ V : I, V.val ⊂ U.val := by
    obtain ⟨y, hy, hne⟩ : ∃ y ∈ U.val, y ≠ x := by
      by_contra! hn
      exact hx ((Set.eq_singleton_iff_unique_mem.mpr ⟨U.property.2, hn⟩) ▸
        hb.isOpen U.property.1)
    obtain ⟨V, hv, hvx, hsub⟩ := hb.exists_subset_of_mem_open
      (show x ∈ U.val \ {y} from ⟨U.property.2, Ne.symm hne⟩)
      ((hb.isOpen U.property.1).sdiff isClosed_singleton)
    exact ⟨⟨V, hv, hvx⟩, fun z hz ↦ (hsub hz).1, fun hh ↦ (hsub (hh hy)).2 rfl⟩
  choose f hf using smaller
  obtain ⟨U, hu, hux, _⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  let seq : ℕ → I := Nat.rec ⟨U, hu, hux⟩ (fun _ a ↦ f a)
  have cofinal := horder x (fun n ↦ (seq n).val)
    (fun n ↦ ⟨(seq n).property.1, (seq n).property.2, hf (seq n)⟩)
  have basis : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ (seq n).val) := by
    constructor
    intro s
    constructor
    · intro hs
      obtain ⟨V, hv, ho, hmem⟩ := mem_nhds_iff.mp hs
      obtain ⟨n, hn⟩ := cofinal V ho hmem
      exact ⟨n, trivial, hn.trans hv⟩
    · rintro ⟨n, _, hn⟩
      exact mem_of_superset ((hb.isOpen (seq n).property.1).mem_nhds (seq n).property.2) hn
  exact basis.isCountablyGenerated

end TopologyByExample.OpenProblems.Resolved.LinearLindelofUnderCH
