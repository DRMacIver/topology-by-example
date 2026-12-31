/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.BasisMultiplicityCompact
import all TopologyByExample.OpenProblems.Resolved.FilteredBase.PerfectBase
import TopologyByExample.Spaces.LadderSystemCountableCharts
import Mathlib.Tactic

/-!
# Finite neighbourhoods on compact sets in Fréchet quotient images

A point-countable cs* network on a Hausdorff Fréchet space restricts
to a point-countable system on compact sets giving neighbourhoods by
finite unions. Moreover such finite unions may be chosen to contain
all other nearby points of the compact set in their ambient interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CsLift

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A point-countable family capturing subsequences. -/
structure Net (Y : Type) [TopologicalSpace Y] where
  /-- The sets in the network. -/
  P : Set (Set Y)
  small : ∀ y, {U ∈ P | y ∈ U}.Countable
  capture : ∀ x : Y, ∀ U : Set Y, IsOpen U → x ∈ U → ∀ s : ℕ → Y,
    Tendsto s atTop (𝓝 x) → ∃ A ∈ P, x ∈ A ∧ A ⊆ U ∧ ∃ᶠ n in atTop, s n ∈ A

private theorem meet_countable {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (hc : ∀ x, {U ∈ B | x ∈ U}.Countable) (A : Set X) [SeparableSpace A] :
    {U ∈ B | (A ∩ U).Nonempty}.Countable := by
  obtain ⟨D, hd, ha⟩ := TopologicalSpace.exists_countable_dense A
  refine (hd.biUnion (t := fun x _ ↦ {U ∈ B | x.val ∈ U}) fun x _ ↦ hc _).mono ?_
  rintro U ⟨hu, x, hx, hux⟩
  obtain ⟨y, hy, hd'⟩ := ha.inter_open_nonempty (Subtype.val ⁻¹' U)
    ((hb.isOpen hu).preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hux⟩
  exact mem_iUnion₂.mpr ⟨y, hd', hu, hy⟩

/-- The images of basic open sets give the required family. -/
theorem of_quotient [T2Space Y] [MetrizableSpace X] {f : X → Y} (hf : IsQuotientMap f)
    (hs : ∀ y, SeparableSpace (f ⁻¹' {y})) : Nonempty (Net Y) := by
  classical
  obtain ⟨B, hb, hc⟩ := LadderSystems.pointCountable_of_metric (X := X)
  refine ⟨Set.image f '' B, fun y ↦ ?_, fun y U hu hy s hsy ↦ ?_⟩
  · have := hs y
    refine ((meet_countable hb hc (f ⁻¹' {y})).image (Set.image f)).mono ?_
    rintro _ ⟨⟨A, ha, rfl⟩, x, hx, rfl⟩
    exact ⟨A, ⟨ha, x, rfl, hx⟩, rfl⟩
  by_contra! h
  have miss (x : X) (hx : f x = y) : ∃ A ∈ 𝓝 x, ∀ᶠ n in atTop, s n ∉ f '' A := by
    obtain ⟨A, ha, hxa, hAU⟩ := hb.exists_subset_of_mem_open
      (show x ∈ f ⁻¹' U from mem_preimage.mpr (hx.symm ▸ hy)) (hu.preimage hf.continuous)
    exact ⟨A, (hb.isOpen ha).mem_nhds hxa, h _ ⟨A, ha, rfl⟩ ⟨x, hxa, hx⟩
      (image_subset_iff.mpr hAU)⟩
  obtain ⟨x, hx⟩ := hf.surjective y
  obtain ⟨A, ha, hA⟩ := miss x hx
  obtain ⟨N, hn⟩ := eventually_atTop.mp hA
  let S := range s \ {y}
  have hS : IsClosed S := by
    apply hf.isClosed_preimage.mp
    apply isClosed_of_closure_subset
    intro w hw
    by_contra hws
    have ew : f w = y := by
      have incl : f ⁻¹' S ⊆ f ⁻¹' insert y (range s) :=
        fun _ h' ↦ Set.mem_insert_of_mem _ h'.1
      have hw' := closure_minimal incl
        (hsy.isCompact_insert_range.isClosed.preimage hf.continuous) hw
      exact (eq_or_ne (f w) y).resolve_right fun he ↦ hws
        ⟨(mem_insert_iff.mp hw').resolve_left he, he⟩
    obtain ⟨D, hd, hm⟩ := miss w ew
    obtain ⟨m, hm'⟩ := eventually_atTop.mp hm
    have hw' : w ∉ f ⁻¹' (s '' Set.Iio m ∩ S) := fun h' ↦ hws h'.2
    have hopen := ((((Set.finite_Iio m).image s).inter_of_left S).isClosed.preimage
      hf.continuous).isOpen_compl
    obtain ⟨z, ⟨hz, hnot⟩, ⟨n, he⟩, hne⟩ := mem_closure_iff_nhds.mp hw _
      (inter_mem hd (hopen.mem_nhds hw'))
    exact hm' n (le_of_not_gt fun h' ↦ hnot ⟨⟨n, h', he⟩, ⟨n, he⟩, hne⟩) ⟨z, hz, he.symm⟩
  have hev : ∀ᶠ n in atTop, s n ∈ S := by
    filter_upwards [eventually_ge_atTop N] with n hn'
    exact ⟨mem_range_self n, fun he ↦ hn n hn' ⟨x, mem_of_mem_nhds ha, hx.trans
      (show s n = y from he).symm⟩⟩
  exact (hS.mem_of_tendsto hsy hev).2 rfl

variable [T2Space Y] [FrechetUrysohnSpace Y] (p : Net Y) {x : Y} {U : Set Y}

omit [T2Space Y] [FrechetUrysohnSpace Y] in
private theorem stages (hu : IsOpen U) (hx : x ∈ U) :
    ∃ F : ℕ → Finset (Set Y),
      (∀ n, ∀ A ∈ F n, A ∈ p.P ∧ x ∈ A ∧ A ⊆ U) ∧
      (∀ s : ℕ → Y, Tendsto s atTop (𝓝 x) →
        ∃ m, ∃ᶠ i in atTop, s i ∈ ⋃₀ (F m : Set (Set Y))) ∧
      Monotone F ∧ x ∈ ⋃₀ (F 0 : Set (Set Y)) := by
  classical
  let E := {A ∈ p.P | x ∈ A ∧ A ⊆ U}
  have he : E.Countable := by
    apply (p.small x).mono
    exact fun A h ↦ ⟨h.1, h.2.1⟩
  obtain ⟨A, ha, hxA, hau, _⟩ := p.capture _ U hu hx (fun _ ↦ x) tendsto_const_nhds
  obtain ⟨b, hb⟩ := he.exists_eq_range ⟨A, ha, hxA, hau⟩
  let F (n : ℕ) := (Finset.range (n+1)).image b
  have mem (k : ℕ) : b k ∈ F k := Finset.mem_image_of_mem _ (Finset.mem_range_succ_iff.mpr le_rfl)
  refine ⟨F, ?_, ?_, fun i j hij ↦ Finset.image_subset_image
    (Finset.range_mono (Nat.succ_le_succ hij)), mem_sUnion.mpr ⟨b 0, mem 0, ?_⟩⟩
  · intro n A hA
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hA
    exact (show b k ∈ E by rw [hb]; exact mem_range_self k)
  · intro s hs
    obtain ⟨A, hA, hax, hU, h⟩ := p.capture _ U hu hx s hs
    obtain ⟨n, rfl⟩ := (show A ∈ range b by rw [← hb]; exact ⟨hA, hax, hU⟩)
    exact ⟨n, h.mono fun _ h' ↦ mem_sUnion.mpr ⟨b n, mem n, h'⟩⟩
  · exact (show b 0 ∈ E by rw [hb]; exact mem_range_self 0).2.1

omit [T2Space Y] in
private theorem avoid {F : ℕ → Finset (Set Y)} (x : Y)
    (hf : ∀ s : ℕ → Y, Tendsto s atTop (𝓝 x) →
      ∃ m, ∃ᶠ i in atTop, s i ∈ ⋃₀ (F m : Set (Set Y))) (hm : Monotone F)
    (S : ℕ → Set Y) (ho : ∀ n, x ∉ closure (S n))
    (hs : ∀ n, ∀ y ∈ S n, y ∉ ⋃₀ (F n : Set (Set Y))) :
    x ∉ closure (⋃ n, S n) := by
  intro h
  obtain ⟨s, hsu, ht⟩ := mem_closure_iff_seq_limit.mp h
  obtain ⟨m, hfreq⟩ := hf s ht
  have hc : IsClosed (⋃ i ∈ Iio m, closure (S i)) :=
    (finite_Iio m).isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hx : x ∉ ⋃ i ∈ Iio m, closure (S i) :=
    fun h' ↦ by obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp h'; exact ho i hi
  obtain ⟨n, hn, hn'⟩ := (hfreq.and_eventually
    (ht.eventually (hc.isOpen_compl.mem_nhds hx))).exists
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hsu n)
  have hmk : m ≤ k := le_of_not_gt fun h' ↦
    hn' (mem_iUnion₂.mpr ⟨k, h', subset_closure hk⟩)
  exact hs k _ hk (sUnion_mono (hm hmk) hn)

private theorem diagonal {F : ℕ → Finset (Set Y)} (x : Y)
    (hf : ∀ s : ℕ → Y, Tendsto s atTop (𝓝 x) →
      ∃ m, ∃ᶠ i in atTop, s i ∈ ⋃₀ (F m : Set (Set Y))) (hm : Monotone F)
    (s : ℕ → Y) (ht : Tendsto s atTop (𝓝 x)) (hne : ∀ n, s n ≠ x)
    (hmiss : ∀ n, s n ∉ interior (⋃₀ (F n : Set (Set Y)))) : False := by
  choose V W hv hw hvs hwx hd using fun n ↦ t2_separation (hne n)
  let S (n : ℕ) := V n \ ⋃₀ (F n : Set (Set Y))
  apply avoid x hf hm S (fun n ↦ ?_) (fun _ _ h ↦ h.2)
  · apply isClosed_closure.mem_of_tendsto ht
    refine Eventually.of_forall fun n ↦ closure_mono (subset_iUnion S n) ?_
    refine mem_closure_iff.mpr fun A ha hsa ↦ ?_
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ A ∩ V n ⊆ ⋃₀ (F n : Set (Set Y)) from
      fun hh ↦ hmiss n (mem_interior_iff_mem_nhds.mpr (mem_of_superset
        ((ha.inter (hv n)).mem_nhds ⟨hsa, hvs n⟩) hh)))
    exact ⟨y, hy.1, hy.2, hy'⟩
  · intro h
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp h _ (hw n) (hwx n)
    exact disjoint_left.mp (hd n) hy'.1 hy

variable {K : Set Y} [CompactSpace K]

private theorem coarse (x : K) (hu : IsOpen U) (hx : x.val ∈ U) :
    ∃ F : Finset (Set Y), (∀ A ∈ F, A ∈ p.P ∧ x.val ∈ A ∧ A ⊆ U) ∧
      ∀ᶠ y : K in 𝓝 x, y.val ∈ ⋃₀ (F : Set (Set Y)) := by
  obtain ⟨F, hp, hf, hm, hx0⟩ := stages p hu hx
  by_contra! h
  let D := {z : Y | z ≠ x.val ∧ ∀ n, z ∉ interior (⋃₀ (F n : Set (Set Y)))}
  have hD : x.val ∈ closure D := by
    refine mem_closure_iff.mpr fun V hv hvx ↦ ?_
    obtain ⟨W, hw, hwc, hwV⟩ := exists_mem_nhds_isClosed_subset
      ((hv.preimage continuous_subtypeVal).mem_nhds (show x ∈ Subtype.val ⁻¹' V from hvx))
    choose s hs hmiss using fun n ↦ ((h (F n) (hp n)).and_eventually
      (show ∀ᶠ y in 𝓝 x, y ∈ W from hw)).exists
    obtain ⟨y, hy, hy'⟩ := hwc.isCompact.exists_mapClusterPt
      (u := s) (f := atTop) (le_principal_iff.mpr
        (show ∀ᶠ n in atTop, s n ∈ W from Eventually.of_forall hmiss))
    have hcl : y.val ∈ closure (⋃ n, {(s n).val}) := by
      refine mem_closure_iff.mpr fun A ha hya ↦ ?_
      obtain ⟨i, hi⟩ := (hy'.frequently ((ha.preimage continuous_subtypeVal).mem_nhds
        (show y ∈ Subtype.val ⁻¹' A from hya))).exists
      exact ⟨_, hi, mem_iUnion.mpr ⟨i, rfl⟩⟩
    refine ⟨y.val, hwV hy, fun he ↦ ?_, fun n hn ↦ ?_⟩
    · rw [he] at hcl
      refine avoid x.val hf hm (fun n ↦ {(s n).val}) ?_ ?_ hcl
      · intro n
        rw [closure_singleton]
        exact fun he' ↦ hs n ((show x.val = (s n).val from he') ▸ sUnion_mono
          (hm (Nat.zero_le n)) hx0)
      · exact fun n _ he' ↦ (show _ = (s n).val from he').symm ▸ hs n
    · obtain ⟨i, hi, hni⟩ := ((hy'.frequently
        ((isOpen_interior.preimage continuous_subtypeVal).mem_nhds hn)).and_eventually
          (eventually_ge_atTop n)).exists
      exact hs i (sUnion_mono (hm hni) (interior_subset hi))
  obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hD
  exact diagonal _ hf hm s ht (fun n ↦ (hs n).1) (fun n ↦ (hs n).2 n)

include p in
/-- A compact subspace is second countable. -/
theorem compact_small (K : Set Y) [CompactSpace K] : SecondCountableTopology K := by
  classical
  let P := Set.preimage (Subtype.val : K → Y) '' p.P
  apply HasPointCountableBase.secondCountable_of_compact
  apply ProfilePerfectBase.criterion (P := P)
  · rintro x _ ⟨U, hu, rfl⟩ hx
    obtain ⟨F, hf, hc⟩ := coarse p x hu hx
    refine ⟨F.image (Set.preimage Subtype.val), ?_, mem_interior_iff_mem_nhds.mpr ?_, ?_⟩
    · intro A hA
      obtain ⟨V, hV, rfl⟩ := Finset.mem_image.mp hA
      exact ⟨⟨V, (hf _ hV).1, rfl⟩, (hf _ hV).2.1⟩
    · filter_upwards [hc] with y hy
      obtain ⟨A, hA, ha⟩ := mem_sUnion.mp hy
      exact mem_sUnion.mpr ⟨_, Finset.mem_image_of_mem _ hA, ha⟩
    · refine sUnion_subset fun A hA ↦ ?_
      obtain ⟨V, hV, rfl⟩ := Finset.mem_image.mp hA
      exact preimage_mono (hf _ hV).2.2
  · intro x
    refine ((p.small x.val).image (Set.preimage Subtype.val)).mono ?_
    rintro _ ⟨⟨A, ha, rfl⟩, hx⟩
    exact ⟨A, ⟨ha, hx⟩, rfl⟩

omit [CompactSpace K] in
/-- Away from the centre a finite list captures whole ambient neighbourhoods. -/
theorem frame [SecondCountableTopology K] (x : K) (hu : IsOpen U) (hx : x.val ∈ U) :
    ∃ F : Finset (Set Y), (∀ A ∈ F, A ∈ p.P ∧ x.val ∈ A ∧ A ⊆ U) ∧ F.Nonempty ∧
      ∀ᶠ y : K in 𝓝 x, y ≠ x → y.val ∈ interior (⋃₀ (F : Set (Set Y))) := by
  obtain ⟨F, hp, hf, hm, hx0⟩ := stages p hu hx
  obtain ⟨A, ha, _⟩ := mem_sUnion.mp hx0
  by_contra! h
  obtain ⟨W, hw⟩ := (𝓝 x).exists_antitone_basis
  choose s hs hmiss using fun n ↦
    ((h (F n) (hp n) ⟨A, hm (Nat.zero_le n) ha⟩).and_eventually
      (show ∀ᶠ y in 𝓝 x, y ∈ W n from hw.mem n)).exists
  have ht : Tendsto s atTop (𝓝 x) := by
    refine tendsto_def.mpr fun V hv ↦ ?_
    obtain ⟨n, hn⟩ := hw.mem_iff.mp hv
    exact (eventually_ge_atTop n).mono fun i hi ↦ hn (hw.antitone hi (hmiss i))
  exact diagonal _ hf hm _ (continuous_subtypeVal.continuousAt.tendsto.comp ht)
    (fun i e ↦ (hs i).1 (Subtype.ext e)) (fun i ↦ (hs i).2)

end TopologyByExample.OpenProblems.Resolved.CsLift
