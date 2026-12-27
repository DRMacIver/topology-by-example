/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Club

/-!
# Countable stages of an ω₁-filtration

The two elementary properties needed in the reflection argument of F. D. Tall,
*PFA(S)[S] and locally compact normal spaces*, §2, are closure of long increasing
unions and the passage from a club of stages to a club of countable sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

/-- The ordinal of the countable stages. -/
abbrev Idx := OrdinalCombinatorics.OmegaOne

variable {I X : Type} [TopologicalSpace X]

/-- The size of the ordinal index used below. -/
theorem card_index : #Idx = ℵ₁ := by
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

/-- Union bound for ω₁ sets of size at most ℵ₁. -/
theorem small_union {f : Idx → Set I} (hf : ∀ a, #(f a) ≤ ℵ₁) :
    #(⋃ a, f a : Set I) ≤ ℵ₁ := by
  refine mk_iUnion_le_sum_mk.trans ((sum_le_sum _ _ hf).trans ?_)
  rw [sum_const', card_index, mul_eq_self aleph0_lt_aleph_one.le]

/-- A countable subset of an increasing union occurs by a single stage. -/
theorem bounded {A : Set I} {f : Idx → Set I} (hm : Monotone f)
    (ha : A.Countable) (hs : A ⊆ ⋃ a, f a) : ∃ b, A ⊆ f b := by
  choose r hr using fun i : A ↦ mem_iUnion.mp (hs i.property)
  have := ha.to_subtype
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range r)
  exact ⟨b, fun i hi ↦ hm (show r ⟨i, hi⟩ < b from hb (mem_range_self _)).le (hr ⟨i, hi⟩)⟩

/-- Countable tightness closes a union if each stage's closure lies in the union. -/
theorem closed_union [ht : CountablyTightSpace X] {f : Idx → Set X}
    (hm : Monotone f) (hc : ∀ a, closure (f a) ⊆ ⋃ b, f b) : IsClosed (⋃ b, f b) := by
  rw [← closure_eq_iff_isClosed]
  refine Subset.antisymm (fun x hx ↦ ?_) subset_closure
  obtain ⟨A, ha, hA, hxA⟩ := ht.out _ x hx
  obtain ⟨b, hb⟩ := bounded hm hA ha
  exact hc b (closure_mono hb hxA)

omit [TopologicalSpace X] in
/-- Subunion commutes with unions of index sets. -/
theorem part_union {J : Type} (U : I → Set X) (f : J → Set I) :
    part U (⋃ a, f a) = ⋃ a, part U (f a) := by
  ext x
  simp only [part, mem_iUnion]
  exact ⟨fun ⟨i, ⟨a, hi⟩, hx⟩ ↦ ⟨a, i, hi, hx⟩, fun ⟨a, i, hi, hx⟩ ↦ ⟨i, ⟨a, hi⟩, hx⟩⟩

/-- The union strictly before a stage. -/
def before (f : Idx → Set I) (a : Idx) := ⋃ b : Iio a, f b.val

/-- Membership in an earlier stage. -/
theorem mem_before {f : Idx → Set I} {a : Idx} {i : I} :
    i ∈ before f a ↔ ∃ b < a, i ∈ f b := by
  simp only [before, mem_iUnion, Subtype.exists, mem_Iio, exists_prop]

/-- Earlier stages form an increasing family. -/
theorem mono_before (f : Idx → Set I) : Monotone (before f) := by
  intro a b hab i hi
  obtain ⟨c, hc, hi⟩ := mem_before.mp hi
  exact mem_before.mpr ⟨c, hc.trans_le hab, hi⟩

/-- Every entry appears in the filtration eventually. -/
theorem union_before (f : Idx → Set I) : ⋃ a, before f a = ⋃ a, f a := by
  apply Subset.antisymm
  · exact iUnion_subset fun _ ↦ iUnion_subset fun b ↦ subset_iUnion f b.val
  refine iUnion_subset fun a i hi ↦ ?_
  obtain ⟨b, hb⟩ := exists_gt a
  exact mem_iUnion.mpr ⟨b, mem_before.mpr ⟨a, hb, hi⟩⟩

/-- A club of stages in a continuous filtration induces a club on its union. -/
theorem club_before {f : Idx → Set I} (hf : ∀ a, (f a).Countable)
    {D : Set Idx} (hd : IsClub D) : ClubOn (⋃ a, f a) (before f '' D) := by
  constructor
  · rintro _ ⟨a, -, rfl⟩
    exact ⟨iUnion_subset fun b ↦ subset_iUnion f b.val, countable_iUnion fun b ↦ hf b.val⟩
  · intro A ha hA
    rw [← union_before] at ha
    obtain ⟨a, h⟩ := bounded (mono_before f) hA ha
    obtain ⟨b, hb, hab⟩ := hd.isCofinal a
    exact ⟨_, mem_image_of_mem (before f) hb, h.trans (mono_before f hab)⟩
  · intro g _ hg
    choose a ha he using hg
    obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range a)
    have hn : (upperBounds (range a)).Nonempty :=
      ⟨b, fun i hi ↦ (show i < b from hb hi).le⟩
    let c := wellFounded_lt.min _ hn
    have hc : IsLUB (range a) c :=
      ⟨wellFounded_lt.min_mem _ hn, fun _ h ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ h)⟩
    refine ⟨c, hd.isLUB_mem (range_subset_iff.mpr ha) (range_nonempty _) hc, ?_⟩
    apply Subset.antisymm
    · intro i hi
      obtain ⟨j, hj, hij⟩ := mem_before.mp hi
      obtain ⟨_, ⟨n, rfl⟩, hnj, -⟩ := hc.exists_between hj
      exact mem_iUnion.mpr ⟨n, (he n).subset (mem_before.mpr ⟨j, hnj, hij⟩)⟩
    refine iUnion_subset fun n ↦ ?_
    rw [← he n]
    exact mono_before f (hc.1 (mem_range_self n))

/-- Enlarge the partial unions of a given small family by a countable operation.
At each stage only the earlier entries are used. -/
theorem filtration (B : Set I) (hb : #B ≤ ℵ₁) (D : Set I)
    (hbd : B ⊆ D) (P : Set I → Set I → Prop)
    (step : ∀ A ⊆ D, A.Countable → ∀ T ⊆ D, T.Countable →
      ∃ Z ⊆ D, Z.Countable ∧ T ⊆ Z ∧ P A Z) :
    ∃ f : Idx → Set I, (∀ a, f a ⊆ D) ∧ (∀ a, (f a).Countable) ∧
      B ⊆ ⋃ a, f a ∧ ∀ a, P (before f a) (f a) := by
  classical
  obtain ⟨r⟩ := (Cardinal.le_def _ _).mp (hb.trans_eq card_index.symm)
  let t (a : Idx) : Set I := Subtype.val '' (r ⁻¹' {a})
  let L := {S : Set I // S ⊆ D ∧ S.Countable}
  have pick (a : Idx) (g : ∀ b, b < a → L) :
      ∃ z : L, t a ⊆ z.val ∧ P (⋃ b : Iio a, (g b.val b.property).val) z.val := by
    have ht : t a ⊆ D := by rintro _ ⟨i, -, rfl⟩; exact hbd i.property
    have htc : (t a).Countable :=
      ((countable_singleton a).preimage r.injective).image _
    obtain ⟨z, hz, hzc, htz, hp⟩ := step _
      (iUnion_subset fun b : Iio a ↦ (g b.val b.property).property.1)
      (countable_iUnion fun b ↦ (g b.val b.property).property.2) _ ht htc
    exact ⟨⟨z, hz, hzc⟩, htz, hp⟩
  choose op hop hp using pick
  let g := WellFoundedLT.fix (motive := fun _ ↦ L) op
  have he (a : Idx) : g a = op a (fun b _ ↦ g b) :=
    WellFoundedLT.fix_eq (motive := fun _ ↦ L) op a
  refine ⟨fun a ↦ (g a).val, fun a ↦ (g a).property.1, fun a ↦ (g a).property.2, ?_, ?_⟩
  · intro i hi
    let a := r ⟨i, hi⟩
    apply mem_iUnion.mpr
    refine ⟨a, ?_⟩
    rw [he]
    exact hop a _ ⟨⟨i, hi⟩, rfl, rfl⟩
  · intro a
    change P _ (g a).val
    rw [he]
    exact hp a (fun b _ ↦ g b)

end TopologyByExample.TightReflection
