/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionDense
public import TopologyByExample.Theorems.ProductCovering

/-!
# Timing the move uniformly

For a countably compact domain the bad pairs of times form a closed set.
Near any given time we can therefore transfer membership in a smaller
neighbourhood at one time to membership in a larger one at a fixed time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace I] [T2Space X] [CountablyCompactSpace Y] [SecondCountableTopology I]
  {e : Y → X} {H : I × Y → X}

/-- A basic parameter neighbourhood suffices to control, simultaneously
for all points, the passage from one time to another. -/
theorem uniform_times (he : Continuous e) (hh : Continuous H)
    {U B : Set X} (ho : IsOpen U) (hsub : closure B ⊆ U) (r : I) :
    ∃ J ∈ countableBasis I, r ∈ J ∧
      ∀ s ∈ J, ∀ t ∈ J, ∀ z, H (s, z) = e z → H (t, z) ∈ B → e z ∈ U := by
  let bad : Set ((I × I) × Y) := {p | H (p.1.1, p.2) = e p.2 ∧
    H (p.1.2, p.2) ∈ closure B ∧ e p.2 ∉ U}
  have hbad : IsClosed bad :=
    (isClosed_eq (hh.comp (continuous_fst.fst.prodMk continuous_snd))
      (he.comp continuous_snd)).inter ((isClosed_closure.preimage
        (hh.comp (continuous_fst.snd.prodMk continuous_snd))).inter
          (ho.isClosed_compl.preimage (he.comp continuous_snd)))
  have hcl := ProductCovering.isClosedMap_fst_of_countablyCompactSpace _ hbad
  have hn : (r, r) ∉ Prod.fst '' bad := by
    rintro ⟨⟨⟨s, t⟩, z⟩, ⟨hs, ht, hz⟩, heq⟩
    change (s, t) = (r, r) at heq
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj heq
    exact hz (hs ▸ hsub ht)
  obtain ⟨V, hv, W, hw, h⟩ := mem_nhds_prod_iff.mp (hcl.isOpen_compl.mem_nhds hn)
  obtain ⟨J, hj, hr, hj'⟩ :=
    (isBasis_countableBasis I).mem_nhds_iff.mp (inter_mem hv hw)
  refine ⟨J, hj, hr, ?_⟩
  intro s hs t ht z hfix hmem
  by_contra hz
  exact h (show (s, t) ∈ V ×ˢ W from ⟨(hj' hs).1, (hj' ht).2⟩)
    ⟨((s, t), z), ⟨hfix, subset_closure hmem, hz⟩, rfl⟩

/-- Pick a moving time arbitrarily close to a time fixing the given point,
with uniform control for every other point meeting the same tests. -/
theorem timed_move [ConnectedSpace I] (m : Operator X) (he : Continuous e)
    (hh : Continuous H) {a : I} (h₀ : ∀ x, H (a, x) = e x)
    {U B : Set X} (ho : IsOpen U) (hb : IsOpen B) (hsub : closure B ⊆ U)
    {x : Y} (hx : e x ∈ B) {b : I} (hne : H (b, x) ≠ e x) :
    ∃ J ∈ countableBasis I, (∃ r ∈ J, H (r, x) = e x) ∧
      ∃ n, H (denseSeq I n, x) ≠ e x ∧ H (denseSeq I n, x) ∈ B ∧
        H (denseSeq I n, x) ∈ m.act (e x) B ∧
        ∀ z, (∃ s ∈ J, H (s, z) = e z) → H (denseSeq I n, z) ∈ B → e z ∈ U := by
  let F := {t | H (t, x) = e x}
  have hc : Continuous fun t ↦ H (t, x) :=
    hh.comp (continuous_id.prodMk continuous_const)
  have hf : IsClosed F := isClosed_eq hc continuous_const
  have hne' : F ≠ univ := fun h ↦ hne (show b ∈ F from h.symm ▸ mem_univ b)
  obtain ⟨r, hr⟩ := nonempty_frontier_iff.mpr ⟨⟨a, h₀ x⟩, hne'⟩
  rw [frontier_eq_closure_inter_closure, hf.closure_eq] at hr
  have hrx : H (r, x) = e x := hr.1
  obtain ⟨J, hj, hrj, hu⟩ := uniform_times he hh ho hsub r
  obtain ⟨hm, hm'⟩ := m.tend _ _ hb hx
  let V := J ∩ (fun t ↦ H (t, x)) ⁻¹' (B ∩ m.act (e x) B)
  have hv : IsOpen V := ((isBasis_countableBasis I).isOpen hj).inter
    ((hb.inter hm).preimage hc)
  have hrv : r ∈ V := ⟨hrj, show H (r, x) ∈ B ∩ m.act (e x) B by
    rw [hrx]; exact ⟨hx, hm'⟩⟩
  obtain ⟨n, ⟨hnj, hnb, hnm⟩, hn⟩ := (denseRange_denseSeq I).exists_mem_open
    (hv.inter hf.isOpen_compl) (mem_closure_iff.mp hr.2 V hv hrv)
  refine ⟨J, hj, ⟨r, hrj, hrx⟩, n, hn, hnb, hnm, ?_⟩
  rintro z ⟨s, hs, hz⟩
  exact hu s hs _ hnj z hz

end TopologyByExample.MonotoneContraction
