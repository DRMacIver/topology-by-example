/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortissimoChain.Base
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Order, separation and size of the Fortissimo space with an upper Scott chain

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.FortissimoChain

open Point FortissimoCardinalities

private def ray (n : ℕ) : Set Point :=
  upper '' {x : NatTopScottSpace | (n : WithTop ℕ) ≤ x.val}

private theorem top_mem (n : ℕ) : upper ⟨⊤⟩ ∈ ray n :=
  ⟨⟨⊤⟩, show (n : WithTop ℕ) ≤ ⊤ from le_top, rfl⟩

private theorem ray_subset {U : Set Point} (h : IsOpen U) (hne : U.Nonempty) :
    ∃ n, ray n ⊆ U := by
  have ht : (upper ⁻¹' U).Nonempty := by
    obtain ⟨x, hx⟩ := hne
    cases x with
    | lower x => exact ⟨⟨⊤⟩, h.2.2 x hx _⟩
    | upper x => exact ⟨x, hx⟩
  obtain ⟨n, hn⟩ := (NatTopScottSpace.isOpen_iff.mp h.2.1).resolve_left ht.ne_empty
  exact ⟨n, image_subset_iff.mpr hn.symm.subset⟩

/-- Open rays in the upper chain form a countable π-base. -/
theorem countablePi : CountablePiWeight Point := by
  refine ⟨range ray, ⟨?_, fun U h hn ↦ ?_⟩, countable_range _⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨upperEmbedding.isOpenMap _ (Or.inr ⟨n, rfl⟩), _, top_mem n⟩
  · obtain ⟨n, hn⟩ := ray_subset h hn
    exact ⟨_, mem_range_self n, hn⟩

/-- The greatest point belongs to every nonempty open set. -/
theorem hyperconnected : PreirreducibleSpace Point := by
  constructor
  intro U V hu hv hU hV
  obtain ⟨m, hm⟩ := ray_subset hu (hU.mono inter_subset_right)
  obtain ⟨n, hn⟩ := ray_subset hv (hV.mono inter_subset_right)
  exact ⟨_, mem_univ _, hm (top_mem m), hn (top_mem n)⟩

/-- Every nonempty open set contains at least two upper points. -/
theorem no_isolated : ¬HasIsolatedPoint Point := by
  rintro ⟨x, hx⟩
  obtain ⟨n, hn⟩ := ray_subset hx (singleton_nonempty x)
  have hn' : upper ⟨n⟩ ∈ ray n := ⟨⟨n⟩, le_refl (n : WithTop ℕ), rfl⟩
  have he : upper ⟨n⟩ = upper ⟨⊤⟩ :=
    (mem_singleton_iff.mp (hn hn')).trans (mem_singleton_iff.mp (hn (top_mem n))).symm
  exact WithTop.coe_ne_top (congrArg NatTopScottSpace.val (upper.inj he))

/-- The layers are individually Kolmogorov, and the upper one is open. -/
theorem t0 : T0Space Point := by
  refine (t0Space_iff_inseparable Point).mpr fun x y h ↦ ?_
  have hm := inseparable_iff_forall_isOpen.mp h _ upperEmbedding.isOpen_range
  cases x <;> cases y
  · exact congrArg lower (lowerEmbedding.isInducing.inseparable_iff.mp h).eq
  · simp at hm
  · simp at hm
  · exact congrArg upper (upperEmbedding.isInducing.inseparable_iff.mp h).eq

/-- A closed irreducible set has a generic point in the highest layer it meets. -/
theorem quasiSober : QuasiSober Point := by
  constructor
  intro s hs hc
  by_cases ht : (s ∩ range upper).Nonempty
  · obtain ⟨x, hx⟩ := QuasiSober.sober (hs.preimage upperEmbedding ht)
      (hc.preimage upperEmbedding.continuous)
    refine ⟨upper x, (isGenericPoint_iff_forall_closed hc hx.mem).mpr ?_⟩
    intro z hz hzx y hy
    cases y with
    | lower a => exact (upper_specializes_lower x a).mem_closed hz hzx
    | upper a => exact (hx.mem_closed_set_iff (hz.preimage upperEmbedding.continuous)).mp hzx hy
  have sub (z : Point) (hz : z ∈ s) : ∃ x, lower x = z := by
    cases z with
    | lower x => exact ⟨x, rfl⟩
    | upper x => exact (ht ⟨_, hz, mem_range_self x⟩).elim
  have irr : IsIrreducible (lower ⁻¹' s) := by
    constructor
    · obtain ⟨z, hz⟩ := hs.nonempty
      obtain ⟨x, rfl⟩ := sub z hz
      exact ⟨x, hz⟩
    · intro U V hu hv
      obtain ⟨u, hou, rfl⟩ := lowerEmbedding.isInducing.isOpen_iff.mp hu
      obtain ⟨v, hov, rfl⟩ := lowerEmbedding.isInducing.isOpen_iff.mp hv
      rintro ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
      obtain ⟨z, hz, hzu, hzv⟩ := hs.2 _ _ hou hov ⟨lower x, hx, hxu⟩ ⟨lower y, hy, hyv⟩
      obtain ⟨a, rfl⟩ := sub z hz
      exact ⟨a, hz, hzu, hzv⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober irr (hc.preimage lowerEmbedding.continuous)
  refine ⟨lower x, (isGenericPoint_iff_forall_closed hc hx.mem).mpr ?_⟩
  intro z hz hzx y hy
  obtain ⟨a, rfl⟩ := sub y hy
  exact (hx.mem_closed_set_iff (hz.preimage lowerEmbedding.continuous)).mp hzx hy

/-- The lower layer is zero-dimensional and the added chain is countable. -/
theorem countableDimensional : CountableDimensionalSpace Point := by
  let A : Option NatTopScottSpace → Set Point
    | none => range lower
    | some x => {upper x}
  obtain ⟨f, hf⟩ := exists_surjective_nat (Option NatTopScottSpace)
  refine ⟨A ∘ f, ?_, fun n ↦ ?_⟩
  · apply eq_univ_of_forall
    intro z
    cases z with
    | lower x =>
      obtain ⟨n, hn⟩ := hf none
      exact mem_iUnion.mpr ⟨n, by simp [hn, A]⟩
    | upper x =>
      obtain ⟨n, hn⟩ := hf (some x)
      exact mem_iUnion.mpr ⟨n, by simp [hn, A]⟩
  · change ZeroDimensionalSpace (A (f n))
    cases f n with
    | none =>
      exact (Homeomorph.zeroDimensionalSpace_iff lowerEmbedding.isEmbedding.toHomeomorph).mp
        inferInstance
    | some x => change ZeroDimensionalSpace ({upper x} : Set Point); infer_instance

/-- The chain adds only countably many points. -/
theorem cardinal : #Point = ℵ₁ := by
  let e : Lower ⊕ NatTopScottSpace ≃ Point :=
    { toFun := Sum.elim lower upper
      invFun := fun z ↦ match z with
        | Point.lower x => .inl x
        | Point.upper x => .inr x
      left_inv := by rintro (x | x) <;> rfl
      right_inv := by rintro (x | x) <;> rfl }
  rw [← Cardinal.mk_congr e, Cardinal.mk_sum, alephOne_cardinal, lift_id, lift_id]
  exact Cardinal.add_eq_left (aleph0_le_aleph _)
    (Cardinal.mk_le_aleph0.trans (aleph0_le_aleph _))

end TopologyByExample.FortissimoChain
