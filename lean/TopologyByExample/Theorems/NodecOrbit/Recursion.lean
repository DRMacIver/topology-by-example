/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Stage

/-!
# A Luzin Boolean subgroup with square mapping onto Baire space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch)
open Cardinal hiding univ

/-- A dense Luzin subgroup with a specified surjective image of
its square. -/
structure Good (S : Set Branch) : Prop extends Subgroup S where
  /-- A fixed countable dense subset. -/
  seed_subset : seed ⊆ S
  /-- Small intersection with every meagre set. -/
  luzin : IsLuzinSet S
  /-- The same continuous code works for all targets. -/
  hits : ∀ f, ∃ x ∈ S, ∃ y ∈ S, read x y = f
  /-- The subgroup meets the left shift graph in uncountably many pairs. -/
  graph : ¬ {x ∈ S | drop x ∈ S}.Countable

theorem Good.dense {S : Set Branch} (hs : Good S) : Dense S := seed_dense.mono hs.seed_subset

section

variable {F : OmegaOne → ClosedNowhereDense Branch} {g : OmegaOne → Branch}
  {R : OmegaOne → Stage} (h : ∀ a,
    Step (before fun b : Iio a ↦ R b) (g a) (forbidden F a) (R a))

include h

theorem seed_le (a : OmegaOne) : seed ⊆ (R a).val :=
  subset_union_left.trans (h a).grows

theorem mono {a b : OmegaOne} (hab : a ≤ b) : (R a).val ⊆ (R b).val := by
  rcases hab.eq_or_lt with rfl | hl
  · exact Subset.rfl
  exact fun _ hy ↦ (h b).grows (.inr (mem_iUnion.mpr ⟨⟨a, hl⟩, hy⟩))

theorem stable (a : OmegaOne) : Subgroup (before fun b : Iio a ↦ R b).val := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    refine ⟨.inl seed_subgroup.zero, ?_⟩
    rintro x (hx | hx) y (hy | hy)
    · exact .inl (seed_subgroup.add _ hx _ hy)
    · obtain ⟨b, hb⟩ := mem_iUnion.mp hy
      exact .inr (mem_iUnion.mpr ⟨b, ((h b).stable (ih b b.property)).add _
        (seed_le h b hx) _ hb⟩)
    · obtain ⟨b, hb⟩ := mem_iUnion.mp hx
      exact .inr (mem_iUnion.mpr ⟨b, ((h b).stable (ih b b.property)).add _ hb _
        (seed_le h b hy)⟩)
    obtain ⟨b, hb⟩ := mem_iUnion.mp hx
    obtain ⟨c, hc⟩ := mem_iUnion.mp hy
    let d : Iio a := ⟨max (b : OmegaOne) c, max_lt (mem_Iio.mp b.property) (mem_Iio.mp c.property)⟩
    exact .inr (mem_iUnion.mpr ⟨d, ((h d).stable (ih d d.property)).add _
      (mono h (le_max_left _ _) hb) _ (mono h (le_max_right _ _) hc)⟩)

/-- Once a closed set has been scheduled, all points of the final
group in it have already appeared by that stage. -/
theorem trace (b : OmegaOne) :
    (⋃ a, (R a).val) ∩ (F b).val ⊆ (R b).val := by
  rintro z ⟨hz, hf⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp hz
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rcases le_total a b with hl | hl
    · exact mono h hl ha
    rcases (h a).avoids ⟨ha, mem_iUnion₂.mpr ⟨b, hl, hf⟩⟩ with hs | hm
    · exact seed_le h b hs
    obtain ⟨c, hc⟩ := mem_iUnion.mp hm
    exact ih c c.property hc

theorem uncountable_graph :
    ¬ {x ∈ ⋃ a, (R a).val | drop x ∈ ⋃ a, (R a).val}.Countable := by
  choose x hx hf hd using fun a ↦ (h a).graph (stable h a)
  have he {a b} (hab : a < b) : x a ≠ x b := fun h ↦
    hf b (.inr (mem_iUnion.mpr ⟨⟨a, hab⟩, h ▸ hx a⟩))
  have hi : Injective x := by
    intro a b heq
    exact le_antisymm (le_of_not_gt fun hl ↦ he hl heq.symm)
      (le_of_not_gt fun hl ↦ he hl heq)
  intro hc
  refine not_countable_univ (α := OmegaOne)
    (countable_of_injective_of_countable_image hi.injOn (hc.mono ?_))
  rintro _ ⟨a, -, rfl⟩
  exact ⟨mem_iUnion.mpr ⟨a, hx a⟩, mem_iUnion.mpr ⟨a, hd a⟩⟩

theorem good (hF : Surjective F) (hg : Surjective g) : Good (⋃ a, (R a).val) := by
  let S := ⋃ a, (R a).val
  have hs : seed ⊆ S := (seed_le h ⊥).trans (subset_iUnion (fun a ↦ (R a).val) _)
  have hit : ∀ f, ∃ x ∈ S, ∃ y ∈ S, read x y = f := by
    intro f
    obtain ⟨a, rfl⟩ := hg f
    obtain ⟨x, hx, y, hy, he⟩ := (h a).hits (stable h a)
    exact ⟨x, mem_iUnion.mpr ⟨_, hx⟩, y, mem_iUnion.mpr ⟨_, hy⟩, he⟩
  refine ⟨⟨hs seed_subgroup.zero, ?_⟩, hs, ⟨?_, ?_⟩, hit, uncountable_graph h⟩
  · intro x hx y hy
    obtain ⟨b, hb⟩ := mem_iUnion.mp hx
    obtain ⟨c, hc⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max b c, ((h _).stable (stable h _)).add _
      (mono h (le_max_left _ _) hb) _ (mono h (le_max_right _ _) hc)⟩
  · intro hc
    have := hc.to_subtype
    have onto : Surjective (fun z : S × S ↦ read z.1.val z.2.val) := by
      intro f
      obtain ⟨x, hx, y, hy, he⟩ := hit f
      exact ⟨(⟨x, hx⟩, ⟨y, hy⟩), he⟩
    have : Uncountable Branch := by
      rw [← Cardinal.aleph0_lt_mk_iff, Branch, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
      exact aleph0_lt_continuum
    exact not_countable onto.countable
  intro M hm
  obtain ⟨T, ht, hc, hu⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  have hh : (⋃ N ∈ T, S ∩ closure N).Countable := by
    refine hc.biUnion fun N hn ↦ ?_
    let D : ClosedNowhereDense Branch := ⟨closure N, isClosed_closure, (ht N hn).closure⟩
    obtain ⟨b, hb⟩ := hF D
    have he : closure N = (F b).val := congrArg Subtype.val hb.symm
    rw [he]
    exact (R _).property.mono (trace h b)
  refine hh.mono fun z hz ↦ ?_
  obtain ⟨N, hn, hN⟩ := hu hz.2
  exact mem_iUnion₂.mpr ⟨N, hn, hz.1, subset_closure hN⟩

end

theorem exists_good (hCH : continuum.{0} = aleph 1) : ∃ S, Good S := by
  obtain ⟨F, hF⟩ := LuzinCH.exists_enumeration (X := Branch) hCH
  have he : #OmegaOne = #Branch := by
    rw [OrdinalCardinalities.omegaOne, ← hCH, Branch, mk_arrow, lift_id,
      mk_nat, aleph0_power_aleph0]
  obtain ⟨g⟩ := Cardinal.eq.mp he
  obtain ⟨R, h⟩ := chain F g
  exact ⟨_, good h hF g.surjective⟩

end TopologyByExample.NodecOrbit
