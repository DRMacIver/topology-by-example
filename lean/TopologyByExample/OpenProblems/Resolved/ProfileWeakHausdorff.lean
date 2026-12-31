/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.WeakBaseQuestion
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.BasisMultiplicityCompact
import Mathlib.Tactic

/-!
# Point-countable weak bases under finite-to-one closed maps

With a T₁ source and Hausdorff target the preservation question has a
positive answer. Around each fibre choose one basic weak neighborhood at
each point, avoiding the rest of the fibre. Within their union there are
smaller basic sets whose entire saturations still lie in that union.
For each smaller set there are only countably many choices of the original
family, by counting indispensable members of finite covers of its saturation.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.WeakHausdorff

open SpmAndArxivSurveys BasisMultiplicity

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {B : X → Set (Set X)} {f : X → Y}

private theorem local_seq (hb : IsWeakBase B) (hc : IsPointCountableSet (⋃ x, B x))
    (x : X) : ∃ s : ℕ → Set X, (∀ n, ∃ U ∈ B x, U ⊆ s n) ∧
      ∀ V, IsOpen V → x ∈ V → ∀ᶠ n in atTop, s n ⊆ V := by
  let b : FilterBasis X := ⟨B x, (hb.1 x).1, fun hA hC ↦ (hb.1 x).2.2 _ hA _ hC⟩
  have h : (B x).Countable :=
    by
      refine (hc x).mono ?_
      intro U hu
      exact ⟨mem_iUnion.mpr ⟨x, hu⟩, (hb.1 x).2.1 _ hu⟩
  have : b.filter.IsCountablyGenerated :=
    (show b.filter.HasCountableBasis (· ∈ B x) id from ⟨b.hasBasis, h⟩).isCountablyGenerated
  obtain ⟨s, hs⟩ := b.filter.exists_antitone_basis
  refine ⟨s, fun n ↦ b.mem_filter_iff.mp (hs.mem n), fun V hv hx ↦ ?_⟩
  obtain ⟨k, hk⟩ := hs.mem_iff.mp (b.mem_filter_iff.mpr ((hb.2 V).mp hv x hx))
  filter_upwards [eventually_ge_atTop k] with n hn
  exact (hs.antitone hn).trans hk

variable [T1Space X] [T2Space Y]

/-- An assigned weak neighborhood along the fibre contains the saturation
of an assigned basic weak neighborhood at each point of the fibre. -/
private theorem shrink (hb : IsWeakBase B) (hc : IsPointCountableSet (⋃ x, B x))
    (h : Continuous f) (hf : IsClosedMap f) {x : X} {W : Set X}
    (hw : ∀ u, f u = f x → ∃ V ∈ B u, V ⊆ W) :
    ∃ U ∈ B x, f ⁻¹' (f '' U) ⊆ W := by
  by_contra! hn
  obtain ⟨s, hs, hv⟩ := local_seq hb hc x
  have bad (n : ℕ) : ∃ z : X, f z ∈ f '' s n ∧ z ∉ W := by
    obtain ⟨U, hu, hus⟩ := hs n
    obtain ⟨z, hz, hnz⟩ := not_subset.mp (hn U hu)
    exact ⟨z, image_mono hus hz, hnz⟩
  choose z hz hnz using bad
  have ht : Tendsto (f ∘ z) atTop (𝓝 (f x)) := by
    refine tendsto_nhds.mpr fun V ho hm ↦ ?_
    filter_upwards [hv _ (ho.preimage h) hm] with n hsub
    exact image_subset_iff.mpr hsub (hz n)
  have hW : ∀ u, f u = f x → u ∈ W := by
    intro u he
    obtain ⟨V, hv, hV⟩ := hw u he
    exact hV ((hb.1 u).2.1 _ hv)
  have hd : IsClosed (range z) := by
    apply isOpen_compl_iff.mp
    apply (hb.2 _).mpr
    intro u hu
    by_cases e : f u = f x
    · obtain ⟨V, hv, hV⟩ := hw u e
      refine ⟨V, hv, ?_⟩
      rintro _ hm ⟨n, rfl⟩
      exact hnz n (hV hm)
    obtain ⟨V, T, hv, ht', huV, hxT, hdis⟩ := t2_separation e
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ht (ht'.mem_nhds hxT))
    let E := z '' Iio N
    have hE : IsClosed E := ((finite_Iio N).image z).isClosed
    have huE : u ∉ E := fun h ↦ hu (image_subset_range _ _ h)
    obtain ⟨A, ha, hA⟩ := (hb.2 _).mp ((hv.preimage h).inter hE.isOpen_compl)
      u ⟨huV, huE⟩
    refine ⟨A, ha, ?_⟩
    rintro _ hm ⟨n, rfl⟩
    rcases lt_or_ge n N with hn | hn
    · exact (hA hm).2 (mem_image_of_mem z hn)
    · exact disjoint_left.mp hdis (hA hm).1 (hN n hn)
  have hx : f x ∈ (f '' range z)ᶜ := by
    rintro ⟨_, ⟨n, rfl⟩, e⟩
    exact hnz n (hW _ e)
  obtain ⟨n, hn⟩ := (ht.eventually ((hf _ hd).isOpen_compl.eventually_mem hx)).exists
  exact hn ⟨_, mem_range_self n, rfl⟩


private def packed (f : X → Y) (B : X → Set (Set X)) (U : Set X) :=
  ⋃ n, Essential (⋃ x, B x) (f ⁻¹' (f '' U)) n

private def basic (f : X → Y) (B : X → Set (Set X)) (F : Finset (Set X)) : Set Y :=
  {y | ∃ U ∈ ⋃ x, B x, y ∈ f '' U ∧ f ⁻¹' (f '' U) ⊆ ⋃₀ (F : Set (Set X)) ∧
    (F : Set (Set X)) ⊆ packed f B U}

private def allows (f : X → Y) (B : X → Set (Set X)) (y : Y) (W : Set Y) :=
  ∀ x, f x = y → ∃ U ∈ B x, U ⊆ f ⁻¹' W

private def nbds (f : X → Y) (B : X → Set (Set X)) (y : Y) :=
  {W : Set Y | W ∈ range (basic f B) ∧ allows f B y W}

private theorem small (hb : IsWeakBase B) (hc : IsPointCountableSet (⋃ x, B x))
    (h : Continuous f) (hf : IsClosedMap f) (hfin : ∀ y, (f ⁻¹' {y}).Finite)
    {y : Y} {T : Set Y} (ht : allows f B y T) :
    ∃ W ∈ nbds f B y, W ⊆ T := by
  classical
  let K := f ⁻¹' {y}
  have hk : K.Finite := hfin y
  have : Fintype K := hk.fintype
  have step (x : K) : ∃ U ∈ B x, U ⊆ f ⁻¹' T ∧ ∀ z ∈ K, z ∈ U → z = x.val := by
    obtain ⟨U, hu, hU⟩ := ht x x.property
    obtain ⟨V, hv, hV⟩ := (hb.2 _).mp (hk.sdiff (t := {x.val})).isClosed.isOpen_compl
      x.val (fun hm ↦ hm.2 rfl)
    obtain ⟨W, hw, hW⟩ := (hb.1 x).2.2 _ hu _ hv
    exact ⟨W, hw, fun z hz ↦ hU (hW hz).1, fun z hz hzw ↦
      by_contra fun hn ↦ hV (hW hzw).2 ⟨hz, hn⟩⟩
  choose V hv hV huniq using step
  let F := Finset.univ.image V
  have hm (x : K) : V x ∈ F := Finset.mem_image.mpr ⟨x, Finset.mem_univ _, rfl⟩
  have hcov (x : K) : V x ⊆ ⋃₀ (F : Set (Set X)) := subset_sUnion_of_mem (hm x)
  refine ⟨basic f B F, ⟨mem_range_self _, ?_⟩, ?_⟩
  · intro x hx
    have hl : ∀ u, f u = f x → ∃ W ∈ B u, W ⊆ ⋃₀ (F : Set (Set X)) := by
      intro u hu
      let v : K := ⟨u, hu.trans hx⟩
      exact ⟨V v, hv v, hcov v⟩
    obtain ⟨U, hu, hU⟩ := shrink hb hc h hf hl
    refine ⟨U, hu, fun t htu ↦ ⟨U, mem_iUnion.mpr ⟨x, hu⟩, mem_image_of_mem _ htu, hU, ?_⟩⟩
    intro W hw
    obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hw
    refine mem_iUnion.mpr ⟨F.card, F, le_rfl, ?_, fun z hz ↦ mem_sUnion.mp (hU hz),
      hm v, v.val, ⟨x, (hb.1 x).2.1 _ hu, hx.trans (show f v.val = y from v.property).symm⟩,
      ?_⟩
    · intro Z hz
      obtain ⟨w, -, rfl⟩ := Finset.mem_image.mp hz
      exact mem_iUnion.mpr ⟨_, hv w⟩
    · intro Z hz hZ
      obtain ⟨w, -, rfl⟩ := Finset.mem_image.mp hz
      exact congrArg V (Subtype.ext (huniq w v v.property hZ).symm)
  · rintro _ ⟨U, -, ⟨x, hx, rfl⟩, hs, -⟩
    obtain ⟨W, hw, hW⟩ := mem_sUnion.mp (hs (mem_image_of_mem f hx))
    obtain ⟨w, -, rfl⟩ := Finset.mem_image.mp hw
    exact hV w hW


/-- The separated variant of TBE-OP-4375. -/
public theorem preservation (h : Continuous f) (hf : IsClosedMap f) (hs : Surjective f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite)
    (hw : ∃ B : X → Set (Set X), IsWeakBase B ∧ IsPointCountableSet (⋃ x, B x)) :
    ∃ C : Y → Set (Set Y), IsWeakBase C ∧ IsPointCountableSet (⋃ y, C y) := by
  obtain ⟨B, hb, hc⟩ := hw
  have ho {V : Set Y} (hv : IsOpen V) {y : Y} (hy : y ∈ V) : allows f B y V :=
    fun x hx ↦ (hb.2 _).mp (hv.preimage h) x (show f x ∈ V from hx.symm ▸ hy)
  refine ⟨nbds f B, ⟨fun y ↦ ⟨?_, ?_, ?_⟩, fun V ↦ ⟨?_, ?_⟩⟩, fun y ↦ ?_⟩
  · obtain ⟨W, hw, -⟩ := small hb hc h hf hfin (ho isOpen_univ (mem_univ y))
    exact ⟨W, hw⟩
  · intro W hw
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨U, hu, hU⟩ := hw.2 x rfl
    exact hU ((hb.1 x).2.1 _ hu)
  · intro U hu V hv
    refine small hb hc h hf hfin fun x hx ↦ ?_
    obtain ⟨A, ha, hA⟩ := hu.2 x hx
    obtain ⟨D, hd, hD⟩ := hv.2 x hx
    obtain ⟨E, he, hE⟩ := (hb.1 x).2.2 _ ha _ hd
    exact ⟨E, he, fun z hz ↦ ⟨hA (hE hz).1, hD (hE hz).2⟩⟩
  · exact fun hv y hy ↦ small hb hc h hf hfin (ho hv hy)
  · intro hv
    have hpre : IsOpen (f ⁻¹' V) := by
      apply (hb.2 _).mpr
      intro x hx
      obtain ⟨W, hw, hW⟩ := hv _ hx
      obtain ⟨U, hu, hU⟩ := hw.2 x rfl
      exact ⟨U, hu, hU.trans (preimage_mono hW)⟩
    have hcl := hf _ hpre.isClosed_compl
    rwa [← preimage_compl, image_preimage_eq _ hs, isClosed_compl_iff] at hcl
  · let D (U : Set X) := {F : Finset (Set X) | (F : Set (Set X)) ⊆ packed f B U}
    have hd (U : Set X) : (D U).Countable := by
      have hk : (packed f B U).Countable := countable_iUnion (countable_essential hc _)
      refine ((countable_ofPred_finite_subset hk).preimage
        (f := fun F : Finset (Set X) ↦ (F : Set (Set X))) Finset.coe_injective).mono ?_
      exact fun F hF ↦ ⟨F.finite_toSet, hF⟩
    refine (((hfin y).countable.biUnion fun x _ ↦ (hc x).biUnion
      fun U _ ↦ hd U).image (basic f B)).mono ?_
    rintro _ ⟨hW, hy⟩
    obtain ⟨z, ⟨F, rfl⟩, -⟩ := mem_iUnion.mp hW
    obtain ⟨U, hu, ⟨x, hx, he⟩, -, hp⟩ := hy
    exact ⟨F, mem_iUnion₂.mpr ⟨x, he, mem_iUnion₂.mpr ⟨U, ⟨hu, hx⟩, hp⟩⟩, rfl⟩

/-- The Hausdorff version in Lin and Zhang, Question 2.6. -/
public theorem op11772 : LinZhangHausdorffPointCountableWeakBaseFiniteToOneClosedImage := by
  intro A B _ _ _ _ g h hc hs hf hw
  exact preservation h hc hs hf hw

assert_standard_axioms preservation
assert_standard_axioms op11772

end TopologyByExample.OpenProblems.Resolved.WeakHausdorff
