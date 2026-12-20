/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.OmegaOne

/-!
# A nonseparable space with a locally finite network on each level

On the product of two ordinals require every nonempty open set to contain
a final rectangle. All nonempty opens meet, but any countable set is bounded
in the second coordinate. Singletons on one horizontal level form a locally
finite family.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTailNetwork

open FrontierMined

private def X := ℕ × OmegaOne

private def tail (k : ℕ) (a : OmegaOne) : Set X := {p | k < p.1 ∧ a < p.2}

private instance : TopologicalSpace X where
  IsOpen U := U.Nonempty → ∃ k a, tail k a ⊆ U
  isOpen_univ := fun _ => ⟨0, Classical.arbitrary _, subset_univ _⟩
  isOpen_inter := by
    rintro U V hu hv ⟨x, hx, hy⟩
    obtain ⟨i, a, h⟩ := hu ⟨x, hx⟩
    obtain ⟨j, b, h'⟩ := hv ⟨x, hy⟩
    exact ⟨max i j, max a b, fun _ hp =>
      ⟨h ⟨(max_lt_iff.mp hp.1).1, (max_lt_iff.mp hp.2).1⟩,
        h' ⟨(max_lt_iff.mp hp.1).2, (max_lt_iff.mp hp.2).2⟩⟩⟩
  isOpen_sUnion := by
    rintro S hs ⟨x, U, hu, hx⟩
    obtain ⟨i, a, h⟩ := hs U hu ⟨x, hx⟩
    exact ⟨i, a, h.trans (subset_sUnion_of_mem hu)⟩

private theorem hit (U V : Set X) (hu : IsOpen U) (hv : IsOpen V)
    (a : U.Nonempty) (b : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨i, c, h⟩ := hu a
  obtain ⟨j, d, h'⟩ := hv b
  obtain ⟨n, hn⟩ := exists_gt (max i j)
  obtain ⟨e, he⟩ := exists_gt (max c d)
  obtain ⟨hn, hn'⟩ := max_lt_iff.mp hn
  obtain ⟨he, he'⟩ := max_lt_iff.mp he
  exact ⟨(n, e), h ⟨hn, he⟩, h' ⟨hn', he'⟩⟩

private theorem closed {A : Set X} (ha : A.Countable) : IsClosed A := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (ha.image fun x => x.2)
  exact isOpen_compl_iff.mp fun _ => ⟨0, b, fun _ h hx =>
    h.2.not_ge (hb (mem_image_of_mem _ hx))⟩

private theorem nonsep : ¬ SeparableSpace X := by
  rintro ⟨A, ha, hd⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (ha.image fun x => x.2)
  obtain ⟨c, hc⟩ := exists_gt b
  have h : (0, c) ∈ A := (closed ha).closure_eq ▸ hd (0, c)
  exact hc.not_ge (hb (mem_image_of_mem _ h))

private theorem compactFinite (K : Set X) (hk : IsCompact K) : K.Finite := by
  by_contra h
  obtain ⟨A, ha, hc, hi⟩ := Infinite.exists_subset_countable_infinite h
  have hd : IsDiscrete A := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx =>
      ⟨(A \ {x})ᶜ, (closed (hc.mono sdiff_subset)).isOpen_compl, ?_⟩
    ext y
    by_cases h : y = x <;> simp [h, hx]
  have hf := tendsto_cofinite_cocompact_iff.mp
    ((closed hc).tendsto_coe_cofinite_of_isDiscrete hd) K hk
  have : (univ : Set A).Finite := hf.subset (fun x _ => ha x.property)
  exact hi (by simpa using this.image Subtype.val)

private theorem network : SigmaLocallyFiniteKNetwork X := by
  let B (n : ℕ) := {U : Set X | ∃ x : X, x.1 = n ∧ U = {x}}
  refine ⟨B, ?_, ?_⟩
  · intro K hk U _ hs
    refine ⟨(fun x => {x}) '' K, ?_, (compactFinite K hk).image _, ?_, ?_⟩
    · rintro _ ⟨x, _, rfl⟩
      exact mem_iUnion.mpr ⟨x.1, x, rfl, rfl⟩
    · exact fun x hx => mem_sUnion.mpr ⟨{x}, ⟨x, hx, rfl⟩, rfl⟩
    · rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      exact hs hx
  · intro n x
    let U := insert x (tail n x.2)
    have ho : IsOpen U := fun _ => ⟨n, x.2, subset_insert _ _⟩
    refine ⟨U, ho.mem_nhds (mem_insert _ _), ?_⟩
    have h (b : B n) (hb : (b.val ∩ U).Nonempty) : b.val = {x} := by
      obtain ⟨y, hy, he⟩ := b.property
      rw [he] at hb ⊢
      obtain ⟨z, hz, hz'⟩ := hb
      obtain rfl := mem_singleton_iff.mp hz
      rcases hz' with h | h
      · rw [h]
      exact (h.1.ne hy.symm).elim
    exact Subsingleton.finite fun a ha b hb => Subtype.ext ((h a ha).trans (h b hb).symm)

/-- TBE-OP-11316. -/
public theorem op11316 : RankedTriple0255 := by
  obtain ⟨B, h, l⟩ := network
  refine ⟨X, inferInstance, ?_, nonsep, ⟨B, h.network, l⟩⟩
  intro S hs hd
  apply Set.Subsingleton.countable
  intro u hu v hv
  by_contra hn
  exact (Set.disjoint_iff_inter_eq_empty.mp (hd hu hv hn) |>.symm ▸
    (hit u v (hs u hu).1 (hs v hv).1 (hs u hu).2 (hs v hv).2)).ne_empty rfl

/-- TBE-OP-11329. -/
public theorem op11329 : RankedTriple0323 := by
  refine ⟨X, inferInstance, nonsep, network, ⟨?_⟩⟩
  intro S hs h
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (h.symm.subset (mem_univ
    (show X from (0, Classical.arbitrary _))))
  refine ⟨{U}, singleton_subset_iff.mpr hu, countable_singleton _, ?_⟩
  rw [sUnion_singleton]
  exact dense_iff_inter_open.mpr fun V hv hn => hit V U hv (hs U hu) hn ⟨_, hx⟩

end TopologyByExample.OpenProblems.Resolved.OrdinalTailNetwork
