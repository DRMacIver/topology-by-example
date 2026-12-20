/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import all TopologyByExample.OpenProblems.Resolved.ClosedCountableLspace
import all TopologyByExample.Theorems.TinyBundle013

/-!
# Splitting the rows of the L-space

Flip a single private coordinate of each row in the construction for TBE-OP-2585.
The enlarged space is still hereditarily Lindelöf. Every open set separates at most
countably many of the resulting pairs, ruling out a coarser metrizable topology.

This file was written by Codex (OpenAI's GPT-6.3 Astra model) working under the direction
of Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal Filter
open scoped Topology

namespace TopologyByExample.OpenProblems.Resolved.ClosedCountableLspace

private noncomputable def swap (f : Ω → I → Bool) (a : Ω) (i : I) :=
  if i = (a, a) then !(f a i) else f a i

private noncomputable abbrev rows (f : Ω → I → Bool) := range f ∪ range (swap f)

private theorem split_hl {f : Ω → I → Bool}
    (hf : ∀ p : Req, ∃ b, ∀ a, b < a → f a ∈ accepts p) :
    HereditarilyLindelofSpace (rows f) := by
  have := hl hf
  have : HereditarilyLindelofSpace (range (swap f)) := by
    apply hl
    intro p
    obtain ⟨b, hb⟩ := hf p
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
      (countable_iUnion fun n => ((p.val n).1.finite_toSet.image Prod.fst).countable)
    refine ⟨max b c, fun a ha => ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hb a (max_lt_iff.mp ha).1)
    refine mem_iUnion.mpr ⟨n, fun i hi => ?_⟩
    have h : i.1 ≤ c := hc (mem_iUnion.mpr ⟨n, i, hi, rfl⟩)
    have hne : i ≠ (a, a) := by
      rintro rfl
      exact (max_lt_iff.mp ha).2.not_ge h
    exact (ite_eq_right hne).trans (hn i hi)
  have aux (A B : Set (I → Bool)) [HereditarilyLindelofSpace B] : IsLindelof (A ∩ B) := by
    have h := HereditarilyLindelofSpace.isLindelof (Subtype.val ⁻¹' A : Set B)
    simpa only [image_preimage_eq_inter_range, Subtype.range_coe] using Subtype.isLindelof_iff.mp h
  refine ⟨fun A _ => Subtype.isLindelof_iff.mpr ?_⟩
  have he : Subtype.val '' A ⊆ range f ∪ range (swap f) := image_subset_iff.mpr fun x _ => x.prop
  have h := (aux (Subtype.val '' A) (range f)).union (aux (Subtype.val '' A) (range (swap f)))
  rwa [← inter_union_distrib_left, inter_eq_self_of_subset_left he] at h

private theorem discrete {f : Ω → I → Bool}
    (hf : ∀ a b c, a ≤ b → f a (b, c) = decide (a = c)) :
    SequentiallyDiscreteSpace (rows f) := by
  have pair (x : rows f) : ∃ a, x.val = f a ∨ x.val = swap f a := by
    rcases x.prop with ⟨a, h⟩ | ⟨a, h⟩
    · exact ⟨a, Or.inl h.symm⟩
    · exact ⟨a, Or.inr h.symm⟩
  choose a ha using pair
  constructor
  intro u x hu
  obtain ⟨b, hb⟩ := OmegaOne.exists_gt_and_forall_gt (a x) (a ∘ u)
  let i : I := (b, a x)
  have coord (y : rows f) (hy : a y < b) : y.val i = decide (a y = a x) := by
    have hne : i ≠ (a y, a y) := fun h => hy.ne' (congrArg Prod.fst h)
    rcases ha y with h | h
    · rw [h]
      exact hf _ _ _ hy.le
    · rw [h, swap, ite_eq_right hne]
      exact hf _ _ _ hy.le
  have hc : Continuous (fun y : rows f => y.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have he := (hc.tendsto x |>.comp hu).eventually
    ((isOpen_discrete ({x.val i} : Set Bool)).eventually_mem (mem_singleton _))
  let D : Set (I → Bool) := {f (a x), swap f (a x)}
  have hd : IsClosed (Subtype.val ⁻¹' (D \ {x.val}) : Set (rows f)) :=
    ((show D.Finite by simp [D]).sdiff.isClosed).preimage continuous_subtypeVal
  have hx : x ∈ (Subtype.val ⁻¹' (D \ {x.val}))ᶜ := fun h => h.2 rfl
  filter_upwards [he, hu.eventually (hd.isOpen_compl.eventually_mem hx)] with n hn hnot
  change (u n).val i = x.val i at hn
  rw [coord (u n) (hb.2 n), coord x hb.1] at hn
  have heq : a (u n) = a x := of_decide_eq_true (hn.trans (decide_eq_true rfl))
  apply Subtype.ext
  by_contra hne
  exact hnot ⟨by simpa only [D, mem_insert_iff, mem_singleton_iff, heq] using ha (u n), hne⟩

private theorem no_metric {f : Ω → I → Bool} [HereditarilyLindelofSpace (rows f)] :
    ¬ SubmetrizableSpace (rows f) := by
  classical
  intro h
  let l (a : Ω) : rows f := ⟨f a, Or.inl (mem_range_self _)⟩
  let r (a : Ω) : rows f := ⟨swap f a, Or.inr (mem_range_self _)⟩
  have split (U : Set (rows f)) (ho : IsOpen U) :
      {a | l a ∈ U ∧ r a ∉ U}.Countable := by
    have localCover (x : U) : ∃ V : Set (rows f), IsOpen V ∧ x.val ∈ V ∧
        {a | l a ∈ V ∧ r a ∉ U}.Countable := by
      obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp ho
      have hx := (Set.ext_iff.mp he x.val).mpr x.prop
      obtain ⟨F, B, hb, hs⟩ := isOpen_pi_iff.mp hw _ hx
      let V : Set (rows f) := ⋂ i ∈ F, {y | y.val i ∈ B i}
      refine ⟨V, isOpen_biInter_finset (fun i hi => (hb i hi).1.preimage
        ((continuous_apply i).comp continuous_subtypeVal)),
        mem_iInter₂.mpr (fun i hi => (hb i hi).2), ?_⟩
      refine (F.finite_toSet.image Prod.fst).countable.mono fun a ha => ?_
      by_contra hn
      apply ha.2
      rw [← he]
      apply hs
      intro i hi
      have hne : i ≠ (a, a) := fun h' => hn ⟨i, hi, congrArg Prod.fst h'⟩
      change swap f a i ∈ B i
      rw [swap, ite_eq_right hne]
      exact mem_iInter₂.mp ha.1 i hi
    choose V hv hx hc using localCover
    obtain ⟨s, hs, he⟩ := eq_open_union_countable V hv
    refine (hs.biUnion fun x _ => hc x).mono ?_
    rintro a ⟨ha, hn⟩
    have hmem : l a ∈ ⋃ x ∈ s, V x := by
      rw [he]
      exact mem_iUnion.mpr ⟨⟨l a, ha⟩, hx _⟩
    obtain ⟨x, hxs, hV⟩ := mem_iUnion₂.mp hmem
    exact mem_iUnion₂.mpr ⟨x, hxs, hV, hn⟩
  obtain ⟨t, ht, hm, hs⟩ := SeparableCompression.of_lindelof (X := rows f) |>.exists_topology
  let : TopologicalSpace (rows f) := t
  have := @SeparableCompression.second_countable _ t hm hs
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis (rows f)
  apply not_countable_univ (α := Ω)
  refine (hb.biUnion fun V hV => split V (ht _ (hbase.isOpen hV))).mono fun a _ => ?_
  have hne : l a ≠ r a := by
    intro he
    have h' := congrFun (congrArg Subtype.val he) (a, a)
    change f a (a, a) = swap f a (a, a) at h'
    simp [swap] at h'
  obtain ⟨V, hV, hv, hsub⟩ := hbase.exists_subset_of_mem_open
    (show l a ∈ ({r a} : Set (rows f))ᶜ from hne) isOpen_compl_singleton
  exact mem_iUnion₂.mpr ⟨V, hV, hv, fun h' => hsub h' rfl⟩

/-- TBE-OP-11126. The doubled matrix gives a perfectly normal counterexample under CH. -/
public theorem op11126 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    FrontierMined.Curated100Frontier11126 := by
  obtain ⟨f, hd, hf⟩ := matrix ch
  have := split_hl hf
  exact ⟨rows f, inferInstance, perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace,
    discrete hd, no_metric⟩

end TopologyByExample.OpenProblems.Resolved.ClosedCountableLspace
