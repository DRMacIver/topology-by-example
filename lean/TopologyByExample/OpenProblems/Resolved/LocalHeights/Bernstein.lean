/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.LocalHeights.Rows
import TopologyByExample.Spaces.BernsteinMichaelLine
import Mathlib.Tactic

/-!
# A point-countable k-network with no point-countable cs* network

Use the Bernstein Michael line as the Lindelöf label space. Given countably
many tests for the vertical sequences, project them onto the usual real line
and choose countable dense subsets of the projections. A Bernstein point
outside their union is isolated in the label space. Thus we can meet every
test touching its column with points whose labels converge to it in the
usual topology but have no accumulation point in the label space.

Claude (Anthropic's AI model) suggested the Bernstein argument in review.
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.LocalHeights

open Space Opit2Ch01To17 BernsteinMichaelLine BernsteinUncountableClosed

private theorem isolated (x : Pt) (hx : x.val ∈ bern) : IsOpen ({x} : Set Pt) := by
  intro y hy h
  exact (h ((mem_singleton_iff.mp hy).symm ▸ hx)).elim

private theorem usual {U : Set ℝ} (hu : IsOpen U) : IsOpen (Pt.val ⁻¹' U) :=
  fun _ hx _ ↦ ⟨U, hu, hx, subset_rfl⟩

private theorem label_basis :
    ∃ B : Set (Set Pt), IsTopologicalBasis B ∧ ∀ x, {U ∈ B | x ∈ U}.Countable := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis ℝ
  let C := Set.preimage Pt.val '' B
  refine ⟨C ∪ (fun x ↦ {x}) '' (Pt.val ⁻¹' bern), ?_, ?_⟩
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ (⟨U, hu, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact usual (hb.isOpen hu)
      · exact isolated x hx
    intro x U hx hu
    by_cases h : x.val ∈ bern
    · exact ⟨{x}, Or.inr ⟨x, h, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
    obtain ⟨V, hv, hxv, hs⟩ := hu x hx h
    obtain ⟨W, hw, hxw, ht⟩ := hb.exists_subset_of_mem_open hxv hv
    exact ⟨_, Or.inl (mem_image_of_mem _ hw), hxw, (preimage_mono ht).trans hs⟩
  · intro x
    apply ((hc.image (Set.preimage Pt.val)).insert {x}).mono
    rintro U ⟨(h | ⟨y, _, rfl⟩), hx⟩
    · exact Or.inr h
    · exact Or.inl (by rw [show x = y from hx])

private theorem obstruction :
    ¬ ∃ Q : Set (Set (Space Pt)), Q.Countable ∧ Catches Q := by
  classical
  rintro ⟨Q, hq, hc⟩
  let T (A : Set (Space Pt)) := {x : ℝ | ∃ k, dot ⟨x⟩ k ∈ A}
  choose D hd hs hcl using fun A ↦ exists_countable_dense_subset (T A)
  obtain ⟨a, ha, hout⟩ := not_subset.mp (show ¬ bern ⊆ ⋃ A ∈ Q, D A from
    fun h ↦ not_countable_bern ((hq.biUnion fun A _ ↦ hd A).mono h))
  let R := {A ∈ Q | a ∈ T A}
  obtain ⟨A, hA, _, hit⟩ := hc univ isOpen_univ (mem_univ _) ⟨a⟩
  obtain ⟨e, he⟩ := (hq.mono (show R ⊆ Q from fun _ h ↦ h.1)).exists_eq_range
    ⟨A, hA, hit⟩
  obtain ⟨W, hw⟩ := (𝓝 a).exists_antitone_basis
  have pick (n : ℕ) : ∃ b ∈ W n, b ≠ a ∧ ∃ k, dot ⟨b⟩ k ∈ e n := by
    have hn : e n ∈ R := he.symm ▸ mem_range_self n
    obtain ⟨V, hv, ho, hav⟩ := mem_nhds_iff.mp (hw.mem n)
    obtain ⟨b, hb, hd'⟩ := mem_closure_iff.mp (hcl _ hn.2) V ho hav
    exact ⟨b, hv hb, fun h ↦ hout (mem_iUnion₂.mpr ⟨_, hn.1, h ▸ hd'⟩), hs _ hd'⟩
  choose b hb hne k hk using pick
  let s (n : ℕ) : Pt := ⟨b n⟩
  have hclosed := closed_range (s := s) k fun z ↦ by
    by_cases hz : z.val = a
    · refine ⟨{z}, isolated z (hz.symm ▸ ha), rfl, Eventually.of_forall fun n h ↦ ?_⟩
      exact hne n ((congrArg Pt.val (mem_singleton_iff.mp h)).trans hz)
    obtain ⟨U, V, hu, hv, hzu, hav, hdv⟩ := t2_separation hz
    obtain ⟨m, hm⟩ := hw.mem_iff.mp (hv.mem_nhds hav)
    exact ⟨_, usual hu, hzu, (eventually_ge_atTop m).mono fun n hn h ↦
      Set.disjoint_left.mp hdv h (hm (hw.antitone hn (hb n)))⟩
  have ht : top ∈ (range fun n ↦ dot (s n) (k n))ᶜ := by rintro ⟨n, h⟩; cases h
  obtain ⟨F, hf, hsub, hf'⟩ := hc _ hclosed.isOpen_compl ht ⟨a⟩
  obtain ⟨n, rfl⟩ := show F ∈ range e from he ▸ (show F ∈ R from ⟨hf, hf'⟩)
  exact hsub (hk n) (mem_range_self n)

attribute [local instance] BernsteinMichaelLine.lindelofSpace

private local instance : Nonempty Pt := ⟨⟨0⟩⟩

private local instance : FirstCountableTopology Pt := by
  obtain ⟨_, hb, hc⟩ := label_basis
  exact ⟨fun z ↦ HasCountableBasis.isCountablyGenerated ⟨hb.nhds_hasBasis (a := z), hc z⟩⟩

/-- TBE-OP-1386 fails in ZFC. -/
public theorem not_op1386 : ¬ LiuTanakaFrechetPointCountableKNetworkNoSOmegaOne := by
  obtain ⟨_, hb, hc⟩ := label_basis
  intro H
  obtain ⟨_, hp, hq⟩ := H (Space Pt) inferInstance inferInstance inferInstance
    (network hb hc) no_fan
  exact obstruction (of_cs hp hq)

/-- TBE-OP-1039 fails in ZFC. -/
public theorem not_op1039 : ¬ LiuTanakaFrechetStratifiablePointCountableKNetworkLasnev := by
  obtain ⟨_, hb, hc⟩ := label_basis
  intro H
  obtain ⟨_, _, f, _, hf, hcl, hs⟩ := H (Space Pt) stratifiable inferInstance (network hb hc)
  exact obstruction (of_closed f hf hcl hs)

end TopologyByExample.OpenProblems.Resolved.LocalHeights
