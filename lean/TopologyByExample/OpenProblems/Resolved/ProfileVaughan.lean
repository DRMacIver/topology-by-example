/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Normality of ω-bounded subspaces of groups of countable tightness

Take the quotients between points of two disjoint closed sets. The
identity misses the closure of each countable set of quotients by
compactness, and therefore misses the closure of all quotients. This
gives disjoint open neighbourhoods. Vaughan's first-countable space
now answers TBE-OP-11240.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileVaughan

variable {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CountablyTightSpace G]

/-- In a Hausdorff group of countable tightness, every ω-bounded
subspace is normal. -/
public theorem normal {e : X → G} (he : IsEmbedding e)
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) : NormalSpace X := by
  constructor
  intro A B ha hb hd
  let f (p : X × X) := (e p.1)⁻¹ * e p.2
  have hf : Continuous f :=
    (he.continuous.comp continuous_fst).inv.mul (he.continuous.comp continuous_snd)
  let D := f '' (A ×ˢ B)
  have hout : (1 : G) ∉ D := by
    rintro ⟨⟨a, b⟩, ⟨ha, hb⟩, e'⟩
    have h : a = b := he.injective (inv_mul_eq_one.mp e')
    exact disjoint_left.mp hd ha (h.symm ▸ hb)
  have hsep : (1 : G) ∉ closure D := by
    intro hc
    obtain ⟨C, hC, hct, hcl⟩ := CountablyTightSpace.out D _ hc
    have pick (c : C) : ∃ t ∈ A ×ˢ B, f t = c.val := hC c.property
    choose t ht ht' using pick
    have : Countable C := hct
    let L := range (fun c ↦ (t c).1)
    let R := range (fun c ↦ (t c).2)
    have hk := ((h L (countable_range _)).prod (h R (countable_range _))).image hf
    have hsub : C ⊆ f '' (closure L ×ˢ closure R) := by
      intro c hc
      exact ⟨t ⟨c, hc⟩, ⟨subset_closure (mem_range_self _),
        subset_closure (mem_range_self _)⟩, ht' _⟩
    have hL : L ⊆ A := range_subset_iff.mpr fun c ↦ (ht c).1
    have hR : R ⊆ B := range_subset_iff.mpr fun c ↦ (ht c).2
    exact hout (image_mono (prod_mono (closure_minimal hL ha) (closure_minimal hR hb))
      (closure_minimal hsub hk.isClosed hcl))
  have hc : Continuous (fun g : G × G ↦ g.1 * g.2⁻¹) :=
    continuous_fst.mul continuous_snd.inv
  have hmem := hc.continuousAt (x := ((1 : G), 1))
    (isClosed_closure.isOpen_compl.mem_nhds
      (show (1 : G) * 1⁻¹ ∈ (closure D)ᶜ by simpa using hsep))
  rw [nhds_prod_eq] at hmem
  obtain ⟨U, hu, V, hv, huv⟩ := mem_prod_iff.mp hmem
  obtain ⟨U', hu', huo, h1⟩ := mem_nhds_iff.mp hu
  obtain ⟨V', hv', hvo, h2⟩ := mem_nhds_iff.mp hv
  let W (a : X) (S : Set G) := (fun x ↦ (e a)⁻¹ * e x) ⁻¹' S
  have ho (a : X) (S : Set G) (hs : IsOpen S) : IsOpen (W a S) :=
    hs.preimage (continuous_const.mul he.continuous)
  refine ⟨⋃ a ∈ A, W a U', ⋃ b ∈ B, W b V',
    isOpen_biUnion fun a _ ↦ ho a _ huo, isOpen_biUnion fun b _ ↦ ho b _ hvo,
    fun a ha ↦ mem_iUnion₂.mpr ⟨a, ha, by simpa [W] using h1⟩,
    fun b hb ↦ mem_iUnion₂.mpr ⟨b, hb, by simpa [W] using h2⟩, disjoint_left.mpr ?_⟩
  intro x hx hy
  obtain ⟨a, ha, hx⟩ := mem_iUnion₂.mp hx
  obtain ⟨b, hb, hy⟩ := mem_iUnion₂.mp hy
  refine huv (a := ((e a)⁻¹ * e x, (e b)⁻¹ * e x)) ⟨hu' hx, hv' hy⟩
    (subset_closure ?_)
  exact ⟨(a, b), ⟨ha, hb⟩, by simp [f, mul_assoc]⟩

/-- Vaughan's space cannot embed in any Hausdorff sequential group. -/
public theorem op11240 : JournalFollowUps.FirstCountableTychonoffNotEmbedInSeqGroupZfc := by
  refine ⟨VaughanSpace, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, g, t, e, hg, ht, hs, he⟩
  have : CountablyTightSpace G := CompactHausdorff.sequential_countablyTight
  exact VaughanSpace.not_normalSpace
    (normal he fun _ ↦ VaughanSpace.isCompact_closure_of_countable)

assert_standard_axioms op11240

end TopologyByExample.OpenProblems.Resolved.ProfileVaughan
