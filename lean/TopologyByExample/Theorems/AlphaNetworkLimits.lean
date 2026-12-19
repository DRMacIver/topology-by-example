/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Convergence from a k-network and the α₄ property

In an α₄ space a sequence of sets eventually containing each compact subset
of an open set absorbs convergence at its points. A σ-locally finite
k-network then gives α₁, weak first countability in sequential spaces and
first countability in Fréchet–Urysohn spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFiniteKNetwork

variable {X : Type*} [TopologicalSpace X]

private def Absorbs (x : X) (V : Set X) : Prop :=
  saturation {x} ⊆ V ∧ ∀ A, Alpha.Converges x A → (A \ V).Finite

private theorem Absorbs.meets {x : X} {V : Set X} (h : Absorbs x V)
    {f : ℕ → X} (he : Tendsto f atTop (𝓝 x)) : ∃ i, f i ∈ V := by
  by_contra! hn
  have hconv : Alpha.Converges x (range f) := by
    intro W hw
    have hfin : (f ⁻¹' W)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact he hw)
    exact (hfin.image f).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  have hfin : (range f).Finite :=
    (h.2 _ hconv).subset (by rintro _ ⟨i, rfl⟩; exact ⟨mem_range_self i, hn i⟩)
  let C := ⋃ y ∈ range f, closure ({y} : Set X)
  have hc : IsClosed C := hfin.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hxc : x ∈ C := hc.mem_of_tendsto he
    (Eventually.of_forall fun i ↦ mem_iUnion₂.mpr ⟨_, mem_range_self i, subset_closure rfl⟩)
  obtain ⟨y, ⟨i, rfl⟩, hxy⟩ := mem_iUnion₂.mp hxc
  exact hn i (h.1 (mem_saturation_iff.mpr ⟨x, rfl, hxy⟩))

variable [Alpha.Space .four X]

private theorem absorbs_of_compact {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U)
    (V : ℕ → Set X) (hv : ∀ K ⊆ U, IsCompact K → ∀ᶠ n in atTop, K ⊆ V n) :
    ∃ n, Absorbs x (V n) := by
  have hs : saturation {x} ⊆ U := sInter_subset_of_mem ⟨hu, singleton_subset_iff.mpr hx⟩
  obtain ⟨b, hb⟩ := eventually_atTop.mp (hv _ hs (IsCompact.saturation isCompact_singleton))
  by_contra! hn
  have hex (n : ℕ) : ∃ S ⊆ U \ V (b + n), S.Countable ∧ S.Infinite ∧ Alpha.Converges x S := by
    have hn' : ¬ ∀ A, Alpha.Converges x A → (A \ V (b + n)).Finite :=
      fun h ↦ hn _ ⟨hb _ (Nat.le_add_right b n), h⟩
    push Not at hn'
    obtain ⟨A, ha, hi⟩ := hn'
    obtain ⟨S, hS, hc, hin⟩ := Set.Infinite.exists_subset_countable_infinite
      (Set.Infinite.sdiff hi (ha U (hu.mem_nhds hx)))
    have hsa : S ⊆ A := hS.trans (sdiff_subset.trans sdiff_subset)
    refine ⟨S, fun y hy ↦ ⟨?_, (hS hy).1.2⟩, hc, hin, fun W hw ↦
      (ha W hw).subset (sdiff_subset_sdiff_left hsa)⟩
    exact Classical.byContradiction fun h ↦ (hS hy).2 ⟨hsa hy, h⟩
  choose S hS hconv using hex
  obtain ⟨A, hA, -, -, ha, hhit⟩ := Alpha.Space.out (k := .four) x S hconv (by simp)
  have ht : Tendsto (Subtype.val : A → X) cofinite (𝓝 x) := by
    intro W hw
    exact mem_cofinite.mpr (((ha W hw).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  have hA' : A ⊆ U := hA.trans (iUnion_subset fun n ↦ (hS n).trans sdiff_subset)
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hv _ (insert_subset hx
    (range_subset_iff.mpr fun a ↦ hA' a.property)) ht.isCompact_insert_range_of_cofinite)
  obtain ⟨n, hn, y, hy, hya⟩ := frequently_atTop.mp
    (Nat.frequently_atTop_iff_infinite.mpr hhit) m
  exact (hS n hy).2 (hm _ (hn.trans (Nat.le_add_left n b)) (.inr ⟨⟨y, hya⟩, rfl⟩))

variable [SigmaLocallyFiniteKNetwork X]

private theorem family (x : X) :
    ∃ B : ℕ → Set X, (∀ n, Absorbs x (B n)) ∧ Antitone B ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U := by
  obtain ⟨B, hn, hl⟩ := SigmaLocallyFiniteKNetwork.out (X := X)
  choose W hw hfin using fun n ↦ hl n x
  let D (n : ℕ) := Subtype.val '' {a : B n | (a.val ∩ W n).Nonempty}
  have hd (n) : (D n).Finite := (hfin n).image _
  let F := {s : Set (Set X) | (s.Finite ∧ s ⊆ ⋃ n, D n) ∧ Absorbs x (⋃₀ s)}
  have hc : F.Countable := (countable_ofPred_finite_subset
    (countable_iUnion fun n ↦ (hd n).countable)).mono fun _ h ↦ h.1
  suffices ∀ U : Set X, IsOpen U → x ∈ U → ∃ s ∈ F, ⋃₀ s ⊆ U by
    obtain ⟨s, hs, -⟩ := this _ isOpen_univ (mem_univ _)
    obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨s, hs⟩
    have h (n) : Absorbs x (⋃₀ f n) := (show f n ∈ F from hf.symm ▸ mem_range_self n).2
    refine ⟨fun n ↦ ⋂ i ∈ Iic n, ⋃₀ f i, fun n ↦ ⟨?_, ?_⟩,
      fun _ _ h ↦ biInter_subset_biInter_left (Iic_subset_Iic.mpr h), ?_⟩
    · exact subset_iInter₂ fun i _ ↦ (h i).1
    · intro A ha
      simp only [sdiff_iInter]
      exact (finite_Iic n).biUnion fun i _ ↦ (h i).2 _ ha
    intro U ho hx
    obtain ⟨s, hs, hsub⟩ := this U ho hx
    obtain ⟨i, rfl⟩ := show s ∈ range f from hf ▸ hs
    exact ⟨i, (iInter₂_subset i (mem_Iic.mpr le_rfl)).trans hsub⟩
  intro U ho hx
  let V (n : ℕ) := {M ∈ ⋃ i ∈ Iic n, B i | M ⊆ U}
  have hv (K : Set X) (hs : K ⊆ U) (hk : IsCompact K) :
      ∀ᶠ n in atTop, K ⊆ ⋃₀ V n := by
    obtain ⟨s, hsub, hf, hcov, hu⟩ := hn K hk U ho hs
    suffices ∀ᶠ n in atTop, s ⊆ V n from this.mono fun _ h ↦ hcov.trans (sUnion_mono h)
    apply eventually_subset_of_finite hf
    intro M hm
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub hm)
    exact (eventually_ge_atTop i).mono fun n hn ↦ ⟨mem_iUnion₂.mpr ⟨i, hn, hi⟩,
      (subset_sUnion_of_mem hm).trans hu⟩
  obtain ⟨n, hnv⟩ := absorbs_of_compact ho hx _ hv
  let s := (⋃ i ∈ Iic n, D i) ∩ V n
  let R := ⋂ i ∈ Iic n, W i
  have hW : R ∈ 𝓝 x := (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hw i
  have hsubR : ⋃₀ V n ∩ R ⊆ ⋃₀ s := by
    intro y hy
    obtain ⟨M, hm, hyM⟩ := mem_sUnion.mp hy.1
    obtain ⟨i, hi, hmi⟩ := mem_iUnion₂.mp hm.1
    exact mem_sUnion.mpr ⟨M, ⟨mem_iUnion₂.mpr
      ⟨i, hi, ⟨M, hmi⟩, ⟨y, hyM, mem_iInter₂.mp hy.2 i hi⟩, rfl⟩, hm⟩, hyM⟩
  have hsf : s.Finite := ((finite_Iic n).biUnion fun i _ ↦ hd i).inter_of_left _
  have hsub : s ⊆ ⋃ i, D i := inter_subset_left.trans
    (iUnion₂_subset fun i _ ↦ subset_iUnion D i)
  refine ⟨s, ⟨⟨hsf, hsub⟩, ⟨?_, ?_⟩⟩, sUnion_subset fun _ hm ↦ hm.2.2⟩
  · obtain ⟨O, hO, ho, hx⟩ := mem_nhds_iff.mp hW
    have : saturation {x} ⊆ O := sInter_subset_of_mem ⟨ho, singleton_subset_iff.mpr hx⟩
    exact (subset_inter hnv.1 (this.trans hO)).trans hsubR
  intro A ha
  refine ((hnv.2 A ha).union (ha R hW)).subset ?_
  rintro y ⟨hy, hys⟩
  by_cases h : y ∈ ⋃₀ V n
  · exact .inr ⟨hy, fun hyR ↦ hys (hsubR ⟨h, hyR⟩)⟩
  exact .inl ⟨hy, h⟩

/-- With a σ-locally finite k-network, α₄ suffices for α₁. -/
theorem alphaOne : Alpha.Space .one X := by
  constructor
  intro x S hS _
  obtain ⟨B, hb, hm, href⟩ := family x
  let A := ⋃ n, S n ∩ B n
  have ha : A ⊆ ⋃ n, S n := iUnion_mono fun _ ↦ inter_subset_left
  have hf (n) : (S n \ A).Finite :=
    ((hb n).2 _ (hS n).2.2).subset fun y hy ↦
      ⟨hy.1, fun h ↦ hy.2 (mem_iUnion.mpr ⟨n, hy.1, h⟩)⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hS n).1).mono ha,
    ((hS 0).2.1.sdiff (hf 0)).mono (fun _ hz ↦ by by_contra h; exact hz.2 ⟨hz.1, h⟩),
    ?_, hf⟩
  intro V hv
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨N, hn⟩ := href U ho hx
  refine ((finite_Iio N).biUnion (t := fun n ↦ S n \ V) fun n _ ↦
    (hS n).2.2 _ hv).subset ?_
  rintro y ⟨hy, hyv⟩
  obtain ⟨n, hyn, hyb⟩ := mem_iUnion.mp hy
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hyv (hU (hn (hm h hyb)))), hyn, hyv⟩

/-- In a sequential α₄ space a σ-locally finite k-network gives a countable weak base. -/
theorem weak [SequentialSpace X] : RadialMore.Weak X := by
  choose B hb hm href using fun x : X ↦ family x
  refine ⟨B, fun x n ↦ (hb x n).1 (mem_saturation_singleton x), hm,
    fun U ↦ ⟨fun ho x hx ↦ href x U ho hx, fun hu ↦ isClosed_compl_iff.mp ?_⟩⟩
  refine IsSeqClosed.isClosed fun _ x hf he hx ↦ ?_
  obtain ⟨n, hn⟩ := hu x hx
  obtain ⟨i, hi⟩ := (hb x n).meets he
  exact hf i (hn hi)

/-- A Fréchet–Urysohn α₄ space with a σ-locally finite k-network
is first countable. -/
theorem firstCountable [FrechetUrysohnSpace X] : FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨B, hb, -, href⟩ := family x
    suffices (𝓝 x).HasBasis (fun _ : ℕ ↦ True) B from this.isCountablyGenerated
    refine ⟨fun T ↦ ⟨fun ht ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset ?_ hn⟩⟩
    · obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp ht
      obtain ⟨n, he⟩ := href U ho hx
      exact ⟨n, trivial, he.trans hU⟩
    rw [← mem_interior_iff_mem_nhds, interior_eq_compl_closure_compl]
    intro h
    obtain ⟨f, hf, he⟩ := mem_closure_iff_seq_limit.mp h
    obtain ⟨i, hi⟩ := (hb n).meets he
    exact hf i hi

end TopologyByExample.SigmaLocallyFiniteKNetwork
