/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Spaces.NovakSquare
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Closed embeddings into countably compact groups

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
Open Problem 9.12.3, ask whether every countably compact Tychonoff space embeds
as a closed subspace of a countably compact topological group.

Two sequences in a closed subspace of such a group must agree on the existence
of a limit along some free ultrafilter. Indeed the product sequence converges
along some free ultrafilter, and then either factor can be recovered from the
other by cancellation.

We adapt the partition of βℕ in J. Novák, *On the Cartesian Product of Two Compact
Spaces*, Fund. Math. 40 (1953), Theorem 3, pp. 110–111. Extend the selection in
`NovakSpace` to meet each free orbit of the adjacent-integer involution exactly
once. The sequences of principal points in the original and swapped order then
have complementary sets of free ultrafilters along which they converge.

The same example rules out the closed embeddings in Comfort's Question 1B.9.
The companion module answers both parts of his Question 1B.8 without assuming
closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0864

open ArhangelskiiTkachenkoGroups2 Opit1GeneralContinuaAlgCp
open NovakAccumulation NovakSpace NovakInvolution

/-- A closed embedding preserves and reflects existence of a limit along an ultrafilter. -/
private theorem exists_limit_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsClosedEmbedding e) (u : ℕ → X) (p : Ultrafilter ℕ) :
    (∃ x, Tendsto u p (𝓝 x)) ↔ ∃ y, Tendsto (e ∘ u) p (𝓝 y) := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨e x, he.tendsto_nhds_iff.mp hx⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hy
      (Eventually.of_forall fun n => mem_range_self (u n))
    exact ⟨x, he.tendsto_nhds_iff.mpr hy⟩

/-- In a closed subspace of a countably compact group, any two sequences agree
on existence of a limit along some free ultrafilter. -/
theorem exists_matching_limits {X G : Type*} [TopologicalSpace X] [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CountablyCompactSpace G]
    {e : X → G} (he : IsClosedEmbedding e) (a b : ℕ → X) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ((∃ x, Tendsto a p (𝓝 x)) ↔ ∃ y, Tendsto b p (𝓝 y)) := by
  let u := e ∘ a
  let v := e ∘ b
  obtain ⟨g, _, hg⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n => u n * v n) (Eventually.of_forall fun _ => mem_univ _)
  obtain ⟨p, hp, hprod⟩ := mapClusterPt_iff_ultrafilter.mp hg
  refine ⟨p, hp, ?_⟩
  rw [exists_limit_iff he a p, exists_limit_iff he b p]
  constructor
  · rintro ⟨h, hh⟩
    exact ⟨h⁻¹ * g, by simpa only [u, v, inv_mul_cancel_left] using hh.inv.mul hprod⟩
  · rintro ⟨k, hk⟩
    exact ⟨g * k⁻¹, by simpa only [u, v, mul_inv_cancel_right] using hprod.mul hk.inv⟩

/-- In each orbit missed by the original selection choose the point containing the evens. -/
private noncomputable def witness : Set (Ultrafilter ℕ) :=
  underlying ∪ {p | extension p ∉ underlying ∧ {n | n % 2 = 0} ∈ p}

/-- Novák's selection already provides accumulation points for infinite ambient subsets. -/
private theorem witness_countablyCompact : CountablyCompactSpace witness := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun _ _ hB => ?_
  obtain ⟨p, hp, ha⟩ := NovakSpace.exists_accPt hB
  exact ⟨p, Or.inl hp, ha⟩

/-- Every free orbit contributes exactly one point. -/
private theorem extension_mem_witness {p : Ultrafilter ℕ} (hp : p ∉ principals) :
    extension p ∈ witness ↔ p ∉ witness := by
  have hdisj (h : p ∈ underlying) (hs : extension p ∈ underlying) : False :=
    disjoint_left.mp selected_disjoint_image
      (hs.resolve_left (mt (extension_mem_principals_iff p).mp hp))
      ⟨p, h.resolve_left hp, rfl⟩
  let E : Set ℕ := {n | n % 2 = 0}
  have hE : E ∈ extension p ↔ E ∉ p := by
    have hswap : swap ⁻¹' E = Eᶜ := Set.ext swap_even
    change swap ⁻¹' E ∈ p ↔ E ∉ p
    rw [hswap, Ultrafilter.compl_mem_iff_notMem]
  change (extension p ∈ underlying ∨ extension (extension p) ∉ underlying ∧ E ∈ extension p) ↔
    ¬ (p ∈ underlying ∨ extension p ∉ underlying ∧ E ∈ p)
  rw [extension_involutive, hE]
  tauto

/-- A sequence in a subspace of a Hausdorff space has a limit there exactly when
its given ambient limit belongs to the subspace. -/
private theorem exists_limit_subtype_iff {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Set X} {u : ℕ → S} {p : Ultrafilter ℕ} {x : X}
    (hu : Tendsto (fun n => (u n).val) p (𝓝 x)) :
    (∃ y, Tendsto u p (𝓝 y)) ↔ x ∈ S := by
  constructor
  · rintro ⟨y, hy⟩
    rw [tendsto_nhds_unique hu (tendsto_subtype_rng.mp hy)]
    exact y.property
  · exact fun hx => ⟨⟨x, hx⟩, tendsto_subtype_rng.mpr hu⟩

/-- The enlarged Novák space has no closed embedding into a countably compact group. -/
private theorem not_closedEmbedding {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CountablyCompactSpace G] (e : witness → G) :
    ¬ IsClosedEmbedding e := by
  intro he
  let a : ℕ → witness := fun n => ⟨pure n, Or.inl (Or.inl (mem_range_self n))⟩
  obtain ⟨p, hp, hab⟩ := exists_matching_limits he a (a ∘ swap)
  have hfree : p ∉ principals := by
    rintro ⟨n, rfl⟩
    exact lt_irrefl n (Ultrafilter.mem_pure.mp (hp (eventually_gt_atTop n)))
  have ha : Tendsto (fun n => (a n).val) p (𝓝 p) := p.tendsto_pure_self
  have hb : Tendsto (fun n => ((a ∘ swap) n).val) p (𝓝 (extension p)) := by
    simpa only [Function.comp_def, extension_pure, a] using
      (continuous_extension.tendsto p).comp p.tendsto_pure_self
  rw [exists_limit_subtype_iff ha, exists_limit_subtype_iff hb, extension_mem_witness hfree] at hab
  exact iff_not_self hab

/-- TBE-OP-0864. Some countably compact Tychonoff space has no closed embedding
into any countably compact Hausdorff topological group. -/
theorem disproved : ¬ CountablyCompactTychonoffClosedInCountablyCompactGroup := by
  intro h
  obtain ⟨G, _, _, e, _, _, _, he⟩ := h witness inferInstance witness_countablyCompact
  exact not_closedEmbedding e he

/-- TBE-OP-2828. A free countably compact abelian group with a closed copy of the
given countably compact Tychonoff space need not exist. -/
theorem not_freeClosed : ¬ ComfortVanMillFreeCountablyCompactAbelianGroupClosed := by
  intro h
  apply disproved
  intro X _ hX hc
  obtain ⟨G, _, _, i, hfree, hi⟩ := h X hX hc
  exact ⟨G, inferInstance, inferInstance, i, hfree.1, hfree.2.1, hfree.2.2.1, hi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0864
