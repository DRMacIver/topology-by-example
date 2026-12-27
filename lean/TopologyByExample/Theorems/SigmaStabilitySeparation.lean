/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaStabilitySlices

/-!
# Second countable Urysohn targets over weakly Lindelöf spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaStability

variable {X H Y : Type} [TopologicalSpace X] [TopologicalSpace H] [TopologicalSpace Y]
  [PSpace H] [WeaklyLindelofSpace X] {f : X × H → Y}

theorem avoid_pair (hf : Continuous f) {B C : Set Y} (hb : IsOpen B) (hc : IsOpen C)
    (hd : Disjoint (closure B) (closure C)) (h : H) :
    {k | ∀ x, ¬(f (x, k) ∈ B ∧ f (x, h) ∈ C)} ∈ 𝓝 h := by
  let g (p : X × H) := (f p, f (p.1, h))
  have hg : Continuous g := hf.prodMk (hf.comp (continuous_fst.prodMk continuous_const))
  let U := (g ⁻¹' (closure B ×ˢ closure C))ᶜ
  have ho : IsOpen U := ((isClosed_closure.prod isClosed_closure).preimage hg).isOpen_compl
  have hm (x) : (x, h) ∈ U := fun t ↦ Set.disjoint_left.mp hd t.1 t.2
  have hs : closure U ⊆ (g ⁻¹' (B ×ˢ C))ᶜ :=
    closure_minimal (compl_subset_compl.mpr (preimage_mono (Set.prod_mono
      subset_closure subset_closure))) ((hb.prod hc).preimage hg).isClosed_compl
  exact mem_of_superset (weak_tube ho hm) fun k hk x ↦ hs (hk x)

/-- Weak Lindelöfness suffices for maps into a second countable Urysohn space. -/
theorem of_urysohn [SecondCountableTopology Y] [T25Space Y] (hf : Continuous f) :
    ConstantSlices f := by
  intro h
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Y
  let P := {p ∈ B ×ˢ B | Disjoint (closure p.1) (closure p.2)}
  have : Countable P := ((hc.prod hc).mono (sep_subset _ _)).to_subtype
  have hm (p : P) := avoid_pair hf (hb.isOpen p.property.1.1)
    (hb.isOpen p.property.1.2) p.property.2 h
  refine mem_of_superset (inter_nhds _ hm) fun k hk x ↦ ?_
  by_contra hn
  obtain ⟨U, ⟨hu, hou⟩, V, ⟨hv, hov⟩, hd⟩ :=
    (((nhds_basis_opens (f (x, k))).lift' (monotone_closure Y)).disjoint_iff
      ((nhds_basis_opens (f (x, h))).lift' (monotone_closure Y))).mp
      (disjoint_lift'_closure_nhds.mpr hn)
  obtain ⟨b, hB, hxb, hbs⟩ := hb.exists_subset_of_mem_open hu hou
  obtain ⟨c, hC, hxc, hcs⟩ := hb.exists_subset_of_mem_open hv hov
  let p : P := ⟨(b, c), ⟨hB, hC⟩, hd.mono (closure_mono hbs) (closure_mono hcs)⟩
  exact mem_iInter.mp hk p x ⟨hxb, hxc⟩

end TopologyByExample.SigmaStability
