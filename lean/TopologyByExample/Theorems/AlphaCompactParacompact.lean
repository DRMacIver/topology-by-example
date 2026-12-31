/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactLimits
public import TopologyByExample.Theorems.IsolatedRefinements
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact

/-!
# Ultrafilters and hereditarily paracompact spaces

On a countable support the closure of the support is hereditarily Lindelöf.
For an arbitrary set we use a point-finite open refinement on the non-limit
points instead. One can arrange for each member of the refinement to be
visited at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.CapturesLimits

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Given a point-finite family of sets outside the ultrafilter, a sequence
can stay in the prescribed decreasing members while eventually missing
each set of the family. -/
private theorem avoid {ι : Type*} {p : Ultrafilter X} {B : ℕ → Set X} (ha : Antitone B)
    (hb : ∀ n, B n ∈ p) {T : ι → Set X} (hf : ∀ y, {i | y ∈ T i}.Finite)
    (ht : ∀ i, T i ∉ p) :
    ∃ u : ℕ → X, (∀ n, u n ∈ B n) ∧ ∀ i, ∀ᶠ n in atTop, u n ∉ T i := by
  let P (a : ℕ × X) := a.2 ∈ B a.1
  let R (a b : ℕ × X) := a.1 < b.1 ∧ ∀ i, a.2 ∈ T i → b.2 ∉ T i
  have step (s : Finset (ℕ × X)) (_ : ∀ a ∈ s, P a) : ∃ b, P b ∧ ∀ a ∈ s, R a b := by
    let m := s.sup Prod.fst + 1
    let F := ⋃ a ∈ (s : Set (ℕ × X)), {i | a.2 ∈ T i}
    have hF : F.Finite := s.finite_toSet.biUnion fun _ _ ↦ hf _
    have hi : (⋂ i ∈ F, (T i)ᶜ) ∈ (p : Filter X) :=
      (biInter_mem hF).mpr fun i _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (ht i)
    obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem (hb m) hi)
    refine ⟨(m, y), hy, fun a h ↦ ⟨?_, fun i hi' ↦ ?_⟩⟩
    · exact Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) h)
    exact mem_iInter₂.mp hy' i (mem_iUnion₂.mpr ⟨a, h, hi'⟩)
  obtain ⟨f, hp, hr⟩ := exists_seq_of_forall_finset_exists P R step
  have hm : StrictMono fun n ↦ (f n).1 := fun m n h ↦ (hr m n h).1
  refine ⟨fun n ↦ (f n).2, fun n ↦ ha (hm.id_le n) (hp n), fun i ↦ ?_⟩
  by_cases h : ∃ m, (f m).2 ∈ T i
  · obtain ⟨m, h⟩ := h
    exact (eventually_gt_atTop m).mono fun n hn ↦ (hr m n hn).2 i h
  exact Eventually.of_forall (not_exists.mp h)

variable [HereditarilyParacompactSpace X]

/-- A countably supported ultrafilter may be studied inside the separable
closure of its support. -/
theorem three_of_paracompact (h : CapturesLimits X) : Space .three X := by
  apply three_of_ultrafilters
  intro x p hp C hc hcp
  have := hc.to_subtype
  have : SeparableSpace (closure C) :=
    ((denseRange_inclusion_iff (subset_closure (s := C))).mpr Subset.rfl).separableSpace'
  have : HereditarilyParacompactSpace (closure C) :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  have : HereditarilyLindelofSpace (closure C) :=
    hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact
  exact h.countableBasis hp isClosed_closure (mem_of_superset hcp subset_closure)
    fun _ _ _ hs ↦ lindelof_of_subset (hs.trans inter_subset_right)

/-- A point-finite refinement on the set of non-limits suffices even for
uncountable supports. -/
theorem frechet_of_paracompact (h : CapturesLimits X) : FrechetUrysohnSpace X := by
  constructor
  intro S x hx
  obtain ⟨p, hS, hp⟩ := mem_closure_iff_ultrafilter.mp hx
  obtain ⟨K, ha, hk, hs⟩ := h x p hp
  let A := {y ∈ K 0 | ¬(p : Filter X) ≤ 𝓝 y}
  have : ParacompactSpace A := HereditarilyParacompactSpace.out A
  choose U hm ho hn using fun y : A ↦ open_of_nonlimit y.property.2
  obtain ⟨V, hv, he, hf, hsub⟩ := precise_refinement
    (fun y ↦ (Subtype.val : A → X) ⁻¹' U y) (fun y ↦ (ho y).preimage continuous_subtypeVal)
    (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y, hm y⟩)
  let T (i : A) := Subtype.val '' V i
  have ht : ∀ i, T i ∉ p := fun i hi ↦
    hn i (mem_of_superset hi (image_subset_iff.mpr (hsub i)))
  have hfin (y : X) : {i | y ∈ T i}.Finite := by
    by_cases hy : y ∈ A
    · refine (hf.point_finite ⟨y, hy⟩).subset ?_
      rintro i ⟨z, hz, rfl⟩
      exact hz
    refine finite_empty.subset ?_
    rintro _ ⟨z, _, rfl⟩
    exact (hy z.property).elim
  let B n := K n ∩ S
  have hab : Antitone B := fun _ _ e ↦ inter_subset_inter (ha e) Subset.rfl
  obtain ⟨u, hu, ht'⟩ := avoid hab (fun n ↦ inter_mem (hk n).2 hS) hfin ht
  refine ⟨u, fun n ↦ (hu n).2, tendsto_nhds.mpr fun W hw hxw ↦ ?_⟩
  obtain ⟨n, hnk⟩ := hs W hw hxw
  have hkA : K n \ W ⊆ A := fun y hy ↦
    ⟨ha (Nat.zero_le _) hy.1, fun h' ↦ hy.2 (hnk y hy.1 h')⟩
  choose O hO heO using fun i ↦ isOpen_induced_iff.mp (hv i)
  have hcov : K n \ W ⊆ ⋃ i, O i := by
    intro y hy
    let a : A := ⟨y, hkA hy⟩
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he a
    exact mem_iUnion.mpr ⟨i, show a ∈ Subtype.val ⁻¹' O i from (heO i).symm ▸ hi⟩
  obtain ⟨F, hF⟩ := ((hk n).1.diff hw).elim_finite_subcover O hO hcov
  filter_upwards [eventually_ge_atTop n, (eventually_all_finset F).mpr fun i _ ↦ ht' i]
    with m hm' hm''
  by_contra hn'
  have hy : u m ∈ K n \ W := ⟨ha hm' (hu m).1, hn'⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hF hy)
  apply hm'' i hi
  exact ⟨⟨u m, hkA hy⟩, (heO i).subset hi', rfl⟩

end TopologyByExample.Alpha.CapturesLimits
