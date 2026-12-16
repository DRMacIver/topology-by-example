/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Sapirovskii.PiCharacterTightness
public import TopologyByExample.Theorems.UniformCone

/-!
# Countable π-character and open maps

Open subspaces and continuous open images inherit countable π-character.
A nonisolated point of countable π-character lies in the closure of a
countable set missing the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Sapirovskii

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The new point in a closed extension forms an open dense singleton. -/
theorem CountablePiWeight.closedExtension : CountablePiWeight (ClosedExtension X) := by
  constructor
  refine ⟨_, ⟨?_, ?_⟩, countable_singleton {ClosedExtension.point}⟩
  · rintro _ rfl
    exact ⟨ClosedExtension.isOpen_singleton_point, singleton_nonempty _⟩
  · exact fun _ hu hn ↦ ⟨_, rfl,
      singleton_subset_iff.mpr (ClosedExtension.point_mem_of_isOpen hu hn)⟩

namespace CountablePiCharacter

private theorem push (h : CountablePiCharacter X) {f : X → Y}
    (hc : Continuous f) (ho : IsOpenMap f) (x : X) :
    ∃ B : Set (Set Y), IsLocalPiBase (f x) B ∧ B.Countable := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.image f)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨ho b (hb b hbb).1, (hb b hbb).2.image f⟩
  · intro u hu hx
    obtain ⟨b, hbb, hsub⟩ := hr _ (hu.preimage hc) hx
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hsub⟩

private theorem pull (h : CountablePiCharacter Y) {f : X → Y}
    (hc : Continuous f) (ho : IsOpenMap f) (hi : Function.Injective f) :
    CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out (f x)
  let C := {b ∈ B | b ⊆ range f}
  have hC : C.Countable := hn.mono fun _ h ↦ h.1
  refine ⟨_, ⟨?_, ?_⟩, hC.image (Set.preimage f)⟩
  · rintro _ ⟨b, ⟨hbb, hsub⟩, rfl⟩
    obtain ⟨y, hy⟩ := (hb b hbb).2
    obtain ⟨z, rfl⟩ := hsub hy
    exact ⟨(hb b hbb).1.preimage hc, z, hy⟩
  · intro u hu hx
    obtain ⟨b, hbb, hsub⟩ := hr _ (ho u hu) (mem_image_of_mem _ hx)
    refine ⟨_, mem_image_of_mem _ (show b ∈ C from
      ⟨hbb, hsub.trans (image_subset_range _ _)⟩), ?_⟩
    exact (preimage_mono hsub).trans (preimage_image_eq _ hi).subset

/-- Countable π-character is summandwise. -/
theorem sum : CountablePiCharacter (X ⊕ Y) ↔ CountablePiCharacter X ∧ CountablePiCharacter Y := by
  constructor
  · exact fun h ↦ ⟨pull h continuous_inl isOpenMap_inl Sum.inl_injective,
      pull h continuous_inr isOpenMap_inr Sum.inr_injective⟩
  · rintro ⟨h, k⟩
    constructor
    rintro (x | y)
    · exact push h continuous_inl isOpenMap_inl x
    · exact push k continuous_inr isOpenMap_inr y

/-- Products of local π-base members give a countable local π-base. -/
theorem prod (h : CountablePiCharacter X) (k : CountablePiCharacter Y) :
    CountablePiCharacter (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  obtain ⟨C, ⟨hc, hs⟩, hm⟩ := k.out y
  refine ⟨_, ⟨?_, ?_⟩, (hn.prod hm).image (fun p ↦ p.1 ×ˢ p.2)⟩
  · rintro _ ⟨⟨b, c⟩, ⟨hbb, hcc⟩, rfl⟩
    exact ⟨(hb b hbb).1.prod (hc c hcc).1, (hb b hbb).2.prod (hc c hcc).2⟩
  · intro u hu hxy
    obtain ⟨v, w, hv, hw, hxv, hyw, hsub⟩ := isOpen_prod_iff.mp hu x y hxy
    obtain ⟨b, hbb, hbs⟩ := hr _ hv hxv
    obtain ⟨c, hcc, hcs⟩ := hs _ hw hyw
    exact ⟨_, mem_image_of_mem _ (show (b, c) ∈ B ×ˢ C from ⟨hbb, hcc⟩),
      (prod_mono hbs hcs).trans hsub⟩

/-- A nonempty second factor makes the first projection an open surjection. -/
theorem fst [Nonempty Y] (h : CountablePiCharacter (X × Y)) : CountablePiCharacter X :=
  ⟨fun x ↦ push h continuous_fst isOpenMap_fst (x, Classical.arbitrary Y)⟩

/-- A nonempty first factor makes the second projection an open surjection. -/
theorem snd [Nonempty X] (h : CountablePiCharacter (X × Y)) : CountablePiCharacter Y :=
  ⟨fun y ↦ push h continuous_snd isOpenMap_snd (Classical.arbitrary X, y)⟩

/-- The new point in an open extension has only the entire space as a neighbourhood. -/
theorem openExtension : CountablePiCharacter (OpenExtension X) ↔ CountablePiCharacter X := by
  have hf := OpenExtension.isOpenEmbedding_some (X := X)
  refine ⟨fun h ↦ pull h hf.continuous hf.isOpenMap hf.injective, fun h ↦ ?_⟩
  constructor
  intro z
  cases z with
  | coe x => exact push h hf.continuous hf.isOpenMap x
  | point =>
    refine ⟨_, ⟨?_, ?_⟩, countable_singleton univ⟩
    · rintro _ rfl
      exact ⟨isOpen_univ, univ_nonempty⟩
    · exact fun _ hu hx ↦ ⟨_, rfl, (OpenExtension.eq_univ_of_isOpen_of_point_mem hu hx).ge⟩

/-- The original space is open in its one-point compactification. -/
theorem onePoint (h : CountablePiCharacter (OnePoint X)) : CountablePiCharacter X :=
  pull h OnePoint.continuous_coe OnePoint.isOpenEmbedding_coe.isOpenMap OnePoint.coe_injective

/-- The new point sees all but finitely many members of any infinite sequence
of distinct points of the original space. -/
theorem cofinitePoint : CountablePiCharacter (CofinitePoint X) ↔ CountablePiCharacter X := by
  have hf := CofinitePoint.openEmbedding (X := X)
  refine ⟨fun h ↦ pull h hf.continuous hf.isOpenMap hf.injective, fun h ↦ ?_⟩
  constructor
  intro z
  cases z with
  | base x => exact push h hf.continuous hf.isOpenMap x
  | point =>
    rcases finite_or_infinite X with hfin | hinf
    · have ho : IsOpen ({CofinitePoint.point} : Set (CofinitePoint X)) := by
        constructor
        · have he : (CofinitePoint.base : X → CofinitePoint X) ⁻¹' {CofinitePoint.point} =
              ∅ := by ext x; simp
          rw [he]
          exact isOpen_empty
        · intro _
          refine (finite_range (CofinitePoint.base (X := X))).subset ?_
          rintro (_ | x) hx
          · exact (hx rfl).elim
          · exact ⟨x, rfl⟩
      refine ⟨_, ⟨?_, ?_⟩, countable_singleton {CofinitePoint.point}⟩
      · rintro _ rfl
        exact ⟨ho, singleton_nonempty _⟩
      · exact fun _ _ hx ↦ ⟨_, rfl, singleton_subset_iff.mpr hx⟩
    let f := Infinite.natEmbedding X
    choose B hb hn using fun n ↦ push h hf.continuous hf.isOpenMap (f n)
    refine ⟨⋃ n, B n, ⟨?_, ?_⟩, countable_iUnion hn⟩
    · intro b hmem
      obtain ⟨n, hbn⟩ := mem_iUnion.mp hmem
      exact (hb n).1 _ hbn
    · intro U hu hp
      have hex : ∃ n, CofinitePoint.base (f n) ∈ U := by
        by_contra! hh
        apply infinite_range_of_injective (hf.injective.comp f.injective)
        exact (hu.2 hp).subset (by rintro _ ⟨n, rfl⟩; exact hh n)
      obtain ⟨n, hnu⟩ := hex
      obtain ⟨b, hbn, hbu⟩ := (hb n).2 _ hu hnu
      exact ⟨b, mem_iUnion.mpr ⟨n, hbn⟩, hbu⟩

/-- The cylinder is open and the apex has a countable basis of uniform strips. -/
theorem uniformCone : CountablePiCharacter (UniformCone X) ↔ CountablePiCharacter X := by
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  have hf := UniformCone.isOpenEmbedding_of (X := X)
  refine ⟨fun h ↦ fst (pull h hf.continuous hf.isOpenMap hf.injective), fun h ↦ ?_⟩
  constructor
  intro z
  cases z with
  | some p => exact push (h.prod of_first) hf.continuous hf.isOpenMap p
  | none =>
    let B (n : ℕ) := {z : UniformCone X | UniformCone.height z < 1 / ((n : ℝ) + 1)}
    refine ⟨range B, ⟨?_, ?_⟩, countable_range _⟩
    · rintro _ ⟨n, rfl⟩
      refine ⟨isOpen_lt UniformCone.continuous_height continuous_const, UniformCone.apex, ?_⟩
      change (0 : ℝ) < 1 / ((n : ℝ) + 1)
      positivity
    · intro u hu hx
      obtain ⟨ε, he, hsub⟩ := UniformCone.exists_strip_subset (hu.mem_nhds hx)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
      exact ⟨B n, mem_range_self n, fun z hz ↦ hsub (lt_trans hz hn)⟩

/-- For a countable power, use all finite products of local π-base members. -/
theorem power : CountablePiCharacter (ℕ → X) ↔ CountablePiCharacter X := by
  constructor
  · exact fun h ↦ ⟨fun x ↦ push h (continuous_apply 0) (isOpenMap_eval 0) (fun _ ↦ x)⟩
  intro h
  constructor
  intro z
  choose B hb hn using fun i ↦ h.out (z i)
  have hc (i : ℕ) : Countable (B i) := (hn i).to_subtype
  let box (F : Finset ℕ) (b : ∀ i : F, B i) : Set (ℕ → X) :=
    ⋂ i : F, (fun p : ℕ → X ↦ p i) ⁻¹' (b i).val
  refine ⟨⋃ F, range (box F), ⟨?_, ?_⟩, countable_iUnion fun F ↦ countable_range (box F)⟩
  · intro u hu
    obtain ⟨F, b, rfl⟩ := mem_iUnion.mp hu
    refine ⟨isOpen_iInter_of_finite (fun i ↦
      ((hb i).1 _ (b i).property).1.preimage (continuous_apply i.val)), ?_⟩
    choose p hp using fun i : F ↦ ((hb i).1 _ (b i).property).2
    refine ⟨fun i ↦ if hi : i ∈ F then p ⟨i, hi⟩ else z i, mem_iInter.mpr fun i ↦ ?_⟩
    change (if hi : i.val ∈ F then p ⟨i.val, hi⟩ else z i) ∈ (b i).val
    rw [dite_eq_left i.property]
    exact hp i
  · intro u hu hz
    obtain ⟨F, v, hv, hsub⟩ := isOpen_pi_iff.mp hu z hz
    choose b hmem hle using fun i : F ↦
      (hb i).2 _ (hv i i.property).1 (hv i i.property).2
    refine ⟨_, mem_iUnion.mpr ⟨F, fun i ↦ ⟨b i, hmem i⟩, rfl⟩, ?_⟩
    exact fun y hy ↦ hsub fun i hi ↦ hle ⟨i, hi⟩ (mem_iInter.mp hy ⟨i, hi⟩)

private theorem accumulation [h : CountablePiCharacter X] {x : X}
    (hx : ¬ IsOpen ({x} : Set X)) :
    ∃ A : Set X, A.Countable ∧ x ∉ A ∧ x ∈ closure A := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  have hex (b : B) : ∃ y ∈ b.val, y ≠ x := by
    by_contra! hh
    obtain ⟨y, hy⟩ := (hb _ b.property).2
    have he : b.val = {x} :=
      Subset.antisymm (fun z hz ↦ hh z hz) (singleton_subset_iff.mpr ((hh y hy) ▸ hy))
    exact hx (he ▸ (hb _ b.property).1)
  choose f hf hne using hex
  have : Countable B := hn.to_subtype
  refine ⟨range f, countable_range f, ?_, mem_closure_iff.mpr ?_⟩
  · exact fun ⟨b, he⟩ ↦ hne b he
  · intro u hu hx
    obtain ⟨b, hbb, hsub⟩ := hr u hu hx
    exact ⟨_, hsub (hf ⟨b, hbb⟩), mem_range_self _⟩

/-- Closedness of countable sets forces every point of countable π-character to be isolated. -/
theorem discrete [CountablePiCharacter X] [h : CountableSetsClosed X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  by_contra hx
  obtain ⟨A, hn, hnot, hcl⟩ := accumulation hx
  exact hnot ((h.out A hn).closure_eq ▸ hcl)

/-- In a well-based T₁ space a countable local π-base gives a countable neighbourhood base. -/
theorem first_of_wellBased [CountablePiCharacter X] [RadialMore.WellBased X] [T1Space X] :
    FirstCountableTopology X := by
  constructor
  intro x
  by_cases hx : IsOpen ({x} : Set X)
  · rw [isOpen_singleton_iff_nhds_eq_pure x |>.mp hx]
    exact isCountablyGenerated_pure x
  obtain ⟨A, hn, hnot, hcl⟩ := accumulation hx
  obtain ⟨I, -, _, _, B, hB⟩ := RadialMore.WellBased.out x
  have hex (a : A) : ∃ i, B i ⊆ {a.val}ᶜ := by
    have hne : x ≠ a.val := fun e ↦ hnot (e.symm ▸ a.property)
    obtain ⟨i, hi⟩ := hB.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hne)
    exact ⟨i, hi⟩
  choose j hj using hex
  have : Countable A := hn.to_subtype
  have hb : (𝓝 x).HasBasis (fun _ : A ↦ True) (fun a ↦ B (j a)) := by
    rw [hasBasis_iff]
    intro u
    refine ⟨fun hu ↦ ?_, fun ⟨a, _, ha⟩ ↦ mem_of_superset (hB.mem _) ha⟩
    obtain ⟨i, hi⟩ := hB.mem_iff.mp hu
    obtain ⟨a, hai, ha⟩ := mem_closure_iff_nhds.mp hcl (B i) (hB.mem i)
    have hle : i ≤ j ⟨a, ha⟩ :=
      le_of_not_gt fun hlt ↦ hj ⟨a, ha⟩ (hB.antitone hlt.le hai) rfl
    exact ⟨⟨a, ha⟩, trivial, (hB.antitone hle).trans hi⟩
  exact hb.isCountablyGenerated

end CountablePiCharacter

/-- Chains of open sets give hereditary connectedness for the Scott ordinal. -/
theorem OmegaOneSuccScottSpace.hereditarilyConnected :
    HereditarilyConnectedSpace OmegaOneSuccScottSpace := by
  apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
  intro U hu V hv _
  by_cases h : U ⊆ V
  · exact Or.inl h
  obtain ⟨x, hx, hnx⟩ := not_subset.mp h
  refine Or.inr fun y hy ↦ ?_
  rcases le_total x.val y.val with hle | hle
  · exact specLE_iff_forall_isOpen.mp (specLE_iff.mpr hle) _ hu hx
  · exact (hnx (specLE_iff_forall_isOpen.mp (specLE_iff.mpr hle) _ hv hy)).elim

/-- Countably many open tails cannot refine every neighbourhood of the top ordinal. -/
theorem OmegaOneSuccScottSpace.not_piCharacter : ¬ CountablePiCharacter OmegaOneSuccScottSpace := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out ⟨⊤⟩
  have : Countable B := hn.to_subtype
  have hex (U : B) :
      ∃ a : OmegaOne, (⟨(a : WithTop OmegaOne)⟩ : OmegaOneSuccScottSpace) ∈ U.val := by
    obtain ⟨hu, hne⟩ := hb _ U.property
    rcases hu with hu | hu | ⟨b, hu⟩
    · exact (hne.ne_empty hu).elim
    · exact ⟨⊥, by rw [hu]; exact mem_univ _⟩
    · refine ⟨Order.succ b, ?_⟩
      rw [hu]
      exact WithTop.coe_lt_coe.mpr (Order.lt_succ b)
  choose a ha using hex
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  let W := {x : OmegaOneSuccScottSpace | (c : WithTop OmegaOne) < x.val}
  have hw : IsOpen W := Or.inr (Or.inr ⟨c, rfl⟩)
  obtain ⟨U, hu, hs⟩ := hr W hw (WithTop.coe_lt_top c)
  have hca : a ⟨U, hu⟩ ≤ c := hc (mem_range_self _)
  have he : (c : WithTop OmegaOne) < (a ⟨U, hu⟩ : WithTop OmegaOne) := hs (ha ⟨U, hu⟩)
  exact (not_lt_of_ge hca) (WithTop.coe_lt_coe.mp he)

/-- The Stone–Čech compactification of the discrete continuum has an ultrafilter
with no countable local π-base. -/
theorem StoneCechUncountable.not_piCharacter : ¬ CountablePiCharacter (Ultrafilter ℝ) := by
  let F : Filter ℝ := {
    sets := {s | sᶜ.Countable}
    univ_sets := by simp
    sets_of_superset := fun hs hst ↦ hs.mono (compl_subset_compl.mpr hst)
    inter_sets := by
      intro s t hs ht
      change (s ∩ t)ᶜ.Countable
      rw [compl_inter]
      exact hs.union ht
  }
  have : F.NeBot := by
    rw [Filter.neBot_iff]
    intro he
    have hempty : (∅ : Set ℝ) ∈ F := by rw [he]; simp
    change (∅ : Set ℝ)ᶜ.Countable at hempty
    rw [compl_empty, countable_univ_iff] at hempty
    exact not_countable hempty
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out (Ultrafilter.of F)
  have : Countable B := hn.to_subtype
  choose a ha using fun U : B ↦
    denseRange_pure.exists_mem_open (hb _ U.property).1 (hb _ U.property).2
  have hc : (range a)ᶜ ∈ F := by
    change (range a)ᶜᶜ.Countable
    rw [compl_compl]
    exact countable_range _
  obtain ⟨U, hu, hs⟩ := hr _ (ultrafilter_isOpen_basic (range a)ᶜ) (Ultrafilter.of_le F hc)
  exact (show a ⟨U, hu⟩ ∉ range a from hs (ha ⟨U, hu⟩)) (mem_range_self _)

/-- Šapirovskiĭ's π-character bound at countable tightness. -/
theorem CountablePiCharacter.of_compact [CompactSpace X] [T2Space X] [CountablyTightSpace X] :
    CountablePiCharacter X :=
  ⟨exists_countable_isLocalPiBase_of_countablyTightSpace⟩

namespace PointGames

/-- A nonempty open subset of the Σ-product permits the value one outside
a finite set of coordinates. -/
private theorem exists_finite_exceptional {U : Set (sigmaGroup ℝ)} (hu : IsOpen U)
    (hne : U.Nonempty) : ∃ F : Finset ℝ, ∀ i ∉ F, ∃ z ∈ U, z.val i = 1 := by
  classical
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨z, hz⟩ := hne
  obtain ⟨F, w, hw, hsub⟩ := isOpen_pi_iff.mp hv z.val hz
  refine ⟨F, fun i hi ↦ ?_⟩
  let g := Function.update z.val i 1
  have hg : {j | g j ≠ 0}.Countable := by
    have hs : {j | z.val j ≠ 0}.Countable := z.property
    refine (hs.insert i).mono fun j hj ↦ ?_
    by_cases he : j = i
    · exact Or.inl he
    · exact Or.inr (by simpa only [mem_ofPred_eq, g, Function.update_of_ne he] using hj)
  refine ⟨⟨g, hg⟩, hsub ?_, Function.update_self _ _ _⟩
  intro j hj
  have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
  change g j ∈ w j
  simpa only [g, Function.update_of_ne hji] using (hw j hj).2

/-- No countable family of finite supports suffices for a local π-base at zero. -/
theorem sigma_not_piCharacter : ¬ CountablePiCharacter (sigmaGroup ℝ) := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out 0
  have : Countable B := hn.to_subtype
  choose F hF using fun U : B ↦ exists_finite_exceptional (hb _ U.property).1 (hb _ U.property).2
  have hcount : (⋃ U, (↑(F U) : Set ℝ)).Countable :=
    countable_iUnion fun U ↦ (F U).countable_toSet
  have hex : ∃ i : ℝ, i ∉ ⋃ U, (↑(F U) : Set ℝ) := by
    by_contra! he
    exact not_countable (countable_univ_iff.mp (hcount.mono fun i _ ↦ he i))
  obtain ⟨i, hi⟩ := hex
  have ho : IsOpen {x : sigmaGroup ℝ | x.val i < 1} :=
    isOpen_lt ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  obtain ⟨U, hu, hsub⟩ := hr _ ho (show (0 : ℝ) < 1 from zero_lt_one)
  obtain ⟨z, hz, he⟩ := hF ⟨U, hu⟩ i (fun hi' ↦ hi (mem_iUnion.mpr ⟨_, hi'⟩))
  exact (show z.val i < 1 from hsub hz).ne he

end PointGames

end TopologyByExample
