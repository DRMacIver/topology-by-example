/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottProductCore
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.ExtremallyDisconnected

/-!
# Specialisation in countable powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Monotone convergence descends along continuous retractions. -/
theorem dSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (he : Function.LeftInverse r s) [DSpace Y] : DSpace X where
  t0 := by
    have : T0Space Y := DSpace.t0
    exact (he.isEmbedding hr hs).t0Space
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨y, hy, hc⟩ := DSpace.exists_lub_and_mem_closure _ (hn.image s)
      (directed_image_spec hs hd)
    have hh : r y ∈ closure D := by
      have := image_closure_subset_closure_image hr (mem_image_of_mem r hc)
      rwa [image_image, show (fun x ↦ r (s x)) = id from funext he, image_id] at this
    refine ⟨_, ⟨fun x hx ↦ ?_, fun z hz ↦ ?_⟩, hh⟩
    · simpa only [he x] using (hy.1 _ (mem_image_of_mem s hx)).map hr
    · exact closure_minimal (show D ⊆ closure {z} from fun x hx ↦ hz x hx) isClosed_closure hh

section Pi

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

private theorem le_pi {x y : ∀ i, Z i} :
    SpecLE x y ↔ ∀ i, SpecLE (x i) (y i) := by
  simp only [specLE_iff_specializes, specializes_pi]

private theorem lub_pi {D : Set (∀ i, Z i)} {s : ∀ i, Z i} :
    IsSpecLUB D s ↔ ∀ i, IsSpecLUB ((fun f ↦ f i) '' D) (s i) := by
  classical
  constructor
  · intro h i
    refine ⟨?_, fun z hz ↦ ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact le_pi.mp (h.1 x hx) i
    have hu : SpecLE s (Function.update s i z) := by
      apply h.2
      intro x hx
      apply le_pi.mpr
      intro j
      by_cases hji : j = i
      · subst j
        simpa using hz (x i) ⟨x, hx, rfl⟩
      simpa [hji] using le_pi.mp (h.1 x hx) j
    simpa using le_pi.mp hu i
  intro h
  refine ⟨fun x hx ↦ le_pi.mpr fun i ↦ (h i).1 _ ⟨x, hx, rfl⟩, fun z hz ↦ le_pi.mpr fun i ↦ ?_⟩
  apply (h i).2
  rintro _ ⟨x, hx, rfl⟩
  exact le_pi.mp (hz x hx) i

private theorem closure_of_directed_pi {D : Set (∀ i, Z i)} (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) {x : ∀ i, Z i}
    (hc : ∀ i, x i ∈ closure ((fun f ↦ f i) '' D)) : x ∈ closure D := by
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hu
  have hits (J : Finset ι) (hJ : J ⊆ I) : ∃ f ∈ D, ∀ i ∈ J, f i ∈ V i := by
    classical
    induction J using Finset.induction_on with
    | empty =>
      obtain ⟨z, hz⟩ := hn
      exact ⟨z, hz, by simp⟩
    | @insert i J hi ih =>
      obtain ⟨f, hf, hf'⟩ := ih (Finset.Subset.trans (Finset.subset_insert i J) hJ)
      obtain ⟨hoi, hxi⟩ := hv i (hJ (Finset.mem_insert_self i J))
      obtain ⟨_, hgi, g, hg, rfl⟩ := mem_closure_iff.mp (hc i) _ hoi hxi
      obtain ⟨z, hz, hfz, hgz⟩ := hd f hf g hg
      refine ⟨z, hz, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · exact specLE_iff_forall_isOpen.mp (le_pi.mp hgz _) _ hoi hgi
      exact specLE_iff_forall_isOpen.mp (le_pi.mp hfz j) _ (hv j (hJ hj)).1 (hf' j hj')
  obtain ⟨f, hf, hf'⟩ := hits I (Finset.Subset.refl _)
  exact ⟨f, hsub hf', hf⟩

/-- Arbitrary products preserve monotone convergence. -/
theorem dSpace_pi [∀ i, DSpace (Z i)] : DSpace (∀ i, Z i) where
  t0 := by
    have : ∀ i, T0Space (Z i) := fun _ ↦ DSpace.t0
    infer_instance
  exists_lub_and_mem_closure D hn hd := by
    choose x hx hc using fun i : ι ↦ DSpace.exists_lub_and_mem_closure _
      (hn.image fun f ↦ f i) (directed_image_spec (continuous_apply i) hd)
    exact ⟨x, lub_pi.mpr hx, closure_of_directed_pi hn hd hc⟩

end Pi

/-- A countable power is a d-space exactly when its factor is. -/
theorem dSpace_countablePower_iff : DSpace (ℕ → X) ↔ DSpace X :=
  ⟨fun _ ↦ dSpace_of_retract (fun x _ ↦ x) (fun f ↦ f (0 : ℕ))
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply _) (fun _ ↦ rfl),
    fun _ ↦ dSpace_pi⟩

private theorem fresh {x : ℕ → X} {U : Set (ℕ → X)} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ n, ∀ y : X, Function.update x n y ∈ U := by
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hu
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  refine ⟨n, fun y ↦ hsub fun i hi ↦ ?_⟩
  have : i ≠ n := by rintro rfl; exact hn hi
  simpa [this] using (hv i hi).2

/-- Local closedness of points in a countable power is equivalent to T₁ of the factor. -/
theorem tdSpace_countablePower_iff : TDSpace (ℕ → X) ↔ T1Space X := by
  refine ⟨fun h ↦ t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ ?_,
    fun _ ↦ tdSpace_of_t1Space⟩
  let f : ℕ → X := fun _ ↦ x
  obtain ⟨U, F, ho, hc, he⟩ := h.isLocallyClosed_singleton f
  have hf : f ∈ U ∩ F := by rw [← he]; exact mem_singleton _
  obtain ⟨n, hn⟩ := fresh ho hf.1
  have hspec : f ⤳ Function.update f n y := by
    apply specializes_pi.mpr
    intro i
    by_cases hi : i = n
    · subst i; simpa [f] using hxy
    simpa [hi] using specializes_refl (f i)
  have heq : Function.update f n y = f := show Function.update f n y ∈ ({f} : Set (ℕ → X)) by
    rw [he]
    exact ⟨hn _, hspec.mem_closed hc hf.2⟩
  simpa [f] using congrFun heq.symm n

private theorem open_of_scott_power [ScottTopologySpace (ℕ → X)] {U : Set X}
    (h : IsScottOpenSpec U) : IsOpen U := by
  let p : (ℕ → X) → X := fun f ↦ f 0
  have ho : IsOpen (p ⁻¹' U) := by
    apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr fun f hf g hfg ↦
      isSaturated_iff_forall_specLE.mp h.1 _ hf _ (le_pi.mp hfg 0), ?_⟩
    intro D hn hd s hs hu
    obtain ⟨_, ⟨f, hf, rfl⟩, hm⟩ := h.2 _ (hn.image p)
      (directed_image_spec (continuous_apply 0) hd) _ (lub_pi.mp hs 0) hu
    exact ⟨f, hf, hm⟩
  exact ho.preimage (show Continuous (fun x : X ↦ fun _ : ℕ ↦ x) from
    continuous_pi fun _ ↦ continuous_id)

/-- The Scott topology on a countable power forces the Scott topology on its factor. -/
theorem scott_of_countablePower (h : ScottTopologySpace (ℕ → X)) :
    ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨fun (ho : IsOpen U) ↦ ⟨IsOpen.isSaturated ho, ?_⟩, open_of_scott_power⟩
    intro D hn hd s hs hu
    let c : X → ℕ → X := fun x _ ↦ x
    have hcs : Continuous c := continuous_pi fun _ ↦ continuous_id
    have ha : IsSpecLUB (c '' D) (c s) := by
      apply lub_pi.mpr
      intro i
      rw [image_image, show (fun x ↦ c x i) = id from rfl, image_id]
      exact hs
    have hU := (h.isOpen_iff_isScottOpenSpec _).mp (ho.preimage (continuous_apply (0 : ℕ)))
    obtain ⟨_, ⟨x, hx, rfl⟩, hxu⟩ := hU.2 _ (hn.image c) (directed_image_spec hcs hd) _ ha hu
    exact ⟨x, hx, hxu⟩

/-- A Scott countable power has an ultraconnected factor. Distinct modifications of a
constant sequence would otherwise generate disjoint principal lower sets whose union
is Scott closed but misses its limit. -/
theorem ultraconnected_of_scott_countablePower (h : ScottTopologySpace (ℕ → X)) :
    UltraconnectedSpace X := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro a b
  by_contra hab
  let f : ℕ → X := fun _ ↦ a
  let g (n : ℕ) := Function.update f n b
  have disj {x : ℕ → X} {m n : ℕ} (hm : SpecLE x (g m)) (hn : SpecLE x (g n)) :
      m = n := by
    by_contra hne
    apply hab
    refine ⟨x n, specLE_iff_specializes.mp ?_, specLE_iff_specializes.mp ?_⟩
    · simpa [g, f, Ne.symm hne] using le_pi.mp hm n
    simpa [g] using le_pi.mp hn n
  let U := {x | ¬∃ n, SpecLE x (g n)}
  have ho : IsOpen U := by
    apply (h.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
    · rintro x hx y hxy ⟨n, hn⟩
      exact hx ⟨n, hxy.trans hn⟩
    intro D hn hd s hs hu
    by_contra hbad
    have inside (x) (hx : x ∈ D) : ∃ n, SpecLE x (g n) :=
      by_contra fun h' ↦ hbad ⟨x, hx, h'⟩
    obtain ⟨x, hx⟩ := hn
    obtain ⟨n, hxn⟩ := inside x hx
    refine hu ⟨n, hs.2 _ fun y hy ↦ ?_⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    obtain ⟨m, hm⟩ := inside z hz
    rw [disj hxn (hxz.trans hm)]
    exact hyz.trans hm
  have hf : f ∈ U := by
    rintro ⟨n, hn⟩
    apply hab
    exact ⟨a, specializes_refl _, specLE_iff_specializes.mp (by simpa [g, f] using le_pi.mp hn n)⟩
  obtain ⟨n, hn⟩ := fresh ho hf
  exact hn b ⟨n, specLE_refl _⟩


private theorem sat_pi {x y : ℕ → X} :
    x ∈ saturation {y} ↔ ∀ i, x i ∈ saturation {y i} := by
  simp only [saturation_singleton_eq, mem_ofPred_eq, le_pi]

private theorem principal_box [CompactSpace X] [UltraconnectedSpace X] (strong : Prop)
    (hh : ∀ V : Set X, IsOpen V → ∀ a ∈ V, ∃ b ∈ V, a ∈ interior (saturation {b}) ∧
      (strong → IsOpen (saturation {b}))) (U : Set (ℕ → X)) (ho : IsOpen U) (x : ℕ → X)
    (hx : x ∈ U) : ∃ y ∈ U, x ∈ interior (saturation {y}) ∧
      (strong → IsOpen (saturation {y})) := by
  have : Nonempty X := ⟨x 0⟩
  obtain ⟨b, hb⟩ := exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace (X := X)
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hx
  choose a ha ha' ha'' using fun i hi ↦ hh _ (hv i hi).1 _ (hv i hi).2
  let y : ℕ → X := fun i ↦ if hi : i ∈ I then a i hi else b
  have he : saturation {y} = (I : Set ℕ).pi (fun i ↦ saturation {y i}) := by
    ext z
    rw [sat_pi]
    refine ⟨fun h i _ ↦ h i, fun h i ↦ ?_⟩
    by_cases hi : i ∈ I
    · exact h i hi
    simpa [y, hi, saturation_singleton_eq] using specLE_iff_specializes.mpr (hb (z i))
  refine ⟨y, hsub fun i hi ↦ ?_, ?_, ?_⟩
  · simpa [y, show i ∈ I from hi] using ha i hi
  · rw [he]
    let W := fun i ↦ interior (saturation {y i})
    have hw := isOpen_set_pi (s := W) I.finite_toSet (fun _ _ ↦ isOpen_interior)
    have hs : (I : Set ℕ).pi W ⊆ (I : Set ℕ).pi (fun i ↦ saturation {y i}) :=
      fun _ hz i hi ↦ interior_subset (hz i hi)
    apply interior_maximal hs hw
    intro i hi
    simpa [W, y, show i ∈ I from hi] using ha' i hi
  · intro h
    rw [he]
    exact isOpen_set_pi I.finite_toSet fun i hi ↦ by
      simpa [y, show i ∈ I from hi] using ha'' i hi h

private theorem least_of_cPower (h : CSpace (ℕ → X)) [Nonempty X] :
    ∃ b : X, ∀ x : X, x ⤳ b := by
  obtain ⟨y, -, hy⟩ := h.exists_mem_interior_saturation univ isOpen_univ
    (fun _ ↦ Classical.arbitrary X) trivial
  obtain ⟨n, hn⟩ := fresh isOpen_interior hy
  refine ⟨y n, fun x ↦ ?_⟩
  have hh := sat_pi.mp (interior_subset (hn x)) n
  simpa [saturation_singleton_eq, specLE_iff_specializes] using hh

private theorem compact_ultra_of_cPower (h : CSpace (ℕ → X)) :
    CompactSpace X ∧ UltraconnectedSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨inferInstance, ultraconnectedSpace_iff_exists_specializes.mpr
      fun x ↦ isEmptyElim x⟩
  | inr hn =>
    obtain ⟨b, hb⟩ := least_of_cPower h
    have he : saturation {b} = univ :=
      eq_univ_of_forall fun x ↦ mem_saturation_iff.mpr ⟨b, rfl, specLE_iff_specializes.mpr (hb x)⟩
    exact ⟨⟨he ▸ IsCompact.saturation (isCompact_singleton (x := b))⟩,
      ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ⟨b, hb x, hb y⟩⟩

private theorem proj_sat (y : ℕ → X) :
    (fun x : ℕ → X ↦ x 0) '' saturation {y} = saturation {y 0} := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    exact sat_pi.mp hx 0
  intro z hz
  refine ⟨Function.update y 0 z, sat_pi.mpr fun i ↦ ?_, by simp⟩
  by_cases hi : i = 0
  · subst i; simpa using hz
  simpa [hi] using mem_saturation_singleton (y i)

/-- Countable powers with a base of open principal upper sets. -/
theorem bSpace_countablePower_iff :
    BSpace (ℕ → X) ↔ BSpace X ∧ CompactSpace X ∧ UltraconnectedSpace X := by
  constructor
  · intro h
    refine ⟨⟨fun U ho x hx ↦ ?_⟩, compact_ultra_of_cPower cSpace_of_bSpace⟩
    obtain ⟨y, hy, hy', hh⟩ := h.exists_open_saturation _
      (ho.preimage (continuous_apply (0 : ℕ))) (fun _ ↦ x) hx
    refine ⟨y 0, hy, ?_, sat_pi.mp hh 0⟩
    rw [← proj_sat]
    exact isOpenMap_eval 0 _ hy'
  rintro ⟨h, _, _⟩
  refine ⟨fun U ho x hx ↦ ?_⟩
  have hh (V : Set X) (hv : IsOpen V) (a : X) (ha : a ∈ V) :
      ∃ b ∈ V, a ∈ interior (saturation {b}) ∧ (True → IsOpen (saturation {b})) := by
    obtain ⟨b, hb, hb', hm⟩ := h.exists_open_saturation V hv a ha
    exact ⟨b, hb, hb'.interior_eq.symm ▸ hm, fun _ ↦ hb'⟩
  obtain ⟨y, hy, hy', hyo⟩ := principal_box True hh U ho x hx
  exact ⟨y, hy, hyo trivial, interior_subset hy'⟩

/-- Countable powers with a neighbourhood base of principal upper sets. -/
theorem cSpace_countablePower_iff :
    CSpace (ℕ → X) ↔ CSpace X ∧ CompactSpace X ∧ UltraconnectedSpace X := by
  constructor
  · intro h
    refine ⟨⟨fun U ho x hx ↦ ?_⟩, compact_ultra_of_cPower h⟩
    obtain ⟨y, hy, hy'⟩ := h.exists_mem_interior_saturation _
      (ho.preimage (continuous_apply (0 : ℕ))) (fun _ ↦ x) hx
    refine ⟨y 0, hy, ?_⟩
    rw [← proj_sat, mem_interior_iff_mem_nhds]
    exact (isOpenMap_eval 0).image_mem_nhds (mem_interior_iff_mem_nhds.mp hy')
  rintro ⟨h, _, _⟩
  refine ⟨fun U ho x hx ↦ ?_⟩
  have hh (V : Set X) (hv : IsOpen V) (a : X) (ha : a ∈ V) :
      ∃ b ∈ V, a ∈ interior (saturation {b}) ∧ (False → IsOpen (saturation {b})) := by
    obtain ⟨b, hb, hm⟩ := h.exists_mem_interior_saturation V hv a ha
    exact ⟨b, hb, hm, False.elim⟩
  obtain ⟨y, hy, hy', -⟩ := principal_box False hh U ho x hx
  exact ⟨y, hy, hy'⟩


/-- A product of indiscrete factors is indiscrete. -/
theorem indiscrete_countablePower (h : IndiscreteTopology X) : IndiscreteTopology (ℕ → X) :=
  indiscrete_iff_forall_inseparable.mpr fun _ _ ↦
    (specializes_pi.mpr fun _ ↦ (Inseparable.all _ _).specializes).antisymm
      (specializes_pi.mpr fun _ ↦ (Inseparable.all _ _).specializes)

private theorem indiscrete_of_shift
    (h : ∀ U : Set X, IsOpen U → ∀ a ∈ U, ∀ b : X, b ∈ U) : IndiscreteTopology X :=
  indiscrete_iff_forall_inseparable.mpr fun x y ↦
    (specLE_iff_specializes.mp (specLE_iff_forall_isOpen.mpr fun U ho hy ↦ h U ho y hy x)).antisymm
      (specLE_iff_specializes.mp (specLE_iff_forall_isOpen.mpr fun U ho hx ↦ h U ho x hx y))

/-- A countable power which is a P-space has an indiscrete factor. -/
theorem indiscrete_of_pSpace_countablePower (h : PSpace (ℕ → X)) : IndiscreteTopology X := by
  apply indiscrete_of_shift
  intro U ho a ha b
  let V (n : ℕ) := {f : ℕ → X | f n ∈ U}
  have hv : IsOpen (⋂ n, V n) := PSpace.isOpen_iInter V fun n ↦ ho.preimage (continuous_apply n)
  obtain ⟨n, hn⟩ := fresh (x := fun _ ↦ a) hv (mem_iInter.mpr fun _ ↦ ha)
  simpa [V] using mem_iInter.mp (hn b) n

/-- A Noetherian countable power has an indiscrete factor. -/
theorem indiscrete_of_noetherian_countablePower (h : NoetherianSpace (ℕ → X)) :
    IndiscreteTopology X := by
  apply indiscrete_of_shift
  intro U ho a ha b
  let V (n : ℕ) := {f : ℕ → X | f n ∈ U}
  obtain ⟨I, hi⟩ := (NoetherianSpace.isCompact (⋃ n, V n)).elim_finite_subcover V
    (fun n ↦ ho.preimage (continuous_apply n)) Subset.rfl
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  let f := Function.update (fun _ : ℕ ↦ b) n a
  have hf : f ∈ V n := by simpa [V, f] using ha
  obtain ⟨i, him, hfi⟩ := mem_iUnion₂.mp (hi (mem_iUnion.mpr ⟨n, hf⟩))
  have hne : i ≠ n := by rintro rfl; exact hn him
  simpa [V, f, hne] using hfi


private theorem mixed_cylinders {f : X → Y} {a b : X} {U V : Set Y}
    (hu : IsOpen U) (hv : IsOpen V) (ha : f a ∈ U) (hb : f b ∈ V) (hd : Disjoint U V) :
    ∃ A B : Set (ℕ → Y), IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' A) ∧
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' B) := by
  let S (W : Set Y) := ⋃ n : ℕ, ((Finset.range n : Set ℕ).pi fun _ ↦ U) ∩
    {z : ℕ → Y | z n ∈ V} ∩ {z : ℕ → Y | z (n+1) ∈ W}
  have hopen (W) (hw : IsOpen W) : IsOpen (S W) :=
    isOpen_iUnion fun n ↦ ((isOpen_set_pi (Finset.range n).finite_toSet fun _ _ ↦ hu).inter
      (hv.preimage (continuous_apply n))).inter (hw.preimage (continuous_apply (n+1)))
  have hcl (c : X) (W : Set Y) (hc : f c ∈ W) :
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' S W) := by
    apply mem_closure_iff.mpr
    intro O ho hmem
    obtain ⟨I, T, ht, hsub⟩ := isOpen_pi_iff.mp ho _ hmem
    let n := I.sup id + 1
    let z (i : ℕ) := if i < n then a else if i = n then b else c
    refine ⟨z, hsub fun i hi ↦ ?_, mem_iUnion.mpr ⟨n, ⟨?_, ?_⟩, ?_⟩⟩
    · have hlt : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
      simpa [z, hlt] using (ht i hi).2
    · intro i hi
      simpa [z, Finset.mem_range.mp hi] using ha
    · simpa [z] using hb
    · simpa [z] using hc
  refine ⟨S U, S V, hopen U hu, hopen V hv, disjoint_left.mpr ?_, hcl a U ha, hcl b V hb⟩
  intro z h₁ h₂
  obtain ⟨m, ⟨hm, hm'⟩, hmw⟩ := mem_iUnion.mp h₁
  obtain ⟨n, ⟨hn, hn'⟩, hnw⟩ := mem_iUnion.mp h₂
  rcases lt_trichotomy m n with h|rfl|h
  · exact disjoint_left.mp hd (hn m (Finset.mem_range.mpr h)) hm'
  · exact disjoint_left.mp hd hmw hnw
  exact disjoint_left.mp hd (hm n (Finset.mem_range.mpr h)) hn'

/-- Extremal disconnectedness of a countable power is equivalent to hyperconnectedness
of the factor. -/
theorem extremallyDisconnected_countablePower_iff :
    ExtremallyDisconnected (ℕ → X) ↔ PreirreducibleSpace X := by
  refine ⟨fun h ↦ ⟨?_⟩, fun hx ↦ @extremallyDisconnected_of_preirreducibleSpace _ _
    (preirreducibleSpace_pi_nat_iff.mpr hx)⟩
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hn
  have hd : Disjoint U V := disjoint_left.mpr fun z hz hz' ↦ hn ⟨z, trivial, hz, hz'⟩
  obtain ⟨A, B, ha, hb, hd', hA, hB⟩ := mixed_cylinders (f := id) (a := x) (b := y)
    hu hv hx hy hd
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd' ha hb)
    hA hB

private theorem pullback_cozero {f : X → ℝ} (hf : Continuous f) {A : Set (ℕ → ℝ)}
    (ha : IsOpen A) : ∃ g : C((ℕ → X), ℝ), {x | g x ≠ 0} = (fun x ↦ f ∘ x) ⁻¹' A := by
  rcases Aᶜ.eq_empty_or_nonempty with he | hn
  · refine ⟨⟨fun _ ↦ 1, continuous_const⟩, ?_⟩
    simp [compl_empty_iff.mp he]
  have h : Continuous (fun x : ℕ → X ↦ f ∘ x) :=
    continuous_pi fun i ↦ hf.comp (continuous_apply i)
  let : MetricSpace (ℕ → ℝ) := metrizableSpaceMetric (ℕ → ℝ)
  refine ⟨⟨_, (Metric.continuous_infDist_pt Aᶜ).comp h⟩, ?_⟩
  ext x
  change Metric.infDist (f ∘ x) Aᶜ ≠ 0 ↔ f ∘ x ∈ A
  rw [Ne, ← ha.isClosed_compl.mem_iff_infDist_zero hn, mem_compl_iff, not_not]

/-- The F-space condition on the power forces every continuous real function on the
factor to be constant. -/
theorem stronglyConnected_of_fSpace_countablePower (h : FSpace (ℕ → X)) :
    StronglyConnectedSpace X where
  apply_eq_apply f x y := by
    by_contra hne
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
    obtain ⟨A, B, ha, hb, hd', hA, hB⟩ := mixed_cylinders hu hv hx hy hd
    obtain ⟨u, hu'⟩ := pullback_cozero f.continuous ha
    obtain ⟨v, hv'⟩ := pullback_cozero f.continuous hb
    have := h.out u v
    rw [hu', hv'] at this
    exact disjoint_left.mp (this (hd'.preimage _)) hA hB


private theorem principal_basis [CSpace X] [FirstCountableTopology X] (x : X) :
    ∃ a : ℕ → X, (𝓝 x).HasAntitoneBasis fun n ↦ saturation {a n} := by
  have h : (𝓝 x).HasBasis (fun a : X ↦ x ∈ interior (saturation {a}))
      (fun a ↦ saturation {a}) := by
    constructor
    intro S
    refine ⟨fun hs ↦ ?_, fun ⟨a, ha, hsub⟩ ↦
      Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp ha) hsub⟩
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨a, ha, hh⟩ := CSpace.exists_mem_interior_saturation V ho x hx
    exact ⟨a, hh, fun _ hz ↦ hv (hz V ⟨ho, singleton_subset_iff.mpr ha⟩)⟩
  obtain ⟨a, -, ha⟩ := h.exists_antitone_subbasis
  exact ⟨a, ha⟩

private theorem finite_lower [UltraconnectedSpace X] (a : X) (f : ℕ → X) (n : ℕ) :
    ∃ b, SpecLE b a ∧ ∀ i < n, SpecLE b (f i) := by
  induction n with
  | zero => exact ⟨a, specLE_refl _, by simp⟩
  | succ n ih =>
    obtain ⟨b, hba, hb⟩ := ih
    obtain ⟨c, hc, hc'⟩ := UltraconnectedSpace.exists_specializes b (f n)
    have hcb := specLE_iff_specializes.mpr hc
    refine ⟨c, hcb.trans hba, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h|rfl
    · exact hcb.trans (hb i h)
    exact specLE_iff_specializes.mpr hc'

private theorem open_of_scott_cPower [CSpace X] [FirstCountableTopology X]
    [UltraconnectedSpace X] {U : Set (ℕ → X)} (h : IsScottOpenSpec U) : IsOpen U := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  choose a ha using fun i ↦ principal_basis (x i)
  have ha' (i n : ℕ) : saturation {a i n} ∈ 𝓝 (x i) :=
    (ha i).mem_iff.mpr ⟨n, Subset.rfl⟩
  by_contra hbad
  have misses (n : ℕ) : ∃ y ∉ U, ∀ i ≤ n, SpecLE (a i n) (y i) := by
    let W (i : ℕ) := interior (saturation {a i n})
    let O := (Finset.range (n+1) : Set ℕ).pi W
    have ho : IsOpen O := isOpen_set_pi (Finset.range _).finite_toSet fun _ _ ↦ isOpen_interior
    have hm : x ∈ O := fun i _ ↦ mem_interior_iff_mem_nhds.mpr (ha' i n)
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ O ⊆ U from fun hh ↦
      hbad (Filter.mem_of_superset (ho.mem_nhds hm) hh))
    refine ⟨y, hy', fun i hi ↦ ?_⟩
    simpa [saturation_singleton_eq] using
      (interior_subset (hy i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))) :
        y i ∈ saturation {a i n})
  choose y hy hy' using misses
  choose b hb hb' using fun i ↦ finite_lower (a i 0) (fun n ↦ y n i) i
  let z (n i : ℕ) := if i ≤ n then a i n else b i
  have hmono {n m} (hnm : n ≤ m) : SpecLE (z n) (z m) := by
    apply le_pi.mpr
    intro i
    have hm : ∀ k ≤ m, SpecLE (a i k) (a i m) := by
      intro k hk
      simpa [saturation_singleton_eq] using
        (ha i).antitone hk (mem_saturation_singleton (a i m))
    dsimp [z]
    split_ifs with h₁ h₂
    · exact hm n hnm
    · omega
    · exact (hb i).trans (hm 0 (Nat.zero_le _))
    exact specLE_refl _
  have hd : DirectedOn SpecLE (range z) := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    exact ⟨_, mem_range_self (max n m), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
  have hl : IsSpecLUB (range z) x := by
    constructor
    · rintro _ ⟨n, rfl⟩
      apply le_pi.mpr
      intro i
      have ht (k) : SpecLE (a i k) (x i) := by
        simpa [saturation_singleton_eq] using mem_of_mem_nhds (ha' i k)
      dsimp [z]
      split
      · exact ht _
      exact (hb i).trans (ht _)
    intro u hu
    apply le_pi.mpr
    intro i
    apply specLE_iff_forall_isOpen.mpr
    intro V hv hm
    obtain ⟨n, hn⟩ := (ha i).mem_iff.mp (hv.mem_nhds hm)
    apply hn
    apply (ha i).antitone (le_max_left n i)
    simpa [z, le_max_right, saturation_singleton_eq] using
      le_pi.mp (hu _ (mem_range_self (max n i))) i
  obtain ⟨_, ⟨n, rfl⟩, hz⟩ := h.2 _ (range_nonempty _) hd _ hl hx
  apply hy n
  apply isSaturated_iff_forall_specLE.mp h.1 _ hz
  apply le_pi.mpr
  intro i
  dsimp [z]
  split
  · exact hy' n i ‹_›
  exact hb' i n (by omega)

private theorem isScottOpenSpec_power (h : ScottTopologySpace X)
    {U : Set (ℕ → X)} (ho : IsOpen U) : IsScottOpenSpec U := by
  refine ⟨IsOpen.isSaturated ho, ?_⟩
  intro D hn hd s hs hu
  have hc : s ∈ closure D := by
    apply closure_of_directed_pi hn hd
    intro i
    apply mem_closure_iff.mpr
    intro V hv hsi
    obtain ⟨x, hx, hx'⟩ := ((h.isOpen_iff_isScottOpenSpec V).mp hv).2 _
      (hn.image fun f ↦ f i) (directed_image_spec (continuous_apply i) hd) _
      (lub_pi.mp hs i) hsi
    exact ⟨x, hx', hx⟩
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hc U ho hu
  exact ⟨x, hx', hx⟩

/-- A diagonal approximation, generalizing Lucas Wiman's argument in TBE-OP-5126.
The factor need not have a least element. -/
theorem scott_countablePower_of_firstCountable_cSpace (h : ScottTopologySpace X)
    (_ : FirstCountableTopology X) (_ : CSpace X) (_ : UltraconnectedSpace X) :
    ScottTopologySpace (ℕ → X) where
  isOpen_iff_isScottOpenSpec _ := ⟨isScottOpenSpec_power h, open_of_scott_cPower⟩

omit [TopologicalSpace X] in
private theorem const_lub {D : Set X} (hn : D.Nonempty) (y : Y) :
    IsSpecLUB ((fun _ ↦ y) '' D) y := by
  obtain ⟨d, hd⟩ := hn
  refine ⟨?_, fun z hz ↦ hz _ ⟨d, hd, rfl⟩⟩
  rintro _ ⟨_, -, rfl⟩
  exact specLE_refl _

private theorem scott_update {U : Set (ℕ → X)} (h : IsScottOpenSpec U)
    (x : ℕ → X) (i : ℕ) : IsScottOpenSpec (Function.update x i ⁻¹' U) := by
  apply h.preimage_of_lub (Function.update x i) (continuous_const.update i continuous_id)
  intro D hn s hs
  apply lub_pi.mpr
  intro j
  rw [image_image]
  by_cases hj : j = i
  · subst j
    simpa using hs
  simpa [hj] using const_lub hn (x j)

private theorem scott_update_section [CoreCompactSpace X] [ScottTopologySpace X]
    {U : Set (ℕ → X)} (h : IsScottOpenSpec U) (i : ℕ) (V : Set X) :
    IsScottOpenSpec {x | WayBelowOpen V {a | Function.update x i a ∈ U}} := by
  apply isScottOpenSpec_wayBelow (R := fun a x ↦ Function.update x i a ∈ U) _ _ V
  · exact fun x ↦ scott_update h x i
  · intro a
    apply h.preimage_of_lub (fun x ↦ Function.update x i a)
      (continuous_id.update i continuous_const)
    intro D hn s hs
    apply lub_pi.mpr
    intro j
    rw [image_image]
    by_cases hj : j = i
    · subst j
      simpa using const_lub hn a
    simpa [hj] using lub_pi.mp hs j

private def pad (b : X) (n : ℕ) (x : ℕ → X) (i : ℕ) := if i < n then x i else b

private theorem open_pad [CoreCompactSpace X] [ScottTopologySpace X] (b : X) (n : ℕ)
    {U : Set (ℕ → X)} (h : IsScottOpenSpec U) : IsOpen (pad b n ⁻¹' U) := by
  induction n generalizing U with
  | zero =>
    have eq (x : ℕ → X) : pad b 0 x = fun _ ↦ b := by ext i; simp [pad]
    simp only [show pad b 0 = fun _ _ ↦ b from funext eq]
    by_cases he : (fun _ : ℕ ↦ b) ∈ U <;> simp [preimage, he]
  | succ n ih =>
    have he (x : ℕ → X) : pad b (n + 1) x = Function.update (pad b n x) n (x n) := by
      ext i
      by_cases hi : i = n
      · subst i; simp [pad]
      simp [pad, hi, le_iff_lt_or_eq]
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    let f : X → ℕ → X := Function.update (pad b n x) n
    have ho : IsOpen (f ⁻¹' U) := by
      apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
      exact scott_update h (pad b n x) n
    have hm : x n ∈ f ⁻¹' U := by
      change Function.update (pad b n x) n (x n) ∈ U
      rw [← he]
      exact hx
    obtain ⟨V, hv, hvx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho _ hm
    have hA := ih (scott_update_section h n V)
    refine Filter.mem_of_superset (Filter.inter_mem (hA.mem_nhds hw)
      ((hv.preimage (continuous_apply n)).mem_nhds hvx)) ?_
    intro y hy
    rw [mem_preimage, he]
    exact hy.1.1 hy.2

/-- Finite truncations witness Scott openness in a countable power of a compact,
ultraconnected, core-compact Scott space. -/
theorem scott_countablePower_of_coreCompact (h : ScottTopologySpace X)
    (_ : CoreCompactSpace X) (_ : CompactSpace X) (_ : UltraconnectedSpace X) :
    ScottTopologySpace (ℕ → X) where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨isScottOpenSpec_power h, fun hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_⟩
    have : Nonempty X := ⟨x 0⟩
    obtain ⟨b, hb⟩ := exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace (X := X)
    let z (n : ℕ) := pad b n x
    have hmono {m n} (hmn : m ≤ n) : SpecLE (z m) (z n) := by
      apply le_pi.mpr
      intro i
      dsimp [z, pad]
      split_ifs
      · exact specLE_refl _
      · omega
      · exact specLE_iff_specializes.mpr (hb _)
      exact specLE_refl _
    have hd : DirectedOn SpecLE (range z) := by
      rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
      exact ⟨_, mem_range_self (max n m), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
    have hl (n) (y : ℕ → X) : SpecLE (pad b n y) y := by
      apply le_pi.mpr
      intro i
      unfold pad
      split
      · exact specLE_refl _
      exact specLE_iff_specializes.mpr (hb _)
    have hs : IsSpecLUB (range z) x := by
      refine ⟨?_, fun u hub ↦ le_pi.mpr fun i ↦ ?_⟩
      · rintro _ ⟨n, rfl⟩
        exact hl n x
      simpa [z, pad] using le_pi.mp (hub _ (mem_range_self (i+1))) i
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hu.2 _ (range_nonempty _) hd _ hs hx
    exact Filter.mem_of_superset ((open_pad b n hu).mem_nhds hn)
      fun y hy ↦ isSaturated_iff_forall_specLE.mp hu.1 _ hy _ (hl n y)

end TopologyByExample
