/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContractionFree
import TopologyByExample.Theorems.SparseTwin003

/-!
# Compactness of ω-bounded subspaces that contract in the ambient space

An open cover without a finite subcover gives a free sequence. This works in
any ω-bounded space because all countable initial segments have compact closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In an ω-bounded space, every failure of compactness yields an uncountable
free sequence. Cover the closure of the earlier terms by finitely many sets
and keep all later terms out of these sets. -/
theorem compact_of_no_free (hw : ∀ s : Set X, s.Countable → IsCompact (closure s))
    (hn : ∀ x : OmegaOne → X,
      ¬∀ i, Disjoint (closure (x '' Iio i)) (closure (x '' Ici i))) : CompactSpace X := by
  classical
  have : CountablyCompactSpace X := countablyCompactSpace_of_omegaBounded hw
  refine ⟨isCompact_iff_finite_subcover.2 ?_⟩
  intro ι U ho hu
  by_contra bad
  have miss (D : Set ι) (hD : D.Countable) : ∃ x : X, ∀ i ∈ D, x ∉ U i := by
    by_contra! h
    have hs : (univ : Set X) ⊆ ⋃ i : D, U i := by
      intro x _
      obtain ⟨i, hi, hx⟩ := h x
      exact mem_iUnion.2 ⟨⟨i, hi⟩, hx⟩
    let : Countable D := hD.to_subtype
    obtain ⟨s, hsu⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover
      (fun i : D ↦ ho i) hs
    refine bad ⟨s.image Subtype.val, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.1 (hsu hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_image_of_mem _ hi, hm⟩
  let V := fun s : Finset ι ↦ ⋃ i ∈ s, U i
  have step (a : OmegaOne) (f : Iio a → X × Finset ι) :
      ∃ p : X × Finset ι, closure (range fun i ↦ (f i).1) ⊆ V p.2 ∧
        p.1 ∉ V p.2 ∧ ∀ i, p.1 ∉ V (f i).2 := by
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨s, hs⟩ := (hw _ (countable_range fun i ↦ (f i).1)).elim_finite_subcover U ho
      (subset_univ _ |>.trans hu)
    obtain ⟨x, hx⟩ := miss ((s : Set ι) ∪ ⋃ i, ((f i).2 : Set ι))
      (s.countable_toSet.union (countable_iUnion fun i ↦ (f i).2.countable_toSet))
    refine ⟨⟨x, s⟩, hs, ?_, ?_⟩
    · intro he
      obtain ⟨i, hi, hm⟩ := mem_iUnion₂.1 he
      exact hx i (Or.inl hi) hm
    · intro j he
      obtain ⟨i, hi, hm⟩ := mem_iUnion₂.1 he
      exact hx i (Or.inr (mem_iUnion.2 ⟨j, hi⟩)) hm
  choose F hF using step
  let next := fun a (f : ∀ i : OmegaOne, i < a → X × Finset ι) ↦
    F a (fun i ↦ f i.val i.property)
  let f : OmegaOne → X × Finset ι := WellFounded.fix wellFounded_lt next
  let x := fun i ↦ (f i).1
  have hf (a) : closure (x '' Iio a) ⊆ V (f a).2 ∧
      x a ∉ V (f a).2 ∧ ∀ i < a, x a ∉ V (f i).2 := by
    have h := hF a (fun i ↦ f i.val)
    rw [← show f a = F a (fun i ↦ f i.val) from WellFounded.fix_eq wellFounded_lt next a] at h
    rw [image_eq_range]
    exact ⟨h.1, h.2.1, fun i hi ↦ h.2.2 ⟨i, hi⟩⟩
  apply hn x
  intro a
  have hv : IsOpen (V (f a).2) := isOpen_biUnion fun i _ ↦ ho i
  have hs : x '' Ici a ⊆ (V (f a).2)ᶜ := by
    rintro _ ⟨i, hi, rfl⟩
    rcases (mem_Ici.1 hi).eq_or_lt with rfl | hlt
    · exact (hf _).2.1
    · exact (hf i).2.2 a hlt
  exact disjoint_left.2 fun _ hp hq ↦ closure_minimal hs hv.isClosed_compl hq ((hf a).1 hp)

variable [T2Space Y] [CompletelyNormalSpace Y]

/-- Every ω-bounded space admitting a nullhomotopic embedding into a
completely normal Hausdorff space is compact. -/
theorem compact (e : C(X, Y)) (he : IsEmbedding e) (hh : e.Nullhomotopic)
    (hw : ∀ s : Set X, s.Countable → IsCompact (closure s)) : CompactSpace X :=
  compact_of_no_free hw fun x ↦ no_free e he hh x fun i ↦ hw _ ((OmegaOne.countable_Iio i).image x)

/-- A contractible ω-bounded completely normal Hausdorff space is compact. -/
theorem compact_of_contractible [ContractibleSpace Y]
    (hw : ∀ s : Set Y, s.Countable → IsCompact (closure s)) : CompactSpace Y :=
  compact (.id Y) IsEmbedding.id (id_nullhomotopic Y) hw

end TopologyByExample.OrdinalContraction
