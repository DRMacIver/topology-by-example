/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.AlphaGroupSelection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Collapsing the α-hierarchy by infima

In a C-space with enough infima, take the infima of the tails of each
finite union of convergent rows. These converge to the given point. An
α₄ diagonal through these sequences of infima then selects whole tails,
as required by α₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A greatest lower bound in the specialisation preorder. -/
@[expose] def IsSpecGLB (S : Set X) (d : X) : Prop :=
  (∀ p ∈ S, SpecLE d p) ∧ ∀ b, (∀ p ∈ S, SpecLE b p) → SpecLE b d

/-- With binary joins of pairs admitting an upper bound, the lower bounds
of each nonempty bounded-below set in a d-space have a supremum. -/
theorem DSpace.exists_glb_of_compatible_joins [DSpace X]
    (hj : ∀ a b c : X, SpecLE a c → SpecLE b c → ∃ d, IsSpecLUB {a, b} d)
    (S : Set X) (hne : S.Nonempty) (hl : ∃ b, ∀ p ∈ S, SpecLE b p) :
    ∃ d, IsSpecGLB S d := by
  let L := {b : X | ∀ p ∈ S, SpecLE b p}
  have hd : DirectedOn SpecLE L := by
    intro a ha b hb
    obtain ⟨c, hc⟩ := hne
    obtain ⟨d, h⟩ := hj a b c (ha c hc) (hb c hc)
    refine ⟨d, ?_, h.1 a (Or.inl rfl), h.1 b (Or.inr rfl)⟩
    intro p hp
    apply h.2
    rintro _ (rfl | hq)
    · exact ha p hp
    exact (mem_singleton_iff.mp hq).symm ▸ hb p hp
  obtain ⟨d, h, -⟩ := DSpace.exists_lub_and_mem_closure L hl hd
  exact ⟨d, fun p hp ↦ h.2 p (fun q hq ↦ hq p hp), h.1⟩

namespace Alpha

/-- On a converging set in a C-space, the infima of successive tails
converge to the same limit. -/
theorem tendsto_infima_of_tails [CSpace X] {x : X} {S : Set X} (hs : Converges x S)
    {f : X → ℕ} {D : ℕ → Set X} {d : ℕ → X} (ht : ∀ n, D n ⊆ {p ∈ S | n ≤ f p})
    (hd : ∀ n, IsSpecGLB (D n) (d n)) : Tendsto d atTop (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  obtain ⟨b, hb, hb'⟩ := CSpace.exists_mem_interior_saturation U hu x hx
  obtain ⟨N, hn⟩ := ((hs _ (mem_interior_iff_mem_nhds.mp hb')).image f).bddAbove
  filter_upwards [eventually_gt_atTop N] with n hN
  refine specLE_iff_forall_isOpen.mp ((hd n).2 b ?_) _ hu hb
  intro p hp
  obtain ⟨hp', hpn⟩ := ht n hp
  have hm : p ∈ saturation {b} := by
    by_contra hh
    exact (hN.trans_le hpn).not_ge (hn (mem_image_of_mem f ⟨hp', hh⟩))
  rw [saturation_singleton_eq] at hm
  exact hm

/-- If countable nonempty subsets with a lower bound in a C-space
have infima, then α₄ implies α₁. -/
theorem one_of_cSpace_infs [CSpace X] [Space .four X]
    (h : ∀ S : Set X, S.Countable → S.Nonempty → (∃ b, ∀ p ∈ S, SpecLE b p) →
      ∃ d, IsSpecGLB S d) : Space .one X := by
  constructor
  intro x s hs _
  let B := ⋃ i, s i
  have hc : B.Countable := countable_iUnion fun n ↦ (hs n).1
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp hc
  let A (n : ℕ) := ⋃ i ∈ Iic n, s i
  have ha (n) : A n ⊆ B := fun p hp ↦ by
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hp
    exact mem_iUnion.mpr ⟨i, hi⟩
  have large (i n : ℕ) (hin : i ≤ n) : s i ⊆ A n :=
    fun _ hp ↦ mem_iUnion₂.mpr ⟨i, hin, hp⟩
  have ht (n) : Converges x (A n) := by
    intro U hu
    simp only [A, iUnion_sdiff]
    exact (finite_Iic n).biUnion fun i _ ↦ (hs i).2.2 _ hu
  obtain ⟨b, -, hb⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ _)
  let D (n m : ℕ) := {p ∈ A n | m ≤ f p ∧ p ∈ saturation {b}}
  have hd (n m) : D n m ⊆ A n := fun _ hp ↦ hp.1
  have fin (n m) : (A n \ D n m).Finite := by
    have small : {p ∈ A n | f p < m}.Finite :=
      (finite_Iio m).of_injOn (f := f) (fun _ hp ↦ hp.2)
        (hf.mono (fun _ hp ↦ ha n hp.1))
    exact (small.union (ht n _ (mem_interior_iff_mem_nhds.mp hb))).subset fun p hp ↦
      or_iff_not_imp_left.mpr fun he ↦
        ⟨hp.1, fun hpb ↦ hp.2 ⟨hp.1, le_of_not_gt (fun hlt ↦ he ⟨hp.1, hlt⟩), hpb⟩⟩
  have ex (n m) : ∃ d, IsSpecGLB (D n m) d := by
    refine h _ (hc.mono ((hd n m).trans (ha n))) ?_ ⟨b, fun p hp ↦ ?_⟩
    · obtain ⟨p, hp, hn⟩ :=
        (((hs n).2.1.mono (large n n le_rfl)).sdiff (fin n m)).nonempty
      exact ⟨p, by_contra fun he ↦ hn ⟨hp, he⟩⟩
    have hm : p ∈ saturation {b} := hp.2.2
    rw [saturation_singleton_eq] at hm
    exact hm
  choose d hglb using ex
  have conv (n) : Tendsto (d n) atTop (𝓝 x) :=
    tendsto_infima_of_tails (ht n) (f := f) (D := D n)
      (fun _ _ hp ↦ ⟨hp.1, hp.2.1⟩) (hglb n)
  obtain ⟨i, j, hi, hij⟩ := sequence_diagonal conv
  let C := ⋃ n, D (i n) (j n)
  have sub : C ⊆ B := iUnion_subset fun _ ↦ (hd _ _).trans (ha _)
  have cap (n) : (s n \ C).Finite :=
    (fin (i n) (j n)).subset fun p hp ↦
      ⟨large n (i n) (hi.id_le n) hp.1, fun he ↦ hp.2 (mem_iUnion.mpr ⟨n, he⟩)⟩
  refine ⟨C, sub, hc.mono sub, ?_, ?_, cap⟩
  · refine ((hs 0).2.1.sdiff (cap 0)).mono ?_
    rintro p ⟨hp, hn⟩
    exact by_contra fun he ↦ hn ⟨hp, he⟩
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨N, hn⟩ := eventually_atTop.1 (tendsto_nhds.mp hij _ ho hx)
  refine ((finite_Iio N).biUnion (t := fun n ↦ A (i n) \ U)
    (fun n _ ↦ ht (i n) _ hu)).subset ?_
  rintro p ⟨hp, hn'⟩
  obtain ⟨n, hm⟩ := mem_iUnion.mp hp
  have hlt : n < N := lt_of_not_ge fun he ↦ hn' (hv
    (specLE_iff_forall_isOpen.mp ((hglb _ _).1 p hm) V ho (hn n he)))
  exact mem_iUnion₂.mpr ⟨n, hlt, hm.1, hn'⟩

/-- In a C-space which is a d-space and has joins of pairs with an upper
bound, α₄ implies α₁. -/
theorem one_of_cSpace_dSpace_joins [CSpace X] [DSpace X] [Space .four X]
    (hj : ∀ a b c : X, SpecLE a c → SpecLE b c → ∃ d, IsSpecLUB {a, b} d) :
    Space .one X :=
  one_of_cSpace_infs fun S _ ↦ DSpace.exists_glb_of_compatible_joins hj S

end Alpha

end TopologyByExample
