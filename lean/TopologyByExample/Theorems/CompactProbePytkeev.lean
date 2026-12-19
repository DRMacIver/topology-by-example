/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.DeltaPytkeev
import TopologyByExample.Spaces.OmegaOne
import Mathlib.Topology.Separation.Regular

/-!
# The Pytkeev property from compact Hausdorff tests

If the target has countable tightness, closure detected by a compact Hausdorff
test yields a countable family of infinite sets refining the neighbourhoods of
the image point, unless a singleton already witnesses the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PytkeevSpace

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]
  {A : Set X} {x : X} {f : K → X} {p : K}

private def Refines (A : Set X) (x : X) : Prop :=
  ∃ B : ℕ → Set X, (∀ n, B n ⊆ A ∧ (B n).Infinite) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U

private theorem of_countable_family {S : Set (Set X)} (hs : S.Countable)
    (hb : ∀ B ∈ S, B ⊆ A ∧ B.Infinite)
    (hr : ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ S, B ⊆ U) : Refines A x := by
  obtain ⟨B, hB, -⟩ := hr univ isOpen_univ (mem_univ x)
  have : Countable S := hs
  have : Nonempty S := ⟨⟨B, hB⟩⟩
  obtain ⟨d, hd⟩ := exists_surjective_nat S
  refine ⟨fun i ↦ d i, fun i ↦ hb _ (d i).property, fun U ho hx ↦ ?_⟩
  obtain ⟨D, hD, hdu⟩ := hr U ho hx
  obtain ⟨n, hn⟩ := hd ⟨D, hD⟩
  exact ⟨n, by simp only [hn]; exact hdu⟩

private def tr (f : K → X) (A : Set X) (E : Set K) : Set X :=
  {a ∈ A | ∃ z ∈ E, a ⤳ f z}

private theorem large (hf : Continuous f) (hp : p ∈ closure (f ⁻¹' {z | ∃ a ∈ A, a ⤳ z}))
    (hn : ∀ a ∈ A, ¬ a ⤳ f p) (E : Set K) (he : E ∈ 𝓝 p) : (tr f A E).Infinite := by
  intro h
  have hc : p ∈ closure ((f ⁻¹' {z | ∃ a ∈ A, a ⤳ z}) ∩ E) :=
    ((mem_closure_iff_frequently.mp hp).and_eventually
      (show ∀ᶠ z in 𝓝 p, z ∈ E from he)).mem_closure
  have hmem : f p ∈ ⋃ a ∈ tr f A E, closure ({a} : Set X) := by
    refine closure_minimal ?_ ((h.isClosed_biUnion fun _ _ ↦ isClosed_closure).preimage hf) hc
    rintro z ⟨⟨a, ha, hz⟩, hez⟩
    exact mem_iUnion₂.mpr ⟨a, ⟨ha, z, hez, hz⟩, specializes_iff_mem_closure.mp hz⟩
  obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.mp hmem
  exact hn a ha.1 (specializes_iff_mem_closure.mpr hpa)

-- Keep infinitely many points outside the next neighbourhood in every large trace.
omit [TopologicalSpace K] in
private theorem escape (ha : A.Countable) (hn : ¬ Refines A x)
    (S : Set (Set K)) (hs : S.Countable) (f : K → X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ D ⊆ S, D.Finite → (tr f A (⋂₀ D)).Infinite →
      (tr f A ((f ⁻¹' U)ᶜ ∩ ⋂₀ D)).Infinite := by
  let T := {D : Set (Set K) | (D.Finite ∧ D ⊆ S) ∧ (tr f A (⋂₀ D)).Infinite}
  let L := {F : Set X | F.Finite ∧ F ⊆ A}
  let R (t : Set (Set K) × Set X) := tr f A (⋂₀ t.1) \ t.2
  have ht : T.Countable := (countable_ofPred_finite_subset hs).mono fun _ h ↦ h.1
  have hl : L.Countable := countable_ofPred_finite_subset ha
  have hb : ¬ ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ R '' (T ×ˢ L), B ⊆ U := by
    intro h
    refine hn (of_countable_family ((ht.prod hl).image R) ?_ h)
    rintro _ ⟨⟨D, F⟩, ⟨hd, hF⟩, rfl⟩
    exact ⟨fun _ hh ↦ hh.1.1, hd.2.sdiff hF.1⟩
  push Not at hb
  obtain ⟨U, ho, hx, hmiss⟩ := hb
  refine ⟨U, ho, hx, fun D hd hfin hi hbad ↦ ?_⟩
  let F := tr f A ((f ⁻¹' U)ᶜ ∩ ⋂₀ D)
  have hh : (D, F) ∈ T ×ˢ L := ⟨⟨⟨hfin, hd⟩, hi⟩, ⟨hbad, fun _ h ↦ h.1⟩⟩
  apply hmiss _ (mem_image_of_mem R hh)
  rintro a ⟨⟨haa, z, hz, hsp⟩, han⟩
  by_contra hnu
  exact han ⟨haa, z, ⟨fun h ↦ hnu (hsp.mem_open ho h), hz⟩, hsp⟩

private def options (f : K → X) (P : Set (Set X × Set K)) : Set (Set K) :=
  ⋃ w ∈ P, {w.2, (f ⁻¹' w.1)ᶜ}

private def Good (f : K → X) (p : K) (A : Set X) (P : Set (Set X × Set K))
    (w : Set X × Set K) : Prop :=
  IsOpen w.1 ∧ w.2 ∈ 𝓝 p ∧ IsClosed w.2 ∧ w.2 ⊆ f ⁻¹' w.1 ∧
    ∀ D ⊆ options f P, D.Finite → (tr f A (⋂₀ D)).Infinite →
      (tr f A ((f ⁻¹' w.1)ᶜ ∩ ⋂₀ D)).Infinite

private theorem stages [T2Space K] [CompactSpace K] (hf : Continuous f) (ha : A.Countable)
    (hn : ¬ Refines A (f p)) :
    ∃ W : OmegaOne → Set X × Set K, ∀ i, Good f p A (W '' Iio i) (W i) := by
  classical
  have step (P : Set (Set X × Set K)) (hp : P.Countable) : ∃ w, Good f p A P w := by
    have hopt : (options f P).Countable :=
      hp.biUnion fun _ _ ↦ (countable_singleton _).insert _
    obtain ⟨U, ho, hx, h⟩ := escape ha hn _ hopt f
    obtain ⟨C, hc, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
      ((ho.preimage hf).mem_nhds (x := p) hx)
    exact ⟨(U, C), ho, hc, hcl, hs, h⟩
  choose! g hg using step
  let W : OmegaOne → Set X × Set K := (wellFounded_lt (α := OmegaOne)).fix
    (fun a rec ↦ g (range fun b : Iio a ↦ rec b b.property))
  refine ⟨W, fun a ↦ ?_⟩
  have he : W a = g (range fun b : Iio a ↦ W b) := WellFounded.fix_eq _ _ _
  rw [he, image_eq_range]
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact hg _ (countable_range _)

-- At each cut, take the closed neighbourhoods before it and the closed
-- complements from it onwards. Every finite intersection has infinite trace.
private theorem cut [CompactSpace K] (hf : Continuous f)
    (hl : ∀ E ∈ 𝓝 p, (tr f A E).Infinite)
    {W : OmegaOne → Set X × Set K} (hw : ∀ i, Good f p A (W '' Iio i) (W i))
    (δ : OmegaOne) :
    ∃ q : K, (∀ i < δ, q ∈ (W i).2) ∧ ∀ i ≥ δ, f q ∉ (W i).1 := by
  classical
  let R (i : OmegaOne) := if i < δ then (W i).2 else (f ⁻¹' (W i).1)ᶜ
  have hc (i) : IsClosed (R i) := by
    unfold R
    split
    · exact (hw i).2.2.1
    · exact ((hw i).1.preimage hf).isClosed_compl
  have hi (s : Finset OmegaOne) : (tr f A (⋂₀ (R '' (s : Set OmegaOne)))).Infinite := by
    refine s.induction_on_max (by simpa using hl univ univ_mem) ?_
    intro a t ht ih
    by_cases ha : a < δ
    · apply hl
      rw [sInter_image]
      refine (biInter_mem (Finset.finite_toSet _)).mpr ?_
      intro i hi
      have hid : i < δ := by
        rcases Finset.mem_insert.mp hi with rfl | hit
        · exact ha
        · exact (ht i hit).trans ha
      rw [show R i = (W i).2 from ite_eq_left hid]
      exact (hw i).2.1
    rw [Finset.coe_insert, image_insert_eq, sInter_insert,
      show R a = (f ⁻¹' (W a).1)ᶜ from ite_eq_right ha]
    apply (hw a).2.2.2.2 _ _ (t.finite_toSet.image R) ih
    rintro _ ⟨i, hi, rfl⟩
    refine mem_iUnion₂.mpr ⟨W i, mem_image_of_mem W (ht i hi : i ∈ Iio a), ?_⟩
    unfold R
    split <;> simp
  have hn : (⋂ i, R i).Nonempty := by
    apply CompactSpace.iInter_nonempty hc
    intro s
    obtain ⟨a, -, z, hz, -⟩ := (hi s).nonempty
    rw [sInter_image] at hz
    exact ⟨z, hz⟩
  obtain ⟨q, hq⟩ := hn
  refine ⟨q, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · simpa only [R, ite_eq_left hi] using mem_iInter.mp hq i
  · simpa only [R, ite_eq_right (not_lt.mpr hi), mem_compl_iff, mem_preimage] using
      mem_iInter.mp hq i

variable [CountablyTightSpace X]

-- A cluster point in the test space projects to a closure point of the
-- images. Each countable subfamily of those images misses a neighbourhood.
private theorem probe [CompactSpace K] [T2Space K] (hf : Continuous f) (ha : A.Countable)
    (hp : p ∈ closure (f ⁻¹' {z | ∃ a ∈ A, a ⤳ z})) (hn : ∀ a ∈ A, ¬ a ⤳ f p) :
    Refines A (f p) := by
  by_contra h
  obtain ⟨W, hw⟩ := stages hf ha h
  choose q hq hmiss using cut hf (large hf hp hn) hw
  obtain ⟨r, hr⟩ := exists_clusterPt_of_compactSpace (Filter.map q atTop)
  have hc : MapClusterPt r atTop q := hr
  have hr' : f r ∈ closure (range (f ∘ q)) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨i, hi⟩ := (mapClusterPt_iff_frequently.mp hc _
      ((ho.preimage hf).mem_nhds (x := r) hu)).exists
    exact ⟨_, hi, mem_range_self i⟩
  obtain ⟨B, hb, hbc, hbr⟩ := CountablyTightSpace.out _ _ hr'
  choose idx hidx using fun b : B ↦ hb b.property
  have : Countable B := hbc
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
  have hra : r ∈ (W a).2 := by
    by_contra hnr
    obtain ⟨i, hi, hai⟩ := ((mapClusterPt_iff_frequently.mp hc _
      ((hw a).2.2.1.isOpen_compl.mem_nhds hnr)).and_eventually (eventually_gt_atTop a)).exists
    exact hi (hq i a hai)
  obtain ⟨x, hxu, hxb⟩ := mem_closure_iff.mp hbr _ (hw a).1 ((hw a).2.2.2.1 hra)
  have he : f (q (idx ⟨x, hxb⟩)) = x := hidx ⟨x, hxb⟩
  exact hmiss _ a (ha (mem_range_self ⟨x, hxb⟩)) (he.symm ▸ hxu)

variable [CompactlyGeneratedSpace X]

private theorem accumulate (ha : A.Countable) (hx : x ∈ closure A)
    (hn : ∀ a ∈ A, ¬ a ⤳ x) : x ∈ closure {y | Refines A y} := by
  refine mem_closure_iff.mpr fun U ho hxu ↦ ?_
  let D := {z | ∃ a ∈ A, a ⤳ z}
  have hnc : ¬ IsClosed (D ∪ Uᶜ) := by
    intro hd
    have he := closure_minimal (show A ⊆ D ∪ Uᶜ from
      fun a h ↦ Or.inl ⟨a, h, specializes_refl _⟩) hd hx
    obtain ⟨a, ha, hax⟩ := he.resolve_right (fun h ↦ h hxu)
    exact hn _ ha hax
  by_contra h
  apply hnc
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
  refine isClosed_of_closure_subset fun p hp ↦ ?_
  by_contra hn
  have hp' : f p ∈ U := not_not.mp fun hnu ↦ hn (Or.inr hnu)
  rw [preimage_union, closure_union, preimage_compl,
    ((ho.preimage hf).isClosed_compl).closure_eq] at hp
  refine h ⟨f p, hp', probe hf ha (hp.resolve_right fun hn ↦ hn hp') ?_⟩
  exact fun a ha hs ↦ hn (Or.inl ⟨a, ha, hs⟩)

/-- In a compactly generated space of countable tightness, each closure
point not witnessed by a singleton admits a countable Pytkeev family. -/
theorem of_probe_closure (hx : x ∈ closure A) (hn : ∀ a ∈ A, ¬ a ⤳ x) :
    ∃ B : ℕ → Set X, (∀ n, B n ⊆ A ∧ (B n).Infinite) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U := by
  obtain ⟨D, hd, hdc, hxd⟩ := CountablyTightSpace.out _ _ hx
  obtain ⟨C, hc, hcc, hxc⟩ := CountablyTightSpace.out _ _
    (accumulate hdc hxd fun _ h ↦ hn _ (hd h))
  have : Countable C := hcc
  have h (y : C) : Refines D y.val := hc y.property
  unfold Refines at h
  choose B hb hr using h
  apply of_countable_family (countable_iUnion fun y : C ↦ countable_range (B y))
  · intro E he
    obtain ⟨y, hy⟩ := mem_iUnion.mp he
    obtain ⟨i, rfl⟩ := hy
    exact ⟨(hb y i).1.trans hd, (hb y i).2⟩
  intro U ho hu
  obtain ⟨y, hy, hyc⟩ := mem_closure_iff.mp hxc _ ho hu
  obtain ⟨i, hi⟩ := hr ⟨y, hyc⟩ _ ho hy
  exact ⟨_, mem_iUnion.mpr ⟨⟨y, hyc⟩, mem_range_self i⟩, hi⟩

/-- A compactly generated T₁ space of countable tightness is Pytkeev. -/
theorem of_compactlyGenerated [T1Space X] : PytkeevSpace X := by
  constructor
  intro A x hx hn
  exact of_probe_closure hx fun _ ha hs ↦ hn (hs.eq ▸ ha)

end TopologyByExample.PytkeevSpace
