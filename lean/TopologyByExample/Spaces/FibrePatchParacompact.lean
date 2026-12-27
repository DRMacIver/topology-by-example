/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchExpansion
public import TopologyByExample.Theorems.Paracompactness

/-!
# Countable paracompactness forces regularity of the labels

If no closed label neighbourhood fits in a given open set, the bad
parts of the neighbourhood closures decrease to the empty set.
Expanding their preimages on the carrier contradicts the selection test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Carrier

open Set Topology TopologicalSpace Filter

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  (D : Carrier Y)
variable [T2Space Y]

theorem regular_of_paracompact (h : D.system.Rich) [CountablyParacompactSpace D.Space] :
    RegularSpace Y := by
  refine .of_exists_mem_nhds_isClosed_subset fun y U hu ↦ ?_
  let F (n : ℕ) := closure (base y n) ∩ (interior U)ᶜ
  have hc (n : ℕ) : IsClosed (F n) := isClosed_closure.inter isOpen_interior.isClosed_compl
  have hm : Antitone (base y) :=
    (nhds_basis_opens y).exists_antitone_subbasis.choose_spec.2.antitone
  have ha : Antitone F := fun _ _ he ↦ inter_subset_inter_left _ (closure_mono (hm he))
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun z hz ↦ ?_
    by_cases e : z = y
    · subst z
      exact (mem_iInter.mp hz 0).2 (mem_interior_iff_mem_nhds.mpr hu)
    obtain ⟨A, B, ho, hp, hy, hz', hd⟩ := t2_separation (Ne.symm e)
    obtain ⟨n, hn⟩ := (base_shrink (ho.mem_nhds hy)).exists
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp (mem_iInter.mp hz n).1 B hp hz'
    exact disjoint_left.mp hd (hn hw') hw
  let q := D.system.label ∘ (Subtype.val : D.Space → D.system.Space)
  have hq : Continuous q := D.system.continuous_label.comp continuous_subtypeVal
  have he' : ⋂ n, q ⁻¹' F n = ∅ := by rw [← preimage_iInter, he, preimage_empty]
  obtain ⟨G, hg, hf, ht, hn⟩ := CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
    (fun n ↦ (hc n).preimage hq) (fun _ _ h' ↦ preimage_mono (ha h')) he'
  have hsmall : ∃ n, F n = ∅ := by
    by_contra! hh
    choose b hb using hh
    have hx := D.limit_expanded h hg ht (b := b) (y := y) (fun n x e ↦ hf n
      (show D.system.label x.val ∈ F n from e.symm ▸ hb n))
      (fun n ↦ (hb n).1)
    exact hx.ne_empty hn
  obtain ⟨n, hn⟩ := hsmall
  refine ⟨closure (base y n), mem_of_superset ((base_open y n).mem_nhds (base_mem y n))
    subset_closure, isClosed_closure, fun z hz ↦ ?_⟩
  by_contra h'
  have hx : z ∈ F n := ⟨hz, fun e ↦ h' (interior_subset e)⟩
  exact notMem_empty _ (hn ▸ hx)

end TopologyByExample.FibrePatches.Carrier
