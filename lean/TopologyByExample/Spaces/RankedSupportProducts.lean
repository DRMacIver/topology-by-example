/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportCylinders

/-!
# Lindelöfness of countable products of spaces of ranked supports

Using one countable set of labels for all factors makes it possible
to truncate a point, refine a cover at the truncated point, then
replace its external tests with tests on the chosen labels. This works
also for products mixing the single-piece and finite-union rules.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RankedSupports.Power

variable {J ι : Type} (V : J → Label → Prop) (U : ι → Set (J × Label → Bool))

private theorem cylinder_at (hv : ∀ j, Rules (V j)) {a : J → Label}
    {i : ι} (ho : IsOpen (U i)) (hi : array a ∈ U i) :
    ∃ P N : Set (J × Label), P.Finite ∧ N.Finite ∧ P ⊆ support a ∧ Disjoint N (support a) ∧
      (∀ d ∈ N, V d.1 d.2) ∧ Refines V U P N i := by
  obtain ⟨K, W, hw, hs⟩ := isOpen_pi_iff.mp ho _ hi
  let P := (K : Set (J × Label)) ∩ support a
  let N := {d ∈ (K : Set (J × Label)) | d ∉ support a ∧ V d.1 d.2}
  refine ⟨P, N, K.finite_toSet.inter_of_left _, K.finite_toSet.subset
    (fun _ h ↦ h.1), inter_subset_right, Set.disjoint_left.mpr (fun _ h ↦ h.2.1),
    fun _ h ↦ h.2.2, fun b hb hp hn ↦ hs ?_⟩
  intro d hd
  have he : array b d = array a d := by
    refine Bool.eq_iff_iff.mpr ?_
    simp only [array, code_true]
    refine ⟨fun h ↦ ?_, fun h ↦ hp ⟨hd, h⟩⟩
    by_contra h'
    exact Set.disjoint_left.mp hn ⟨hd, h', (hv _).child (hb _) _ h⟩ h
  rw [he]
  exact (hw d hd).2

private theorem list_pairs {T : Set (J × Label)} (ht : T.Finite) :
    ∃ (m : ℕ) (s : Fin m → J) (t : Fin m → Label), (range fun i ↦ (s i, t i)) = T := by
  have : Fintype T := ht.fintype
  let e := (Fintype.equivFin T).symm
  refine ⟨_, fun i ↦ (e i).val.1, fun i ↦ (e i).val.2, ?_⟩
  exact Set.ext fun d ↦ ⟨fun ⟨i, h⟩ ↦ h ▸ (e i).property,
    fun hd ↦ ⟨e.symm ⟨d, hd⟩, by simp⟩⟩

private theorem internal [Countable J] (hv : ∀ j, Rules (V j))
    (ho : ∀ i, IsOpen (U i)) (hc : arrays V ⊆ ⋃ i, U i) :
    ∃ M : Set Label, M.Countable ∧ ∀ a : J → Label, (∀ j, V j (a j)) →
      ∃ P ∈ testsOn J M, ∃ N ∈ testsOn J M, P ⊆ support a ∧
        Disjoint N (support a) ∧ ∃ i, Refines V U P N i := by
  obtain ⟨M, hm, he⟩ := cylinder_hull V U hv
  refine ⟨M, hm, fun a ha ↦ ?_⟩
  choose b _ hs hb using fun j ↦ (hv j).cut (ha j) M
  let L : Set (J × Label) := univ ×ˢ M
  have heq : support b = support a ∩ L := by
    ext d
    simp only [support, mem_ofPred_eq, hs, mem_inter_iff, L, mem_prod, mem_univ, true_and]
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ⟨b, hb, rfl⟩)
  obtain ⟨P, N, hp, hn, hpb, hnb, hnV, h⟩ := cylinder_at V U hv (ho i) hi
  rw [heq] at hpb hnb
  have hp' : P ∈ testsOn J M := ⟨hp, hpb.trans inter_subset_right⟩
  have hn' : N ∩ L ∈ testsOn J M := ⟨hn.inter_of_left _, inter_subset_right⟩
  obtain ⟨m, s, t, ht⟩ := list_pairs (T := N \ L) hn.sdiff
  have hin (k) : (s k, t k) ∈ N \ L := ht ▸ mem_range_self k
  have hcand : t ∈ candidates V U P (N ∩ L) s := by
    refine ⟨fun k ↦ hnV _ (hin k).1, i, ?_⟩
    rw [ht, inter_union_sdiff]
    exact h
  obtain ⟨u, hu, hum, hm'⟩ := he _ hp' _ hn' m s t hcand
    (fun k hk ↦ (hin k).2 ⟨trivial, hk⟩) a ha
  refine ⟨P, hp', (N ∩ L) ∪ range fun k ↦ (s k, u k),
    ⟨hn'.1.union (finite_range _), union_subset hn'.2
      (range_subset_iff.mpr fun k ↦ ⟨trivial, hum (mem_range_self k)⟩)⟩,
    hpb.trans inter_subset_left, Set.disjoint_left.mpr ?_, hu.2⟩
  rintro d (⟨hd, hd'⟩ | ⟨k, rfl⟩) hda
  · exact Set.disjoint_left.mp hnb hd ⟨hda, hd'⟩
  exact hm' k hda

/-- A countable set of label tests suffices for each cover of the arrays. -/
theorem isLindelof_arrays [Countable J] (hv : ∀ j, Rules (V j)) :
    IsLindelof (arrays V) := by
  apply isLindelof_iff_countable_subcover.mpr
  intro ι W ho hc
  obtain ⟨M, hm, h⟩ := internal V W hv ho hc
  have : Countable (testsOn J M) := (countable_tests hm).to_subtype
  let T := {t : testsOn J M × testsOn J M | ∃ i, Refines V W t.1.val t.2.val i}
  choose i hi using fun t : T ↦ t.property
  refine ⟨range i, countable_range _, ?_⟩
  rintro _ ⟨a, ha, rfl⟩
  obtain ⟨P, hp, N, hn, hpa, hna, href⟩ := h a ha
  let t : T := ⟨(⟨P, hp⟩, ⟨N, hn⟩), href⟩
  exact mem_biUnion (mem_range_self t) (hi t a ha hpa hna)

/-- A countable product of ranked support spaces is Lindelöf, allowing
a separate admission rule in every factor. -/
theorem lindelof [Countable J] (hv : ∀ j, Rules (V j)) :
    LindelofSpace (∀ j, ↥(rows (V j))) := by
  let f : (∀ j, ↥(rows (V j))) → J × Label → Bool :=
    fun x d ↦ (x d.1).val d.2
  have he : IsEmbedding f :=
    _root_.Homeomorph.piCurry.symm.isEmbedding.comp
      (IsEmbedding.piMap (fun _ ↦ IsEmbedding.subtypeVal))
  have heq : range f = arrays V := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      choose a ha ha' using fun j ↦ (x j).property
      exact ⟨a, ha, funext fun d ↦ congrFun (ha' d.1) d.2⟩
    rintro ⟨a, ha, rfl⟩
    exact ⟨fun j ↦ ⟨_, a j, ha j, rfl⟩, rfl⟩
  rw [← isLindelof_univ_iff, he.isInducing.isLindelof_iff, image_univ, heq]
  exact isLindelof_arrays V hv

end TopologyByExample.RankedSupports.Power
