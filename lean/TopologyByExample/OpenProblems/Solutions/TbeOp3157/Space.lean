/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.WeakPPoints
public import TopologyByExample.OpenProblems.Solutions.HomogeneousED.Homogeneous
public import TopologyByExample.OpenProblems.Solutions.TbeOp0635.CantorBendixson
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# A crowded countably compact space with scattered countable subspaces

Inside the natural-number remainder take the points outside every closure of a countable
dense-in-itself subset of the compactification. Weak P-limits of discrete sequences
in the larger set of such points stay in that set. This is a version of the argument of
Juhász and van Mill.

Support for TBE-OP-3157.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open TopologyByExample.SpecialPoints
open TopologyByExample.OpenProblems.Solutions.HomogeneousED

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3157

private abbrev B := Ultrafilter ℕ

/-- A point outside the closure of every countable dense-in-itself set. -/
def Avoids (x : Ultrafilter ℕ) : Prop :=
  ∀ D : Set (Ultrafilter ℕ), D.Countable → Preperfect D → x ∉ closure D

/-- The free ultrafilters outside every closure of a countable dense-in-itself set. -/
abbrev Space := {x : Ultrafilter ℕ // x ∉ range (pure : ℕ → Ultrafilter ℕ) ∧ Avoids x}

private theorem sep_countable {A D : Set B} (ha : A.Countable) (hd : D.Countable)
    (h₁ : ∀ x ∈ A, x ∉ closure D) (h₂ : ∀ y ∈ D, y ∉ closure A) :
    Disjoint (closure A) (closure D) := by
  let := extremallyDisconnected_ultrafilter ℕ
  rcases A.eq_empty_or_nonempty with rfl | hA
  · simp
  rcases D.eq_empty_or_nonempty with rfl | hD
  · simp
  obtain ⟨a, h⟩ := ha.exists_eq_range hA
  obtain ⟨d, h'⟩ := hd.exists_eq_range hD
  subst A
  subst D
  simpa only [image_univ] using disjoint_closure_image_of_separated
    (a := a) (b := d) (S := univ) (T := univ)
    (fun n _ => by simpa using h₁ _ (mem_range_self n))
    (fun n _ => by simpa using h₂ _ (mem_range_self n))

private theorem ext_inj {d : ℕ → B} (hd : IsDiscreteSeq d) : Injective (Ultrafilter.extend d) := by
  let := extremallyDisconnected_ultrafilter ℕ
  have ht (p : B) : Tendsto d p (𝓝 (Ultrafilter.extend d p)) :=
    ultrafilter_extend_eq_iff.mp rfl
  intro p q he
  apply Ultrafilter.ext
  intro S
  constructor
  · intro hp
    apply mem_of_mem_closure_image hd (ht q)
    rw [← he]
    exact mem_closure_image_of_tendsto (ht p) hp
  · intro hq
    apply mem_of_mem_closure_image hd (ht p)
    rw [he]
    exact mem_closure_image_of_tendsto (ht q) hq

private theorem puncture {D : Set B} (hD : Preperfect D) {x : B} (hx : x ∈ closure D) :
    x ∈ closure (D \ {x}) := by
  by_cases h : x ∈ D
  · apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨y, ⟨hyU, hyD⟩, hne⟩ := preperfect_iff_nhds.mp hD x h U hU
    exact ⟨y, hyU, hyD, hne⟩
  · simpa [sdiff_singleton_eq_self h] using hx

private theorem avoids_extend {d : ℕ → B} (hd : IsDiscreteSeq d) (ha : ∀ n, Avoids (d n))
    (p : StoneCechRemainder) (hp : IsWeakPPoint p) : Avoids (Ultrafilter.extend d p.val) := by
  let e := Ultrafilter.extend d
  have he : IsClosedEmbedding e := (continuous_ultrafilter_extend d).isClosedEmbedding (ext_inj hd)
  let f (q : StoneCechRemainder) := e q.val
  have hf : IsEmbedding f := he.isEmbedding.comp IsEmbedding.subtypeVal
  intro D hD hperf hcl
  let S := D \ {f p}
  have hs : S.Countable := hD.mono sdiff_subset
  have hlim : f p ∈ closure S := puncture hperf hcl
  let T := S \ range e
  have hsep : Disjoint (closure (range d)) (closure T) := by
    apply sep_countable (countable_range d) (hs.mono sdiff_subset)
    · rintro _ ⟨n, rfl⟩ hm
      exact ha n D hD hperf (closure_mono (sdiff_subset.trans sdiff_subset) hm)
    · intro y hy hc
      exact hy.2 (closure_minimal (by
        rintro _ ⟨n, rfl⟩
        exact ⟨pure n, ultrafilter_extend_pure d n⟩) he.isClosed_range hc)
  have hin : f p ∈ closure (range d) := by
    simpa using mem_closure_image_of_tendsto
      (ultrafilter_extend_eq_iff.mp (rfl : Ultrafilter.extend d p.val = _))
      (show (univ : Set ℕ) ∈ p.val from univ_mem)
  have hout : f p ∉ closure T := fun hm => Set.disjoint_left.mp hsep hin hm
  have hspl : S ⊆ T ∪ (f '' (f ⁻¹' S)) := by
    intro y hy
    by_cases h : y ∈ range e
    · obtain ⟨q, rfl⟩ := h
      have hfree : q ∉ range (pure : ℕ → B) := by
        rintro ⟨n, rfl⟩
        have hmem : d n ∈ D := by simpa [e] using hy.1
        exact ha n D hD hperf (subset_closure hmem)
      exact Or.inr ⟨⟨q, hfree⟩, hy, rfl⟩
    · exact Or.inl ⟨hy, h⟩
  have hc := closure_mono hspl hlim
  rw [closure_union] at hc
  have hmem : p ∈ closure (f ⁻¹' S) := by
    rw [hf.closure_eq_preimage_closure_image]
    exact hc.resolve_left hout
  exact hp _ (hs.preimage hf.injective) (fun hm => hm.2 rfl) hmem

private theorem singleton_pure (n : ℕ) : IsOpen ({pure n} : Set B) := by
  convert ultrafilter_isOpen_basic ({n} : Set ℕ) using 1
  ext p
  change p = pure n ↔ {n} ∈ p
  constructor
  · rintro rfl
    simp
  · intro h
    obtain ⟨_, rfl, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) h
    exact he

private theorem avoids_pure (n : ℕ) : Avoids (pure n) := by
  intro D _ hD hcl
  obtain ⟨y, hy, h⟩ := (mem_closure_iff.mp (puncture hD hcl)) _ (singleton_pure n) rfl
  exact h.2 hy

private theorem free_extend {d : ℕ → B} (hd : IsDiscreteSeq d) (p : StoneCechRemainder) :
    Ultrafilter.extend d p.val ∉ range (pure : ℕ → B) := by
  rintro ⟨n, he⟩
  have h := (ultrafilter_extend_eq_iff.mp (rfl : Ultrafilter.extend d p.val = _))
    ((singleton_pure n).mem_nhds he.symm)
  exact StoneCechRemainder.notMem_of_finite p
    ((finite_singleton (pure n)).preimage hd.injective.injOn) h

private def limitPoint {d : ℕ → B} (hd : IsDiscreteSeq d) (ha : ∀ n, Avoids (d n)) : Space :=
  ⟨_, free_extend hd weakNonPPoint, avoids_extend hd ha _ weakNonPPoint_isWeakPPoint⟩

/-- Each infinite basic clopen of the compactification contains a point of the chosen space. -/
theorem point_in_basic {A : Set ℕ} (hA : A.Infinite) : ∃ x : Space, A ∈ x.val := by
  let s : ℕ ↪ ℕ := (hA.natEmbedding A).trans (Function.Embedding.subtype _)
  let d (n : ℕ) : B := pure (s n)
  have hd : IsDiscreteSeq d := by
    intro n
    refine ⟨{d n}, (singleton_pure _).mem_nhds rfl, fun m hm => s.injective ?_⟩
    exact Ultrafilter.pure_injective hm
  let x := limitPoint hd (fun n => avoids_pure (s n))
  refine ⟨x, ?_⟩
  have hc : x.val ∈ closure (range d) := by
    apply mem_closure_of_tendsto (ultrafilter_extend_eq_iff.mp rfl)
    exact univ_mem' (fun n => mem_range_self n)
  apply closure_minimal (t := {u : B | A ∈ u}) _ (ultrafilter_isClosed_basic A) hc
  rintro _ ⟨n, rfl⟩
  exact Ultrafilter.mem_pure.mpr (hA.natEmbedding A n).property

instance : Nonempty Space := (point_in_basic (infinite_univ : (univ : Set ℕ).Infinite)).elim
  fun x _ => ⟨x⟩

/-- A basic clopen neighborhood in the chosen space always contains another point. -/
theorem crowded (x : Space) : ¬ IsOpen ({x} : Set Space) := by
  intro ho
  let u : StoneCechRemainder := ⟨x.val, x.property.1⟩
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : Space → B)
  obtain ⟨_, ⟨_, ⟨A, rfl⟩, rfl⟩, hA, hs⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds (mem_singleton x))
  obtain ⟨v, hv, hne⟩ := StoneCechRemainder.exists_ne_mem_basic u hA
  obtain ⟨T, hTv, hTx⟩ : ∃ T : Set ℕ, T ∈ v.val ∧ T ∉ x.val := by
    by_contra! h
    exact hne (Subtype.ext (Ultrafilter.eq_of_le h).symm)
  have hAT : A ∩ T ∈ v.val := inter_mem hv hTv
  obtain ⟨y, hy⟩ := point_in_basic (fun hf => StoneCechRemainder.notMem_of_finite v hf hAT)
  have hyx : y = x := hs (mem_of_superset hy inter_subset_left)
  exact hTx (hyx ▸ mem_of_superset hy inter_subset_right)

instance : CountablyCompactSpace Space := by
  constructor
  apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
  intro D _ hD
  have hi := hD.image (f := (Subtype.val : Space → B)) Subtype.val_injective.injOn
  obtain ⟨d, hd, hmem⟩ := IsDiscreteSeq.exists_of_infinite hi
  have ha (n : ℕ) : Avoids (d n) := by
    obtain ⟨y, _, he⟩ := hmem n
    exact he ▸ y.property.2
  let x := limitPoint hd ha
  refine ⟨x, mem_univ _, ?_⟩
  rw [accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt,
    IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  have hc : x.val ∈ closure (range d) := by
    apply mem_closure_of_tendsto (ultrafilter_extend_eq_iff.mp rfl)
    exact univ_mem' (fun n => mem_range_self n)
  apply closure_mono _ hc
  rintro _ ⟨n, rfl⟩
  obtain ⟨y, hy, he⟩ := hmem n
  refine ⟨y, ⟨hy, ?_⟩, he⟩
  rintro rfl
  exact weakNonPPoint.property ⟨n, ext_inj hd ((ultrafilter_extend_pure d n).trans he.symm)⟩

/-- Countable subspaces of the chosen space are scattered. -/
theorem scattered_countable {D : Set Space} (hD : D.Countable) : TbeOp0635.IsScatteredSet D := by
  intro S hS hne
  by_contra h
  obtain ⟨x, hx⟩ := hne
  let T := (Subtype.val : Space → B) '' S
  apply x.property.2 T ((hD.mono hS).image _) _ (subset_closure ⟨x, hx, rfl⟩)
  apply preperfect_iff_nhds.mpr
  rintro _ ⟨y, hy, rfl⟩ V hV
  obtain ⟨W, hWV, hWo, hyW⟩ := mem_nhds_iff.mp hV
  by_contra! hn
  apply h
  refine ⟨y, hy, Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, ?_⟩
  refine subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hyW, hy⟩)
  intro z hz
  apply Subtype.ext
  exact hn z.val ⟨hWV hz.1, ⟨z, hz.2, rfl⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3157
