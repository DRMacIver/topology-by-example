/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileSheets
public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A first-countable normal space outside sequential Hausdorff groups

In a countably tight Hausdorff group, quotients between corresponding
points of the two sheets would be bounded away from the identity.
Small closed translates could then contain no full fibre. They would
all have bounded preimages, which is impossible at an ordinal closed
under the bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileTwist

local notation "Ω" => OmegaOne

variable {A : Atlas} {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G]

private theorem misses [CountablyTightSpace G] {e : X A → G} (he : Continuous e)
    (hi : Function.Injective e) :
    (1 : G) ∉ closure (range fun x ↦ (e x)⁻¹ * e (flip x)) := by
  let f (x : X A) := (e x)⁻¹ * e (flip x)
  have hf : Continuous f := he.inv.mul (he.comp flip_continuous)
  intro h
  obtain ⟨D, hd, hc, hcl⟩ := CountablyTightSpace.out (range f) _ h
  choose p hp using fun d : D ↦ hd d.property
  have : Countable D := hc
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range fun d ↦ (p d).rank)
  have hs : D ⊆ f '' {x | x.rank ≤ a} := by
    intro d h
    exact ⟨p ⟨d, h⟩, ha (mem_range_self _), hp _⟩
  obtain ⟨⟨b, c⟩, _, heq⟩ :=
    closure_minimal hs ((compact_band A a).image hf).isClosed hcl
  have hv : c = (!c) := (X.mk.inj (hi (inv_mul_eq_one.mp heq))).2
  cases c <;> contradiction

omit [T2Space G] in
private theorem bounded (A : Atlas) {e : X A → G} (he : Continuous e)
    {U : Set G} (hu : IsClosed U)
    (hx : ∀ u ∈ U, ∀ v ∈ U, u⁻¹ * v ∉ range (fun x ↦ (e x)⁻¹ * e (flip x)))
    (p : X A) : ∃ a : Ω, ∀ y : X A, (e p)⁻¹ * e y ∈ U → y.rank ≤ a := by
  let C := (fun y ↦ (e p)⁻¹ * e y) ⁻¹' U
  have hc : IsClosed C := hu.preimage (continuous_const.mul he)
  have hk : IsCompact C := by
    by_contra h
    obtain ⟨a, _, _, h⟩ := full_fibre hc h id
    apply hx _ (h false) _ (h true)
    exact ⟨⟨a, false⟩, by simp [flip, mul_assoc]⟩
  obtain ⟨a, ha⟩ := (hk.image rank_continuous).bddAbove
  exact ⟨a, fun y hy ↦ ha (mem_image_of_mem _ hy)⟩

/-- No continuous injection of the two-sheeted space into a Hausdorff
group of countable tightness exists. -/
public theorem not_injective [CountablyTightSpace G] {e : X A → G} (he : Continuous e) :
    ¬ Function.Injective e := by
  intro hi
  have h := misses he hi
  have hf : Continuous (fun p : G × G ↦ p.1⁻¹ * p.2) :=
    continuous_fst.inv.mul continuous_snd
  have hm := hf.continuousAt (x := (1, 1))
    (isClosed_closure.isOpen_compl.mem_nhds
      (show (1 : G)⁻¹ * 1 ∈ (closure (range fun x ↦ (e x)⁻¹ * e (flip x)))ᶜ by
        simpa using h))
  rw [nhds_prod_eq] at hm
  obtain ⟨V, hv, W, hw, hvw⟩ := mem_prod_iff.mp hm
  obtain ⟨U, hu, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hv hw)
  have hx : ∀ u ∈ U, ∀ v ∈ U, u⁻¹ * v ∉ range (fun x ↦ (e x)⁻¹ * e (flip x)) :=
    fun u h v h' hh ↦ hvw (a := (u, v)) ⟨(hs h).1, (hs h').2⟩ (subset_closure hh)
  choose g hg using fun b ↦ bounded A he hc hx ⟨b, false⟩
  obtain ⟨a, ha, ht⟩ := A.twist univ not_bddAbove_univ g
  let y : X A := ⟨a, false⟩
  have hy : Continuous (fun x ↦ (e x)⁻¹ * e y) := he.inv.mul continuous_const
  have he' := hy.continuousAt (x := y) (show U ∈ 𝓝 ((e y)⁻¹ * e y) by simpa using hu)
  rw [show y = ⟨a, false⟩ from rfl, nhds_eq] at he'
  obtain ⟨b, hb, hb'⟩ := exists_Ioc_subset_of_mem_nhds (mem_map.mp he') ⟨⊥, (ht false).1⟩
  obtain ⟨x, ⟨_, hx⟩, hbx, hxa⟩ := (ht false).2 b hb
  have hi' : (e (chart A a false x))⁻¹ * e y ∈ U := hb' ⟨hbx, hxa.le⟩
  exact (ha x hxa).not_ge (hg x y (by simpa [chart, hx] using hi'))

/-- Under diamond a first-countable normal T₁ space need not embed
in any Hausdorff sequential group. -/
public theorem op11241 (h : OrdinalCombinatorics.Diamond) :
    JournalFollowUps.FirstCountableNormalNotEmbedInSeqGroupZfc := by
  obtain ⟨A⟩ := exists_atlas h
  refine ⟨X A, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, g, t, e, hg, ht, hs, he⟩
  have : CountablyTightSpace G := CompactHausdorff.sequential_countablyTight
  exact not_injective he.continuous he.injective

assert_standard_axioms op11241

end TopologyByExample.OpenProblems.Resolved.ProfileTwist
