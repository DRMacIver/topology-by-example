/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Algebra.Group.Basic

/-!
# Lindelöf Hausdorff paratopological groups have countable Hausdorff number

Let `L` be a Hausdorff paratopological group (multiplication jointly continuous) that is a
Lindelöf space, and let `U` be an open neighbourhood of `1`. We show that there is a countable
family `(W k)` of open neighbourhoods of `1` such that every `y` with `y ∈ W k * (W k)⁻¹` for all
`k` lies in `U`. In M. Tkachenko's terminology the *Hausdorff number* `Hs L` is countable; this
is stated in M. Tkachenko, *Topology Appl.* 156 (2009), Proposition 2.4, and quoted in
M. Tkachenko's 2019 report in *Questions Answers Gen. Topology* 37. We did not read the 2009
paper: the argument below is a reconstruction (outlined in a literature report written with
OpenAI Codex), not taken from it.

For `x ∉ U`, the Hausdorff property gives an open `V ∋ 1` with `x V ∩ V = ∅`, and joint
continuity gives an open `W ∋ 1` with `W W ⊆ V`; then no point of `x W` lies in `W W⁻¹`.
The closed set `Uᶜ` is Lindelöf, so countably many of the open sets `x W` cover it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1927

open Set Filter Topology

universe u

variable {L : Type u} [Group L] [TopologicalSpace L]

/-- In a Hausdorff group with jointly continuous multiplication, a point `x ≠ 1` has an open
neighbourhood `W` of `1` such that no point of `x W` lies in `W W⁻¹`. -/
theorem exists_nhd_not_mem_mul_inv [T2Space L]
    (hL : Continuous fun p : L × L => p.1 * p.2) {x : L} (hx : x ≠ 1) :
    ∃ W : Set L, IsOpen W ∧ (1 : L) ∈ W ∧
      ∀ w ∈ W, ∀ a ∈ W, ∀ b ∈ W, x * w * b ≠ a := by
  obtain ⟨P, Q, hP, hQ, hxP, h1Q, hPQ⟩ := t2_separation hx
  have hleft : Continuous fun z : L => x * z := hL.comp (continuous_const.prodMk continuous_id)
  set V : Set L := Q ∩ (fun z => x * z) ⁻¹' P with hV
  have hVo : IsOpen V := hQ.inter (hP.preimage hleft)
  have h1V : (1 : L) ∈ V := ⟨h1Q, by simpa using hxP⟩
  have hmem : (fun p : L × L => p.1 * p.2) ⁻¹' V ∈ 𝓝 ((1 : L), (1 : L)) :=
    hL.continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hmem
  refine ⟨interior (u ∩ v), isOpen_interior,
    mem_interior_iff_mem_nhds.2 (inter_mem hu hv), ?_⟩
  intro w hw a ha b hb hab
  have hw' := interior_subset hw
  have ha' := interior_subset ha
  have hb' := interior_subset hb
  have hwb : w * b ∈ V := huv (mk_mem_prod hw'.1 hb'.2)
  have ha1 : a * 1 ∈ V := huv (mk_mem_prod ha'.1 (mem_of_mem_nhds hv))
  rw [mul_one] at ha1
  have hxP' : x * (w * b) ∈ P := hwb.2
  rw [← mul_assoc, hab] at hxP'
  exact hPQ.ne_of_mem hxP' ha1.1 rfl

/-- **Countable Hausdorff number.** In a Lindelöf Hausdorff group with jointly continuous
multiplication, every open neighbourhood `U` of `1` admits a countable family `W` of open
neighbourhoods of `1` such that `⋂ k, W k * (W k)⁻¹ ⊆ U` (stated with `y * b = a` in place of
`y = a * b⁻¹`). -/
theorem exists_countable_mul_inv_subset [T2Space L] [LindelofSpace L]
    (hL : Continuous fun p : L × L => p.1 * p.2) {U : Set L} (hU : IsOpen U) (h1U : (1 : L) ∈ U) :
    ∃ (κ : Type u) (_ : Countable κ) (W : κ → Set L), (∀ k, IsOpen (W k) ∧ (1 : L) ∈ W k) ∧
      ∀ y : L, (∀ k, ∃ a ∈ W k, ∃ b ∈ W k, y * b = a) → y ∈ U := by
  have hW : ∀ x : (Uᶜ : Set L), ∃ W : Set L, IsOpen W ∧ (1 : L) ∈ W ∧
      ∀ w ∈ W, ∀ a ∈ W, ∀ b ∈ W, (x : L) * w * b ≠ a := fun x =>
    exists_nhd_not_mem_mul_inv hL (fun h => x.property (h ▸ h1U))
  choose W hWo hW1 hWx using hW
  have hinv : ∀ x : L, Continuous fun z : L => x⁻¹ * z := fun x =>
    hL.comp (continuous_const.prodMk continuous_id)
  obtain ⟨r, hr, hcover⟩ := hU.isClosed_compl.isLindelof.elim_countable_subcover
    (fun x : (Uᶜ : Set L) => (fun z => (x : L)⁻¹ * z) ⁻¹' W x)
    (fun x => (hWo x).preimage (hinv x))
    (fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, by simpa using hW1 ⟨x, hx⟩⟩)
  have : Countable r := hr.to_subtype
  refine ⟨r, inferInstance, fun k => W k, fun k => ⟨hWo k, hW1 k⟩, ?_⟩
  intro y hy
  by_contra hyU
  obtain ⟨x, hxr, hyx⟩ := mem_iUnion₂.1 (hcover hyU)
  obtain ⟨a, ha, b, hb, hab⟩ := hy ⟨x, hxr⟩
  refine hWx x _ hyx a ha b hb ?_
  simpa [mul_assoc] using hab

end TopologyByExample.OpenProblems.Solutions.TbeOp1927
