/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionNonregular

/-!
# Relatively closed neighbourhoods on an ordinary interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule} {D : Set (Line I)}

/-- Where the ordinary projection is somewhere dense, every relative
closed neighbourhood contains the trace of an ordinary neighbourhood. -/
theorem relative_interval (hi : Thin I) {O : Set ℝ} (ho : IsOpen O)
    (hd : O ⊆ closure (val '' D)) {x : D} (hx : x.val.val ∈ O)
    {C : Set D} (hc : IsClosed C) (hn : C ∈ 𝓝 x) :
    ∃ W ∈ 𝓝 x.val.val, ∀ y : D, y.val.val ∈ W → y ∈ C := by
  obtain ⟨V, hv, hp, hV⟩ := mem_nhds_iff.mp hn
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hp
  obtain ⟨a, b, h, F, hf, hs⟩ := around (hu.mem_nhds (show x.val ∈ U from hV))
  refine ⟨Ioo a b ∩ O, inter_mem (isOpen_Ioo.mem_nhds h) (ho.mem_nhds hx), ?_⟩
  rintro y ⟨hy, hy'⟩
  by_contra he
  obtain ⟨A, ha, hea⟩ := isOpen_induced_iff.mp hc.isOpen_compl
  have hyA : y.val ∈ A := show y ∈ Subtype.val ⁻¹' A from hea.symm ▸ he
  obtain ⟨z, hz, ht⟩ := right (ha.mem_nhds hyA)
  let W := Ioo a b ∩ O ∩ Ioo y.val.val z
  have hw : IsOpen W := (isOpen_Ioo.inter ho).inter isOpen_Ioo
  have hnw : W.Nonempty := by
    obtain ⟨u, v, h', hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      ((isOpen_Ioo.inter ho).mem_nhds (show y.val.val ∈ Ioo a b ∩ O from ⟨hy, hy'⟩))
    obtain ⟨w, hw', hw''⟩ := exists_between (lt_min h'.2 hz)
    exact ⟨w, hsub ⟨h'.1.trans hw', (lt_min_iff.mp hw'').1⟩, hw', (lt_min_iff.mp hw'').2⟩
  have hs' : I.small x.val.val (insert x.val.val F) :=
    I.union (I.countable (countable_singleton _)) hf.small
  obtain ⟨w, hw', hw''⟩ := not_subset.mp fun sub ↦ hi hs' hw sub hnw
  obtain ⟨_, ⟨⟨⟨hb', _⟩, ht'⟩, hn'⟩, p, hp', rfl⟩ :=
    mem_closure_iff.mp (hd hw'.1.2) _ (hw.sdiff hf.closed) ⟨hw', hw''⟩
  have hpc : (⟨p, hp'⟩ : D) ∈ C := hv (hs ⟨hb', fun hpf ↦ hn' (mem_insert_of_mem _ hpf)⟩)
  have hpa : (⟨p, hp'⟩ : D) ∈ Subtype.val ⁻¹' A := ht ⟨ht'.1.le, ht'.2⟩
  exact (show (⟨p, hp'⟩ : D) ∈ Cᶜ from hea ▸ hpa) hpc

end TopologyByExample.LeftDeletion.Line
