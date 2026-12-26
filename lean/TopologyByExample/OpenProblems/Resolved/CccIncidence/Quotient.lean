/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Pairs
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Cardinals.StandardDominatingOne
import Mathlib.Topology.Compactification.StoneCech

/-!
# The compact quotient of a system of separated pairs

Use the ultrafilter construction of the Smirnov compactification.
The interpolation rule makes failure of separation an equivalence
relation. A compact set of ultrafilters can be separated from a point
outside its saturation by a single pair, by the finite-union rule.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.FarPairs

private abbrev U := Ultrafilter OmegaOne
variable {R : Set OmegaOne → Set OmegaOne → Prop}

private def classes (h : System R) : Setoid U where
  r u v := ∀ A B, R A B → A ∈ u → B ∉ v
  iseqv := by
    refine ⟨?_, ?_, ?_⟩
    · intro u A B hr ha hb
      obtain ⟨i, hi, hj⟩ := Filter.nonempty_of_mem (inter_mem ha hb)
      exact (h.1 _ _ hr).1 i hi hj
    · intro u v huv A B hr ha hb
      exact huv B A (h.1 _ _ hr).2.1 hb ha
    · intro u v w huv hvw A B hr ha hb
      obtain ⟨C, D, hc, hd, hcd⟩ := (h.1 _ _ hr).2.2.2
      have hu : C ∪ D ∈ v := mem_of_superset univ_mem fun i _ ↦ hcd i
      exact hvw D B (h.1 _ _ hd).2.1 ((Ultrafilter.union_mem_iff.mp hu).resolve_left
        (huv A C hc ha)) hb

private theorem separate_compact (h : System R) (u : U) {K : Set U}
    (hk : IsCompact K) (hne : K.Nonempty) (hu : ∀ v ∈ K,
      Quotient.mk (classes h) u ≠ Quotient.mk (classes h) v) :
    ∃ A B, R A B ∧ A ∈ u ∧ ∀ v ∈ K, B ∈ v := by
  let D := {B | ∃ A, R B A ∧ A ∈ u}
  have hex (v : U) (hv : v ∈ K) : ∃ B : D, B.val ∈ v := by
    have hn : ¬ ∀ A B, R A B → A ∈ u → B ∉ v :=
      fun hrel ↦ hu v hv (Quotient.sound hrel)
    push Not at hn
    obtain ⟨A, B, hr, ha, hb⟩ := hn
    exact ⟨⟨B, A, (h.1 _ _ hr).2.1, ha⟩, hb⟩
  obtain ⟨v, hv⟩ := hne
  have : Nonempty D := (hex v hv).nonempty
  obtain ⟨B, hB⟩ := hk.elim_directed_cover (fun B : D ↦ {v : U | B.val ∈ v})
    (fun _ ↦ ultrafilter_isOpen_basic _) (fun v hv ↦ mem_iUnion.mpr (hex v hv)) (by
      intro B C
      obtain ⟨A, hba, ha⟩ := B.property
      obtain ⟨E, hce, he⟩ := C.property
      obtain ⟨F, hf, hb, hc⟩ := h.2.1 B.val C.val (A ∩ E)
        ((h.1 _ _ hba).2.2.1 _ _ Subset.rfl inter_subset_left)
        ((h.1 _ _ hce).2.2.1 _ _ Subset.rfl inter_subset_right)
      exact ⟨⟨F, _, hf, inter_mem ha he⟩, fun _ hx ↦ mem_of_superset hx hb,
        fun _ hx ↦ mem_of_superset hx hc⟩)
  obtain ⟨A, hr, ha⟩ := B.property
  exact ⟨A, B.val, (h.1 _ _ hr).2.1, ha, fun _ hv ↦ hB hv⟩

private theorem closed_map (h : System R) : IsClosedMap (Quotient.mk (classes h)) := by
  intro K hk
  rcases K.eq_empty_or_nonempty with rfl | hne
  · rw [image_empty]
    exact isClosed_empty
  apply isQuotientMap_quotient_mk'.isCoinducing.isClosed_preimage.mp
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro u hu
  obtain ⟨A, B, hr, ha, hb⟩ := separate_compact h u hk.isCompact hne
    (fun v hv he ↦ hu ⟨v, hv, he.symm⟩)
  refine ⟨_, ?_, ultrafilter_isOpen_basic A, ha⟩
  rintro w hw ⟨v, hv, he⟩
  have hrel : (classes h).r w v := Quotient.exact he.symm
  exact hrel A B hr hw (hb v hv)

private theorem hausdorff (h : System R) : T2Space (Quotient (classes h)) := by
  have : T1Space (Quotient (classes h)) := by
    refine ⟨fun z ↦ ?_⟩
    obtain ⟨u, rfl⟩ := Quotient.exists_rep z
    rw [← image_singleton]
    exact closed_map h _ isClosed_singleton
  have : NormalSpace (Quotient (classes h)) :=
    normalSpace_of_closed_continuous_surjective continuous_quot_mk (closed_map h)
      Quotient.mk_surjective
  have : T4Space (Quotient (classes h)) := ⟨⟩
  infer_instance

private theorem bases_of_discrete (h : System R) (D : Set (Quotient (classes h)))
    (hd : IsDiscrete D) (hu : ¬ D.Countable) : ∃ G, Separated R G := by
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ D) := Cardinals.Standard.mk_omegaOne.le.trans
    (aleph_one_le_iff.mpr
      (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hu))))
  choose u he using fun i ↦ Quotient.exists_rep (e i).val
  refine ⟨fun i A ↦ A ∈ u i, fun i ↦ ⟨fun _ h ↦ Filter.nonempty_of_mem h,
    fun A B ha hb ↦ ⟨A ∩ B, inter_mem ha hb, inter_subset_left, inter_subset_right⟩, ?_⟩⟩
  obtain ⟨V, hv, hvd⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ (e i).property
  have hi : (e i).val ∈ V := (hvd.symm ▸ mem_singleton (e i).val : (e i).val ∈ V ∩ D).1
  let K := Quotient.mk (classes h) ⁻¹' Vᶜ
  have hk : IsClosed K := hv.isClosed_compl.preimage continuous_quot_mk
  have hj (j) (hji : j ≠ i) : u j ∈ K := by
    change Quotient.mk (classes h) (u j) ∉ V
    rw [he]
    intro hV
    have hmem : (e j).val ∈ V ∩ D := ⟨hV, (e j).property⟩
    rw [hvd] at hmem
    exact hji (e.injective (Subtype.ext hmem))
  obtain ⟨A, B, hr, ha, hb⟩ := separate_compact h (u i) hk.isCompact
    ⟨_, hj _ (Order.lt_succ i).ne'⟩ (fun v hv heq ↦ hv (heq ▸ (he i).symm ▸ hi))
  exact ⟨A, B, hr, ha, fun j hji ↦ hb _ (hj j hji)⟩

/-- To get separated filter bases it suffices to rule out right-separated
ω₁-sequences in compact Hausdorff spaces of countable spread. -/
public theorem of_no_right_separation
    (hp : ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] [CountableSpread X]
      (x : OmegaOne → X) (V : OmegaOne → Set X), (∀ i, IsOpen (V i) ∧ x i ∈ V i) →
        (∀ i j, i < j → x j ∉ V i) → False) : Principle := by
  intro R h
  have := hausdorff h
  by_contra hn
  have : CountableSpread (Quotient (classes h)) :=
    ⟨fun D hd ↦ by_contra fun hu ↦ hn (bases_of_discrete h D hd hu)⟩
  choose A B hr ha hb using h.2.2
  let q := Quotient.mk (classes h)
  let x (i : OmegaOne) := q (pure i)
  let V (i : OmegaOne) := (q '' {v : U | B i ∈ v})ᶜ
  apply hp _ x V
  · intro i
    refine ⟨(closed_map h _ (ultrafilter_isClosed_basic _)).isOpen_compl, ?_⟩
    rintro ⟨v, hv, he⟩
    have hrel : (classes h).r (pure i) v := Quotient.exact he.symm
    exact hrel (A i) (B i) (hr i) (ha i) hv
  · exact fun i j hlt hv ↦ hv ⟨pure j, hb i j hlt, rfl⟩

end TopologyByExample.FarPairs
