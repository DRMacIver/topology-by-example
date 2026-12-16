/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.CountableInter
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.Polish.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle11
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle16
public import TopologyByExample.Spaces.SetTheoretic.Bundle07
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Spaces.General.Bundle15
import all TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.General.Bundle11
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle11
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle18`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AlphaProperties
section _Consolidated_001

/-!
# The α-properties of converging sets

Each property asks for a single converging set capturing parts of countably
many given converging sets. Only the intermediate property α₁.₅ requires
pairwise disjoint input sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.Alpha

/-- The five requirements on the amalgamation. -/
inductive Kind
  /-- Almost all of every set. -/
  | one
  /-- Almost all of infinitely many disjoint sets. -/
  | half
  /-- Infinitely many points of every set. -/
  | two
  /-- Infinitely many points of infinitely many sets. -/
  | three
  /-- At least one point of infinitely many sets. -/
  | four

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- The cofinite filter on a set converges to a point. -/
def Converges (x : X) (A : Set X) : Prop :=
  ∀ U ∈ 𝓝 x, (A \ U).Finite

/-- How the amalgamation is required to meet the individual sets. -/
def Captures (s : ℕ → Set X) (A : Set X) : Kind → Prop
  | .one => ∀ n, (s n \ A).Finite
  | .half => {n | (s n \ A).Finite}.Infinite
  | .two => ∀ n, (s n ∩ A).Infinite
  | .three => {n | (s n ∩ A).Infinite}.Infinite
  | .four => {n | (s n ∩ A).Nonempty}.Infinite

/-- The α-property for the indicated parameter. -/
class Space (k : Kind) (X : Type*) [TopologicalSpace X] : Prop where
  /-- Amalgamate the given family of converging sets. -/
  out : ∀ x : X, ∀ s : ℕ → Set X,
    (∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) →
    (k = .half → Pairwise (Disjoint on s)) →
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A k

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem captures_image {f : X → Y} (hi : Injective f) {s : ℕ → Set X} {A : Set X}
    (h : Captures (fun n ↦ f '' s n) (f '' A) k) : Captures s A k := by
  cases k <;> simp only [Captures, ← image_sdiff hi, ← image_inter hi] at h ⊢
  · exact fun n ↦ (h n).of_finite_image hi.injOn
  · exact h.mono fun n hn ↦ Set.Finite.of_finite_image hn hi.injOn
  · exact fun n ↦ Set.Infinite.of_image f (h n)
  · exact h.mono fun n hn ↦ Set.Infinite.of_image f hn
  · exact h.mono fun n hn ↦ image_nonempty.mp hn

/-- Each of the five properties is hereditary. -/
theorem of_embedding [h : Space k Y] {f : X → Y} (hf : IsEmbedding f) : Space k X := by
  constructor
  intro x s hs hd
  have hi := hf.injective
  obtain ⟨A, ha, hc, hinf, ht, hk⟩ := h.out (f x) (fun n ↦ f '' s n)
    (fun n ↦ ⟨(hs n).1.image f, (hs n).2.1.image hi.injOn, fun U hu ↦
      (((hs n).2.2 _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset
        (by rintro _ ⟨⟨y, hy, rfl⟩, hy'⟩; exact ⟨y, ⟨hy, hy'⟩, rfl⟩)⟩)
    (fun he i j hij ↦ disjoint_image_of_injective hi (hd he hij))
  rw [← image_iUnion] at ha
  have he := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  refine ⟨f ⁻¹' A, (image_subset_image_iff hi).mp (by rwa [he]),
    hc.preimage hi, .of_image f (by rwa [he]), ?_, captures_image hi (by rwa [he])⟩
  intro U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
  exact ((ht V hv).preimage hi.injOn).subset fun _ hy ↦ ⟨hy.1, fun h ↦ hy.2 (hvu h)⟩

/-- Homeomorphisms preserve every α-property. -/
theorem space_iff (e : X ≃ₜ Y) : Space k X ↔ Space k Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- Both factors are subspaces of a nonempty product. -/
theorem factors [Nonempty X] [Nonempty Y] [Space .four (X × Y)] :
    Space .four X ∧ Space .four Y :=
  ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

/-- The original space embeds in its one-point compactification. -/
theorem onePoint [Space .four (OnePoint X)] : Space .four X :=
  of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding

private theorem all_infinite {p : ℕ → Prop} (h : ∀ n, p n) : {n | p n}.Infinite :=
  Set.infinite_univ.mono fun n _ ↦ h n

/-- Almost all of every set gives almost all of infinitely many. -/
theorem one_half (h : Space .one X) : Space .half X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  exact ⟨A, ha, hc, hi, ht, all_infinite (fun n ↦ hk n)⟩

/-- Almost all of an infinite set is infinite. -/
theorem one_two (h : Space .one X) : Space .two X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  refine ⟨A, ha, hc, hi, ht, fun n ↦ ?_⟩
  simpa using (hs n).2.1.sdiff (hk n)

/-- An infinite intersection with every set suffices for infinitely many. -/
theorem two_three (h : Space .two X) : Space .three X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  exact ⟨A, ha, hc, hi, ht, all_infinite (fun n ↦ hk n)⟩

/-- An infinite intersection is nonempty. -/
theorem three_four (h : Space .three X) : Space .four X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out x s hs (by simp)
  change {n | (s n ∩ A).Infinite}.Infinite at hk
  exact ⟨A, ha, hc, hi, ht, hk.mono fun _ hn ↦ Set.Infinite.nonempty hn⟩

private theorem diagonal (x : X) (s : ℕ → Set X)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    (h : ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A .one := by
  let B := ⋃ n, s n
  have hc : B.Countable := countable_iUnion fun n ↦ (hs n).1
  have := h B hc
  obtain ⟨U, hu⟩ := (𝓝[B] x).exists_antitone_basis
  let A := ⋃ n, s n ∩ U n
  have ha : A ⊆ B := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite := by
    obtain ⟨V, hv, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hu.mem n)
    refine ((hs n).2.2 V hv).subset fun z hz ↦ ⟨hz.1, fun hzv ↦ hz.2 ?_⟩
    exact mem_iUnion.mpr ⟨n, hz.1, hsub ⟨hzv, mem_iUnion.mpr ⟨n, hz.1⟩⟩⟩
  refine ⟨A, ha, hc.mono ha, ((hs 0).2.1.sdiff (hfin 0)).mono
    (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hfin⟩
  intro V hv
  obtain ⟨N, hn⟩ := hu.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hv)
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hn (hu.antitone h hzu))), hzn, hzv⟩

private theorem of_countably_generated
    (h : ∀ x : X, ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated) : Space .one X := by
  constructor
  intro x s hs _
  exact diagonal x s hs (h x)

/-- A decreasing countable neighbourhood base gives a simultaneous diagonal cut. -/
theorem firstCountable [FirstCountableTopology X] : Space .one X :=
  of_countably_generated fun _ _ _ ↦ inferInstance


/-- A fan of injective convergent sequences whose diagonals miss neighbourhoods. -/
theorem not_four_of_fan (x : X) (p : ℕ → ℕ → X)
    (hi : ∀ i j m n, p i m = p j n → i = j ∧ m = n)
    (ht : ∀ n, Tendsto (p n) atTop (𝓝 x))
    (hd : ∀ d : ℕ → ℕ, ∃ U ∈ 𝓝 x, ∀ n, p n (d n) ∉ U) : ¬Space .four X := by
  intro h
  have hs (n : ℕ) : Converges x (range (p n)) := by
    intro U hu
    have hfin : (p n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht n hu)
    exact (hfin.image (p n)).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  obtain ⟨A, -, -, -, ha, hk⟩ := h.out x (fun n ↦ range (p n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective
      (fun a b e ↦ (hi n n a b e).2), hs n⟩) (by simp)
  choose d hd' using fun n ↦ Classical.skolem.mp
    (show ∀ _ : Unit, ∃ k, (range (p n) ∩ A).Nonempty → p n k ∈ A from by
      intro _
      by_cases he : (range (p n) ∩ A).Nonempty
      · obtain ⟨_, ⟨k, rfl⟩, hk⟩ := he
        exact ⟨k, fun _ ↦ hk⟩
      · exact ⟨0, fun h ↦ (he h).elim⟩)
  obtain ⟨U, hu, hdU⟩ := hd fun n ↦ d n ()
  exact hk (Set.Finite.of_injOn (t := A \ U) (f := fun n ↦ p n (d n ()))
    (fun n hn ↦ ⟨hd' n () hn, hdU n⟩) (fun i _ j _ h ↦ (hi i j _ _ h).1) (ha U hu))

open SequentialFan in
/-- Every diagonal in the sequential fan misses a neighbourhood of the vertex. -/
theorem sequentialFan : ¬Space .four SequentialFan := by
  apply not_four_of_fan vertex pt (fun _ _ _ _ ↦ pt_inj.mp)
    (fun n ↦ tendsto_pt_vertex n injective_id)
  intro d
  refine ⟨(range fun n ↦ pt n (d n))ᶜ, ?_, fun n h ↦ h ⟨n, rfl⟩⟩
  refine (isOpen_of_vertex_mem (fun m ↦ (finite_singleton (d m)).subset ?_)).mem_nhds ?_
  · intro k hk
    obtain ⟨n, hn⟩ := not_not.mp hk
    obtain ⟨rfl, rfl⟩ := pt_inj.mp hn
    rfl
  · rintro ⟨n, hn⟩
    exact pt_ne_vertex n _ hn

/-- The iterated compactification contains the original fan in one summand. -/
theorem convergingSequence : ¬Space .four (OnePoint (OnePoint SequentialFan × ℕ)) := by
  intro h
  have h' := onePoint (X := OnePoint SequentialFan × ℕ)
  have := factors (X := OnePoint SequentialFan) (Y := ℕ) |>.1
  exact sequentialFan onePoint

private theorem power {I : Type*} [T1Space X] [Nontrivial X] (c : I → ℕ → ℕ)
    (hc : Surjective c) : ¬Space .four (I → X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let p : ℕ → ℕ → I → X := fun n k i ↦ if c i n = k then a else b
  have test (n k : ℕ) (i : I) : p n k i = a ↔ c i n = k := by simp [p, hab.symm]
  apply not_four_of_fan (fun _ ↦ b) p
  · intro n m j k he
    obtain ⟨i, hi⟩ := hc (fun _ ↦ j)
    have hjk : j = k := by
      have h := (test m k i).mp (he ▸ (test n j i).mpr (by rw [hi]))
      simpa [hi] using h
    refine ⟨?_, hjk⟩
    by_contra hn
    obtain ⟨l, hl⟩ := hc (fun r ↦ if r = n then j else k + 1)
    have h := (test m k l).mp (he ▸ (test n j l).mpr (by simp [hl]))
    simp [hl, Ne.symm hn] at h
  · intro n
    apply tendsto_pi_nhds.mpr
    intro i
    exact tendsto_const_nhds.congr' ((eventually_gt_atTop (c i n)).mono fun k hk ↦ by
      simp [p, hk.ne])
  · intro d
    obtain ⟨i, hi⟩ := hc d
    exact ⟨_, (continuous_apply i).continuousAt.preimage_mem_nhds
      (isOpen_compl_singleton.mem_nhds hab.symm), fun n hn ↦ hn ((test n _ i).mpr (by rw [hi]))⟩

open Cardinal in
private theorem codes : Nonempty (unitInterval ≃ (ℕ → ℕ)) := by
  apply Cardinal.eq.mp
  simp [mk_unitInterval, aleph0_power_aleph0]

/-- A coordinate for every diagonal gives a copy of the fan obstruction. -/
theorem continuumCube : ¬Space .four ContinuumCube := by
  obtain ⟨e⟩ := codes
  exact power e e.surjective

/-- The naturals to the continuum power fail α₄. -/
theorem naturals : ¬Space .four NaturalsContinuumPower := by
  obtain ⟨e⟩ := codes
  exact power e e.surjective

/-- The naturals to the power of the power set of the continuum fail α₄. -/
theorem supercontinuum : ¬Space .four NaturalsSupercontinuumPower := by
  obtain ⟨e⟩ := codes
  exact power (e ∘ invFun (singleton : unitInterval → Set unitInterval))
    (e.surjective.comp (invFun_surjective singleton_injective))


omit [TopologicalSpace X] in
private theorem choose_distinct (s : ℕ → Set X) (hs : ∀ n, (s n).Infinite) :
    ∃ f : ℕ → X, Injective f ∧ ∀ n, f n ∈ s n := by
  classical
  have ex (n : ℕ) (g : ∀ i, i < n → X) := (hs n).exists_notMem_finite
    (finite_range (fun i : Fin n ↦ g i i.isLt))
  let F (n : ℕ) (g : ∀ i, i < n → X) := (ex n g).choose
  let f := Nat.lt_wfRel.wf.fix (C := fun _ ↦ X) F
  have hf (n : ℕ) : f n ∈ s n ∧ f n ∉ range (fun i : Fin n ↦ f i) := by
    have hh := (ex n (fun i _ ↦ f i)).choose_spec
    have he : f n = F n (fun i _ ↦ f i) := WellFounded.fix_eq _ _ _
    rw [he]
    exact hh
  refine ⟨f, ?_, fun n ↦ (hf n).1⟩
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact ((hf b).2 ⟨⟨a, h⟩, he⟩).elim
  · exact h
  · exact ((hf a).2 ⟨⟨b, h⟩, he.symm⟩).elim

/-- Split the input sets into disjoint infinite blocks indexed by pairs.
The nth new set contains one block from each of the first n + 1 old sets. -/
theorem half_two (h : Space .half X) : Space .two X := by
  constructor
  intro x s hs _
  let e : ℕ × (ℕ × ℕ) ≃ ℕ := (Equiv.prodCongr (Equiv.refl ℕ) Nat.pairEquiv).trans Nat.pairEquiv
  obtain ⟨f, hf, hfs⟩ := choose_distinct (fun n ↦ s (e.symm n).1) (fun n ↦ (hs _).2.1)
  let b (i n : ℕ) := range fun k ↦ f (e (i, n, k))
  have hb (i n : ℕ) : b i n ⊆ s i := by
    rintro _ ⟨k, rfl⟩
    simpa using hfs (e (i, n, k))
  have hi (i n : ℕ) : (b i n).Infinite :=
    infinite_range_of_injective (fun _ _ he ↦ (Prod.mk.inj (Prod.mk.inj
      (e.injective (hf he))).2).2)
  let t (n : ℕ) := ⋃ i ∈ Iic n, b i n
  have ht (n : ℕ) : t n ⊆ ⋃ j, s j := iUnion₂_subset fun i _ ↦
    (hb i n).trans (subset_iUnion s i)
  have htc := countable_iUnion (fun i ↦ (hs i).1)
  have ht' (n : ℕ) : Converges x (t n) := by
    intro U hu
    refine ((finite_Iic n).biUnion (t := fun i ↦ s i \ U)
      (fun i _ ↦ (hs i).2.2 U hu)).subset ?_
    rintro z ⟨hz, hz'⟩
    obtain ⟨i, hin, hzi⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, hin, hb i n hzi, hz'⟩
  have hd : Pairwise (Disjoint on t) := by
    intro n m hnm
    apply disjoint_left.mpr
    intro z hzn hzm
    obtain ⟨i, _, k, rfl⟩ := mem_iUnion₂.mp hzn
    obtain ⟨j, _, l, he⟩ := mem_iUnion₂.mp hzm
    exact hnm ((Prod.mk.inj (Prod.mk.inj (e.injective (hf he))).2).1.symm)
  obtain ⟨A, ha, hc, ha', hk, hA⟩ := h.out x t
    (fun n ↦ ⟨htc.mono (ht n), (hi n n).mono (subset_iUnion₂ n (mem_Iic.mpr le_rfl)),
      ht' n⟩) (fun _ ↦ hd)
  refine ⟨A, ha.trans (iUnion_subset ht), hc, ha', hk, fun i ↦ ?_⟩
  change {n | (t n \ A).Finite}.Infinite at hA
  obtain ⟨n, hn, hin⟩ := hA.exists_notMem_finite (finite_Iio i)
  change (t n \ A).Finite at hn
  refine ((hi i n).sdiff hn).mono fun z (hz : z ∈ b i n \ (t n \ A)) ↦ ⟨hb i n hz.1, ?_⟩
  by_contra hza
  exact hz.2 ⟨mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (not_lt.mp hin), hz.1⟩, hza⟩


private def Small (X : Type*) [TopologicalSpace X] :=
  ∀ x : X, ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated

private theorem small_prod (hx : Small X) (hy : Small Y) : Small (X × Y) := by
  rintro ⟨x,y⟩ s hs
  have := hx x _ (hs.image Prod.fst)
  have := hy y _ (hs.image Prod.snd)
  have he : 𝓝[s] (x,y) = comap Prod.fst (𝓝[Prod.fst '' s] x) ⊓
      comap Prod.snd (𝓝[Prod.snd '' s] y) ⊓ 𝓟 s := by
    rw [nhdsWithin, nhds_prod_eq, prod_eq_inf, nhdsWithin, nhdsWithin, comap_inf, comap_inf,
      comap_principal, comap_principal]
    have h₁ := principal_mono.mpr (subset_preimage_image Prod.fst s)
    have h₂ := principal_mono.mpr (subset_preimage_image Prod.snd s)
    exact le_antisymm
      (le_inf (le_inf (le_inf (inf_le_left.trans inf_le_left) (inf_le_right.trans h₁))
        (le_inf (inf_le_left.trans inf_le_right) (inf_le_right.trans h₂))) inf_le_right)
      (le_inf (le_inf (inf_le_left.trans (inf_le_left.trans inf_le_left))
        (inf_le_left.trans (inf_le_right.trans inf_le_left))) inf_le_right)
  rw [he]
  infer_instance

private theorem small_pi (hx : Small X) : Small (ℕ → X) := by
  intro x s hs
  have : ∀ n : ℕ, (𝓝[eval n '' s] (x n)).IsCountablyGenerated :=
    fun n ↦ hx _ _ (hs.image _)
  have he : 𝓝[s] x = (⨅ n, comap (eval n) (𝓝[eval n '' s] (x n))) ⊓ 𝓟 s := by
    rw [nhdsWithin, nhds_pi]
    change (⨅ n, comap (eval n) (𝓝 (x n))) ⊓ 𝓟 s = _
    simp only [nhdsWithin, comap_inf, comap_principal]
    refine le_antisymm (le_inf (le_iInf fun n ↦ le_inf (inf_le_left.trans (iInf_le _ n))
      (inf_le_right.trans (principal_mono.mpr (subset_preimage_image _ _)))) inf_le_right) ?_
    exact inf_le_inf_right _ (iInf_mono fun _ ↦ inf_le_left)
  rw [he]
  infer_instance

private theorem small_of_singleton {x : X} {s : Set X} (h : {x} ∈ 𝓝[s] x) :
    (𝓝[s] x).IsCountablyGenerated := by
  by_cases hx : x ∈ s
  · have he : 𝓝[s] x = pure x :=
      le_antisymm (by rw [← principal_singleton]; exact le_principal_iff.mpr h)
        (pure_le_nhdsWithin hx)
    rw [he]
    infer_instance
  · have he : 𝓝[s] x = ⊥ := empty_mem_iff_bot.mp <| mem_of_superset
      (inter_mem self_mem_nhdsWithin h) fun z hz ↦ (hx (hz.2 ▸ hz.1)).elim
    rw [he]
    infer_instance

private theorem small_cofinite [T1Space X] {x : X} (h : cofinite ≤ 𝓝 x)
    {s : Set X} (hs : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  have : (cofinite ⊓ 𝓟 s).IsCountablyGenerated := by
    have : Countable s := hs.to_subtype
    have he := map_comap (cofinite : Filter X) (Subtype.val : s → X)
    rw [Subtype.val_injective.comap_cofinite_eq, Subtype.range_val] at he
    rw [← he]
    infer_instance
  have he : 𝓝 x = cofinite ⊔ pure x := by
    refine le_antisymm ?_ (sup_le h (pure_le_nhds x))
    intro U hu
    obtain ⟨hc, hp⟩ := mem_sup.mp hu
    have hU : IsOpen U := by simpa using (mem_cofinite.mp hc).isClosed.isOpen_compl
    exact hU.mem_nhds hp
  rw [nhdsWithin, he, inf_sup_right]
  infer_instance

open scoped _root_.OnePoint

private theorem small_fort [DiscreteTopology X] : Small (OnePoint X) := by
  intro x s hs
  cases x using OnePoint.rec with
  | infty => exact small_cofinite FortSpaces.nhds_infty_le_cofinite hs
  | coe x =>
    apply small_of_singleton
    apply mem_nhdsWithin_of_mem_nhds
    rw [OnePoint.nhds_coe_eq, nhds_discrete]
    simp

private theorem small_ordinal : Small (OnePoint OmegaOne) := by
  intro x s hs
  cases x using OnePoint.rec with
  | infty =>
    obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (hs.preimage OnePoint.coe_injective)
    have hk : IsClosed (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b) :=
      ((OmegaOne.isCompact_Iic b).image OnePoint.continuous_coe).isClosed
    apply small_of_singleton
    refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, hk.isOpen_compl.mem_nhds
      (by simp), ?_⟩
    rintro z ⟨hz, hzs⟩
    cases z using OnePoint.rec with
    | infty => rfl
    | coe z => exact (hz ⟨z, hb hzs, rfl⟩).elim
  | coe x =>
    rw [nhdsWithin, OnePoint.nhds_coe_eq]
    infer_instance

private theorem small_fortissimo {A : Type*} : Small (Fortissimo A) := by
  intro x s hs
  have hc := Fortissimo.isClosed_of_countable
    ((hs.mono (sdiff_subset (t := {x}))).preimage Fortissimo.some_injective)
  apply small_of_singleton
  exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
    ⟨_, hc.isOpen_compl.mem_nhds (by simp), fun _ hz ↦ by
      by_contra hn
      exact hz.1 ⟨hz.2, hn⟩⟩

/-- Countable subsets of a Fort space inherit countable local bases. -/
theorem fort [DiscreteTopology X] : Space .one (OnePoint X) :=
  of_countably_generated small_fort

/-- Both added points have cofinite neighbourhoods. -/
theorem modified : Space .one (ModifiedFort ℝ) := by
  apply of_countably_generated
  intro x s hs
  cases x with
  | infty b => exact small_cofinite (ModifiedFort.cofinite_le_nhds_infty b) hs
  | coe x => exact small_of_singleton (mem_nhdsWithin_of_mem_nhds
      ((ModifiedFort.isOpen_singleton_some x).mem_nhds (mem_singleton _)))

/-- Removing the corner preserves the property of the product. -/
theorem thomas : Space .one ThomasPlank := by
  have : Space .one (OnePoint (WithDiscreteTopology ℝ) × OnePoint ℕ) :=
    of_countably_generated (small_prod small_fort small_fort)
  exact of_embedding IsEmbedding.subtypeVal

/-- Countable ordinals are bounded below the last point. -/
theorem ordinal : Space .one (OnePoint OmegaOne) := of_countably_generated small_ordinal

private theorem small_successor : Small (Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  obtain ⟨e, _⟩ := FortSpaces.exists_homeomorph_Iio_omega0_add_one (X := ℕ)
  have := FortSpaces.firstCountableTopology (X := ℕ)
  have := e.symm.isEmbedding.isInducing.firstCountableTopology
  exact fun _ _ _ ↦ inferInstance

/-- Countable subsets have countable local bases in the closed Tychonoff plank. -/
theorem tychonoff : Space .one (OnePoint OmegaOne × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  of_countably_generated (small_prod small_ordinal small_successor)

/-- Countable subsets have countable local bases in the Dieudonné plank. -/
theorem dieudonne : Space .one DieudonnePlankCardinality.AlephOnePlank :=
  of_countably_generated (small_prod small_fortissimo small_successor)

/-- The product of the ordinal spaces ω₁ and ω₁ + 1. -/
theorem ordinalProd : Space .one (OmegaOne × OnePoint OmegaOne) :=
  of_countably_generated (small_prod (fun _ _ _ ↦ inferInstance) small_ordinal)

/-- Restrict the countable power of the closed ordinal interval to finite supports. -/
theorem finiteSupport : Space .one FiniteSupportOrdinalPower.Space := by
  have : Space .one (ℕ → OnePoint OmegaOne) := of_countably_generated (small_pi small_ordinal)
  exact of_embedding IsEmbedding.subtypeVal


private theorem tendsto_of_infinite {x : X} {A : Set X} (h : Converges x A)
    (hi : A.Infinite) : ∃ f : ℕ → X, Injective f ∧ (∀ n, f n ∈ A) ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨f, hf, hfa⟩ := choose_distinct (fun _ ↦ A) (fun _ ↦ hi)
  refine ⟨f, hf, hfa, ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  intro U hu
  exact mem_cofinite.mpr (((h U hu).preimage hf.injOn).subset fun n hn ↦ ⟨hfa n, hn⟩)

/-- Without an injective convergent sequence there are no families to amalgamate. -/
theorem of_no_sequence (h : ¬HasNontrivialConvergentSequence X) : Space .one X := by
  constructor
  intro x s hs _
  obtain ⟨f,hf,_,ht⟩ := tendsto_of_infinite (hs 0).2.2 (hs 0).2.1
  exact (h ⟨f,x,hf,ht⟩).elim

open RealsCocountablePoint in
/-- No infinite set converges to infinity, and the real points have countable bases. -/
theorem reals : Space .one RealsCocountablePoint := by
  constructor
  intro x s hs hd
  rcases eq_infty_or_exists x with rfl | ⟨t, rfl⟩
  · have hi := (hs 0).2.1.sdiff (finite_singleton infty)
    obtain ⟨f, _, hf, ht⟩ := tendsto_of_infinite (x := infty) (A := s 0 \ {infty})
      (fun U hu ↦ ((hs 0).2.2 U hu).subset (fun _ hz ↦ ⟨hz.1.1, hz.2⟩)) hi
    apply False.elim
    refine infty_notMem_range (isSeqClosed_range_ofReal (x := f) ?_ ht)
    intro n
    rcases eq_infty_or_exists (f n) with he | ⟨y, hy⟩
    · exact ((hf n).2 he).elim
    · exact ⟨y, hy.symm⟩
  · have := isOpenEmbedding_ofReal.map_nhds_eq t
    have : IsCountablyGenerated (𝓝 (ofReal t)) := by rw [← this]; infer_instance
    exact diagonal _ s hs (fun _ _ ↦ inferInstance)

open BoxRealPower in
/-- Each coordinate axis gives a spine, and an open box misses any diagonal. -/
theorem box : ¬Space .four BoxRealPower.Space := by
  let z : BoxRealPower.Space := ⟨fun _ ↦ 0⟩
  let t (k : ℕ) : ℝ := ((k : ℝ) + 1)⁻¹
  have ht : Injective t := by
    intro m n he
    simpa [t] using he
  have hn (k : ℕ) : t k ≠ 0 := by unfold t; positivity
  apply not_four_of_fan z (fun n k ↦ coordinateLine z n (t k))
  · intro i j m n he
    have h := congrArg (fun y ↦ y.coord i) he
    by_cases hij : i = j
    · subst j
      exact ⟨rfl, ht (by simpa [coordinateLine] using h)⟩
    · exact (hn m (by simpa [coordinateLine, z, hij] using h)).elim
  · intro n
    have h : Tendsto t atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
      |>.congr' (Eventually.of_forall fun _ ↦ one_div _)
    have he : coordinateLine z n 0 = z := by simp [coordinateLine,z]
    have hlim := ((continuous_coordinateLine z n).tendsto _).comp h
    rwa [he] at hlim
  · intro d
    exact ⟨BoxRealPower.box (fun i ↦ {t (d i)}ᶜ),
      (isOpen_box (fun _ ↦ isOpen_compl_singleton)).mem_nhds
        (fun i ↦ (hn _).symm), fun i h ↦ h i (by simp [coordinateLine])⟩


/-- The old points cannot be limits of injective sequences. Every neighbourhood of the new
point is cofinite. -/
theorem opcArensFort : Space .one (OnePoint ArensFort) := by
  constructor
  intro x s hs hd
  cases x using OnePoint.rec with
  | infty =>
    have h : cofinite ≤ 𝓝 (∞ : OnePoint ArensFort) := by
      intro U hu
      obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
      have hk := ArensFort.finite_of_isCompact ((OnePoint.isOpen_def.mp hv).1 hx)
      apply mem_cofinite.mpr
      refine (hk.image ((↑) : ArensFort → OnePoint ArensFort)).subset ?_
      intro z hz
      cases z using OnePoint.rec with
      | infty => exact (hz (hvu hx)).elim
      | coe z => exact ⟨z, fun he ↦ hz (hvu he), rfl⟩
    refine ⟨_, Subset.rfl, countable_iUnion (fun i ↦ (hs i).1),
      (hs 0).2.1.mono (subset_iUnion s 0), fun U hu ↦
        (mem_cofinite.mp (h hu)).subset (fun _ hz ↦ hz.2), fun n ↦ ?_⟩
    exact finite_empty.subset fun _ hz ↦ (hz.2 (subset_iUnion s n hz.1)).elim
  | coe x =>
    let f := ((↑) : ArensFort → OnePoint ArensFort)
    have hi : (f ⁻¹' s 0).Infinite := by
      intro hf
      apply (hs 0).2.1
      refine ((hf.image f).insert ∞).subset ?_
      intro z hz
      cases z using OnePoint.rec with
      | infty => exact .inl rfl
      | coe z => exact .inr ⟨z, hz, rfl⟩
    have ht : Converges x (f ⁻¹' s 0) := by
      intro U hu
      have hk := (hs 0).2.2 _ (OnePoint.isOpenEmbedding_coe.image_mem_nhds.mpr hu)
      exact (hk.preimage OnePoint.coe_injective.injOn).subset fun z hz ↦
        ⟨hz.1, fun he ↦ hz.2 (OnePoint.coe_injective.mem_set_image.mp he)⟩
    obtain ⟨g, hg, _, ht'⟩ := tendsto_of_infinite ht hi
    exact (infinite_range_of_injective hg
      ((ArensFort.finite_of_isCompact ht'.isCompact_insert_range).subset (subset_insert _ _))).elim


open Collapse in
private theorem collapse_fan [MetrizableSpace X] {D : Set X} (hc : IsClosed D)
    (he : interior D = ∅) {f : X → ℝ} (hf : Continuous f)
    (a : ℕ → X) (ha : ∀ n, a n ∈ D) (hfa : ∀ n, f (a n) = n) :
    ¬Space .four (Collapse D) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  let B (n : ℕ) := f ⁻¹' Ioo ((n : ℝ) - 1/3) (n + 1/3)
  have hx (n : ℕ) : a n ∈ closure (Dᶜ ∩ B n) := by
    have hd : Dense Dᶜ := interior_eq_empty_iff_dense_compl.mp he
    have hn : B n ∈ 𝓝 (a n) :=
      (isOpen_Ioo.preimage hf).mem_nhds (by simp [hfa])
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨z, ⟨hz, hzb⟩, hzd⟩ := mem_closure_iff_nhds.mp (hd _) _ (inter_mem hu hn)
    exact ⟨z, hz, hzd, hzb⟩
  choose p hp hm ht using fun n ↦ Conj5CantorHomeomorph.exists_injective_sequence_tendsto
    (hx n) (fun h ↦ h.1 (ha n))
  apply not_four_of_fan (mk D (a 0)) (fun n k ↦ mk D (p n k))
  · intro i j m n h
    have h' := eq_of_mk_eq_mk_of_notMem h (hm i m).1
    have he : i = j := by
      have hl : f (p i m) ∈ Ioo ((i : ℝ) - 1/3) (i + 1/3) := (hm i m).2
      have hr : f (p j n) ∈ Ioo ((j : ℝ) - 1/3) (j + 1/3) := (hm j n).2
      rw [h'] at hl
      rcases lt_trichotomy i j with hij | hij | hij
      · have hle : (i : ℝ) + 1 ≤ j := by exact_mod_cast hij
        linarith [hl.2, hr.1]
      · exact hij
      · have hle : (j : ℝ) + 1 ≤ i := by exact_mod_cast hij
        linarith [hr.2, hl.1]
    subst j
    exact ⟨rfl, hp _ h'⟩
  · intro n
    rw [← mk_eq_mk_of_mem (ha n) (ha 0)]
    exact (continuous_mk.tendsto _).comp (ht n)
  · intro d
    have hlf : LocallyFinite fun n ↦ ({p n (d n)} : Set X) := by
      intro y
      obtain ⟨N, hN⟩ := exists_nat_gt (f y + 1)
      refine ⟨_, (isOpen_Iio.preimage hf).mem_nhds
        (show y ∈ f ⁻¹' Iio (f y + 1/3) from by simp), (finite_Iio N).subset ?_⟩
      rintro n ⟨_, rfl, hn⟩
      have h₁ : f (p n (d n)) < f y + 1/3 := hn
      have h₂ : (n : ℝ) - 1/3 < f (p n (d n)) := (hm n (d n)).2.1
      exact mem_Iio.mpr (by exact_mod_cast (show (n : ℝ) < N by linarith))
    have hclosed := isClosedMap_mk hc _ (hlf.isClosed_iUnion fun _ ↦ isClosed_singleton)
    refine ⟨_, hclosed.isOpen_compl.mem_nhds ?_, fun i h ↦ h ⟨_, mem_iUnion.mpr
      ⟨i, mem_singleton _⟩, rfl⟩⟩
    rintro ⟨z, hz, he⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    rw [mem_singleton_iff] at hi
    subst z
    exact (hm i _).1 (mem_of_mk_eq_mk_of_mem he (ha 0))

/-- Approach distinct integers in the line before passing to the quotient. -/
theorem bouquet : ¬Space .four CountableBouquet :=
  collapse_fan isClosed_integerPoints interior_integerPoints continuous_id
    (fun n ↦ n) (fun n ↦ ⟨(n : ℤ), by simp⟩) (fun _ ↦ rfl)

open RadialInterval in
/-- Use distinct integral slopes in the wedge of lines. -/
theorem radial : ¬Space .four RadialInterval := by
  let g : Slope → ℝ
    | .vertical => 0
    | .slope s => s
  exact fun h ↦ collapse_fan isClosed_zeroSet interior_zeroSet
    ((continuous_of_discreteTopology (f := g)).comp continuous_snd)
    (fun n ↦ (0, Slope.slope n)) (fun _ ↦ rfl) (fun _ ↦ rfl) ((space_iff homeomorphWedge).mp h)


private theorem rational_rows (a b : ℝ) (hab : a < b) :
    ∃ p : ℕ → ℚ, Injective p ∧ (∀ k, (p k : ℝ) ∈ Ioo a b) ∧
      Tendsto (fun k ↦ (p k : OnePoint ℚ)) atTop (𝓝 ∞) := by
  obtain ⟨x, hx, hxab⟩ := dense_irrational.exists_between hab
  have hx' : Irrational x := hx
  have hxr : x ∈ closure (range ((↑) : ℚ → ℝ) ∩ Ioo a b) := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨z, ⟨hz, hzi⟩, hzr⟩ := mem_closure_iff_nhds.mp
      (Rat.denseRange_cast x) _ (inter_mem hu (isOpen_Ioo.mem_nhds hxab))
    exact ⟨z, hz, hzr, hzi⟩
  obtain ⟨f, hf, hm, ht⟩ := Conj5CantorHomeomorph.exists_injective_sequence_tendsto hxr
    (fun h ↦ hx' h.1)
  choose p hp using fun n ↦ (hm n).1
  refine ⟨p, fun i j e ↦ hf (by rw [← hp i, ← hp j, e]), fun n ↦ by
    rw [hp]; exact (hm n).2, ?_⟩
  intro U hu
  obtain ⟨V, hvu, hv, hxv⟩ := mem_nhds_iff.mp hu
  have hk := ((OnePoint.isOpen_def.mp hv).1 hxv).image Rat.isEmbedding_coe_real.continuous
  have hxk : x ∉ ((↑) : ℚ → ℝ) '' ((↑) ⁻¹' V)ᶜ := fun ⟨y, _, he⟩ ↦ hx'.ne_rat y he.symm
  rw [mem_map]
  exact mem_of_superset (mem_map.mp (ht (hk.isClosed.isOpen_compl.mem_nhds hxk)))
    fun n hn ↦ hvu (by by_contra h; exact hn ⟨p n, h, hp n⟩)

/-- Rows approach irrational points in disjoint intervals shrinking to zero. -/
theorem opcRationals : ¬Space .four (OnePoint ℚ) := by
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr : StrictAnti r := fun i j h ↦ one_div_lt_one_div_of_lt
    (by positivity) (by exact_mod_cast Nat.add_lt_add_right h 1)
  choose p hp hm ht using fun n ↦ rational_rows _ _ (hr (Nat.lt_succ_self n))
  refine not_four_of_fan ∞ (fun n k ↦ (p n k : OnePoint ℚ)) ?_ ht ?_
  · intro i j m n h
    have he := OnePoint.coe_injective h
    have h' := hm i m
    rw [he] at h'
    have hij : i = j := by
      rcases lt_trichotomy i j with hlt | hlt | hlt
      · exact (not_lt_of_ge (hr.antitone hlt) (h'.1.trans (hm j n).2)).elim
      · exact hlt
      · exact (not_lt_of_ge (hr.antitone hlt) ((hm j n).1.trans h'.2)).elim
    subst j
    exact ⟨rfl, hp i he⟩
  · intro d
    have hd : Tendsto (fun i ↦ p i (d i)) atTop (𝓝 (0 : ℚ)) := by
      apply Rat.isEmbedding_coe_real.tendsto_nhds_iff.mpr
      rw [Rat.cast_zero]
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        tendsto_one_div_add_atTop_nhds_zero_nat ?_ (fun i ↦ (hm i (d i)).2.le)
      exact fun i ↦ le_trans (show 0 ≤ r (i+1) by unfold r; positivity) (hm i (d i)).1.le
    let K := insert 0 (range fun i ↦ p i (d i))
    have hc : IsCompact K := hd.isCompact_insert_range
    have ho : IsOpen ((((↑) : ℚ → OnePoint ℚ) '' K)ᶜ) := by
      rw [OnePoint.isOpen_def, preimage_compl, preimage_image_eq _ OnePoint.coe_injective,
        compl_compl]
      exact ⟨fun _ ↦ hc, hc.isClosed.isOpen_compl⟩
    exact ⟨_, ho.mem_nhds (by simp),
      fun n h ↦ h ⟨_, .inr (mem_range_self n), rfl⟩⟩

open WeakHilbert in
private theorem weak_coords : Tendsto (fun k ↦ toWeakSpace ℝ H (coords k)) atTop
    (𝓝 (0 : WeakHilbert.Space)) := by
  apply riesz.isEmbedding.tendsto_nhds_iff.mpr
  apply WeakDual.tendsto_iff_forall_eval_tendsto.mpr
  intro y
  change Tendsto (fun k ↦ inner ℝ (coords k) y) atTop (𝓝 (inner ℝ (0 : H) y))
  rw [inner_zero_left]
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  have h := (coords.summable_norm_inner_sq y).tendsto_cofinite_zero
  rw [Nat.cofinite_eq_atTop] at h
  simpa [Real.sqrt_sq_eq_abs] using h.sqrt

open WeakHilbert in
/-- Rows of weakly null sequences of increasing constant norms obstruct α₄. -/
theorem weakHilbert : ¬Space .four WeakHilbert.Space := by
  let p (n k : ℕ) := ((n : ℝ) + 1) • toWeakSpace ℝ H (coords k)
  have hn (n k : ℕ) : ‖(toWeakSpace ℝ H).symm (p n k)‖ = n + 1 := by
    simp [p, norm_smul, coords.orthonormal.norm_eq_one,
      show (0 : ℝ) ≤ n + 1 by positivity]
  have hi (n : ℕ) : Injective (p n) := by
    intro i j he
    exact coords.orthonormal.linearIndependent.injective
      ((toWeakSpace ℝ H).injective (smul_right_injective _ (by positivity : (n : ℝ) + 1 ≠ 0) he))
  have ht (n : ℕ) : Tendsto (p n) atTop (𝓝 0) := by
    simpa [p] using weak_coords.const_smul ((n : ℝ) + 1)
  intro h
  have hs (n : ℕ) : Converges 0 (range (p n)) := by
    intro U hu
    have hfin : (p n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht n hu)
    exact (hfin.image (p n)).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  obtain ⟨A, -, hc, ha, ht', hk⟩ := h.out 0 (fun n ↦ range (p n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective (hi n), hs n⟩) (by simp)
  have hcompact : IsCompact (insert (0 : WeakHilbert.Space) A) := by
    have : Countable A := hc.to_subtype
    have : Infinite A := ha.to_subtype
    obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := A)
    let g : ℕ → WeakHilbert.Space := Subtype.val ∘ e
    have hg : Injective g := Subtype.val_injective.comp e.injective
    have ht'' : Tendsto g cofinite (𝓝 0) := by
      intro U hu
      exact mem_cofinite.mpr (((ht' U hu).preimage hg.injOn).subset
        fun n hn ↦ ⟨(e n).property, hn⟩)
    have he : range g = A := by simp [g, range_comp, e.surjective.range_eq]
    rw [← he]
    exact ht''.isCompact_insert_range_of_cofinite
  obtain ⟨C, hC⟩ := norm_bounded_of_isCompact hcompact
  obtain ⟨N, hN⟩ := exists_nat_gt C
  apply hk
  refine (finite_Iio N).subset ?_
  rintro n ⟨_, ⟨k,rfl⟩, hk⟩
  have hle := hC _ (.inr hk)
  rw [hn] at hle
  exact mem_Iio.mpr (by exact_mod_cast (show (n : ℝ) < N by linarith))

end TopologyByExample.Alpha

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BelowMeasurable
section _Consolidated_002

/-!
# Cardinalities below every measurable cardinal

We use the countably complete ultrafilter characterization and prove closure under
function spaces and dependent products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal
open scoped Ordinal

namespace TopologyByExample

/-- Every countably complete ultrafilter is principal. -/
class BelowMeasurable (X : Type*) : Prop where
  /-- A singleton belongs to the ultrafilter. -/
  out : ∀ u : Ultrafilter X, CountableInterFilter (u : Filter X) → ∃ x, {x} ∈ u

namespace BelowMeasurable

variable {X Y : Type*}

/-- Every map to a small set is constant on a member of a countably complete ultrafilter. -/
theorem fiber (u : Ultrafilter X) (hu : CountableInterFilter (u : Filter X))
    (h : BelowMeasurable Y) (f : X → Y) : ∃ y, {x | f x = y} ∈ u := by
  have hm : CountableInterFilter (u.map f : Filter Y) :=
    inferInstanceAs (CountableInterFilter (Filter.map f (u : Filter X)))
  obtain ⟨y, hy⟩ := h.out _ hm
  exact ⟨y, Ultrafilter.mem_map.mp hy⟩

/-- The condition passes to smaller sets. -/
theorem of_injective {f : X → Y} (hf : Function.Injective f) (h : BelowMeasurable Y) :
    BelowMeasurable X := by
  constructor
  intro u hu
  obtain ⟨y, hy⟩ := fiber u hu h f
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show {x | f x = y} ∈ (u : Filter X) from hy)
  exact ⟨x, mem_of_superset hy fun z hz ↦ hf ((show f z = y from hz).trans
    (show f x = y from hx).symm)⟩

/-- The underlying set is transported by a bijection. -/
theorem congr [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    BelowMeasurable X ↔ BelowMeasurable Y :=
  ⟨of_injective e.symm.injective, of_injective e.injective⟩

/-- The intersection of all singleton complements would be empty. -/
theorem of_countable [Countable X] : BelowMeasurable X := by
  constructor
  intro u hu
  by_contra! hn
  have he : (⋂ x : X, ({x} : Set X)ᶜ) ∈ (u : Filter X) :=
    countable_iInter_mem.mpr fun x ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hn x)
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem he
  exact (mem_iInter.mp hx x) rfl

/-- If a function differs from the coordinatewise limit, select a coordinate of
disagreement. The selected coordinate must itself be constant on a large set. -/
theorem pi {ι : Type*} {A : ι → Type*} (hi : BelowMeasurable ι)
    (ha : ∀ i, BelowMeasurable (A i)) : BelowMeasurable (∀ i, A i) := by
  classical
  constructor
  intro u hu
  choose f hf using fun i ↦ fiber u hu (ha i) (fun g : ∀ j, A j ↦ g i)
  refine ⟨f, ?_⟩
  rcases isEmpty_or_nonempty ι with h | h
  · have he : ({f} : Set (∀ i, A i)) = Set.univ :=
      eq_univ_of_forall fun g ↦ funext fun i ↦ isEmptyElim i
    rw [he]
    exact Filter.univ_mem
  have hd (g : ∀ i, A i) : ∃ i, g i = f i → g = f := by
    by_cases hh : g = f
    · exact ⟨h.some, fun _ ↦ hh⟩
    · by_contra! he
      exact hh (funext fun i ↦ (he i).1)
  choose d hd' using hd
  obtain ⟨i, hdi⟩ := fiber u hu hi d
  refine mem_of_superset (inter_mem hdi (hf i)) fun g hg ↦ hd' g ?_
  rw [show d g = i from hg.1]
  exact hg.2

/-- The power set is a space of functions into propositions. -/
theorem powerset (h : BelowMeasurable X) : BelowMeasurable (Set X) :=
  of_injective (f := fun s : Set X ↦ fun x ↦ x ∈ s) (fun _ _ he ↦
    Set.ext fun x ↦ Iff.of_eq (congrFun he x)) (pi (A := fun _ ↦ Prop) h fun _ ↦ of_countable)

universe u

/-- A cardinal bound transports the property downwards. -/
theorem of_le {A B : Type u} (hab : #A ≤ #B) (h : BelowMeasurable B) :
    BelowMeasurable A := by
  obtain ⟨e⟩ : Nonempty (A ↪ B) := lift_mk_le.{0}.mp (lift_le.mpr hab)
  exact of_injective e.injective h

/-- A free ultrafilter closed under intersections of fewer than the cardinality
of its uncountable underlying set witnesses measurability. -/
def MeasurableSize (A : Type u) : Prop :=
  ℵ₀ < #A ∧ ∃ v : Ultrafilter A, (∀ x, {x} ∉ v) ∧
    ∀ (I : Type u), #I < #A → ∀ S : I → Set A, (∀ i, S i ∈ v) → (⋂ i, S i) ∈ v

/-- A least counterexample carries an ultrafilter complete up to its cardinality. -/
theorem iff_no_measurable_subset {A : Type u} :
    BelowMeasurable A ↔ ∀ s : Set A, ¬MeasurableSize s := by
  classical
  constructor
  · rintro h s ⟨hs, v, hv, hi⟩
    have hc : CountableInterFilter (v : Filter s) := by
      constructor
      intro S hS hmem
      rw [sInter_eq_iInter]
      exact hi S (lt_of_le_of_lt (le_aleph0_iff_set_countable.mpr hS) hs)
        Subtype.val (fun i ↦ hmem i i.property)
    obtain ⟨x, hx⟩ := (of_injective Subtype.val_injective h).out v hc
    exact hv x hx
  intro h
  by_contra hn
  let T := {c : Cardinal.{u} | ∃ s : Set A, #s = c ∧ ¬BelowMeasurable s}
  have ht : T.Nonempty := ⟨_, univ, rfl, fun hu ↦
    hn (of_injective (Equiv.Set.univ A).symm.injective hu)⟩
  obtain ⟨s, hs, hbad⟩ := (csInf_mem ht : sInf T ∈ T)
  apply h s
  refine ⟨lt_of_not_ge fun hc ↦ hbad (by
    have : Countable s := mk_le_aleph0_iff.mp hc
    exact of_countable), ?_⟩
  have hex : ∃ v : Ultrafilter s, CountableInterFilter (v : Filter s) ∧ ∀ x, {x} ∉ v := by
    by_contra! he
    exact hbad ⟨he⟩
  obtain ⟨v, hv, hfree⟩ := hex
  refine ⟨v, hfree, ?_⟩
  intro I hi S hS
  have small : BelowMeasurable I := by
    obtain ⟨e⟩ : Nonempty (I ↪ s) := lift_mk_le.{0}.mp (lift_le.mpr hi.le)
    let f : I → A := fun i ↦ e i
    have hf : Function.Injective f := Subtype.val_injective.comp e.injective
    apply of_injective (f := rangeFactorization f)
      (fun _ _ he ↦ hf (congrArg (Subtype.val (p := (· ∈ range f))) he))
    by_contra hb
    exact (not_le_of_gt ((show #(range f) ≤ #I from mk_range_le).trans_lt hi))
      (hs.le.trans (csInf_le' ⟨range f, rfl, hb⟩))
  rcases isEmpty_or_nonempty I with hI | hI
  · rw [iInter_of_empty]
    exact Filter.univ_mem
  have hd (x : s) : ∃ i, x ∈ S i → x ∈ ⋂ j, S j := by
    by_contra! hx
    exact (hx hI.some).2 (mem_iInter.mpr fun i ↦ (hx i).1)
  choose d hd' using hd
  obtain ⟨i, hdi⟩ := fiber v hv small d
  refine mem_of_superset (inter_mem hdi (hS i)) fun x hx ↦ hd' x ?_
  rw [show d x = i from hx.1]
  exact hx.2

/-- Every set of size at most two to the continuum is small. -/
theorem two_continuum (h : #X ≤ 2 ^ 𝔠) : BelowMeasurable X := by
  have he : Nonempty (X ↪ Set (Set ℕ)) := by
    rw [← lift_mk_le', lift_uzero, mk_set, mk_set, mk_nat]
    simpa only [lift_power, lift_ofNat, lift_aleph0, continuum] using h
  exact of_injective he.some.injective (powerset (powerset of_countable))

/-- The next power set also remains below every measurable cardinal. -/
theorem double_power {A : Type} (h : #A = 2 ^ ((2 : Cardinal) ^ 𝔠)) : BelowMeasurable A := by
  apply of_le (B := Set (Set (Set ℕ))) _ (powerset (powerset (powerset of_countable)))
  simp [h]

/-- Bing's example is a double power set of the reals. -/
theorem bing : BelowMeasurable BingExampleG.Space := double_power BingExampleG.cardinality

/-- The same bound applies to the supercontinuum power of the naturals. -/
theorem naturals : BelowMeasurable NaturalsSupercontinuumPower :=
  double_power NaturalsSupercontinuumPower.cardinality

/-- The finite alephs are bounded by finite iterates of the power set operation. -/
theorem finite_aleph (n : ℕ) {A : Type} (h : #A ≤ aleph n) : BelowMeasurable A := by
  induction n generalizing A with
  | zero =>
    have hc : Countable A := mk_le_aleph0_iff.mp (by simpa using h)
    exact of_countable
  | succ n ih =>
    let B := (aleph.{0} n).out
    have hb : #B = aleph n := mk_out _
    apply of_le (B := Set B) _ (powerset (ih hb.le))
    rw [mk_set, hb]
    apply h.trans
    rw [Nat.cast_succ, ← succ_aleph]
    exact Order.succ_le_of_lt (cantor _)

/-- Rudin's space lies in the product of the bounded ordinal coordinates. -/
theorem rudin : BelowMeasurable RudinDowker.Space := by
  refine of_injective (Y := RudinDowker.Ambient) (fun x y h ↦ RudinDowker.Space.ext h)
    (pi of_countable fun n ↦ finite_aleph (n + 1) ?_)
  rw [RudinDowker.cardinal_coordinate, Nat.cast_add, Nat.cast_one]

/-- The realcompactification has the same cardinality. -/
theorem rudin_real : BelowMeasurable RudinRealcompactification.Space :=
  of_le RudinRealcompactification.cardinality_eq_original.le rudin

end BelowMeasurable

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ButterflySemimetrizable
section _Consolidated_003

/-!
# The butterfly space is semimetrizable and monotonically normal

The balls `sball n p` form symmetric neighbourhood bases.  At a point `(x, 0)` of the axis the
ball of index `n` is the bow-tie of size `1 / (n + 1)`; at a point `q` off the axis it is the
set of points off the axis at distance below `1 / (n + 1)`, together with the axis points whose
bow-tie of that size contains `q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatV2

open Butterfly

/-- The symmetric ball of index `n` about a point of the butterfly space. -/
def sball (n : ℕ) (p : Butterfly) : Set Butterfly :=
  {p' | (p.toPlane.2 = 0 ∧ p' ∈ wings p.toPlane.1 (1 / ((n : ℝ) + 1))) ∨
    (p'.toPlane.2 = 0 ∧ p ∈ wings p'.toPlane.1 (1 / ((n : ℝ) + 1))) ∨ p = p' ∨
    (0 < p.toPlane.2 ∧ 0 < p'.toPlane.2 ∧ dist p.toPlane p'.toPlane < 1 / ((n : ℝ) + 1))}

theorem sball_symm {n : ℕ} {p p' : Butterfly} (h : p' ∈ sball n p) : p ∈ sball n p' := by
  rcases h with h | h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inl h.symm))
  · exact Or.inr (Or.inr (Or.inr ⟨h.2.1, h.1, by rw [dist_comm]; exact h.2.2⟩))

theorem mem_sball_self (n : ℕ) (p : Butterfly) : p ∈ sball n p :=
  Or.inr (Or.inr (Or.inl rfl))

theorem inv_succ_pos (n : ℕ) : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity

theorem inv_succ_le_one (n : ℕ) : 1 / ((n : ℝ) + 1) ≤ 1 := by
  rw [div_le_one (by positivity)]
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- The ball at a point of the axis is the bow-tie. -/
theorem sball_axisPt (n : ℕ) (x : ℝ) :
    sball n (axisPt x) = insert (axisPt x) (wings x (1 / ((n : ℝ) + 1))) := by
  set ε := 1 / ((n : ℝ) + 1) with hε
  ext p
  simp only [sball, mem_ofPred_eq, mem_insert_iff, toPlane_axisPt]
  constructor
  · rintro (⟨-, h⟩ | ⟨h0, h⟩ | h | ⟨h, -⟩)
    · exact Or.inr h
    · by_cases hp : p = axisPt x
      · exact Or.inl hp
      · refine Or.inr ?_
        obtain ⟨h1, h2⟩ := h
        have ha : p = axisPt p.toPlane.1 := eq_axisPt h0
        have : 0 < |p.toPlane.1 - x| := by
          rcases (abs_nonneg (p.toPlane.1 - x)).eq_or_lt with h' | h'
          · exfalso
            apply hp
            have : p.toPlane.1 = x := sub_eq_zero.1 (abs_eq_zero.1 h'.symm)
            rw [ha, this]
          · exact h'
        simp only [toPlane_axisPt] at h1 h2
        refine ⟨by rwa [abs_sub_comm], ?_⟩
        rw [h0, ← abs_sub_comm]
        exact mul_pos (inv_succ_pos n) (by rwa [abs_sub_comm])
    · exact Or.inl h.symm
    · exact absurd h (lt_irrefl _)
  · rintro (rfl | h)
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inl ⟨by simp, h⟩

theorem sball_mem_nhds (n : ℕ) (p : Butterfly) : sball n p ∈ 𝓝 p := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    rw [sball_axisPt]
    exact (isOpen_insert_wings x (inv_succ_pos n)).mem_nhds (mem_insert _ _)
  · have hp : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    let V : Set (ℝ × ℝ) := {z | 0 < z.2 ∧ dist p.toPlane z < 1 / ((n : ℝ) + 1)}
    have hVo : IsOpen V := (isOpen_lt continuous_const continuous_snd).inter
      (isOpen_lt (continuous_const.dist continuous_id) continuous_const)
    have hVpos : ∀ q ∈ V, 0 < q.2 := fun q hq ↦ hq.1
    have hpV : p.toPlane ∈ V := ⟨hp, by simpa using inv_succ_pos n⟩
    refine mem_of_superset ((isOpen_preimage_toPlane hVo hVpos).mem_nhds hpV) fun p' hp' ↦ ?_
    exact Or.inr (Or.inr (Or.inr ⟨hp, hp'.1, hp'.2⟩))

theorem exists_sball_subset {p : Butterfly} {U : Set Butterfly} (hU : U ∈ 𝓝 p) :
    ∃ n, sball n p ⊆ U := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp hU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨n, ?_⟩
    rw [sball_axisPt]
    exact (insert_subset_insert (wings_mono (by exact_mod_cast hn.le))).trans hsub
  · have hp : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    rw [nhds_of_pos hp] at hU
    obtain ⟨V, hV, hVU⟩ := mem_comap.mp hU
    obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hV
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine ⟨n, fun p' hp' ↦ hVU (hball ?_)⟩
    rcases hp' with ⟨h0, -⟩ | ⟨h0, h2⟩ | rfl | ⟨-, -, hd⟩
    · exact absurd h0 h
    · -- an axis point whose bow-tie contains `p`
      rw [Metric.mem_ball, dist_comm, Prod.dist_eq]
      have hε1 := inv_succ_le_one n
      refine lt_of_lt_of_le (max_lt ?_ ?_) hn.le
      · simpa [Real.dist_eq] using h2.1
      · have h0' : p'.toPlane.2 = 0 := h0
        have hy : p.toPlane.2 < 1 / ((n : ℝ) + 1) * |p.toPlane.1 - p'.toPlane.1| := h2.2
        have hx : |p.toPlane.1 - p'.toPlane.1| < 1 / ((n : ℝ) + 1) := h2.1
        rw [Real.dist_eq, h0', sub_zero, abs_of_nonneg p.snd_nonneg]
        nlinarith [inv_succ_pos n, abs_nonneg (p.toPlane.1 - p'.toPlane.1)]
    · exact Metric.mem_ball_self hr
    · exact Metric.mem_ball.mpr (lt_of_lt_of_le (by rwa [dist_comm]) hn.le)

/-- **The butterfly space is semimetrizable.** -/
theorem semi_butterfly : Develop.Semi Butterfly :=
  ⟨inferInstance, sball, fun _ _ _ h ↦ sball_symm h, fun p ↦
    ⟨fun U ↦ ⟨fun hU ↦ by simpa using exists_sball_subset hU,
      fun ⟨n, _, hn⟩ ↦ mem_of_superset (sball_mem_nhds n p) hn⟩⟩⟩

/-! ### Monotone normality -/

theorem exists_scale {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧
      (p.toPlane.2 = 0 → insert (axisPt p.toPlane.1) (wings p.toPlane.1 ε) ⊆ U) ∧
      (0 < p.toPlane.2 →
        ε ≤ p.toPlane.2 ∧ ∀ z : Butterfly, dist z.toPlane p.toPlane < ε → z ∈ U) := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    refine ⟨min ε 1, lt_min hε one_pos, min_le_right _ _, fun _ ↦ ?_, fun h' ↦ ?_⟩
    · simp only [toPlane_axisPt]
      exact (insert_subset_insert (wings_mono (min_le_left _ _))).trans hsub
    · simp [toPlane_axisPt] at h'
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    have hU' := hU.mem_nhds hp
    rw [nhds_of_pos hpos] at hU'
    obtain ⟨V, hV, hVU⟩ := mem_comap.mp hU'
    obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hV
    refine ⟨min (min r p.toPlane.2) 1, lt_min (lt_min hr hpos) one_pos, min_le_right _ _,
      fun h' ↦ absurd h' h, fun _ ↦ ⟨(min_le_left _ _).trans (min_le_right _ _), fun z hz ↦ ?_⟩⟩
    exact hVU (hball (Metric.mem_ball.mpr (lt_of_lt_of_le hz
      ((min_le_left _ _).trans (min_le_left _ _)))))

open Classical in
/-- A chosen scale for a point of an open set. -/
noncomputable def sc (p : Butterfly) (U : Set Butterfly) : ℝ :=
  if h : IsOpen U ∧ p ∈ U then (exists_scale h.1 h.2).choose else 1

theorem sc_spec {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    0 < sc p U ∧ sc p U ≤ 1 ∧
      (p.toPlane.2 = 0 → insert (axisPt p.toPlane.1) (wings p.toPlane.1 (sc p U)) ⊆ U) ∧
      (0 < p.toPlane.2 → sc p U ≤ p.toPlane.2 ∧
        ∀ z : Butterfly, dist z.toPlane p.toPlane < sc p U → z ∈ U) := by
  have := (exists_scale hU hp).choose_spec
  simpa only [sc, hU, hp, and_self, dite_true] using this

/-- The monotone normality operator of the butterfly space. -/
noncomputable def mu (p : Butterfly) (U : Set Butterfly) : Set Butterfly :=
  if p.toPlane.2 = 0 then insert (axisPt p.toPlane.1) (wings p.toPlane.1 (sc p U / 4))
  else {z | dist z.toPlane p.toPlane < sc p U / 2}

theorem mu_open {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    IsOpen (mu p U) ∧ p ∈ mu p U := by
  obtain ⟨h0, h1, h2, h3⟩ := sc_spec hU hp
  unfold mu
  split_ifs with h
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    exact ⟨isOpen_insert_wings _ (by positivity), mem_insert _ _⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    obtain ⟨h4, -⟩ := h3 hpos
    refine ⟨?_, by simpa using half_pos h0⟩
    have : {z : Butterfly | dist z.toPlane p.toPlane < sc p U / 2} =
        toPlane ⁻¹' Metric.ball p.toPlane (sc p U / 2) := rfl
    rw [this]
    refine isOpen_preimage_toPlane Metric.isOpen_ball fun q hq ↦ ?_
    have : |q.2 - p.toPlane.2| < sc p U / 2 := by
      have := (Prod.dist_eq (x := q) (y := p.toPlane)) ▸ Metric.mem_ball.mp hq
      exact lt_of_le_of_lt (le_max_right _ _) (by simpa [Real.dist_eq] using this)
    have := (abs_lt.mp this).1
    linarith

theorem mu_cross_axis_H {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 = 0) {q : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hq : q ∈ V)
    (hq0 : q.toPlane.2 ≠ 0) (hne : (mu x U ∩ mu q V).Nonempty) : q ∈ U := by
  obtain ⟨h0, h1, h2, -⟩ := sc_spec hU hx
  obtain ⟨g0, g1, -, g3⟩ := sc_spec hV hq
  have hepos : 0 < q.toPlane.2 := lt_of_le_of_ne q.snd_nonneg (Ne.symm hq0)
  obtain ⟨g4, -⟩ := g3 hepos
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hq0, ↓reduceIte] at hz1 hz2
  set ε := sc x U
  set r := sc q V
  obtain ⟨y, rfl⟩ : ∃ y, x = axisPt y := ⟨_, eq_axisPt hx0⟩
  simp only [toPlane_axisPt] at h2 hz1
  have hdist : dist z.toPlane q.toPlane < r / 2 := hz2
  rw [Prod.dist_eq, max_lt_iff] at hdist
  obtain ⟨hd1, hd2⟩ := hdist
  rw [Real.dist_eq] at hd1 hd2
  have hd2' := abs_lt.mp hd2
  have hz2pos : q.toPlane.2 / 2 < z.toPlane.2 := by linarith
  rcases hz1 with hz | hz
  · have := congrArg (fun p : Butterfly ↦ p.toPlane.2) hz
    simp only [toPlane_axisPt] at this
    linarith
  · obtain ⟨hw1, hw2⟩ := hz
    set τ := |z.toPlane.1 - y|
    set δ := ε / 4
    have hδ : δ ≤ 1 / 4 := by simp only [δ]; linarith
    have hδpos : 0 < δ := by positivity
    have hτpos : 0 < τ := by
      by_contra hτ
      have : τ = 0 := le_antisymm (not_lt.mp hτ) (abs_nonneg _)
      rw [this, mul_zero] at hw2
      linarith
    set e := q.toPlane.2
    have hρ : r / 2 ≤ e / 2 := by linarith
    have hc1 : |q.toPlane.1 - z.toPlane.1| < δ * τ := by
      rw [abs_sub_comm]; linarith
    have hc1' := abs_lt.mp hc1
    have hτ' := abs_lt.mp hw1
    have hup : |q.toPlane.1 - y| < ε := by
      have htri := abs_sub_le q.toPlane.1 z.toPlane.1 y
      have h5 : δ * τ < δ * δ := mul_lt_mul_of_pos_left hw1 hδpos
      have h6 : δ * δ ≤ δ * (1 / 4) := mul_le_mul_of_nonneg_left hδ hδpos.le
      have h4 : ε = 4 * δ := by simp only [δ]; ring
      rw [h4]
      linarith
    have hlow : τ / 2 ≤ |q.toPlane.1 - y| := by
      have := abs_sub_abs_le_abs_sub (z.toPlane.1 - y) (z.toPlane.1 - q.toPlane.1)
      have e1 : z.toPlane.1 - y - (z.toPlane.1 - q.toPlane.1) = q.toPlane.1 - y := by ring
      rw [e1, abs_sub_comm z.toPlane.1 q.toPlane.1] at this
      nlinarith [hc1]
    have hmem : q ∈ wings y ε := by
      refine ⟨hup, ?_⟩
      have : e < 2 * δ * τ := by
        have : z.toPlane.2 < δ * τ := hw2
        linarith
      have h4 : ε = 4 * δ := by simp only [δ]; ring
      rw [h4]
      nlinarith
    exact h2 trivial (Or.inr hmem)

theorem mu_cross_HH {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 ≠ 0) {y : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hy : y ∈ V)
    (hy0 : y.toPlane.2 ≠ 0) (hne : (mu x U ∩ mu y V).Nonempty) : x ∈ V ∨ y ∈ U := by
  obtain ⟨h0, h1, -, h3⟩ := sc_spec hU hx
  obtain ⟨g0, g1, -, g3⟩ := sc_spec hV hy
  have hxpos : 0 < x.toPlane.2 := lt_of_le_of_ne x.snd_nonneg (Ne.symm hx0)
  have hypos : 0 < y.toPlane.2 := lt_of_le_of_ne y.snd_nonneg (Ne.symm hy0)
  obtain ⟨-, h5⟩ := h3 hxpos
  obtain ⟨-, g5⟩ := g3 hypos
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hy0, ↓reduceIte] at hz1 hz2
  have hxy : dist y.toPlane x.toPlane < sc x U / 2 + sc y V / 2 := by
    calc dist y.toPlane x.toPlane ≤ dist y.toPlane z.toPlane + dist z.toPlane x.toPlane :=
          dist_triangle _ _ _
      _ < _ := by
        rw [dist_comm y.toPlane z.toPlane]
        have h1' : dist z.toPlane x.toPlane < sc x U / 2 := hz1
        have h2' : dist z.toPlane y.toPlane < sc y V / 2 := hz2
        linarith
  rcases le_total (sc y V) (sc x U) with h | h
  · exact Or.inr (h5 y (by linarith))
  · refine Or.inl (g5 x ?_)
    rw [dist_comm]
    linarith

theorem mu_cross_axis {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 = 0) {y : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hy : y ∈ V)
    (hy0 : y.toPlane.2 = 0) (hne : (mu x U ∩ mu y V).Nonempty) : x ∈ V ∨ y ∈ U := by
  obtain ⟨h0, h1, h2, -⟩ := sc_spec hU hx
  obtain ⟨g0, g1, g2, -⟩ := sc_spec hV hy
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hy0, ↓reduceIte] at hz1 hz2
  obtain ⟨a, rfl⟩ : ∃ a, x = axisPt a := ⟨_, eq_axisPt hx0⟩
  obtain ⟨b, rfl⟩ : ∃ b, y = axisPt b := ⟨_, eq_axisPt hy0⟩
  simp only [toPlane_axisPt] at h2 g2 hz1 hz2
  set ε := sc (axisPt a) U
  set η := sc (axisPt b) V
  have hza : |z.toPlane.1 - a| < ε / 4 := by
    rcases hz1 with rfl | hz
    · simpa [toPlane_axisPt] using (by positivity : (0 : ℝ) < ε / 4)
    · exact hz.1
  have hzb : |z.toPlane.1 - b| < η / 4 := by
    rcases hz2 with rfl | hz
    · simpa [toPlane_axisPt] using (by positivity : (0 : ℝ) < η / 4)
    · exact hz.1
  have hab : |b - a| < ε / 4 + η / 4 := by
    calc |b - a| ≤ |b - z.toPlane.1| + |z.toPlane.1 - a| := abs_sub_le _ _ _
      _ = |z.toPlane.1 - b| + |z.toPlane.1 - a| := by rw [abs_sub_comm b]
      _ < _ := by linarith
  rcases le_total η ε with h | h
  · refine Or.inr (h2 trivial ?_)
    by_cases hba : b = a
    · rw [hba]; exact Or.inl rfl
    · refine Or.inr ⟨?_, ?_⟩ <;> simp only [toPlane_axisPt]
      · linarith
      · have : 0 < |b - a| := abs_pos.mpr (sub_ne_zero.mpr hba)
        positivity
  · refine Or.inl (g2 trivial ?_)
    by_cases hba : a = b
    · rw [hba]; exact Or.inl rfl
    · refine Or.inr ⟨?_, ?_⟩ <;> simp only [toPlane_axisPt]
      · rw [abs_sub_comm]; linarith
      · have : 0 < |a - b| := abs_pos.mpr (sub_ne_zero.mpr hba)
        positivity

/-- **The butterfly space is monotonically normal.** -/
theorem monotonicallyNormal_butterfly : MonotonicallyNormalSpace Butterfly where
  operator := ⟨mu, fun _ _ hU hx ↦ mu_open hU hx, fun x U hU hx y V hV hy hne ↦ by
    by_cases hx0 : x.toPlane.2 = 0 <;> by_cases hy0 : y.toPlane.2 = 0
    · exact mu_cross_axis hU hx hx0 hV hy hy0 hne
    · exact Or.inr (mu_cross_axis_H hU hx hx0 hV hy hy0 hne)
    · rw [Set.inter_comm] at hne
      exact Or.inl (mu_cross_axis_H hV hy hy0 hU hx hx0 hne)
    · exact mu_cross_HH hU hx hx0 hV hy hy0 hne⟩

end TopologyByExample.SatV2

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ClosedRetracts
section _Consolidated_004

/-!
# Closed retracts and countably compact subsets

A retraction onto a subset is represented by a continuous self-map taking values
in that subset and fixing it pointwise. We also study compact generation
and the weak Hausdorff property. For both, tests by compact Hausdorff
domains in the universe of the target suffice even for maps from larger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Every retract is closed. -/
class ClosedRetracts (X : Type*) [TopologicalSpace X] : Prop where
  /-- A subset admitting a continuous retraction is closed. -/
  out : ∀ A : Set X, ∀ f : X → X, Continuous f → (∀ x, f x ∈ A) → EqOn f id A → IsClosed A

/-- Every countably compact subset is closed. -/
class StronglyKCSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countably compact subsets are closed. -/
  out : ∀ A : Set X, IsCountablyCompact A → IsClosed A

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem closedRetracts_map (e : X ≃ₜ Y) [ClosedRetracts X] : ClosedRetracts Y := by
  constructor
  intro A f hf ha he
  have hc : IsClosed (e ⁻¹' A) := by
    refine ClosedRetracts.out _ (e.symm ∘ f ∘ e)
      (e.symm.continuous.comp (hf.comp e.continuous)) (fun x ↦ ?_) ?_
    · simpa using ha (e x)
    · intro x hx
      exact e.symm_apply_eq.mpr (he hx)
  simpa using hc.preimage e.symm.continuous

/-- Closedness of retracts is invariant under homeomorphisms. -/
theorem Homeomorph.closedRetracts_iff (e : X ≃ₜ Y) : ClosedRetracts X ↔ ClosedRetracts Y :=
  ⟨fun _ ↦ closedRetracts_map e, fun _ ↦ closedRetracts_map e.symm⟩

/-- Every subspace of a strongly KC space is strongly KC. -/
theorem stronglyKC_of_embedding [StronglyKCSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    StronglyKCSpace X := by
  constructor
  intro A hA
  have hc := StronglyKCSpace.out _ (hA.image hf.continuous)
  simpa only [hf.injective.preimage_image] using hc.preimage hf.continuous

/-- Strong KC is invariant under homeomorphisms. -/
theorem Homeomorph.stronglyKCSpace_iff (e : X ≃ₜ Y) : StronglyKCSpace X ↔ StronglyKCSpace Y :=
  ⟨fun _ ↦ stronglyKC_of_embedding e.symm.isEmbedding,
    fun _ ↦ stronglyKC_of_embedding e.isEmbedding⟩

/-- Retracts of Hausdorff spaces are closed as equalizers. -/
theorem closedRetracts_of_t2 [T2Space X] : ClosedRetracts X := by
  constructor
  intro A f hf ha he
  have h : A = {x | f x = x} := by
    ext x
    exact ⟨fun hx ↦ he hx, fun hx ↦ (show f x = x from hx) ▸ ha x⟩
  rw [h]
  exact isClosed_eq hf continuous_id

/-- Singletons are retracts. -/
theorem t1_of_closedRetracts [ClosedRetracts X] : T1Space X :=
  ⟨fun x ↦ ClosedRetracts.out _ (fun _ ↦ x) continuous_const (fun _ ↦ rfl)
    (fun _ hx ↦ (mem_singleton_iff.mp hx).symm)⟩

/-- A compact KC space has closed retracts by compactness of continuous images. -/
theorem compact_kc_closedRetracts [CompactSpace X] [KCSpace X] : ClosedRetracts X := by
  constructor
  intro A f hf ha he
  have h : f '' univ = A := by
    exact subset_antisymm (image_subset_iff.mpr fun x _ ↦ ha x) fun x hx ↦
      ⟨x, mem_univ _, he hx⟩
  exact KCSpace.isClosed_of_isCompact _ (h ▸ isCompact_univ.image hf)

/-- In a sequential space with unique sequential limits, retracts are sequentially closed. -/
theorem sequential_us_closedRetracts [SequentialSpace X] [UniqueSequentialLimitsSpace X] :
    ClosedRetracts X := by
  constructor
  intro A f hf ha he
  apply IsSeqClosed.isClosed
  intro u x hu hx
  have heq : f ∘ u = u := funext fun n ↦ he (hu n)
  have ht := (hf.tendsto x).comp hx
  rw [heq] at ht
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ht hx ▸ ha x

/-- The diagonal is a retract of the square. -/
theorem t2_of_closedRetracts_square [ClosedRetracts (X × X)] : T2Space X := by
  refine t2_iff_isClosed_diagonal.mpr
    (ClosedRetracts.out _ (fun p ↦ (p.1, p.1)) (continuous_fst.prodMk continuous_fst)
      (fun _ ↦ rfl) ?_)
  exact fun _ h ↦ Prod.ext rfl h

/-- The one-point compactification of the rationals has non-Hausdorff square
with a nonclosed diagonal retract. -/
theorem OpcRationals.not_closedRetracts_square : ¬ClosedRetracts (OnePoint ℚ × OnePoint ℚ) := by
  intro _
  have : T2Space (OnePoint ℚ) := t2_of_closedRetracts_square
  exact Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint

/-- Projecting to the original space and choosing one sheet gives a nonclosed retract. -/
theorem WithOrigins.not_closedRetracts {p : X} {I : Type*} [Nontrivial I] [T1Space X]
    [(𝓝[≠] p).NeBot] : ¬ClosedRetracts (WithOrigins X p I) := by
  intro h
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  have hc : IsClosed (range (chart i : X → WithOrigins X p I)) := by
    refine h.out _ (chart i ∘ proj) ((continuous_chart i).comp continuous_proj)
      (fun _ ↦ mem_range_self _) ?_
    rintro _ ⟨x, rfl⟩
    rfl
  have hj := denseRange_chart i (origin j : WithOrigins X p I)
  rw [hc.closure_eq] at hj
  exact hij (origin_mem_range_chart_iff.mp hj).symm

/-- Compact sets are countably compact. -/
theorem kc_of_stronglyKC [StronglyKCSpace X] : KCSpace X :=
  ⟨fun _ hs ↦ StronglyKCSpace.out _ hs.isCountablyCompact⟩

/-- Hereditary Lindelöfness upgrades countable compactness to compactness. -/
theorem stronglyKC_of_kc_hereditarilyLindelof [KCSpace X] [HereditarilyLindelofSpace X] :
    StronglyKCSpace X :=
  ⟨fun _ hs ↦ KCSpace.isClosed_of_isCompact _ hs.isCompact⟩

/-- In an almost discrete T₁ space a countably compact set missing the special point is finite. -/
theorem stronglyKC_of_almostDiscrete_t1 [AlmostDiscreteSpace X] [T1Space X] :
    StronglyKCSpace X := by
  constructor
  intro A hA
  obtain ⟨p, -, h⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  by_cases hp : p ∈ A
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
    exact mem_of_superset ((h x (fun he ↦ hx (he.symm ▸ hp))).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  · suffices A.Finite from this.isClosed
    by_contra hi
    obtain ⟨x, hx, ha⟩ := hA.exists_accPt_of_infinite subset_rfl hi
    have hd : IsDiscrete A := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      intro y hy
      exact ⟨{y}, h y (fun he ↦ hp (he ▸ hy)), inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩
    exact ha.ne (isDiscrete_iff_nhdsNE.mp hd x hx)

/-- In a strongly KC one-point compactification, countable compactness of the
original space forces compactness. -/
theorem compact_of_stronglyKC_onePoint [CountablyCompactSpace X] [StronglyKCSpace (OnePoint X)] :
    CompactSpace X := by
  have hc := StronglyKCSpace.out _ (CountablyCompactSpace.isCountablyCompact_univ.image
    (OnePoint.continuous_coe (X := X)))
  exact ⟨(OnePoint.isClosed_image_coe.mp hc).2⟩

/-- Both factors of a nonempty strongly KC product are strongly KC. -/
theorem stronglyKC_factors [Nonempty X] [Nonempty Y] [StronglyKCSpace (X × Y)] :
    StronglyKCSpace X ∧ StronglyKCSpace Y :=
  ⟨stronglyKC_of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    stronglyKC_of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

private theorem no_closedRetracts_of_upward [PreirreducibleSpace X] {p q : X} (hpq : p ≠ q)
    (hu : ∀ s : Set X, IsOpen s → q ∈ s → IsOpen (insert p s)) : ¬ClosedRetracts X := by
  classical
  intro _
  have : T1Space X := t1_of_closedRetracts
  let f : X → X := fun x ↦ if x = p then q else x
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    rcases s.eq_empty_or_nonempty with rfl | hn
    · simp
    by_cases hq : q ∈ s
    · have he : f ⁻¹' s = insert p s := by
        ext x
        by_cases he : x = p <;> simp [f, he, hq]
      rw [he]
      exact hu s hs hq
    · have he : f ⁻¹' s = s \ {p} := by
        ext x
        by_cases he : x = p <;> simp [f, he, hq]
      rw [he]
      exact hs.sdiff isClosed_singleton
  have hc : IsClosed ({p}ᶜ : Set X) := by
    refine ClosedRetracts.out _ f hf (fun x ↦ ?_) ?_
    · by_cases he : x = p <;> simp [f, he, hpq.symm]
    · intro x hx
      exact ite_eq_right hx
  have ho : IsOpen ({p} : Set X) := isClosed_compl_iff.mp hc
  obtain ⟨x, -, hx, hx'⟩ := PreirreducibleSpace.isPreirreducible_univ _ _ ho
    isClosed_singleton.isOpen_compl ⟨p, trivial, rfl⟩ ⟨q, trivial, hpq.symm⟩
  exact hx' hx

/-- Moving one point onto another retracts a cocountable space onto a puncture. -/
theorem CocountableTopology.not_closedRetracts {α : Type*} [Uncountable α] :
    ¬ClosedRetracts (CocountableTopology α) := by
  have := uncountable (X := α)
  have : Nontrivial (CocountableTopology α) := not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_countable (α := CocountableTopology α) inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (CocountableTopology α)
  exact no_closedRetracts_of_upward (X := CocountableTopology α) (p := x) (q := y) hxy
    fun _ hs hy ↦ isOpen_iff.mpr fun _ ↦
      (isOpen_iff.mp hs ⟨_, hy⟩).mono (compl_subset_compl.mpr (subset_insert _ _))

/-- An ultrafilter topology admits a nonclosed retract. -/
theorem UltrafilterTopology.not_closedRetracts {F : Ultrafilter ℕ} :
    ¬ClosedRetracts (UltrafilterTopology F) := by
  have : PreirreducibleSpace (UltrafilterTopology F) := preirreducibleSpace
  refine no_closedRetracts_of_upward (p := (equivNat F).symm 0)
    (q := (equivNat F).symm 1) ((equivNat F).symm.injective.ne zero_ne_one) ?_
  intro s hs hy
  have hn : s.Nonempty := ⟨_, hy⟩
  exact isOpen_iff.mpr (Or.inl (mem_of_superset ((isOpen_iff.mp hs).resolve_right hn.ne_empty)
    (subset_insert _ _)))

/-- Absolute value retracts the compact complement topology onto a nonclosed ray. -/
theorem CompactComplement.not_closedRetracts : ¬ClosedRetracts CompactComplement := by
  intro _
  let f : CompactComplement → CompactComplement := fun x ↦ ofReal |toReal x|
  have hf : Continuous f := by
    rw [continuous_iff_isClosed]
    intro s hs
    rcases isClosed_iff.mp hs with rfl | hk
    · simp
    refine isClosed_iff.mpr (Or.inr ?_)
    let K := (ofReal ⁻¹' s) ∩ Ici (0 : ℝ)
    have hK : IsCompact K := hk.inter_right isClosed_Ici
    have he : ofReal ⁻¹' (f ⁻¹' s) = K ∪ (fun x ↦ -x) '' K := by
      ext x
      simp only [mem_preimage, f, toReal_ofReal, mem_union, K, mem_inter_iff, mem_Ici, mem_image]
      constructor
      · intro h
        rcases le_total 0 x with hx | hx
        · exact Or.inl ⟨by simpa [abs_of_nonneg hx] using h, hx⟩
        · exact Or.inr ⟨-x, ⟨by simpa [abs_of_nonpos hx] using h, neg_nonneg.mpr hx⟩, neg_neg _⟩
      · rintro (⟨h, hx⟩ | ⟨y, ⟨h, hy⟩, rfl⟩)
        · simpa [abs_of_nonneg hx] using h
        · simpa [abs_of_nonneg hy] using h
    rw [he]
    exact hK.union (hK.image continuous_neg)
  have hc : IsClosed (toReal ⁻¹' Ici (0 : ℝ)) := by
    refine ClosedRetracts.out _ f hf (fun x ↦ abs_nonneg _) ?_
    intro x hx
    simp only [f, id, abs_of_nonneg (show 0 ≤ toReal x from hx), ofReal_toReal]
  rcases isClosed_iff.mp hc with he | hk
  · have h : ofReal (-1) ∈ toReal ⁻¹' Ici (0 : ℝ) := he.symm ▸ mem_univ _
    norm_num at h
  · have hi : IsCompact (Ici (0 : ℝ)) := by simpa [preimage_preimage, Function.comp_def] using hk
    exact not_bddAbove_Ici (0 : ℝ) hi.bddAbove

/-- A power with at least two values and strongly KC topology has countable index set. -/
theorem countable_index_of_stronglyKC_power {ι : Type*} [Nontrivial X]
    [StronglyKCSpace (ι → X)] : Countable ι := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let S : Set (ι → X) := {f | (∀ i, f i ∈ ({a, b} : Set X)) ∧ {i | f i ≠ a}.Countable}
  have hc : IsCountablyCompact S := by
    refine isCountablyCompact_iff_seq_clusterPt.mpr fun u hu ↦ ?_
    let J := ⋃ n : ℕ, if u n ∈ S then {i | u n i ≠ a} else ∅
    have hj : J.Countable := countable_iUnion fun n ↦ by
      split
      · exact ‹u n ∈ S›.2
      · exact countable_empty
    let K (i : ι) : Set X := if i ∈ J then {a, b} else {a}
    have hk : IsCompact (univ.pi K) := isCompact_univ_pi fun i ↦ by
      unfold K
      split <;> exact Set.Finite.isCompact (by simp)
    have hs : ∀ᶠ n in atTop, u n ∈ univ.pi K := by
      filter_upwards [hu] with n hn
      intro i _
      by_cases hi : i ∈ J
      · simpa [K, hi] using hn.1 i
      · have h : u n i = a := by
          by_contra hne
          exact hi (mem_iUnion.mpr ⟨n, by simpa [hn] using hne⟩)
        simp [K, hi, h]
    obtain ⟨f, hf, h⟩ := hk.isCountablyCompact.seq_clusterPt u hs
    refine ⟨f, ⟨fun i ↦ ?_, hj.mono ?_⟩, h⟩
    · have hm := hf i (mem_univ _)
      by_cases hi : i ∈ J
      · simpa [K, hi] using hm
      · exact Or.inl (by simpa [K, hi] using hm)
    · intro i hi
      by_contra hn
      exact hi (by simpa [K, hn] using hf i (mem_univ _))
  let d : Finset ι → ι → X := fun t i ↦ if i ∈ t then b else a
  have ht : Tendsto d atTop (𝓝 fun _ ↦ b) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop {i}] with t ht
    simp [d, show i ∈ t from ht (Finset.mem_singleton_self i)]
  have hb := (StronglyKCSpace.out S hc).mem_of_tendsto ht (Eventually.of_forall fun t ↦ by
    refine ⟨fun i ↦ by by_cases h : i ∈ t <;> simp [d, h], t.countable_toSet.mono ?_⟩
    intro i hi
    by_contra hn
    exact hi (by simp [d, show i ∉ t from hn]))
  exact countable_univ_iff.mp (by simpa [hab.symm] using hb.2)

/-- The continuum cube contains a nonclosed countably compact subspace. -/
theorem ContinuumCube.not_stronglyKC : ¬StronglyKCSpace ContinuumCube := by
  intro h
  have hc : Countable unitInterval := countable_index_of_stronglyKC_power (X := unitInterval)
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_unitInterval ▸
    Cardinal.mk_le_aleph0_iff.mpr hc)

/-- The supercontinuum power of the naturals is not strongly KC. -/
theorem NaturalsSupercontinuumPower.not_stronglyKC :
    ¬StronglyKCSpace NaturalsSupercontinuumPower := by
  intro h
  have hc : Countable (Set unitInterval) := countable_index_of_stronglyKC_power (X := ℕ)
  have hu := NaturalsSupercontinuumPower.singletonEmbedding.injective.countable
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_unitInterval ▸
    Cardinal.mk_le_aleph0_iff.mpr hu)

private theorem not_stronglyKC_of_ordinal_embedding {f : OnePoint OmegaOne → X}
    (hf : IsEmbedding f) : ¬StronglyKCSpace X := by
  intro h
  have := stronglyKC_of_embedding hf
  exact OmegaOne.not_compactSpace compact_of_stronglyKC_onePoint

/-- The bottom row of the deleted plank is a copy of the closed ordinal interval. -/
theorem DeletedTychonoffPlank.not_stronglyKC : ¬StronglyKCSpace DeletedTychonoffPlank :=
  not_stronglyKC_of_ordinal_embedding
    ((show Function.LeftInverse (fun x : DeletedTychonoffPlank ↦ x.val.1)
      (fun a ↦ mkNat a 0) from fun _ ↦ rfl).isEmbedding
        (continuous_fst.comp continuous_subtypeVal) (continuous_mkNat 0))

/-- A plank in the Tychonoff corkscrew witnesses failure of strong KC. -/
theorem TychonoffCorkscrew.not_stronglyKC : ¬StronglyKCSpace TychonoffCorkscrew.Space :=
  fun _ ↦ DeletedTychonoffPlank.not_stronglyKC
    (stronglyKC_of_embedding (TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding)

/-- A plank in the deleted Tychonoff corkscrew witnesses failure of strong KC. -/
theorem DeletedTychonoffCorkscrew.not_stronglyKC :
    ¬StronglyKCSpace DeletedTychonoffCorkscrew.Space :=
  fun _ ↦ DeletedTychonoffPlank.not_stronglyKC
    (stronglyKC_of_embedding (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding)

/-- The first axis contains the entire closed ordinal interval. -/
theorem FiniteSupportOrdinalPower.not_stronglyKC :
    ¬StronglyKCSpace FiniteSupportOrdinalPower.Space :=
  not_stronglyKC_of_ordinal_embedding (FiniteSupportOrdinalPower.leftInverse_axis.isEmbedding
    (FiniteSupportOrdinalPower.continuous_ev 0) FiniteSupportOrdinalPower.continuous_axis)

/-- In the long circle a closed tail of the open long ray witnesses failure of strong KC. -/
theorem LongCircle.not_stronglyKC : ¬StronglyKCSpace (OnePoint OpenLongRay) := by
  intro h
  let a := OpenLongRay.r 0
  have hc := h.out _ ((OpenLongRay.isCountablyCompact_Ici a).image OnePoint.continuous_coe)
  exact not_bddAbove_Ici a (OnePoint.isClosed_image_coe.mp hc).2.bddAbove

namespace OmegaOnePlusOnePlusReverseOmega

/-- The copy of the countable ordinals is countably compact but misses its supremum. -/
theorem not_stronglyKC : ¬StronglyKCSpace OmegaOnePlusOnePlusReverseOmega := by
  intro h
  have hc : Continuous fun a : OmegaOne ↦ ofTop a := by
    apply continuous_iff_continuousAt.mpr
    intro a
    refine tendsto_order.mpr ⟨fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · rcases eq_ofTop_or_eq_ofNat x with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => simp at hx
        | coe b =>
          simp only [ofTop_lt_ofTop, WithTop.coe_lt_coe] at hx
          filter_upwards [Ioi_mem_nhds hx] with z hz using
            ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr hz)
      · simp at hx
    · rcases eq_ofTop_or_eq_ofNat x with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => exact Eventually.of_forall fun _ ↦ ofTop_lt_ofTop.mpr (WithTop.coe_lt_top _)
        | coe b =>
          simp only [ofTop_lt_ofTop, WithTop.coe_lt_coe] at hx
          filter_upwards [Iio_mem_nhds hx] with z hz using
            ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr hz)
      · exact Eventually.of_forall fun _ ↦ ofTop_lt_ofNat _ _
  have hs : IsClosed countableOrdinals := by
    simpa only [image_univ, countableOrdinals] using
      h.out _ (CountablyCompactSpace.isCountablyCompact_univ.image hc)
  exact top_notMem (hs.closure_eq ▸ top_mem_closure)

end OmegaOnePlusOnePlusReverseOmega

/-- Every countable subset is closed. -/
class CountableSetsClosed (X : Type*) [TopologicalSpace X] : Prop where
  /-- Closedness of countable subsets. -/
  out : ∀ A : Set X, A.Countable → IsClosed A

private theorem countableSetsClosed_map (e : X ≃ₜ Y) [CountableSetsClosed X] :
    CountableSetsClosed Y := by
  constructor
  intro A hA
  simpa using (CountableSetsClosed.out _ (hA.preimage e.injective)).preimage e.symm.continuous

/-- Closedness of countable sets is invariant under homeomorphisms. -/
theorem Homeomorph.countableSetsClosed_iff (e : X ≃ₜ Y) :
    CountableSetsClosed X ↔ CountableSetsClosed Y :=
  ⟨fun _ ↦ countableSetsClosed_map e, fun _ ↦ countableSetsClosed_map e.symm⟩

/-- Every countable subset of a T₁ P-space is closed. -/
theorem countableSetsClosed_of_t1_pSpace [PSpace X] [T1Space X] : CountableSetsClosed X :=
  ⟨fun _ h ↦ PSpace.isClosed_of_countable h⟩

/-- A countably infinite subset cannot have an accumulation point when all countable
sets are closed, since removing any one point leaves a closed set. -/
theorem CountableSetsClosed.finite [CountableSetsClosed X] {A : Set X} (hA : IsCountablyCompact A) :
    A.Finite := by
  by_contra hi
  obtain ⟨S, hs, hc, hin⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨x, _, hx⟩ := hA.exists_accPt_of_infinite hs hin
  have he := CountableSetsClosed.out (S \ {x}) (hc.mono sdiff_subset)
  have hn : (S \ {x})ᶜ ∈ 𝓝 x := he.isOpen_compl.mem_nhds (by simp)
  have hmem : Sᶜ ∈ 𝓝[≠] x := mem_of_superset
    (inter_mem (mem_nhdsWithin_of_mem_nhds hn) self_mem_nhdsWithin) (by grind)
  exact hx.ne (disjoint_iff.mp (disjoint_principal_right.mpr hmem))

/-- Closedness of countable sets implies strong KC. -/
theorem stronglyKC_of_countableSetsClosed [CountableSetsClosed X] : StronglyKCSpace X :=
  ⟨fun _ h ↦ CountableSetsClosed.out _ (CountableSetsClosed.finite h).countable⟩

/-- Every countable subset is closed in the cocountable topology. -/
theorem CocountableTopology.countableSetsClosed {α : Type*} :
    CountableSetsClosed (CocountableTopology α) :=
  ⟨fun _ h ↦ h.isClosed_cocountableTopology⟩

/-- Every countable subset of a Fortissimo space is closed. -/
theorem Fortissimo.countableSetsClosed {α : Type*} : CountableSetsClosed (Fortissimo α) :=
  ⟨fun _ h ↦ Fortissimo.isClosed_of_countable (h.preimage Fortissimo.some_injective)⟩

/-- Strong KC passes to a finer topology. -/
theorem stronglyKC_of_continuous_injective [StronglyKCSpace Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : StronglyKCSpace X := by
  constructor
  intro A hA
  simpa only [hi.preimage_image] using (StronglyKCSpace.out _ (hA.image hf)).preimage hf

private theorem stronglyKC_of_metrizable [TopologicalSpace.MetrizableSpace X] : StronglyKCSpace X :=
  ⟨fun _ h ↦ h.isSeqCompact.isCompact.isClosed⟩

/-- Submetrizable spaces are strongly KC. -/
theorem stronglyKC_of_submetrizable {X : Type*} [τ : TopologicalSpace X] [SubmetrizableSpace X] :
    StronglyKCSpace X := by
  obtain ⟨t, hle, hm⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  exact @stronglyKC_of_continuous_injective X X τ t (@stronglyKC_of_metrizable X t hm)
    id (continuous_id_of_le hle) Function.injective_id

/-- The first projection of a countably compact set in the deleted Dieudonné plank is
finite, so the set is countable. -/
theorem DeletedDieudonnePlank.stronglyKC : StronglyKCSpace DeletedDieudonnePlank := by
  constructor
  intro A hA
  have : Countable (OnePoint ℕ) := countable_onePoint_iff.mpr inferInstance
  have := Fortissimo.countableSetsClosed (α := OmegaOne)
  let f : DeletedDieudonnePlank → Fortissimo OmegaOne := fun z ↦ z.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hc := CountableSetsClosed.finite (hA.image hf)
  have ha : A.Countable := by
    have hp := hc.countable.prod (to_countable (univ : Set (OnePoint ℕ)))
    have hpre : (Subtype.val ⁻¹' ((f '' A) ×ˢ (univ : Set (OnePoint ℕ))) :
        Set DeletedDieudonnePlank).Countable :=
      hp.preimage Subtype.val_injective
    apply hpre.mono
    intro z hz
    exact ⟨mem_image_of_mem f hz, trivial⟩
  exact (ha.isLindelof.isCompact hA).isClosed

/-- The free ultrafilters in any countably compact subset form a finite set. -/
theorem StrongUltrafilter.stronglyKC : StronglyKCSpace StrongUltrafilter := by
  have := StrongUltrafilter.totallySeparatedSpace
  constructor
  intro A hA
  have hc : (A ∩ range free).Finite := by
    by_contra hi
    obtain ⟨x, _, hx⟩ := hA.exists_accPt_of_infinite inter_subset_left hi
    have ho : IsOpen (insert x (range nat)) := by
      cases x with
      | inl n =>
          intro F h
          rcases h with h | ⟨m, h⟩
          · exact absurd h.symm (nat_ne_free n F)
          · exact absurd h (nat_ne_free m F)
      | inr F => exact isOpen_insert_free_range_nat F
    have hn : (A ∩ range free)ᶜ ∈ 𝓝[≠] x := by
      refine mem_of_superset (inter_mem (mem_nhdsWithin_of_mem_nhds
        (ho.mem_nhds (mem_insert _ _))) self_mem_nhdsWithin) ?_
      rintro y ⟨he | ⟨n, rfl⟩, h⟩ ⟨_, F, hF⟩
      · exact h he
      · exact nat_ne_free n F hF.symm
    exact hx.ne (disjoint_iff.mp (disjoint_principal_right.mpr hn))
  have ha : A.Countable := by
    refine (hc.countable.union (countable_range nat)).mono ?_
    rintro (n | F) h
    · exact Or.inr ⟨n, rfl⟩
    · exact Or.inl ⟨h, F, rfl⟩
  exact (ha.isLindelof.isCompact hA).isClosed

/-- Hart's collapse makes a countably compact subset countable, and the trace on
the attached sequence is closed there. -/
theorem HartModifiedCocountable.stronglyKC : StronglyKCSpace HartModifiedCocountable := by
  constructor
  intro A hA
  have : Countable (OnePoint ℕ) := countable_onePoint_iff.mpr inferInstance
  have := CocountableTopology.countableSetsClosed (α := Option ℝ)
  have hc := CountableSetsClosed.finite (hA.image continuous_collapse)
  have ha := (countable_preimage_collapse hc.countable).mono (subset_preimage_image collapse A)
  have hk := isCountablyCompact_preimage_of_isProperMap hA isClosedEmbedding_right.isProperMap
  have hz : IsClosed (right ⁻¹' A) := ((to_countable _).isLindelof.isCompact hk).isClosed
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun _ ↦ ?_)
  simp only [compl_compl, preimage_compl]
  exact ⟨ha, hz.isOpen_compl⟩

/-- The countable complement extension contains the cocountable topology. -/
theorem CountableComplementExtension.countableSetsClosed :
    CountableSetsClosed CountableComplementExtension := by
  constructor
  intro A hA
  simpa only [toReal.injective.preimage_image] using
    isClosed_preimage_of_countable (hA.image toReal)

/-- The lower copy of the real line is a proper dense retract. -/
theorem EverywhereDoubledLine.not_closedRetracts : ¬ClosedRetracts EverywhereDoubledLine := by
  intro h
  have hc : IsClosed (range lower) := by
    refine h.out _ (lower ∘ coord) (continuous_lower.comp continuous_coord)
      (fun _ ↦ mem_range_self _) ?_
    rintro _ ⟨x, rfl⟩
    rfl
  have hm := dense_range_lower (pt 0 true)
  rw [hc.closure_eq] at hm
  obtain ⟨t, ht⟩ := hm
  exact Bool.false_ne_true (pt_injective.mp ht).2

/-- Identifying the two new points produces a nonclosed retract. -/
theorem ModifiedFort.not_closedRetracts {α : Type*} [Infinite α] :
    ¬ClosedRetracts (ModifiedFort α) := by
  intro h
  let f : ModifiedFort α → ModifiedFort α := Sum.elim some fun _ ↦ infty false
  have hf : Continuous f := by
    rw [continuous_def]
    intro U hU b hb
    exact hU false hb
  have hc : IsClosed ({infty true}ᶜ : Set (ModifiedFort α)) := by
    refine h.out _ f hf ?_ ?_
    · intro x
      cases x with
      | coe a => exact some_ne_infty a _
      | infty b => exact fun he ↦ Bool.false_ne_true (infty_inj.mp he)
    · rintro (a | b) hx
      · rfl
      · cases b
        · rfl
        · exact absurd rfl hx
  have ho := isClosed_compl_iff.mp hc
  have ht := isOpen_iff.mp ho true rfl
  rw [preimage_some_singleton_infty, compl_empty] at ht
  exact Set.infinite_univ ht

namespace TwoLimitLattice

/-- Folding the lattice onto the diagonal identifies the two limits. -/
theorem not_closedRetracts : ¬ClosedRetracts TwoLimitLattice := by
  intro _
  let f : TwoLimitLattice → TwoLimitLattice
    | pt m n => pt (max m n) (max m n)
    | lim _ => lim true
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    refine isOpen_iff.mpr fun i hi ↦ ?_
    obtain ⟨N, hN⟩ := isOpen_iff.mp hs true hi
    refine ⟨N, fun m n h ↦ hN (max m n) (max m n) (h.trans ?_)⟩
    cases i
    · exact le_max_left _ _
    · exact le_max_right _ _
  have hc := ClosedRetracts.out (range f) f hf (fun x ↦ mem_range_self x) (by
    rintro _ ⟨x, rfl⟩
    cases x <;> simp [f])
  have h := hc.mem_of_tendsto (tendsto_diag false) (Eventually.of_forall fun n ↦
    show pt n n ∈ range f from ⟨pt n n, by simp [f]⟩)
  obtain ⟨x, hx⟩ := h
  cases x <;> simp [f] at hx

end TwoLimitLattice

namespace OpcArensFort
open _root_.OnePoint ArensFort

/-- Sending the base point to infinity retracts onto its complement. -/
theorem not_closedRetracts : ¬ClosedRetracts (OnePoint ArensFort) := by
  classical
  intro _
  let p : OnePoint ArensFort := ↑basePoint
  let f : OnePoint ArensFort → OnePoint ArensFort := fun x ↦ if x = p then ∞ else x
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    have hfix : f ∞ = ∞ := by simp [f, p]
    have hfin (h : ∞ ∈ s) : ((↑) ⁻¹' (f ⁻¹' s) : Set ArensFort)ᶜ.Finite := by
      apply (finite_of_isCompact ((isOpen_def.mp hs).1 h)).subset
      exact compl_subset_compl.mpr fun x hx ↦ by
        change f ↑x ∈ s
        simp only [f]
        split <;> assumption
    refine isOpen_def.mpr ⟨fun h ↦ (hfin (by simpa [hfix] using h)).isCompact, ?_⟩
    refine isOpen_iff.mpr fun h ↦ mem_columnFilter.mp (columnFilter_le_cofinite
      (mem_cofinite.mpr (hfin ?_)))
    change f p ∈ s at h
    simpa [f] using h
  have hc := ClosedRetracts.out ({p}ᶜ) f hf (by
    intro x
    by_cases h : x = p
    · subst x; simp [f, p]
    · simp [f, h]) (by
    intro x hx
    exact ite_eq_right hx)
  have h := (hc.preimage (OnePoint.continuous_coe (X := ArensFort))).closure_subset_iff.mpr
    (show {basePoint}ᶜ ⊆ ((↑) ⁻¹' {p}ᶜ : Set ArensFort) by simp [p])
  exact h basePoint_mem_closure_compl rfl

end OpcArensFort

namespace CofiniteRightRayOmegaOnePlusOne

/-- The first ordinal can be folded onto its successor. -/
theorem not_closedRetracts : ¬ClosedRetracts CofiniteRightRayOmegaOnePlusOne := by
  have : PreirreducibleSpace CofiniteRightRayOmegaOnePlusOne := preirreducible
  refine no_closedRetracts_of_upward (p := point ⊥) (q := point (Order.succ ⊥))
    (WithTop.coe_injective.ne (Order.lt_succ _).ne) ?_
  intro s hs h
  obtain ⟨_, ⟨a, F, hF, rfl⟩, ha, hsub⟩ := isTopologicalBasis.exists_subset_of_mem_open h hs
  apply isClosed_compl_iff.mp
  apply Set.Finite.isClosed
  apply hF.subset
  intro x hx
  by_contra hxf
  apply hx
  by_cases he : x = point ⊥
  · exact Or.inl he
  right
  apply hsub
  refine ⟨mem_Ici.mpr ((mem_Ici.mp ha.1).trans ?_), hxf⟩
  change (↑(Order.succ (⊥ : OmegaOne)) : WithTop OmegaOne) ≤ x
  change WithTop OmegaOne at x
  cases x with
  | top => exact le_top
  | coe b =>
    exact WithTop.coe_le_coe.mpr (Order.succ_le_of_lt
      (lt_of_le_of_ne bot_le fun h ↦ he (congrArg point h.symm)))

end CofiniteRightRayOmegaOnePlusOne

namespace RealsCocountablePoint

/-- A retract omitting infinity is a singleton. Its real trace is always closed. -/
theorem closedRetracts : ClosedRetracts RealsCocountablePoint := by
  constructor
  intro A f hf ha he
  have hr : IsClosed (ofReal ⁻¹' A) := by
    apply IsSeqClosed.isClosed
    intro u x hu hx
    have ht := (hf.tendsto _).comp ((continuous_ofReal.tendsto x).comp hx)
    have hu' : f ∘ (ofReal ∘ u) = ofReal ∘ u := funext fun n ↦ he (hu n)
    rw [hu'] at ht
    rcases eq_infty_or_exists (f (ofReal x)) with h | ⟨y, h⟩
    · rw [h] at ht
      exact (not_tendsto_ofReal_infty u ht).elim
    rw [h] at ht
    obtain rfl := tendsto_nhds_unique hx
      (isOpenEmbedding_ofReal.isEmbedding.tendsto_nhds_iff.mpr ht)
    change ofReal x ∈ A
    exact h ▸ ha (ofReal x)
  apply isOpen_compl_iff.mp
  refine isOpen_iff.mpr ⟨hr.isOpen_compl, fun hi ↦ ?_⟩
  rw [preimage_compl, compl_compl]
  rcases eq_infty_or_exists (f infty) with h | ⟨x, h⟩
  · exact (hi (h ▸ ha infty)).elim
  refine (countable_singleton x).mono fun y hy ↦ ?_
  by_contra hne
  obtain ⟨U, V, hu, hv, hyu, hxv, hd⟩ := t2_separation (show y ≠ x from hne)
  obtain ⟨q, ⟨a, hau, ha'⟩, b, hbv, hb'⟩ := nonempty_inter_of_mem_nhds_infty
    (((isOpenEmbedding_ofReal.isOpenMap V hv).preimage hf).mem_nhds
      (show f infty ∈ ofReal '' V from ⟨_, hxv, h.symm⟩))
    ((isOpenEmbedding_ofReal.isOpenMap U hu).preimage hf)
    ⟨ofReal y, y, hyu, (he hy).symm⟩
  exact Set.disjoint_left.mp hd hau (ofReal_injective (hb'.trans ha'.symm) ▸ hbv)

end RealsCocountablePoint

namespace ModifiedTelophase
open scoped NNReal ENNReal

private theorem eq_emb_of_coord {q : ModifiedTelophase} {x : ℝ≥0}
    (h : coord q = x) : q = emb x := by
  rcases eq_top_or_eq_emb q with ⟨i, rfl⟩ | ⟨y, rfl⟩
  · simp at h
  · exact congrArg emb (ENNReal.coe_injective h)

/-- If a retract accumulates at an endpoint it contains a tail of the ray,
and so must contain the endpoint itself. -/
theorem closedRetracts : ClosedRetracts ModifiedTelophase := by
  have : PreconnectedSpace ModifiedTelophase := preconnectedSpace
  have : T1Space ModifiedTelophase := t1Space
  constructor
  intro A f hf ha he
  by_cases h : ∃ x, emb x ∈ A
  swap
  · apply Set.Finite.isClosed
    apply (finite_range top).subset
    intro q hq
    rcases eq_top_or_eq_emb q with ht | ⟨x, rfl⟩
    · exact ht.imp fun _ h' ↦ h'.symm
    · exact (h ⟨_, hq⟩).elim
  obtain ⟨x, hx⟩ := h
  apply isClosed_of_closure_subset
  intro q hq
  have hc : coord (f q) = coord q :=
    (isClosed_eq (continuous_coord.comp hf) continuous_coord).closure_subset_iff.mpr
      (show A ⊆ {q | (coord ∘ f) q = coord q} from fun _ hz ↦ congrArg coord (he hz)) hq
  rcases eq_top_or_eq_emb q with ⟨i, rfl⟩ | ⟨y, rfl⟩
  swap
  · exact eq_emb_of_coord (x := y) hc ▸ ha (emb y)
  obtain ⟨j, hj⟩ := exists_eq_top_of_coord_eq_top hc
  by_cases hij : i = j
  · subst j
    exact hj ▸ ha (top i)
  have htail : ∀ y : ℝ≥0, x ≤ y → emb y ∈ A := by
    intro y hy
    have hI := (isPreconnected_range (continuous_coord.comp hf)).Icc_subset
      (show (x : ℝ≥0∞) ∈ range (coord ∘ f) from ⟨emb x, congrArg coord (he hx)⟩)
      (show ⊤ ∈ range (coord ∘ f) from ⟨top i, hc⟩)
    obtain ⟨w, hw⟩ := hI (show (y : ℝ≥0∞) ∈ Icc _ _ from ⟨ENNReal.coe_le_coe.mpr hy, le_top⟩)
    exact eq_emb_of_coord hw ▸ ha w
  obtain ⟨a, ha'⟩ := exists_of_mem_nhds_top
    (((isOpen_S j).preimage hf).mem_nhds (show f (top i) ∈ S j from hj.symm ▸ top_mem_S j))
  obtain ⟨b, hb⟩ := exists_nat_gt (max x a)
  let n := 2 * b + j.toNat
  have hn : n % 2 = j.toNat := by cases j <;> simp [n, Nat.add_mod]
  have hbn : (b : ℝ≥0) ≤ n := Nat.cast_le.mpr (by unfold n; omega)
  have hs := ha' n ((le_max_right _ _).trans_lt hb |>.trans_le hbn) (by
    intro m hm heq
    have he' : n = m := Nat.cast_injective heq
    subst m
    cases i <;> cases j <;> simp_all)
  change f (emb n) ∈ S j at hs
  rw [he (htail n (((le_max_left _ _).trans hb.le).trans hbn)), id] at hs
  exact ((emb_mem_S_iff _ _).mp hs n hn rfl).elim

end ModifiedTelophase

universe w

open _root_.OnePoint in
private theorem avoids_fiber {Z : Type w} [TopologicalSpace Z] {s : Set Z}
    (hs : ∀ (K : Type w) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
      ∀ (g : K → Z), Continuous g → IsClosed (g ⁻¹' s))
    {f : X → Z} (hf : Continuous f) {p : X} (hp : f p ∉ s) (a : s) :
    p ∉ closure (f ⁻¹' {a.val}) := by
  classical
  intro hc
  let D := ULift.{w} ℕ
  let g : OnePoint D → Z := fun x ↦ if x = ∞ then f p else a.val
  have hg : Continuous g := by
    rw [continuous_def]
    intro U hu
    by_cases h : f p ∈ U
    · obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hc _ (hu.preimage hf) h
      have ha : a.val ∈ U := (show f x = a.val from hx') ▸ (show f x ∈ U from hx)
      have he : g ⁻¹' U = univ := eq_univ_of_forall fun x ↦ by
        change g x ∈ U
        simp only [g]
        split <;> assumption
      rw [he]
      exact isOpen_univ
    · exact isOpen_def.mpr ⟨fun h' ↦ (h (by simpa [g] using h')).elim,
        isOpen_discrete _⟩
  have ho := (hs _ g hg).isOpen_compl
  have hfin := (isOpen_def.mp ho).1 (by simp [g, hp])
  have he : ((↑) ⁻¹' (g ⁻¹' s)ᶜ : Set D)ᶜ = univ := eq_univ_of_forall fun x ↦ by
    simp [g, a.property]
  rw [he] at hfin
  exact Set.infinite_univ (isCompact_iff_finite.mp hfin)

/-- Tests in the universe of the target suffice even for larger compact Hausdorff domains.
For a putative bad limit, choose closed neighbourhoods avoiding each fibre and use the
ultrafilters on finite sets of indices to compress the witness. -/
theorem isClosed_preimage_of_compact_tests {Z : Type w} [TopologicalSpace Z] {s : Set Z}
    (hs : ∀ (K : Type w) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
      ∀ (g : K → Z), Continuous g → IsClosed (g ⁻¹' s))
    [CompactSpace X] [T2Space X] {f : X → Z} (hf : Continuous f) : IsClosed (f ⁻¹' s) := by
  classical
  apply isClosed_of_closure_subset
  intro p hp
  by_contra he
  choose V hv hc hsub using fun a : s ↦ exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds (avoids_fiber hs hf he a))
  have hex (F : Finset s) : ∃ x, f x ∈ s ∧ ∀ a ∈ F, x ∈ V a := by
    obtain ⟨x, hx, h⟩ := mem_closure_iff_nhds.mp hp _
      ((biInter_finset_mem F).mpr fun a _ ↦ hv a)
    exact ⟨x, h, mem_iInter₂.mp hx⟩
  choose x hx hx' using hex
  let u : Ultrafilter (Finset s) := Ultrafilter.of atTop
  let q := Ultrafilter.extend x u
  have ht : Tendsto x u (𝓝 q) := ultrafilter_extend_eq_iff.mp rfl
  have hq : f q ∈ s := by
    have hcl := hs _ (f ∘ Ultrafilter.extend x) (hf.comp (continuous_ultrafilter_extend x))
    apply hcl.mem_of_tendsto (Ultrafilter.tendsto_pure_self u)
    exact Eventually.of_forall fun i ↦ by simp [ultrafilter_extend_pure, hx]
  let a : s := ⟨f q, hq⟩
  have hmem : q ∈ V a := by
    apply (hc a).mem_of_tendsto ht
    apply (Ultrafilter.of_le (atTop : Filter (Finset s)))
    exact (eventually_ge_atTop {a}).mono fun i hi ↦ hx' i a (hi (Finset.mem_singleton_self _))
  exact hsub a hmem (subset_closure rfl)

private theorem compactlyGenerated_map (e : X ≃ₜ Y) [CompactlyGeneratedSpace X] :
    CompactlyGeneratedSpace Y := by
  refine compactlyGeneratedSpace_of_isClosed fun s hs ↦ ?_
  have hc : IsClosed (e ⁻¹' s) := CompactlyGeneratedSpace.isClosed'
    fun _ _ _ _ _ hg ↦ isClosed_preimage_of_compact_tests hs (e.continuous.comp hg)
  simpa [preimage_preimage] using hc.preimage e.symm.continuous

/-- Compact generation by maps from compact Hausdorff spaces is invariant. -/
theorem Homeomorph.compactlyGenerated_iff (e : X ≃ₜ Y) :
    CompactlyGeneratedSpace X ↔ CompactlyGeneratedSpace Y :=
  ⟨fun _ ↦ compactlyGenerated_map e, fun _ ↦ compactlyGenerated_map e.symm⟩

/-- Sequential spaces are generated by maps from compact Hausdorff spaces. -/
theorem compactlyGenerated_of_sequential [SequentialSpace X] : CompactlyGeneratedSpace X :=
  inferInstance

/-- Locally compact Hausdorff spaces are compactly generated. -/
theorem compactlyGenerated_of_weaklyLocallyCompact_t2 [WeaklyLocallyCompactSpace X] [T2Space X] :
    CompactlyGeneratedSpace X := inferInstance

namespace CofiniteRightRayOmegaOnePlusOne

local notation "R" => CofiniteRightRayOmegaOnePlusOne

private theorem open_ray (a : OmegaOne) : IsOpen (Ici (point a)) :=
  isTopologicalBasis.isOpen ⟨a, ∅, finite_empty, by simp⟩

/-- The endpoint has open preimage under each map from a compact Hausdorff space. -/
theorem isOpen_preimage_endpoint [CompactSpace X] [T2Space X] {f : X → R} (hf : Continuous f) :
    IsOpen (f ⁻¹' {⊤}) := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  change f p = ⊤ at hp
  by_contra h
  let N := {s : Set X // s ∈ 𝓝 p ∧ IsClosed s}
  have hchoose (s : N) : ∃ x ∈ s.val, ∃ a, f x = point a := by
    by_contra! he
    apply h
    refine mem_of_superset s.property.1 fun x hx ↦ ?_
    change f x = ⊤
    generalize hw : f x = y
    cases y with
    | none => rfl
    | some a => exact (he x hx a hw).elim
  choose x hx a ha using hchoose
  have hnext (s : N) : ∃ t : N, t.val ⊆ s.val ∧
      t.val ⊆ f ⁻¹' Ici (point (Order.succ (a s))) := by
    obtain ⟨t, ht, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem s.property.1 (((open_ray (Order.succ (a s))).preimage hf).mem_nhds
        (show f p ∈ Ici (point (Order.succ (a s))) by rw [hp]; exact mem_Ici.mpr le_top)))
    exact ⟨⟨t, ht, hc⟩, hs.trans inter_subset_left, hs.trans inter_subset_right⟩
  choose next hn hl using hnext
  let S : ℕ → N := Nat.rec ⟨univ, univ_mem, isClosed_univ⟩ fun _ t ↦ next t
  have hanti : Antitone (fun n ↦ (S n).val) :=
    antitone_nat_of_succ_le fun n ↦ hn (S n)
  obtain ⟨q, -, hq⟩ := isCompact_univ.exists_clusterPt
    (f := map (fun n ↦ x (S n)) atTop) (by simp)
  have hlt (n : ℕ) : point (a (S n)) < f q := by
    have hm : (S (n + 1)).val ∈ map (fun n ↦ x (S n)) atTop :=
      mem_map.mpr (mem_of_superset (Ici_mem_atTop (n + 1)) fun m hm ↦ hanti hm (hx _))
    have hq' := hq.mem_closure_of_mem _ hm
    rw [(S (n + 1)).property.2.closure_eq] at hq'
    exact lt_of_lt_of_le (WithTop.coe_lt_coe.mpr (Order.lt_succ _)) (hl (S n) hq')
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range (fun n ↦ a (S n)))
  have hex : ∃ c, point c ≤ f q ∧ ∀ n, a (S n) < c := by
    generalize hw : f q = y at *
    cases y with
    | none => exact ⟨Order.succ b, le_top, fun n ↦
        (hb (mem_range_self n)).trans_lt (Order.lt_succ _)⟩
    | some c => exact ⟨c, le_rfl, fun n ↦ WithTop.coe_lt_coe.mp (hlt n)⟩
  obtain ⟨c, hc, hc'⟩ := hex
  obtain ⟨n, hn'⟩ := (frequently_map.mp (hq.frequently
    (((open_ray c).preimage hf).mem_nhds hc))).exists
  change point c ≤ f (x (S n)) at hn'
  rw [ha] at hn'
  exact (hc' n).not_ge (WithTop.coe_le_coe.mp hn')

/-- Compact Hausdorff test maps fail to detect that the endpoint is not isolated. -/
theorem not_compactlyGenerated : ¬CompactlyGeneratedSpace R := by
  intro _
  have ho : IsOpen ({⊤} : Set R) :=
    CompactlyGeneratedSpace.isOpen' fun _ _ _ _ _ hf ↦ isOpen_preimage_endpoint hf
  obtain ⟨b, hb⟩ := contains_tail ho (singleton_nonempty _)
  exact WithTop.coe_ne_top (hb b le_rfl)

end CofiniteRightRayOmegaOnePlusOne

/-- Images of compact Hausdorff spaces under continuous maps are closed. -/
class WeakHausdorffSpace (Z : Type w) [TopologicalSpace Z] : Prop where
  /-- Test maps may have any compact Hausdorff domain in the universe of the space. -/
  out : ∀ (K : Type w) [TopologicalSpace K], [CompactSpace K] → [T2Space K] →
    ∀ (g : K → Z), Continuous g → IsClosed (range g)

/-- To handle a larger domain, extend a choice of lifts of all values using ultrafilters. -/
theorem WeakHausdorffSpace.isClosed_range [WeakHausdorffSpace X] [CompactSpace Y] [T2Space Y]
    {f : Y → X} (hf : Continuous f) : IsClosed (range f) := by
  choose g hg using fun x : range f ↦ x.property
  have he : range f = range (f ∘ Ultrafilter.extend g) := by
    refine subset_antisymm (fun x hx ↦ ⟨pure ⟨x, hx⟩, ?_⟩) (range_comp_subset_range _ _)
    exact (congrArg f (ultrafilter_extend_pure g _)).trans (hg _)
  rw [he]
  exact WeakHausdorffSpace.out _ _ (hf.comp (continuous_ultrafilter_extend g))

/-- Images of closed subsets of compact Hausdorff spaces are closed. -/
theorem WeakHausdorffSpace.isClosedMap [WeakHausdorffSpace X] [CompactSpace Y] [T2Space Y]
    {f : Y → X} (hf : Continuous f) : IsClosedMap f := by
  intro s hs
  have : CompactSpace s := isCompact_iff_compactSpace.mp hs.isCompact
  have he : f '' s = range (fun x : s ↦ f x) := by
    ext x
    exact ⟨fun ⟨y, hy, he⟩ ↦ ⟨⟨y, hy⟩, he⟩, fun ⟨y, he⟩ ↦ ⟨_, y.property, he⟩⟩
  rw [he]
  exact WeakHausdorffSpace.isClosed_range (hf.comp continuous_subtypeVal)

private theorem weakHausdorff_map (e : X ≃ₜ Y) [WeakHausdorffSpace X] :
    WeakHausdorffSpace Y := by
  constructor
  intro K _ _ _ g hg
  have h := WeakHausdorffSpace.isClosed_range (e.symm.continuous.comp hg)
  have he : range g = e.symm ⁻¹' range (e.symm ∘ g) := by
    ext x
    simp only [mem_range, mem_preimage, Function.comp_apply, e.symm.injective.eq_iff]
  rw [he]
  exact h.preimage e.symm.continuous

/-- The weak Hausdorff property is invariant under homeomorphism. -/
theorem Homeomorph.weakHausdorff_iff (e : X ≃ₜ Y) :
    WeakHausdorffSpace X ↔ WeakHausdorffSpace Y :=
  ⟨fun _ ↦ weakHausdorff_map e, fun _ ↦ weakHausdorff_map e.symm⟩

/-- A KC space is weak Hausdorff. -/
theorem weakHausdorff_of_kc [KCSpace X] : WeakHausdorffSpace X :=
  ⟨fun _ _ _ _ _ hf ↦ KCSpace.isClosed_of_isCompact _ (isCompact_range hf)⟩

/-- A weak Hausdorff space is T₁. -/
theorem t1_of_weakHausdorff [WeakHausdorffSpace X] : T1Space X := by
  constructor
  intro x
  simpa using WeakHausdorffSpace.isClosed_range (continuous_const (X := Unit) (y := x))

/-- A product of weak Hausdorff spaces is weak Hausdorff. -/
theorem weakHausdorff_prod [WeakHausdorffSpace X] [WeakHausdorffSpace Y] :
    WeakHausdorffSpace (X × Y) := by
  have : T1Space Y := t1_of_weakHausdorff
  constructor
  intro K _ _ _ f hf
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ h
  let u := Prod.fst ∘ f
  let v := Prod.snd ∘ f
  have : T1Space X := t1_of_weakHausdorff
  have hc : IsClosed (u ⁻¹' {x}) := isClosed_singleton.preimage hf.fst
  have hd : IsClosed (v ⁻¹' {y}) := isClosed_singleton.preimage hf.snd
  obtain ⟨U, V, hu, hv, hU, hV, hdj⟩ := normal_separation hc hd
    (Set.disjoint_left.mpr fun k hx hy ↦ h ⟨k, Prod.ext hx hy⟩)
  have ho := (WeakHausdorffSpace.isClosedMap hf.fst _ hu.isClosed_compl).isOpen_compl
  have ho' := (WeakHausdorffSpace.isClosedMap hf.snd _ hv.isClosed_compl).isOpen_compl
  have hx : x ∉ u '' Uᶜ := fun ⟨_, hk, he⟩ ↦ hk (hU he)
  have hy : y ∉ v '' Vᶜ := fun ⟨_, hk, he⟩ ↦ hk (hV he)
  refine mem_of_superset ((ho.prod ho').mem_nhds
    (show (x, y) ∈ (u '' Uᶜ)ᶜ ×ˢ (v '' Vᶜ)ᶜ from ⟨hx, hy⟩)) ?_
  rintro _ ⟨ha, hb⟩ ⟨k, rfl⟩
  exact Set.disjoint_left.mp hdj (show k ∈ U from by_contra fun h' ↦ ha ⟨k, h', rfl⟩)
    (by_contra fun h' ↦ hb ⟨k, h', rfl⟩)

namespace RealsCocountablePoint

/-- The image of a nondegenerate compact interval is not closed. -/
theorem not_weakHausdorff : ¬WeakHausdorffSpace RealsCocountablePoint := by
  intro _
  have hc := WeakHausdorffSpace.isClosedMap
    (continuous_ofReal.comp (continuous_subtypeVal (p := (· ∈ Icc (0 : ℝ) 1))))
    _ isClosed_univ
  have hi : infty ∉ (ofReal ∘ Subtype.val) '' (univ : Set (Icc (0 : ℝ) 1)) :=
    fun ⟨x, _, h⟩ ↦ ofReal_ne_infty x h
  obtain ⟨_, ⟨x, hx, rfl⟩, hn⟩ := nonempty_inter_of_mem_nhds_infty
    (hc.isOpen_compl.mem_nhds hi) (isOpenEmbedding_ofReal.isOpenMap (Ioo 0 1) isOpen_Ioo)
    ((nonempty_Ioo.mpr zero_lt_one).image _)
  exact hn ⟨⟨x, Ioo_subset_Icc_self hx⟩, trivial, rfl⟩

end RealsCocountablePoint

namespace OpcArensFort
open _root_.OnePoint ArensFort

/-- The punctured space is the image of the one-point compactification of a discrete space. -/
theorem not_weakHausdorff : ¬WeakHausdorffSpace (OnePoint ArensFort) := by
  intro _
  let D := ({basePoint}ᶜ : Set ArensFort)
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp isDiscrete_compl_basePoint
  let f : OnePoint D → OnePoint ArensFort := OnePoint.map Subtype.val
  have hf : Continuous f := by
    rw [continuous_def]
    intro s hs
    refine isOpen_def.mpr ⟨fun h ↦ ?_, isOpen_discrete _⟩
    have hfin := finite_of_isCompact ((isOpen_def.mp hs).1 h)
    exact (hfin.preimage (Subtype.val_injective.injOn)).isCompact
  have hc := (WeakHausdorffSpace.isClosed_range hf).preimage
    (OnePoint.continuous_coe (X := ArensFort))
  have hsub : D ⊆ (↑) ⁻¹' range f := fun x hx ↦ ⟨↑(⟨x, hx⟩ : D), rfl⟩
  obtain ⟨z, hz⟩ := hc.closure_subset_iff.mpr hsub basePoint_mem_closure_compl
  induction z using OnePoint.rec with
  | infty => exact coe_ne_infty basePoint hz.symm
  | coe x => exact x.property (coe_injective hz)

end OpcArensFort

/-- Compact generation and the weak Hausdorff axiom together are invariant. -/
theorem Homeomorph.cgwh_iff (e : X ≃ₜ Y) :
    (CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) ↔
      (CompactlyGeneratedSpace Y ∧ WeakHausdorffSpace Y) :=
  and_congr (Homeomorph.compactlyGenerated_iff e) (Homeomorph.weakHausdorff_iff e)

/-- Combining compact generation with the weak Hausdorff property. -/
theorem cgwh_of_compactlyGenerated_weakHausdorff [CompactlyGeneratedSpace X]
    [WeakHausdorffSpace X] : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X :=
  ⟨inferInstance, inferInstance⟩

/-- A CGWH space is compactly generated. -/
theorem compactlyGenerated_of_cgwh (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) :
    CompactlyGeneratedSpace X := h.1

/-- A CGWH space is weak Hausdorff. -/
theorem weakHausdorff_of_cgwh (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) :
    WeakHausdorffSpace X := h.2

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CoverMore
section _Consolidated_005

/-!
# Subspaces and cardinal estimates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Cardinal Topology Function

namespace TopologyByExample.CoverMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


/-- Every subset admits the same countable subcover argument. -/
theorem cocountable (A : Type*) : HereditarilyLindelofSpace (CocountableTopology A) := by
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨∅, countable_empty, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have h := CocountableTopology.isOpen_iff.mp (ho i) ⟨x, hi⟩
  obtain ⟨t, ht, ht'⟩ := (h.mono (sdiff_subset_compl s (U i))).isLindelof.elim_countable_subcover
    U ho (sdiff_subset.trans hc)
  refine ⟨insert i t, ht.insert _, fun y hy ↦ ?_⟩
  by_cases hi' : y ∈ U i
  · exact mem_biUnion (mem_insert _ _) hi'
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (ht' ⟨hy, hi'⟩)
  exact mem_biUnion (mem_insert_of_mem _ hj) hj'

/-- A finite union of copies of the cocountable space. -/
theorem doubled :
    HereditarilyLindelofSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have := cocountable ℝ
  refine ⟨fun s _ ↦ ?_⟩
  let f (b : WithTopology Bool ⊤) (x : CocountableTopology ℝ) := (x,b)
  have h (b) : IsLindelof (f b '' (f b ⁻¹' s)) :=
    (HereditarilyLindelofSpace.isLindelof _).image (continuous_id.prodMk continuous_const)
  let b := WithTopology.toTopology (⊤ : TopologicalSpace Bool)
  have he : s = f (b true) '' (f (b true) ⁻¹' s) ∪ f (b false) '' (f (b false) ⁻¹' s) := by
    refine subset_antisymm ?_ (union_subset (image_preimage_subset ..) (image_preimage_subset ..))
    rintro ⟨x,⟨_|_⟩⟩ hx
    · exact .inr ⟨x,hx,rfl⟩
    exact .inl ⟨x,hx,rfl⟩
  rw [he]
  exact (h _).union (h _)

/-- All products of copies of the discrete naturals are realcompact. -/
theorem naturals (A : Type*) : RealcompactSpace (A → ℕ) := by
  have : RealcompactSpace ℕ := realcompactSpace_of_lindelofSpace
  infer_instance

open OpenLongRay in
/-- The closed final segment would be compact. -/
theorem openRay : ¬RealcompactSpace OpenLongRay := by
  intro h
  have : CountablyCompactSpace (Ici (r 0)) :=
    isCountablyCompact_iff_countablyCompactSpace.mp (isCountablyCompact_Ici _)
  have : PseudocompactSpace (Ici (r 0)) := PseudocompactSpace.of_countablyCompactSpace
  have : RealcompactSpace (Ici (r 0)) := IsClosed.realcompactSpace isClosed_Ici
  exact not_compactSpace_of_noMaxOrder (X := Ici (r 0)) RealcompactSpace.compactSpace

private theorem large {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} (hf : IsClosedEmbedding f) [DiscreteTopology A] (ha : #A = 𝔠) :
    ∃ s : Set B, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨f '' univ, hf.isClosedMap _ isClosed_univ,
    (show IsDiscrete (univ : Set A) from ⟨inferInstance⟩).image hf.isInducing, ?_⟩
  rw [mk_image_eq hf.injective, mk_univ, ha]

private theorem cardDisc : #(WithDiscreteTopology ℝ) = 𝔠 :=
  (Cardinal.mk_congr (WithTopology.equiv _ _)).trans mk_real

/-- The ordinary points form a closed discrete subspace. -/
theorem particular :
    ∃ s : Set (ClosedExtension (WithDiscreteTopology ℝ)), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  large ClosedExtension.isClosedEmbedding_some cardDisc

open WithOrigins in
/-- The origins alone suffice. -/
theorem origins :
    ∃ s : Set (LineWithOrigins (Set ℝ)), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨hc,hd⟩ := LineWithOrigins.isClosed_range_origin_and_not_accPt (I := Set ℝ)
  refine ⟨range origin, hc, (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hd).2, ?_⟩
  rw [mk_range_eq _ origin_injective, mk_set, mk_real]
  exact (cantor _).le

/-- The closed slice at zero. -/
theorem rationals :
    ∃ s : Set (ℚ × WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  apply large (f := fun t : WithDiscreteTopology ℝ ↦ ((0 : ℚ),t)) _ cardDisc
  refine ⟨IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd
    IsEmbedding.id, ?_⟩
  convert isClosed_eq (continuous_fst (Y := WithDiscreteTopology ℝ))
    (continuous_const (y := (0 : ℚ))) using 1
  ext x
  simp [Prod.ext_iff, eq_comm]

/-- The constant sequences form a closed copy of the alphabet. -/
theorem baire :
    ∃ s : Set (ℕ → WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  apply large (f := fun t : WithDiscreteTopology ℝ ↦ fun _ : ℕ ↦ t) _ cardDisc
  refine ⟨IsEmbedding.of_comp (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0)
    IsEmbedding.id, ?_⟩
  convert isClosed_eq (continuous_id (X := ℕ → WithDiscreteTopology ℝ))
    (continuous_pi fun _ ↦ continuous_apply 0) using 1
  ext f
  exact ⟨by rintro ⟨x,rfl⟩; rfl, fun h ↦ ⟨f 0, Eq.symm h⟩⟩

/-- Extend the distance codes by zero in the additional coordinates. -/
theorem power :
    ∃ s : Set NaturalsSupercontinuumPower, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨f,hf⟩ := NaturalsSupercontinuumPower.exists_isClosedEmbedding
  obtain ⟨s,hc,hd,hm⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  refine ⟨f '' s,hf.isClosedMap _ hc,hd.image hf.isInducing,?_⟩
  rwa [mk_image_eq hf.injective]

open MichaelLine in
/-- A Cantor set of irrationals is closed and discrete in the refinement. -/
theorem michael : ∃ s : Set MichaelLine, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let I := {x : ℝ | Irrational x}
  have : PolishSpace I := IsGδ.setOfPred_irrational.polishSpace
  have hI : #I = 𝔠 := by
    have h : #(range ((↑) : ℚ → ℝ)) < #ℝ := by
      rw [mk_real]
      exact (le_aleph0_iff_set_countable.2 (countable_range _)).trans_lt aleph0_lt_continuum
    rw [← mk_real, ← mk_compl_of_infinite _ h]
    rfl
  have : Uncountable I := by
    rw [← aleph0_lt_mk_iff, hI]
    exact aleph0_lt_continuum
  obtain ⟨f,_,hf,hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := I) not_countable_univ
  let g := toReal.symm ∘ Subtype.val ∘ f
  refine ⟨range g, ?_, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, ?_⟩
  · have he : range g = toReal ⁻¹' range (Subtype.val ∘ f) := by
      ext x
      simp [g, Equiv.symm_apply_eq]
    rw [he]
    exact (isCompact_range (continuous_subtypeVal.comp hf)).isClosed.preimage continuous_toReal
  · rintro _ ⟨t,rfl⟩
    exact ⟨{g t}, MichaelLine.isOpen_singleton (by
      rw [show toReal (g t) = (f t).val from toReal.apply_symm_apply _]
      exact (f t).property),
      inter_eq_self_of_subset_left (singleton_subset_iff.mpr (mem_range_self _))⟩
  rw [mk_range_eq g (toReal.symm.injective.comp (Subtype.val_injective.comp hi))]
  simp [two_power_aleph0]

open Solomon SolomonSystem.Space in
/-- A middle point is determined by a level and a real sequence. -/
theorem solomon : #SolomonScattered = 𝔠 := by
  have hI : #SolomonInterval = 𝔠 := mk_Ioo_real zero_lt_one
  apply le_antisymm _ (hI.symm.le.trans (mk_le_of_injective (f := isolated)
    (by intro a b h; cases h; rfl)))
  have hs (a : Solomon.Middle) : ∃ u : ℕ → ℝ, range u = a.2.val := by
    obtain ⟨u,_,_,_,hu⟩ := family_leftSequence a.2.property
    exact ⟨u,hu⟩
  choose u hu using hs
  let f : SolomonScattered → Option (SolomonInterval ⊕ (SolomonInterval × (ℕ → ℝ)))
    | .isolated x => some (.inl x)
    | .middle a => some (.inr (a.1,u a))
    | .apex => none
  have hf : Injective f := by
    intro x y h
    cases x <;> cases y <;> simp only [f, Option.some.injEq, Sum.inl.injEq, Sum.inr.injEq,
      Prod.mk.injEq, isolated.injEq, middle.injEq, reduceCtorEq] at h ⊢
    · exact h
    · rename_i a b
      rcases a with ⟨r,s⟩
      rcases b with ⟨q,t⟩
      obtain ⟨he,hu'⟩ := h
      change r = q at he
      subst q
      have hst : s.val = t.val :=
        (hu ⟨r,s⟩).symm.trans ((congrArg range hu').trans (hu ⟨r,t⟩))
      rw [Subtype.ext hst]
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_option, mk_sum, mk_prod, mk_arrow, mk_nat, mk_real, hI]
  simp only [lift_uzero, continuum_power_aleph0, mul_eq_self aleph0_le_continuum,
    add_eq_self aleph0_le_continuum, Cardinal.add_eq_left aleph0_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum), le_refl]

end TopologyByExample.CoverMore

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DominatingScale
section _Consolidated_006

/-!
# Dominating scales without a regularity assumption

At each stage below d, the earlier functions miss a domination target.
Choose an increasing function above that target and the corresponding member
of a fixed dominating family. The resulting family dominates Baire space,
and no later member is eventually below an earlier member. Its coded space
with finite supports is d-concentrated on those supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.CardinalCharacteristics

/-- The initial ordinal of the dominating number indexes the recursion. -/
abbrev DominatingIndex := dominatingNumber.ord.ToType

/-- The index has exactly d elements. -/
theorem cardinal_dominatingIndex : #DominatingIndex = dominatingNumber := mk_ord_toType _

/-- Every proper initial segment of the index is smaller than d. -/
theorem cardinal_initial_dominatingIndex (a : DominatingIndex) : #(Iio a) < dominatingNumber := by
  have he : Cardinal.ord #DominatingIndex = typeLT DominatingIndex := by
    rw [cardinal_dominatingIndex, Ordinal.type_toType]
  simpa only [cardinal_dominatingIndex] using Cardinal.mk_Iio_lt a he

/-- The dominating number is uncountable. -/
theorem aleph0_lt_dominatingNumber : ℵ₀ < dominatingNumber :=
  aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber

/-- Adding the endpoint still leaves an initial segment smaller than d. -/
theorem cardinal_closed_initial_dominatingIndex (a : DominatingIndex) :
    #(Iic a) < dominatingNumber := by
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt aleph0_lt_dominatingNumber.le
    (cardinal_initial_dominatingIndex a) (one_lt_aleph0.trans aleph0_lt_dominatingNumber)

/-- A dominating family can be indexed by the initial ordinal of d. -/
theorem exists_indexed_dominating :
    ∃ f : DominatingIndex → ℕ → ℕ, IsDominating (range f) := by
  obtain ⟨F, hF, hc⟩ := exists_dominating_cardinal_eq
  let E : DominatingIndex ≃ F := Classical.choice (Cardinal.eq.mp
    (cardinal_dominatingIndex.trans hc.symm))
  refine ⟨fun a ↦ (E a).val, ?_⟩
  intro g
  obtain ⟨f, hf, hgf⟩ := hF g
  obtain ⟨a, ha⟩ := E.surjective ⟨f, hf⟩
  exact ⟨f, ⟨a, congrArg Subtype.val ha⟩, hgf⟩

namespace DominatingScale

/-- A new function escapes every earlier function and exceeds a prescribed target. -/
theorem exists_next (a : DominatingIndex) (old : Iio a → ℕ → ℕ) (target : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ (∀ n, target n ≤ g n) ∧
      ∀ b : Iio a, ¬g ≤ᶠ[atTop] old b := by
  obtain ⟨h, hh⟩ := exists_not_dominated_of_cardinal_lt
    (mk_range_le.trans_lt (cardinal_initial_dominatingIndex a) :
      #(range old) < dominatingNumber)
  obtain ⟨g, hg, hfg⟩ := exists_strictMono_majorant (fun n ↦ max (target n) (h n))
  refine ⟨g, hg, fun n ↦ (le_max_left _ _).trans (hfg n), ?_⟩
  intro b hb
  apply hh _ (mem_range_self b)
  have hhg : h ≤ᶠ[atTop] g := Eventually.of_forall fun n ↦
    (le_max_right _ _).trans (hfg n)
  exact hhg.trans hb

/-- The next stage is chosen from the proved extension lemma. -/
def next (a : DominatingIndex) (old : Iio a → ℕ → ℕ) (target : ℕ → ℕ) : ℕ → ℕ :=
  (exists_next a old target).choose

/-- The actual recursion through the initial ordinal of d. -/
def family (d : DominatingIndex → ℕ → ℕ) : DominatingIndex → ℕ → ℕ :=
  wellFounded_lt.fix (fun a old ↦ next a (fun b ↦ old b.val b.property) (d a))

/-- The recursion equation identifies the earlier functions used at a stage. -/
theorem family_eq (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex) :
    family d a = next a (fun b ↦ family d b.val) (d a) := by
  rw [family, WellFounded.fix_eq]

/-- Each selected function is strictly increasing. -/
theorem strictMono_family (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex) :
    StrictMono (family d a) := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.1

/-- The family pointwise dominates its prescribed targets. -/
theorem le_family (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex) (n : ℕ) :
    d a n ≤ family d a n := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.2.1 n

/-- No later function is eventually below an earlier function. -/
theorem not_eventually_le_family (d : DominatingIndex → ℕ → ℕ)
    {a b : DominatingIndex} (hab : a < b) : ¬family d b ≤ᶠ[atTop] family d a := by
  rw [family_eq d b]
  exact (exists_next b (fun c ↦ family d c.val) (d b)).choose_spec.2.2 ⟨a, hab⟩

/-- Dominating targets make the constructed family dominating. -/
theorem dominating_family {d : DominatingIndex → ℕ → ℕ} (hd : IsDominating (range d)) :
    IsDominating (range (family d)) := by
  intro g
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  exact ⟨family d a, mem_range_self a,
    hga.trans (Eventually.of_forall (le_family d a))⟩

end DominatingScale

/-- ZFC supplies a genuine d-scale of increasing functions. -/
theorem exists_dominating_scale : ∃ f : DominatingIndex → ℕ → ℕ,
    (∀ a, StrictMono (f a)) ∧
    (∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) ∧ IsDominating (range f) := by
  obtain ⟨d, hd⟩ := exists_indexed_dominating
  exact ⟨DominatingScale.family d, DominatingScale.strictMono_family d,
    fun _ _ h ↦ DominatingScale.not_eventually_le_family d h,
    DominatingScale.dominating_family hd⟩

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A d-scale with finite supports is d-concentrated on those supports. -/
theorem concentrated_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) :
    ConcentratedOn (withFiniteSupport f) finiteSupport dominatingNumber := by
  intro U hU hQU
  have hdisj : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hdisj
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  have hs : withFiniteSupport f \ U ⊆ range (fun b : Iic a ↦ rangeCode (f b.val)) := by
    rintro x ⟨hxf, hxU⟩
    rcases hxf with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · have hba : b ≤ a := by
        by_contra! hab
        have hbg : f b ≤ᶠ[atTop] g := Eventually.of_forall (hg _ (hf b) hxU)
        exact hi a b hab (hbg.trans hga)
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt
    (mk_range_le.trans_lt (cardinal_closed_initial_dominatingIndex a))

end TopologyByExample.ScaleSets

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ConcentratedOperations
section _Consolidated_007

/-!
# Operations on concentrated Cantor subspaces

Continuous images preserve concentration on the image of the core. Adjoining
a set smaller than the concentration cardinal preserves concentration as
well. The exact cardinality calculation for a coded dominating scale is
included for the strict-inequality branch of the size-d example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Continuous images preserve concentration on the image of the same core. -/
theorem ConcentratedOn.image {A Q : Set (ℕ → Bool)} {κ : Cardinal}
    (hA : ConcentratedOn A Q κ) (f : (ℕ → Bool) → ℕ → Bool) (hf : Continuous f) :
    ConcentratedOn (f '' A) (f '' Q) κ := by
  intro U hU hQU
  have hQpre : Q ⊆ f ⁻¹' U := fun _ hq ↦ hQU (mem_image_of_mem f hq)
  have hs : f '' A \ U ⊆ f '' (A \ f ⁻¹' U) := by
    rintro y ⟨⟨x, hx, rfl⟩, hy⟩
    exact ⟨x, ⟨hx, hy⟩, rfl⟩
  exact ((mk_le_mk_of_subset hs).trans mk_image_le).trans_lt
    (hA _ (hU.preimage hf) hQpre)

/-- Adjoining a smaller set preserves concentration on the original core. -/
theorem ConcentratedOn.union_small {A B Q : Set (ℕ → Bool)} {κ : Cardinal}
    (hA : ConcentratedOn A Q κ) (hB : #B < κ) (hκ : ℵ₀ ≤ κ) :
    ConcentratedOn (B ∪ A) Q κ := by
  intro U hU hQU
  have hs : (B ∪ A) \ U ⊆ B ∪ (A \ U) := by
    rintro x ⟨hx, hxU⟩
    exact hx.elim Or.inl (fun ha ↦ Or.inr ⟨ha, hxU⟩)
  exact ((mk_le_mk_of_subset hs).trans (mk_union_le _ _)).trans_lt
    (Cardinal.add_lt_of_lt hκ hB (hA U hU hQU))

/-- A family in which no later member lies eventually below an earlier one is injective. -/
theorem injective_of_no_later_eventually_le {J : Type*} [LinearOrder J]
    (f : J → ℕ → ℕ) (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) :
    Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · exact False.elim (hi a b hab (Eventually.of_forall fun n ↦ (congrFun he n).symm.le))
  · exact hab
  · exact False.elim (hi b a hba (Eventually.of_forall fun n ↦ (congrFun he n).le))

/-- A coded d-scale with finite supports has exactly d points. -/
theorem cardinal_withFiniteSupport_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) :
    #(withFiniteSupport f) = dominatingNumber := by
  have hc : #(range (fun a ↦ rangeCode (f a))) = dominatingNumber :=
    (mk_range_eq _ (injective_scale_codes f hf
      (injective_of_no_later_eventually_le f hi))).trans cardinal_dominatingIndex
  apply le_antisymm
  · calc
      #(withFiniteSupport f) ≤ #finiteSupport + #(range (fun a ↦ rangeCode (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + dominatingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le
      _ = dominatingNumber := Cardinal.add_eq_right aleph0_lt_dominatingNumber.le
        aleph0_lt_dominatingNumber.le
  · rw [← hc]
    exact mk_le_mk_of_subset subset_union_right

end TopologyByExample.ScaleSets

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.GDeltaProperties
section _Consolidated_008

/-!
# Gδ points and diagonals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

/-- Gδ points pull back along continuous injections. -/
theorem gdeltaPoints_of_injective {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (h : ∀ y : Y, IsGδ ({y} : Set Y)) (x : X) : IsGδ ({x} : Set X) := by
  have he : f ⁻¹' {f x} = {x} := Set.ext fun _ ↦ hi.eq_iff
  exact he ▸ (h (f x)).preimage hf

/-- Gδ diagonals pull back along continuous injections. -/
theorem gdeltaDiagonal_of_injective {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (h : IsGδ (diagonal Y)) : IsGδ (diagonal X) := by
  have he : Prod.map f f ⁻¹' diagonal Y = diagonal X := by
    ext ⟨x, y⟩
    exact hi.eq_iff
  exact he ▸ h.preimage (hf.prodMap hf)

/-- Having Gδ points is invariant under homeomorphism. -/
theorem Homeomorph.gdeltaPoints_iff (e : X ≃ₜ Y) :
    (∀ x : X, IsGδ ({x} : Set X)) ↔ ∀ y : Y, IsGδ ({y} : Set Y) :=
  ⟨gdeltaPoints_of_injective e.symm.continuous e.symm.injective,
   gdeltaPoints_of_injective e.continuous e.injective⟩

/-- Having a Gδ diagonal is invariant under homeomorphism. -/
theorem Homeomorph.gdeltaDiagonal_iff (e : X ≃ₜ Y) : IsGδ (diagonal X) ↔ IsGδ (diagonal Y) :=
  ⟨gdeltaDiagonal_of_injective e.symm.continuous e.symm.injective,
   gdeltaDiagonal_of_injective e.continuous e.injective⟩

/-- A section of a Gδ diagonal is a Gδ singleton. -/
theorem gdeltaPoints_of_gdeltaDiagonal (h : IsGδ (diagonal X)) (x : X) :
    IsGδ ({x} : Set X) :=
  h.preimage (continuous_id.prodMk (continuous_const (y := x)))

/-- A coarser metrizable topology supplies a Gδ diagonal. -/
theorem gdeltaDiagonal_of_submetrizable [h : SubmetrizableSpace X] : IsGδ (diagonal X) := by
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  refine @gdeltaDiagonal_of_injective X X τ t id (@continuous_id_of_le X τ t hle)
    Function.injective_id ?_
  let _ := t
  exact isClosed_diagonal.isGδ

/-- In a countable T₁ space the complement of the diagonal is countable and Fσ. -/
theorem gdeltaDiagonal_of_countable [Countable X] [T1Space X] : IsGδ (diagonal X) := by
  simpa only [compl_compl] using (diagonal X)ᶜ.to_countable.isGδ_compl

/-- Gδ points imply the T₁ axiom. -/
theorem t1Space_of_gdeltaPoints (h : ∀ x : X, IsGδ ({x} : Set X)) : T1Space X := by
  refine t1Space_iff_exists_open.2 fun x y hxy ↦ ?_
  obtain ⟨U, ho, he⟩ := (h x).eq_iInter_nat
  have hy : y ∉ ⋂ n, U n := by rw [← he]; exact Ne.symm hxy
  rw [mem_iInter, not_forall] at hy
  obtain ⟨n, hn⟩ := hy
  exact ⟨U n, ho n, mem_iInter.1 (he ▸ mem_singleton x) n, hn⟩

/-- A countable neighbourhood in a T₁ space isolates its centre by countably many opens. -/
theorem gdeltaPoints_of_locallyCountable [h : LocallyCountableSpace X] [T1Space X]
    (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨s, hs, hc⟩ := h.out x
  have hx := mem_interior_iff_mem_nhds.mpr hs
  have he : {x} = interior s ∩ (s \ {x})ᶜ := by
    ext y
    constructor
    · rintro rfl
      exact ⟨hx, fun hy ↦ hy.2 rfl⟩
    · exact fun hy ↦ by_contra fun hn ↦ hy.2 ⟨interior_subset hy.1, hn⟩
  rw [he]
  exact isOpen_interior.isGδ.inter (hc.mono sdiff_subset).isGδ_compl

/-- A hyperconnected Baire space with Gδ points has at most one point. -/
theorem subsingleton_of_baire_of_preirreducible_of_gdeltaPoints [BaireSpace X]
    [PreirreducibleSpace X] (h : ∀ x : X, IsGδ ({x} : Set X)) : Subsingleton X := by
  let _ := t1Space_of_gdeltaPoints h
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨U, ho, he⟩ := (h y).eq_iInter_nat
  have hd : Dense ({y} : Set X) := by
    rw [he]
    exact dense_iInter_of_isOpen ho fun n ↦
      (ho n).dense ⟨y, mem_iInter.1 (he ▸ mem_singleton y) n⟩
  simpa only [isClosed_singleton.closure_eq, mem_singleton_iff] using hd x

/-- Gδ points in a P-space are open. -/
theorem discreteTopology_of_pSpace_of_gdeltaPoints [PSpace X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) : DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.mpr fun x ↦ isOpen_of_isGδ (h x)

/-- A countably compact regular space with Gδ points is first countable. -/
theorem firstCountable_of_countablyCompact_of_gdeltaPoints [CountablyCompactSpace X]
    [RegularSpace X] (h : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X := by
  let _ := t1Space_of_gdeltaPoints h
  exact firstCountableTopology_of_regularSpace_of_isGδ_closure
    (fun x ↦ by rw [isClosed_singleton.closure_eq]; exact h x)
    fun _ ↦ ⟨univ, univ_mem, CountablyCompactSpace.isCountablyCompact_univ⟩

/-- A locally compact Hausdorff space with Gδ points is first countable. -/
theorem firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints [WeaklyLocallyCompactSpace X]
    [T2Space X] (h : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X :=
  firstCountableTopology_of_regularSpace_of_isGδ_closure
    (fun x ↦ by rw [isClosed_singleton.closure_eq]; exact h x)
    fun x ↦
      let ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
      ⟨K, hKx, hK.isCountablyCompact⟩

/-- A first-countable T₁ space has Gδ points. -/
theorem gdeltaPoints_of_firstCountable [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  IsGδ.singleton

/-- A perfectly normal T₁ space has Gδ points. -/
theorem gdeltaPoints_of_perfectlyNormal [PerfectlyNormalSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  fun _ ↦ isClosed_singleton.isGδ

namespace ModifiedFort

/-- The exceptional points cannot be singled out by countably many neighbourhoods. -/
theorem not_gdeltaPoints {A : Type*} [Uncountable A] :
    ¬ ∀ x : ModifiedFort A, IsGδ ({x} : Set (ModifiedFort A)) := by
  intro h
  obtain ⟨U, ho, he⟩ := (h (infty false)).eq_iInter_nat
  have hx (n : ℕ) : infty false ∈ U n := mem_iInter.1 (he ▸ mem_singleton _) n
  have hc : (⋃ n, (some ⁻¹' U n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (mem_nhds_infty_iff.1 ((ho n).mem_nhds (hx n))).2.countable
  apply not_countable (α := A)
  apply countable_univ_iff.1
  refine hc.mono fun a _ ↦ ?_
  by_contra ha
  have ha' : some a ∈ ⋂ n, U n :=
    mem_iInter.2 fun n ↦ by_contra fun hn ↦ ha (mem_iUnion.2 ⟨n, hn⟩)
  rw [← he] at ha'
  exact some_ne_infty a false ha'

end ModifiedFort

/-- A principal singleton in Bing's example G fails to be Gδ. -/
theorem BingExampleG.not_gdeltaPoints :
    ¬ ∀ x : BingExampleG.Space, IsGδ ({x} : Set BingExampleG.Space) :=
  fun h ↦ BingExampleG.not_isGδ_singleton_point 0 (h _)

namespace FiniteSupportOrdinalPower

/-- The compact ordinal axis would be first countable if every point were Gδ. -/
theorem not_gdeltaPoints : ¬ ∀ x : Space, IsGδ ({x} : Set Space) :=
  fun h ↦ OmegaOnePlusOne.not_firstCountableTopology
    (firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints
      (gdeltaPoints_of_injective continuous_axis leftInverse_axis.injective h))

end FiniteSupportOrdinalPower

/-- The lexicographic integer power over the countable ordinals is a P-space. -/
theorem LexicographicIntegerOmegaOne.pSpace : PSpace LexicographicIntegerOmegaOne where
  isOpen_of_isGδ s hs := by
    obtain ⟨U, ho, he⟩ := hs.eq_iInter_nat
    rw [he]
    exact LexicographicIntegerOmegaOne.isOpen_iInter U ho

open Cardinal in
/-- Countably many basic neighbourhoods of zero leave a free coordinate. -/
theorem NaturalsContinuumPower.not_gdeltaPoints :
    ¬ ∀ x : NaturalsContinuumPower, IsGδ ({x} : Set NaturalsContinuumPower) := by
  classical
  intro h
  let z : NaturalsContinuumPower := fun _ ↦ 0
  obtain ⟨U, ho, he⟩ := (h z).eq_iInter_nat
  have hx (n : ℕ) : z ∈ U n := mem_iInter.1 (he ▸ mem_singleton _) n
  choose I A hA hsub using fun n ↦ isOpen_pi_iff.mp (ho n) z (hx n)
  have hc : (⋃ n, (I n : Set unitInterval)).Countable :=
    countable_iUnion fun n ↦ (I n).finite_toSet.countable
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, (I n : Set unitInterval) := by
    by_contra! h'
    have : Countable unitInterval := countable_univ_iff.mp (hc.mono fun i _ ↦ h' i)
    have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
    rw [mk_unitInterval] at hle
    exact not_le_of_gt aleph0_lt_continuum hle
  let y : NaturalsContinuumPower := Function.update z a 1
  have hy : y ∈ ⋂ n, U n := by
    refine mem_iInter.2 fun n ↦ hsub n fun i hi ↦ ?_
    have hia : i ≠ a := fun he ↦ ha (mem_iUnion.mpr ⟨n, he ▸ hi⟩)
    simpa only [y, Function.update_of_ne hia] using (hA n i hi).2
  rw [← he, mem_singleton_iff] at hy
  have hbad : y a = 0 := congrFun hy a
  simp [y] at hbad

/-- The larger power contains a copy of the continuum power. -/
theorem NaturalsSupercontinuumPower.not_gdeltaPoints :
    ¬ ∀ x : NaturalsSupercontinuumPower, IsGδ ({x} : Set NaturalsSupercontinuumPower) := by
  intro h
  obtain ⟨f, hf⟩ := NaturalsSupercontinuumPower.exists_isClosedEmbedding
  exact NaturalsContinuumPower.not_gdeltaPoints
    (gdeltaPoints_of_injective hf.continuous hf.injective h)

namespace EverywhereDoubledLine

/-- Restricting coordinate equality to pairs lying in a common chart gives the diagonal. -/
theorem gdeltaDiagonal : IsGδ (diagonal EverywhereDoubledLine) := by
  let V := ⋃ q, range (chart q) ×ˢ range (chart q)
  have ho : IsOpen V := isOpen_iUnion fun q ↦
    (isOpenEmbedding_chart q).isOpen_range.prod (isOpenEmbedding_chart q).isOpen_range
  have he : diagonal EverywhereDoubledLine = V ∩ Prod.map coord coord ⁻¹' diagonal ℝ := by
    ext ⟨x, y⟩
    change x = y ↔ (x, y) ∈ V ∧ coord x = coord y
    constructor
    · rintro rfl
      exact ⟨mem_iUnion.2 ⟨x, ⟨coord x, chart_coord x⟩, ⟨coord x, chart_coord x⟩⟩, rfl⟩
    · rintro ⟨hv, hc⟩
      obtain ⟨q, ⟨a, rfl⟩, ⟨b, rfl⟩⟩ := mem_iUnion.1 hv
      rw [coord_chart, coord_chart] at hc
      exact congrArg (chart q) hc
  rw [he]
  exact ho.isGδ.inter (isClosed_diagonal.isGδ.preimage
    (continuous_coord.prodMap continuous_coord))

end EverywhereDoubledLine

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.HahnMazurkiewicz
section _Consolidated_009

/-!
# The Hahn–Mazurkiewicz theorem

A Cantor-set surjection onto a compact locally connected metric continuum
extends over the interval gaps using uniformly small paths. This gives an
actual continuous interval surjection. The converse and the arc consequences
reuse compact-image and path-extraction results.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Peano

/-- The right endpoint belongs to the ternary Cantor set. -/
theorem one_mem_cantorSet : (1 : ℝ) ∈ cantorSet := by
  apply mem_iInter.mpr
  intro n
  induction n with
  | zero => exact ⟨zero_le_one, le_rfl⟩
  | succ n ih => exact Or.inr ⟨1, ih, by norm_num⟩

/-- The ternary Cantor set, as a closed interval subset with both endpoints. -/
def cantorClosedSet : IntervalClosedSet where
  carrier := cantorSet
  isClosed := isClosed_cantorSet
  subset_unitInterval := cantorSet_subset_unitInterval
  zero_mem := zero_mem_cantorSet
  one_mem := one_mem_cantorSet

/-- The Hausdorff–Alexandroff surjection transported to the ternary Cantor set. -/
theorem exists_cantor_surjection {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X] :
    ∃ f : C(cantorSet, X), Function.Surjective f := by
  obtain ⟨f, hf, hfs⟩ := exists_nat_bool_continuous_surjective_of_compact X
  exact ⟨⟨f ∘ cantorSetHomeomorphNatToBool, hf.comp cantorSetHomeomorphNatToBool.continuous⟩,
    hfs.comp cantorSetHomeomorphNatToBool.surjective⟩

/-- Every nonempty compact connected locally connected metric space is an interval image. -/
theorem exists_interval_surjection {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [LocallyConnectedSpace X] :
    ∃ g : C(unitInterval, X), Function.Surjective g := by
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  let : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨f, hfs⟩ := exists_cantor_surjection (X := X)
  obtain ⟨g, hg⟩ := cantorClosedSet.exists_continuous_extension f f.continuous
  refine ⟨g, ?_⟩
  intro x
  obtain ⟨c, hc⟩ := hfs x
  let t : unitInterval := ⟨c, cantorClosedSet.subset_unitInterval c.property⟩
  exact ⟨t, (hg t c.property).trans hc⟩

/-- The Hahn–Mazurkiewicz characterization, including degenerate spaces and nonemptiness. -/
theorem hahn_mazurkiewicz {X : Type*} [TopologicalSpace X] [T2Space X] :
    (∃ g : C(unitInterval, X), Function.Surjective g) ↔
      Nonempty X ∧ CompactSpace X ∧ MetrizableSpace X ∧ PreconnectedSpace X ∧
        LocallyConnectedSpace X := by
  constructor
  · rintro ⟨g, hg⟩
    let : Nonempty X := ⟨g 0⟩
    let : CompactSpace X := ⟨by simpa only [hg.range_eq] using isCompact_range g.continuous⟩
    let : SecondCountableTopology X := secondCountable_of_compact_surjection g.continuous hg
    let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    let : PathConnectedSpace unitInterval := PathConnectedSpace.of_locallyPathConnectedSpace
    let : PathConnectedSpace X := hg.pathConnectedSpace g.continuous
    let : LocallyConnectedSpace X :=
      (Topology.IsQuotientMap.of_surjective_continuous
        hg g.continuous).isCoinducing.locallyConnectedSpace
    exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩
  · rintro ⟨hne, hc, hm, hconn, hlc⟩
    let := hne
    let := hc
    let := hm
    let := hconn
    let := hlc
    let : ConnectedSpace X := ⟨inferInstance⟩
    let := metrizableSpaceMetric X
    exact exists_interval_surjection

/-- Compact connected metrizable locally connected spaces are arc connected. -/
theorem injectivelyPathConnectedSpace {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  let := metrizableSpaceMetric X
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  by_cases h : Nonempty X
  · let := h
    let : ConnectedSpace X := ⟨inferInstance⟩
    let : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
    exact injectivelyPathConnectedSpace_of_t2_pathPreconnected
  · let : IsEmpty X := not_nonempty_iff.mp h
    exact ⟨fun x ↦ isEmptyElim x⟩

/-- Compact metrizable locally connected spaces are locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [LocallyConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X := by
  let := metrizableSpaceMetric X
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- Every open subset of a compact metrizable locally connected space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_open {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [LocallyConnectedSpace X] {U : Set X} (hU : IsOpen U) :
    LocallyInjectivelyPathConnectedSpace U := by
  let : LocallyInjectivelyPathConnectedSpace X := locallyInjectivelyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding hU.isOpenEmbedding_subtypeVal

end TopologyByExample.Peano

end
end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.HewittBaseCondensation
section _Consolidated_010

/-!
# Hewitt base condensation over an arbitrary space

Given any topological space `B`, we attach a family of copies of the Bernstein–Niemytzki corkscrew
`TopologyByExample.BernsteinNiemytzkiCorkscrew.Space`, indexed by `B ⊕ ℝ`, so that every ordered
pair of points in the resulting space `TopologyByExample.HewittBaseCondensation B` is joined by
the two ideal ends of some corkscrew copy. The space carries the final topology for the inclusion
`base : B → HewittBaseCondensation B` together with the corkscrew maps `copy i`.

This construction preserves T₁, regularity (hence Hausdorffness), local connectedness, local path
connectedness, and countable metacompactness, while always producing a nontrivial, strongly
connected, path-connected space (hence arc-connected when `B` is T₁ and regular). Moreover, `B`
embeds as a closed subspace, and every open subset `U ⊆ B` expands to an open set `W` in
`HewittBaseCondensation B` that retracts continuously onto `U`. Consequently, failures of local
connectedness, local path connectedness, and countable metacompactness pass from `B` to
`HewittBaseCondensation B`.

This file was written by Gemini (Google's AI model), adapting the condensation machinery of
`HewittCondensedBernsteinNiemytzki`, working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

namespace HewittBaseCondensation

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)

/-- Underlying points of the base condensation over `B`: either a point of `B` or an ordinary
point of one of the `(B ⊕ ℝ)`-indexed Bernstein–Niemytzki corkscrews. -/
inductive RawPoint (B : Type) where
  /-- A point of the base space `B`. -/
  | base (b : B)
  /-- An ordinary point at level `level` and Niemytzki coordinate `coord` in copy `index`. -/
  | cork (index : B ⊕ ℝ) (level : ℤ) (coord : Niemytzki)

/-- The Niemytzki plane has the cardinality of the continuum. -/
private theorem cardinal_niemytzki : #Niemytzki = 𝔠 := by
  apply le_antisymm
  · calc #Niemytzki ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Niemytzki.toPlane_injective
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #Niemytzki := Cardinal.mk_le_of_injective BernsteinNiemytzkiCorkscrew.axisPt_injective

/-- The index type `B ⊕ ℝ` has cardinality at least the continuum. -/
private theorem continuum_le_cardinal_index (B : Type) : 𝔠 ≤ #(B ⊕ ℝ) := by
  calc 𝔠 = #ℝ := Cardinal.mk_real.symm
    _ ≤ #(B ⊕ ℝ) := Cardinal.mk_le_of_injective Sum.inr_injective

/-- The underlying set `RawPoint B` has the same cardinality as `B ⊕ ℝ`. -/
theorem cardinal_rawPoint (B : Type) : #(RawPoint B) = #(B ⊕ ℝ) := by
  let e : RawPoint B ≃ B ⊕ ((B ⊕ ℝ) × ℤ × Niemytzki) :=
    { toFun := fun
        | .base b => .inl b
        | .cork i k y => .inr (i, k, y)
      invFun := fun
        | .inl b => .base b
        | .inr (i, k, y) => .cork i k y
      left_inv := fun
        | .base _ => rfl
        | .cork _ _ _ => rfl
      right_inv := fun
        | .inl _ => rfl
        | .inr (_, _, _) => rfl }
  have hc : 𝔠 ≤ #(B ⊕ ℝ) := continuum_le_cardinal_index B
  have hinf : ℵ₀ ≤ #(B ⊕ ℝ) := Cardinal.aleph0_le_continuum.trans hc
  have hB : #B ≤ #(B ⊕ ℝ) := Cardinal.mk_le_of_injective Sum.inl_injective
  have hzn : #(ℤ × Niemytzki) = 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.mk_int, cardinal_niemytzki]
    simp only [Cardinal.lift_uzero]
    rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero]
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, hzn]
  simp only [Cardinal.lift_uzero]
  rw [Cardinal.mul_eq_left hinf hc Cardinal.continuum_ne_zero,
    Cardinal.add_eq_right hinf hB]

/-- A fixed bijection enumerating all ordered pairs of `RawPoint B` by `B ⊕ ℝ`. -/
def pairs (B : Type) : (B ⊕ ℝ) ≃ RawPoint B × RawPoint B :=
  Classical.choice (Cardinal.eq.mp (by
    have hinf : ℵ₀ ≤ #(B ⊕ ℝ) :=
      Cardinal.aleph0_le_continuum.trans (continuum_le_cardinal_index B)
    rw [Cardinal.mk_prod, Cardinal.lift_uzero, cardinal_rawPoint,
      Cardinal.mul_eq_self hinf]))

/-- Points of `RawPoint B` equipped with the Hewitt base-condensation topology for an attachment
map `attach : (B ⊕ ℝ) → RawPoint B × RawPoint B`. -/
@[ext]
structure Condensed (B : Type) (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) where
  /-- The underlying raw point. -/
  toRaw : RawPoint B

section Generic

variable {B : Type} {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B}

/-- The inclusion of the base space `B` into `Condensed B attach`. -/
def base (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (b : B) : Condensed B attach :=
  ⟨.base b⟩

/-- The inclusion of `B` is injective. -/
theorem base_injective : Function.Injective (base attach) := by
  intro a b h
  cases h
  rfl

/-- The map from the `i`-th Bernstein–Niemytzki corkscrew into `Condensed B attach`, attaching
its upper end `.pos` to `(attach i).1` and its lower end `.neg` to `(attach i).2`. -/
def copy (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (i : B ⊕ ℝ) :
    BernsteinNiemytzkiCorkscrew.Space → Condensed B attach
  | .neg => ⟨(attach i).2⟩
  | .pos => ⟨(attach i).1⟩
  | .point k y => ⟨.cork i k y⟩

/-- One of the two ideal ends of the Bernstein–Niemytzki corkscrew before attachment. -/
def tip : Bool → BernsteinNiemytzkiCorkscrew.Space
  | false => .neg
  | true => .pos

private theorem tip_injective : Function.Injective tip := by
  rintro (_ | _) (_ | _) h <;> first | rfl | cases h

/-- The point to which the indicated end of the `i`-th corkscrew is attached. -/
def anchor (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (i : B ⊕ ℝ) (b : Bool) :
    Condensed B attach :=
  copy attach i (tip b)

instance : Nonempty (Condensed B attach) :=
  ⟨⟨.cork (.inr 0) 0 (Niemytzki.axisPt 0)⟩⟩

instance : Nontrivial (Condensed B attach) :=
  ⟨⟨⟨.cork (.inr 0) 0 (Niemytzki.axisPt 0)⟩, ⟨.cork (.inr 0) 1 (Niemytzki.axisPt 0)⟩,
    fun h ↦ by cases h⟩⟩

variable [TopologicalSpace B]

instance : TopologicalSpace (Condensed B attach) where
  IsOpen s := IsOpen (base attach ⁻¹' s) ∧ ∀ i, IsOpen (copy attach i ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun i ↦ (h.2 i).inter (k.2 i)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun i ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).2 i

/-- Open sets in `Condensed B attach` are determined by their preimages in `B` and in each
corkscrew copy. -/
theorem isOpen_iff {s : Set (Condensed B attach)} :
    IsOpen s ↔ IsOpen (base attach ⁻¹' s) ∧ ∀ i, IsOpen (copy attach i ⁻¹' s) :=
  Iff.rfl

/-- Closed sets in `Condensed B attach` are determined by their preimages in `B` and in each
corkscrew copy. -/
theorem isClosed_iff {s : Set (Condensed B attach)} :
    IsClosed s ↔ IsClosed (base attach ⁻¹' s) ∧ ∀ i, IsClosed (copy attach i ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- The base inclusion is continuous. -/
theorem continuous_base : Continuous (base attach) :=
  continuous_def.mpr fun _ hs ↦ (isOpen_iff.mp hs).1

/-- Each corkscrew maps continuously into `Condensed B attach`. -/
theorem continuous_copy (i : B ⊕ ℝ) : Continuous (copy attach i) :=
  continuous_def.mpr fun _ hs ↦ (isOpen_iff.mp hs).2 i

/-- The base inclusion is a closed map. -/
theorem isClosedMap_base : IsClosedMap (base attach) := by
  intro F hF
  refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · simpa only [base_injective.preimage_image] using hF
  · apply Set.Finite.isClosed
    apply (show ({DoubleJones.Space.neg, .pos} :
        Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
    rintro (_ | _ | ⟨k, y⟩) hx
    · simp
    · simp
    · obtain ⟨b, -, hb⟩ := hx
      cases hb

/-- The base space `B` embeds as a closed subspace of `Condensed B attach`. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base attach) :=
  IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base base_injective
    isClosedMap_base

/-- If `B` is T₁, then `Condensed B attach` is T₁. -/
instance [T1Space B] : T1Space (Condensed B attach) := by
  constructor
  intro x
  refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · cases hx : x.toRaw with
    | base b =>
      have hpre : base attach ⁻¹' {x} = {b} := by
        ext a
        simp [base, Condensed.ext_iff, hx]
      rw [hpre]
      exact isClosed_singleton
    | cork j k y =>
      have hpre : base attach ⁻¹' {x} = ∅ := by
        ext a
        simp [base, Condensed.ext_iff, hx]
      rw [hpre]
      exact isClosed_empty
  · apply Set.Finite.isClosed
    cases hx : x.toRaw with
    | base b =>
      apply (show ({DoubleJones.Space.neg, .pos} :
          Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
      rintro (_ | _ | ⟨k, y⟩) h
      · simp
      · simp
      · change Condensed.mk (.cork i k y) = x at h
        have := congrArg Condensed.toRaw h
        rw [hx] at this
        cases this
    | cork j k₀ y₀ =>
      apply (show ({DoubleJones.Space.point k₀ y₀, DoubleJones.Space.neg, .pos} :
          Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
      rintro (_ | _ | ⟨k, y⟩) h
      · simp
      · simp
      · change Condensed.mk (.cork i k y) = x at h
        have heq := congrArg Condensed.toRaw h
        rw [hx] at heq
        cases heq
        exact Or.inl rfl

/-! ### Inductive neighbourhood growth and regularity -/

/-- Points reached from a base seed `S₀ ⊆ B` and corkscrew seeds `S i` by repeatedly adding the
specified end neighbourhoods `T i b` of attached corkscrews. -/
inductive Reached (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B)
    (S₀ : Set B)
    (S : (B ⊕ ℝ) → Set BernsteinNiemytzkiCorkscrew.Space)
    (T : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space) :
    Condensed B attach → Prop
  | baseSeed (b : B) (hb : b ∈ S₀) :
      Reached attach S₀ S T (base attach b)
  | corkSeed (i : B ⊕ ℝ) (k : ℤ) (y : Niemytzki)
      (hx : DoubleJones.Space.point k y ∈ S i) :
      Reached attach S₀ S T ⟨.cork i k y⟩
  | child (i : B ⊕ ℝ) (k : ℤ) (y : Niemytzki) (b : Bool)
      (hp : Reached attach S₀ S T (anchor attach i b))
      (ht : DoubleJones.Space.point k y ∈ T i b) :
      Reached attach S₀ S T ⟨.cork i k y⟩

/-- The set of points reached after finitely many attachment steps. -/
def grow (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B)
    (S₀ : Set B)
    (S : (B ⊕ ℝ) → Set BernsteinNiemytzkiCorkscrew.Space)
    (T : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space) :
    Set (Condensed B attach) :=
  {x | Reached attach S₀ S T x}

variable {S₀ S₀' : Set B}
variable {S S' : (B ⊕ ℝ) → Set BernsteinNiemytzkiCorkscrew.Space}
variable {T T' : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space}

omit [TopologicalSpace B] in
/-- A set containing the base and corkscrew seeds and closed under the attachment steps contains
all reached points. -/
theorem grow_subset {U : Set (Condensed B attach)}
    (hb : ∀ b ∈ S₀, base attach b ∈ U)
    (hs : ∀ (i : B ⊕ ℝ) (k : ℤ) (y : Niemytzki),
      DoubleJones.Space.point k y ∈ S i → (⟨.cork i k y⟩ : Condensed B attach) ∈ U)
    (ht : ∀ (i : B ⊕ ℝ) (k : ℤ) (y : Niemytzki) (c : Bool),
      anchor attach i c ∈ U → DoubleJones.Space.point k y ∈ T i c →
      (⟨.cork i k y⟩ : Condensed B attach) ∈ U) :
    grow attach S₀ S T ⊆ U := by
  intro x hx
  change Reached attach S₀ S T x at hx
  induction hx with
  | baseSeed b h => exact hb b h
  | corkSeed i k y h => exact hs i k y h
  | child i k y c _ h ih => exact ht i k y c ih h

omit [TopologicalSpace B] in
/-- Enlarging the base seed, corkscrew seeds, or end neighbourhoods enlarges `grow`. -/
theorem grow_mono (hb : S₀ ⊆ S₀') (hs : ∀ i, S i ⊆ S' i) (ht : ∀ i c, T i c ⊆ T' i c) :
    grow attach S₀ S T ⊆ grow attach S₀' S' T' :=
  grow_subset (fun b h ↦ .baseSeed b (hb h))
    (fun i k y h ↦ .corkSeed i k y (hs i h))
    (fun i k y c h h' ↦ .child i k y c h (ht i c h'))

omit [TopologicalSpace B] in
/-- The trace of `grow` on the base space `B` is always exactly the base seed `S₀`. -/
theorem preimage_base_grow : base attach ⁻¹' grow attach S₀ S T = S₀ := by
  ext b
  constructor
  · intro h
    cases (show Reached attach S₀ S T (base attach b) from h) with
    | baseSeed _ hb => exact hb
  · exact Reached.baseSeed b

omit [TopologicalSpace B] in
/-- On each corkscrew copy, the preimage of `grow` consists of its seed together with the end
neighbourhoods of those ends whose attached points are reached. -/
theorem preimage_copy_grow (hs : ∀ i c, tip c ∉ S i)
    (ht : ∀ i b c, tip c ∈ T i b ↔ c = b) (i : B ⊕ ℝ) :
    copy attach i ⁻¹' grow attach S₀ S T =
      S i ∪ ⋃ b, ⋃ (_ : anchor attach i b ∈ grow attach S₀ S T), T i b := by
  have htip (b : Bool) : tip b ∈ copy attach i ⁻¹' grow attach S₀ S T ↔
      tip b ∈ S i ∪ ⋃ c, ⋃ (_ : anchor attach i c ∈ grow attach S₀ S T), T i c := by
    constructor
    · intro h
      exact Or.inr (mem_iUnion₂.mpr ⟨b, h, (ht i b b).mpr rfl⟩)
    · rintro (h | h)
      · exact (hs i b h).elim
      · obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp h
        exact (ht i c b).mp hbc ▸ hc
  ext t
  cases t with
  | neg => exact htip false
  | pos => exact htip true
  | point k y =>
    constructor
    · intro hx
      cases (show Reached attach S₀ S T ⟨.cork i k y⟩ from hx) with
      | corkSeed _ _ _ h => exact Or.inl h
      | child _ _ _ b h htb => exact Or.inr (mem_iUnion₂.mpr ⟨b, h, htb⟩)
    · rintro (h | h)
      · exact Reached.corkSeed i k y h
      · obtain ⟨b, hb, htb⟩ := mem_iUnion₂.mp h
        exact Reached.child i k y b hb htb

/-- Open seeds and open end neighbourhoods produce an open set in `Condensed B attach`. -/
theorem isOpen_grow (hs : ∀ i c, tip c ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (h₀ : IsOpen S₀) (ho : ∀ i, IsOpen (S i)) (hTo : ∀ i b, IsOpen (T i b)) :
    IsOpen (grow attach S₀ S T) := by
  refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · rw [preimage_base_grow]
    exact h₀
  · rw [preimage_copy_grow hs ht]
    exact (ho i).union (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hTo i b)

/-- Closed seeds and closed end neighbourhoods produce a closed set in `Condensed B attach`. -/
theorem isClosed_grow (hs : ∀ i c, tip c ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (h₀ : IsClosed S₀) (hc : ∀ i, IsClosed (S i)) (hTc : ∀ i b, IsClosed (T i b)) :
    IsClosed (grow attach S₀ S T) := by
  refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · rw [preimage_base_grow]
    exact h₀
  · rw [preimage_copy_grow hs ht]
    exact (hc i).union (isClosed_iUnion_of_finite fun b ↦
      isClosed_iUnion_of_finite fun _ ↦ hTc i b)

/-- If `B` is regular, then `Condensed B attach` is regular. -/
instance [RegularSpace B] : RegularSpace (Condensed B attach) := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hu, hx⟩ := mem_nhds_iff.mp hW
  let bound (i : B ⊕ ℝ) (b : Bool) := {tip (!b)}ᶜ ∩
    (if anchor attach i b ∈ U then copy attach i ⁻¹' U else univ)
  have hbound (i : B ⊕ ℝ) (b : Bool) : bound i b ∈ 𝓝 (tip b) := by
    have hd : tip b ≠ tip (!b) := fun h ↦ by cases b <;> cases tip_injective h
    refine inter_mem (isOpen_compl_singleton.mem_nhds hd) ?_
    by_cases hb : anchor attach i b ∈ U
    · simpa [hb] using ((isOpen_iff.mp hu).2 i).mem_nhds hb
    · simp [hb]
  choose T hT hTb using fun i b ↦ (hasBasis_opens_closure _).mem_iff.mp (hbound i b)
  have htc (i : B ⊕ ℝ) (b c : Bool) : tip c ∈ closure (T i b) ↔ c = b := by
    constructor
    · intro h
      have hne := (hTb i b h).1
      cases b <;> cases c <;> first | rfl | exact (hne rfl).elim
    · rintro rfl
      exact subset_closure (hT i c).1
  have hto (i : B ⊕ ℝ) (b c : Bool) : tip c ∈ T i b ↔ c = b :=
    ⟨fun h ↦ (htc i b c).mp (subset_closure h), fun h ↦ h ▸ (hT i b).1⟩
  cases x with
  | mk raw =>
    cases raw with
    | base b₀ =>
      have hb₀ : b₀ ∈ base attach ⁻¹' U := hx
      obtain ⟨V₀, ⟨hbV₀, hV₀o⟩, hV₀U⟩ :=
        (hasBasis_opens_closure b₀).mem_iff.mp (((isOpen_iff.mp hu).1).mem_nhds hb₀)
      have hcl : IsClosed (grow attach (closure V₀) (fun _ ↦ ∅) (fun i b ↦ closure (T i b))) :=
        isClosed_grow (fun _ _ h ↦ h) htc isClosed_closure (fun _ ↦ isClosed_empty)
          (fun _ _ ↦ isClosed_closure)
      have hop : IsOpen (grow attach V₀ (fun _ ↦ ∅) T) :=
        isOpen_grow (fun _ _ h ↦ h) hto hV₀o (fun _ ↦ isOpen_empty) (fun i b ↦ (hT i b).2)
      have hxin : base attach b₀ ∈ grow attach V₀ (fun _ ↦ ∅) T :=
        Reached.baseSeed b₀ hbV₀
      refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
        (grow_mono subset_closure (fun _ ↦ Subset.rfl) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
      apply Subset.trans _ hUW
      apply grow_subset (fun b h ↦ hV₀U h) (fun _ _ _ h ↦ False.elim h)
      intro i k y c hc hy
      simpa only [hc, ↓reduceIte, mem_preimage, copy] using (hTb i c hy).2
    | cork i₀ k₀ y₀ =>
      let P := copy attach i₀ ⁻¹' U \ {tip false, tip true}
      have hP : IsOpen P := ((isOpen_iff.mp hu).2 i₀).sdiff
        (show ({tip false, tip true} : Set _).Finite by simp).isClosed
      have hxP : DoubleJones.Space.point k₀ y₀ ∈ P := ⟨hx, by simp [tip]⟩
      obtain ⟨V, ⟨hxV, hv⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
      let S (i : B ⊕ ℝ) := if i = i₀ then V else ∅
      let C (i : B ⊕ ℝ) := closure (S i)
      have hs i : IsOpen (S i) := by dsimp [S]; split <;> simp [hv]
      have hC i : C i ⊆ copy attach i ⁻¹' U \ {tip false, tip true} := by
        by_cases hi : i = i₀
        · subst i; simpa [C, S] using hVP
        · simp [C, S, hi]
      have htip i c : tip c ∉ C i := fun h ↦ (hC i h).2 (by cases c <;> simp)
      have hcl : IsClosed (grow attach ∅ C (fun i b ↦ closure (T i b))) :=
        isClosed_grow htip htc isClosed_empty (fun _ ↦ isClosed_closure)
          (fun _ _ ↦ isClosed_closure)
      have hop : IsOpen (grow attach ∅ S T) :=
        isOpen_grow (fun i c h ↦ htip i c (subset_closure h)) hto isOpen_empty hs
          (fun i b ↦ (hT i b).2)
      have hxin : (⟨.cork i₀ k₀ y₀⟩ : Condensed B attach) ∈ grow attach ∅ S T :=
        Reached.corkSeed i₀ k₀ y₀ (by simpa [S] using hxV)
      refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
        (grow_mono Subset.rfl (fun _ ↦ subset_closure) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
      apply Subset.trans _ hUW
      apply grow_subset (fun _ h ↦ False.elim h) (fun i k y h ↦ (hC i h).1)
      intro i k y c hc hy
      simpa only [hc, ↓reduceIte, mem_preimage, copy] using (hTb i c hy).2

/-! ### Open retraction onto open subsets of `B` -/

/-- A fixed pair of disjoint open neighbourhoods of the two ideal ends `.neg` and `.pos` of
`BernsteinNiemytzkiCorkscrew.Space`. -/
def endTail (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  if b then h.choose_spec.choose else h.choose

private theorem isOpen_endTail (b : Bool) : IsOpen (endTail b) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  cases b
  · exact h.choose_spec.choose_spec.1
  · exact h.choose_spec.choose_spec.2.1

private theorem disjoint_endTail : Disjoint (endTail false) (endTail true) := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  exact h.choose_spec.choose_spec.2.2.2.2

private theorem tip_mem_endTail_iff (b c : Bool) : tip c ∈ endTail b ↔ c = b := by
  let h := t2_separation
    (show (DoubleJones.Space.neg : BernsteinNiemytzkiCorkscrew.Space) ≠ .pos by intro h; cases h)
  have hneg : tip false ∈ endTail false := h.choose_spec.choose_spec.2.2.1
  have hpos : tip true ∈ endTail true := h.choose_spec.choose_spec.2.2.2.1
  have hdisj := disjoint_endTail
  cases b <;> cases c
  · simp [hneg]
  · simp [disjoint_right.mp hdisj hpos]
  · simp [disjoint_left.mp hdisj hneg]
  · simp [hpos]

/-- The expansion of a subset `V ⊆ B` using the fixed disjoint open end tails. -/
def tailGrow (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (V : Set B) :
    Set (Condensed B attach) :=
  grow attach V (fun _ ↦ ∅) (fun _ ↦ endTail)

/-- Open subsets of `B` expand to open subsets of `Condensed B attach` via `tailGrow`. -/
theorem isOpen_tailGrow {V : Set B} (hV : IsOpen V) : IsOpen (tailGrow attach V) :=
  isOpen_grow (fun _ _ h ↦ h) (fun _ b c ↦ tip_mem_endTail_iff b c) hV
    (fun _ ↦ isOpen_empty) (fun _ b ↦ isOpen_endTail b)

omit [TopologicalSpace B] in
private theorem mem_tailGrow_iff {V : Set B} {x : Condensed B attach} :
    x ∈ tailGrow attach V ↔ ∃ b ∈ V, x ∈ tailGrow attach {b} := by
  constructor
  · intro hx
    change Reached attach V (fun _ ↦ ∅) (fun _ ↦ endTail) x at hx
    induction hx with
    | baseSeed b hb => exact ⟨b, hb, Reached.baseSeed b rfl⟩
    | corkSeed _ _ _ h => exact False.elim h
    | child i k y c _ ht ih =>
      obtain ⟨b, hb, hrb⟩ := ih
      exact ⟨b, hb, Reached.child i k y c hrb ht⟩
  · rintro ⟨b, hb, hrb⟩
    exact grow_mono (singleton_subset_iff.mpr hb) (fun _ ↦ Subset.rfl) (fun _ _ ↦ Subset.rfl) hrb

omit [TopologicalSpace B] in
private theorem eq_of_mem_tailGrow_singleton {b₁ b₂ : B} {x : Condensed B attach}
    (h₁ : x ∈ tailGrow attach {b₁}) (h₂ : x ∈ tailGrow attach {b₂}) : b₁ = b₂ := by
  change Reached attach {b₁} (fun _ ↦ ∅) (fun _ ↦ endTail) x at h₁
  induction h₁ with
  | baseSeed b hb =>
    have hb₁ : b = b₁ := hb
    cases (show Reached attach {b₂} (fun _ ↦ ∅) (fun _ ↦ endTail) (base attach b) from h₂) with
    | baseSeed _ hb₂ => exact hb₁.symm.trans hb₂
  | corkSeed _ _ _ h => exact False.elim h
  | child i k y c₁ _ ht₁ ih =>
    cases (show Reached attach {b₂} (fun _ ↦ ∅) (fun _ ↦ endTail) ⟨.cork i k y⟩ from h₂) with
    | corkSeed _ _ _ h => exact False.elim h
    | child _ _ _ c₂ hp₂ ht₂ =>
      have hc : c₁ = c₂ := by
        cases c₁ <;> cases c₂
        · rfl
        · exact False.elim (disjoint_left.mp disjoint_endTail ht₁ ht₂)
        · exact False.elim (disjoint_left.mp disjoint_endTail ht₂ ht₁)
        · rfl
      subst hc
      exact ih hp₂

/-- Every open set `U ⊆ B` expands to an open set `W ⊆ Condensed B attach` with `base ⁻¹' W = U`
that admits a continuous retraction `π : W → U` fixing `base b` for all `b ∈ U`. -/
theorem exists_open_retraction_of_isOpen {U : Set B} (hU : IsOpen U) :
    ∃ (W : Set (Condensed B attach)) (_ : IsOpen W) (hpre : base attach ⁻¹' W = U)
      (π : W → U), Continuous π ∧
        ∀ (b : U), π ⟨base attach b.val, by simpa [← hpre] using b.property⟩ = b := by
  let W := tailGrow attach U
  have hW : IsOpen W := isOpen_tailGrow hU
  have hpre : base attach ⁻¹' W = U := preimage_base_grow
  let π : W → U := fun x ↦
    ⟨(mem_tailGrow_iff.mp x.property).choose, (mem_tailGrow_iff.mp x.property).choose_spec.1⟩
  have hπ_reach : ∀ x : W, x.val ∈ tailGrow attach {(π x).val} := fun x ↦
    (mem_tailGrow_iff.mp x.property).choose_spec.2
  have hπ_base : ∀ (b : U), π ⟨base attach b.val, by simpa [← hpre] using b.property⟩ = b := by
    intro b
    apply Subtype.ext
    have hmem : base attach b.val ∈ W := by simpa [← hpre] using b.property
    exact eq_of_mem_tailGrow_singleton (hπ_reach ⟨base attach b.val, hmem⟩)
      (Reached.baseSeed b.val rfl)
  have hπ_cont : Continuous π := by
    rw [continuous_def]
    intro V hV
    have hV' : IsOpen (Subtype.val '' V) := hU.isOpenMap_subtypeVal V hV
    have hEq : π ⁻¹' V = Subtype.val ⁻¹' tailGrow attach (Subtype.val '' V) := by
      ext x
      constructor
      · intro hx
        exact mem_tailGrow_iff.mpr ⟨(π x).val, mem_image_of_mem Subtype.val hx, hπ_reach x⟩
      · intro hx
        obtain ⟨b, ⟨u, hu, rfl⟩, hrb⟩ := mem_tailGrow_iff.mp hx
        have heq : π x = u := Subtype.ext (eq_of_mem_tailGrow_singleton (hπ_reach x) hrb)
        change π x ∈ V
        rw [heq]
        exact hu
    rw [hEq]
    exact (isOpen_tailGrow hV').preimage continuous_subtypeVal
  exact ⟨W, hW, hpre, π, hπ_cont, hπ_base⟩

/-! ### Local connectedness and local path connectedness -/

/-- If `B` is locally connected, then `Condensed B attach` is locally connected. -/
instance [LocallyConnectedSpace B] : LocallyConnectedSpace (Condensed B attach) := by
  let _ : LocallyConnectedSpace BernsteinNiemytzkiCorkscrew.Space :=
    BernsteinNiemytzkiCorkscrew.locallyConnectedSpace
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  let C := connectedComponentIn O x
  have hC_open : IsOpen C := by
    refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
    · refine isOpen_iff_mem_nhds.mpr fun b hb ↦ ?_
      have hbO : base attach b ∈ O := connectedComponentIn_subset O x hb
      have hpre : base attach ⁻¹' O ∈ 𝓝 b := (hO.preimage continuous_base).mem_nhds hbO
      obtain ⟨V, hVnhds, hVc, hVO⟩ :=
        locallyConnectedSpace_iff_connected_subsets.mp ‹LocallyConnectedSpace B› b _ hpre
      refine mem_of_superset hVnhds fun b' hb' ↦ ?_
      have hcb : C = connectedComponentIn O (base attach b) :=
        connectedComponentIn_eq (show base attach b ∈ connectedComponentIn O x from hb)
      rw [hcb]
      exact (hVc.image _ continuous_base.continuousOn).subset_connectedComponentIn
        (mem_image_of_mem _ (mem_of_mem_nhds hVnhds)) (image_subset_iff.mpr hVO)
        (mem_image_of_mem _ hb')
    · refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
      have hwO : copy attach i w ∈ O := connectedComponentIn_subset O x hw
      have hpre : copy attach i ⁻¹' O ∈ 𝓝 w := (hO.preimage (continuous_copy i)).mem_nhds hwO
      obtain ⟨V, hVnhds, hVc, hVO⟩ :=
        locallyConnectedSpace_iff_connected_subsets.mp
          BernsteinNiemytzkiCorkscrew.locallyConnectedSpace w _ hpre
      refine mem_of_superset hVnhds fun z hz ↦ ?_
      have hcw : C = connectedComponentIn O (copy attach i w) :=
        connectedComponentIn_eq (show copy attach i w ∈ connectedComponentIn O x from hw)
      rw [hcw]
      exact (hVc.image _ (continuous_copy i).continuousOn).subset_connectedComponentIn
        (mem_image_of_mem _ (mem_of_mem_nhds hVnhds)) (image_subset_iff.mpr hVO)
        (mem_image_of_mem _ hz)
  exact ⟨C, hC_open.mem_nhds (mem_connectedComponentIn hxO), isPreconnected_connectedComponentIn,
    (connectedComponentIn_subset O x).trans hOU⟩

/-- If `B` is locally path connected, then `Condensed B attach` is locally path connected. -/
instance [LocallyPathConnectedSpace B] : LocallyPathConnectedSpace (Condensed B attach) := by
  let _ : LocallyPathConnectedSpace BernsteinNiemytzkiCorkscrew.Space :=
    BernsteinNiemytzkiCorkscrew.locallyPathConnectedSpace
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  let C : Set (Condensed B attach) := {y | JoinedIn O x y}
  have hC_open : IsOpen C := by
    refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
    · refine isOpen_iff_mem_nhds.mpr fun b hb ↦ ?_
      have hbO : base attach b ∈ O := hb.target_mem
      have hpre : base attach ⁻¹' O ∈ 𝓝 b := (hO.preimage continuous_base).mem_nhds hbO
      obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis b).mem_iff.mp hpre
      refine mem_of_superset hVnhds fun b' hb' ↦ ?_
      have hjoin : JoinedIn V b b' := hVpc.joinedIn b (mem_of_mem_nhds hVnhds) b' hb'
      have hmap : JoinedIn O (base attach b) (base attach b') :=
        (hjoin.map continuous_base.continuousOn).mono (image_subset_iff.mpr hVO)
      exact hb.trans hmap
    · refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
      have hwO : copy attach i w ∈ O := hw.target_mem
      have hpre : copy attach i ⁻¹' O ∈ 𝓝 w := (hO.preimage (continuous_copy i)).mem_nhds hwO
      obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis w).mem_iff.mp hpre
      refine mem_of_superset hVnhds fun z hz ↦ ?_
      have hjoin : JoinedIn V w z := hVpc.joinedIn w (mem_of_mem_nhds hVnhds) z hz
      have hmap : JoinedIn O (copy attach i w) (copy attach i z) :=
        (hjoin.map (continuous_copy i).continuousOn).mono (image_subset_iff.mpr hVO)
      exact hw.trans hmap
  have hxC : x ∈ C := JoinedIn.refl hxO
  have hCpc : IsPathConnected C := by
    refine ⟨x, hxC, fun y hy ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hy
    refine ⟨γ, fun t ↦ ?_⟩
    let δ : Path x (γ t) :=
      { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
          (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
        continuous_toFun := γ.continuous.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := by simp
        target' := by simp }
    exact ⟨δ, fun s ↦ hγ _⟩
  exact ⟨C, hC_open.mem_nhds hxC, hCpc, fun y hy ↦ hOU hy.target_mem⟩

/-- Failure of local connectedness passes from `B` to `Condensed B attach` via the open
retraction theorem. -/
theorem not_locallyConnectedSpace_of_not (hB : ¬LocallyConnectedSpace B) :
    ¬LocallyConnectedSpace (Condensed B attach) := by
  intro hX
  apply hB
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun b U hU ↦ ?_
  obtain ⟨O, hOU, hO, hbO⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hW, hpre, π, hπ, hπbase⟩ := exists_open_retraction_of_isOpen (attach := attach) hO
  have hbW : base attach b ∈ W := by simpa [← hpre] using hbO
  obtain ⟨C, hCnhds, hCc, hCW⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp hX (base attach b) W (hW.mem_nhds hbW)
  let C' : Set W := Subtype.val ⁻¹' C
  have hC'img : Subtype.val '' C' = C := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩; exact hy
    · intro hx; exact ⟨⟨x, hCW hx⟩, hx, rfl⟩
  have hC'c : IsPreconnected C' :=
    Topology.IsInducing.subtypeVal.isPreconnected_image.mp (hC'img.symm ▸ hCc)
  let D : Set B := Subtype.val '' (π '' C')
  have hDc : IsPreconnected D :=
    (hC'c.image π hπ.continuousOn).image Subtype.val continuous_subtypeVal.continuousOn
  have hDnhds : D ∈ 𝓝 b := by
    have hpreC : base attach ⁻¹' C ∈ 𝓝 b :=
      (continuous_base.tendsto b).eventually hCnhds
    refine mem_of_superset hpreC fun b' hb' ↦ ?_
    have hb'W : base attach b' ∈ W := hCW hb'
    have hb'O : b' ∈ O := hpre ▸ hb'W
    have hpi : (π ⟨base attach b', hb'W⟩).val = b' :=
      congrArg Subtype.val (hπbase ⟨b', hb'O⟩)
    exact ⟨π ⟨base attach b', hb'W⟩, ⟨⟨base attach b', hb'W⟩, hb', rfl⟩, hpi⟩
  have hDU : D ⊆ U := by
    rintro _ ⟨u, -, rfl⟩
    exact hOU u.property
  exact ⟨D, hDnhds, hDc, hDU⟩

/-- Failure of local path connectedness passes from `B` to `Condensed B attach` via the open
retraction theorem. -/
theorem not_locallyPathConnectedSpace_of_not (hB : ¬LocallyPathConnectedSpace B) :
    ¬LocallyPathConnectedSpace (Condensed B attach) := by
  intro hX
  apply hB
  refine ⟨fun b ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hbO⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hW, hpre, π, hπ, hπbase⟩ := exists_open_retraction_of_isOpen (attach := attach) hO
  have hbW : base attach b ∈ W := by simpa [← hpre] using hbO
  obtain ⟨C, ⟨hCnhds, hCpc⟩, hCW⟩ :=
    (LocallyPathConnectedSpace.path_connected_basis (base attach b)).mem_iff.mp (hW.mem_nhds hbW)
  let C' : Set W := Subtype.val ⁻¹' C
  let D : Set B := Subtype.val '' (π '' C')
  have hpreC_sub : base attach ⁻¹' C ⊆ D := by
    intro b' hb'
    have hb'W : base attach b' ∈ W := hCW hb'
    have hb'O : b' ∈ O := hpre ▸ hb'W
    have hpi : (π ⟨base attach b', hb'W⟩).val = b' :=
      congrArg Subtype.val (hπbase ⟨b', hb'O⟩)
    exact ⟨π ⟨base attach b', hb'W⟩, ⟨⟨base attach b', hb'W⟩, hb', rfl⟩, hpi⟩
  have hDnhds : D ∈ 𝓝 b :=
    mem_of_superset ((continuous_base.tendsto b).eventually hCnhds) hpreC_sub
  have hbD : b ∈ D := hpreC_sub (show base attach b ∈ C from mem_of_mem_nhds hCnhds)
  have hDpc : IsPathConnected D := by
    refine ⟨b, hbD, ?_⟩
    rintro d ⟨u, ⟨z, hzC, rfl⟩, rfl⟩
    obtain ⟨γ, hγ⟩ := hCpc.joinedIn (base attach b) (mem_of_mem_nhds hCnhds) z.val hzC
    let γW : Path ⟨base attach b, hbW⟩ z :=
      { toFun := fun t ↦ ⟨γ t, hCW (hγ t)⟩
        continuous_toFun := γ.continuous.subtype_mk _
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    let δ : Path b (π z).val :=
      { toFun := fun t ↦ (π (γW t)).val
        continuous_toFun := continuous_subtypeVal.comp (hπ.comp γW.continuous)
        source' := by
          rw [γW.source]
          exact congrArg Subtype.val (hπbase ⟨b, hbO⟩)
        target' := by
          rw [γW.target] }
    exact ⟨δ, fun t ↦ ⟨π (γW t), ⟨γW t, hγ t, rfl⟩, rfl⟩⟩
  have hDU : D ⊆ U := by
    rintro _ ⟨u, -, rfl⟩
    exact hOU u.property
  exact ⟨D, hDnhds, hDpc, hDU⟩

/-! ### Closed bands and countable metacompactness -/

/-- The disjoint union of level `n` across all corkscrew copies. -/
def bandMap (attach : (B ⊕ ℝ) → RawPoint B × RawPoint B) (n : ℤ)
    (x : Σ _ : B ⊕ ℝ, Niemytzki) : Condensed B attach :=
  copy attach x.1 (gluing.chart n x.2)

/-- Each band is a closed embedded copy of the topological disjoint sum
`Σ _ : B ⊕ ℝ, Niemytzki`. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap attach n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun i ↦ (continuous_copy i).comp (gluing.continuous_chart n))
  · rintro ⟨i, y⟩ ⟨j, z⟩ h
    change Condensed.mk (.cork i (gluing.slot n y) y) =
      Condensed.mk (.cork j (gluing.slot n z) z) at h
    obtain ⟨hi, -, hy⟩ := RawPoint.cork.inj (Condensed.mk.inj h)
    exact Sigma.ext hi (heq_of_eq hy)
  · intro C hC
    refine isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩
    · have hpre : base attach ⁻¹' (bandMap attach n '' C) = ∅ := by
        ext b
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        rintro ⟨j, z⟩ - h
        change Condensed.mk (.cork j (gluing.slot n z) z) = Condensed.mk (.base b) at h
        cases h
      rw [hpre]
      exact isClosed_empty
    · let K := gluing.chart n '' ((@Sigma.mk (B ⊕ ℝ) (fun _ ↦ Niemytzki) i) ⁻¹' C)
      let F := copy attach i ⁻¹' (bandMap attach n '' C)
      have hb : IsClosed K := (gluing.closedEmbedding_chart n).isClosedMap _
        (hC.preimage continuous_sigmaMk)
      have hbf : K ⊆ F := by
        rintro _ ⟨y, hy, rfl⟩
        exact ⟨⟨i, y⟩, hy, rfl⟩
      have hf : (F \ K).Finite := by
        apply (show ({DoubleJones.Space.neg, .pos} :
            Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
        rintro (_ | _ | ⟨k, y⟩) hx
        · simp
        · simp
        · obtain ⟨⟨j, z⟩, hz, he⟩ := hx.1
          change Condensed.mk (.cork j (gluing.slot n z) z) = Condensed.mk (.cork i k y) at he
          cases he
          exact (hx.2 ⟨_, hz, rfl⟩).elim
      change IsClosed F
      simpa only [union_sdiff_cancel hbf] using hb.union hf.isClosed

omit [TopologicalSpace B] in
/-- The base copy together with the integer bands cover `Condensed B attach`. -/
theorem range_base_union_iUnion_band :
    range (base attach) ∪ ⋃ n : ℤ, range (bandMap attach n) = univ := by
  apply eq_univ_of_forall
  rintro ⟨raw⟩
  cases raw with
  | base b => exact Or.inl ⟨b, rfl⟩
  | cork i k y =>
    obtain ⟨t, ht⟩ := gluing.surjective_quotient (.point k y)
    cases t with
    | neg => contradiction
    | pos => contradiction
    | layer n z =>
      exact Or.inr (mem_iUnion.mpr ⟨n, ⟨i, z⟩, congrArg (copy attach i) ht⟩)

/-- If `B` is countably metacompact, then `Condensed B attach` is countably metacompact. -/
theorem countablyMetacompactSpace_condensed [CountablyMetacompactSpace B] :
    CountablyMetacompactSpace (Condensed B attach) := by
  let e := Equiv.intEquivNat.symm
  let C : ℕ → Set (Condensed B attach)
    | 0 => range (base attach)
    | k + 1 => range (bandMap attach (e k))
  refine countablyMetacompactSpace_of_countable_closed_cover C ?_ ?_ ?_
  · intro k
    cases k with
    | zero => exact isClosedEmbedding_base.isClosed_range
    | succ k => exact (closedEmbedding_bandMap (e k)).isClosed_range
  · apply eq_univ_of_forall
    intro x
    rcases (range_base_union_iUnion_band (attach := attach) ▸ mem_univ x) with hx | hx
    · exact mem_iUnion.mpr ⟨0, hx⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨k, rfl⟩ := e.surjective n
      exact mem_iUnion.mpr ⟨k + 1, hn⟩
  · intro k
    cases k with
    | zero =>
      exact (Homeomorph.countablyMetacompactSpace_iff
        isClosedEmbedding_base.isEmbedding.toHomeomorph).mp inferInstance
    | succ k =>
      exact (Homeomorph.countablyMetacompactSpace_iff
        (closedEmbedding_bandMap (e k)).isEmbedding.toHomeomorph).mp
          (countablyMetacompactSpace_sigma fun _ ↦ Niemytzki.countablyMetacompactSpace)

/-- Failure of countable metacompactness passes from `B` to `Condensed B attach` via the closed
base embedding. -/
theorem not_countablyMetacompactSpace_of_not (hB : ¬CountablyMetacompactSpace B) :
    ¬CountablyMetacompactSpace (Condensed B attach) := fun _ ↦
  hB (isClosedEmbedding_base (attach := attach)).countablyMetacompactSpace

end Generic

end HewittBaseCondensation

/-- The Hewitt base condensation over a topological space `B`, attaching a `(B ⊕ ℝ)`-indexed
family of Bernstein–Niemytzki corkscrews so that every ordered pair of points is joined by the two
ideal ends of some corkscrew copy. -/
abbrev HewittBaseCondensation (B : Type) : Type :=
  HewittBaseCondensation.Condensed B (HewittBaseCondensation.pairs B)

namespace HewittBaseCondensation

variable {B : Type} [TopologicalSpace B]

omit [TopologicalSpace B] in
/-- `HewittBaseCondensation B` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton (HewittBaseCondensation B) :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- `HewittBaseCondensation B` is T₁ when `B` is T₁. -/
theorem t1Space [T1Space B] : T1Space (HewittBaseCondensation B) := inferInstance

/-- `HewittBaseCondensation B` is regular when `B` is regular. -/
theorem regularSpace [RegularSpace B] : RegularSpace (HewittBaseCondensation B) := inferInstance

/-- `HewittBaseCondensation B` is Hausdorff when `B` is T₁ and regular. -/
theorem t2Space [T1Space B] [RegularSpace B] : T2Space (HewittBaseCondensation B) := inferInstance

/-- Every continuous real-valued function on `HewittBaseCondensation B` is constant: any two
points are the images of the two ideal ends of some corkscrew copy. -/
instance stronglyConnectedSpace : StronglyConnectedSpace (HewittBaseCondensation B) := by
  refine ⟨fun f x y ↦ ?_⟩
  let i := (pairs B).symm (x.toRaw, y.toRaw)
  have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq
    (f.comp ⟨copy (pairs B) i, continuous_copy i⟩)
  change f (copy (pairs B) i .neg) = f (copy (pairs B) i .pos) at h
  simpa [i, copy] using h.symm

/-- `HewittBaseCondensation B` is path connected: any two points are joined by the continuous
image of a path between the two ideal ends of the corresponding corkscrew copy. -/
instance pathConnectedSpace : PathConnectedSpace (HewittBaseCondensation B) where
  nonempty := inferInstance
  joined x y := by
    let i := (pairs B).symm (x.toRaw, y.toRaw)
    have h := (BernsteinNiemytzkiCorkscrew.pathConnectedSpace.joined
      DoubleJones.Space.pos .neg).map (continuous_copy (attach := pairs B) i)
    simpa [i, copy] using h

/-- `HewittBaseCondensation B` is path preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace (HewittBaseCondensation B) := inferInstance

/-- `HewittBaseCondensation B` is arc connected when `B` is T₁ and regular. -/
theorem injectivelyPathConnectedSpace [T1Space B] [RegularSpace B] :
    InjectivelyPathConnectedSpace (HewittBaseCondensation B) :=
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- `HewittBaseCondensation B` is locally connected when `B` is locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace B] :
    LocallyConnectedSpace (HewittBaseCondensation B) := inferInstance

/-- `HewittBaseCondensation B` is locally path connected when `B` is locally path connected. -/
theorem locallyPathConnectedSpace [LocallyPathConnectedSpace B] :
    LocallyPathConnectedSpace (HewittBaseCondensation B) := inferInstance

/-- `HewittBaseCondensation B` is locally arc connected when `B` is T₁, regular, and locally
path connected. -/
theorem locallyInjectivelyPathConnectedSpace [T1Space B] [RegularSpace B]
    [LocallyPathConnectedSpace B] :
    LocallyInjectivelyPathConnectedSpace (HewittBaseCondensation B) :=
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- `HewittBaseCondensation B` is countably metacompact when `B` is countably metacompact. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace B] :
    CountablyMetacompactSpace (HewittBaseCondensation B) :=
  countablyMetacompactSpace_condensed

end HewittBaseCondensation

end TopologyByExample

end

end _Consolidated_010
