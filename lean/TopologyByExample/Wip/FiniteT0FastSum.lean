/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ConstructionsSum
public import TopologyByExample.Wip.FiniteT0FullCode
public import TopologyByExample.Wip.FiniteT0FastReturn

/-!
# Reusing components in finite space witnesses

Every chain above a point in a disjoint sum lies in the same summand as the point.
Consequently the Euler weights are unchanged and the Euler numbers add.
The homotopy invariants follow from the two clopen embeddings. For two copies of a
finite space the swap commutes with every automorphism exactly when the original
space is rigid. This determines the automorphism coordinates without a new search.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FastSum

open FiniteT0 Sum Topology

theorem eulerNumber_sum (X Y : Type*) [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace X] [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    [Finite X] [Finite Y] : eulerNumber (X ⊕ Y) = eulerNumber X + eulerNumber Y := by
  classical
  let := Fintype.ofFinite X
  let := Fintype.ofFinite Y
  rw [eulerNumber_eq_sum_upHeight, eulerNumber_eq_sum_upHeight, eulerNumber_eq_sum_upHeight,
    Fintype.sum_sum_type]
  congr 1
  · refine Finset.sum_congr rfl fun x _ ↦ ?_
    let e : X ↪ X ⊕ Y := ⟨inl, inl_injective⟩
    have h : Finset.univ.filter ((inl x : X ⊕ Y) < ·) =
        (Finset.univ.filter (x < ·)).map e := by
      ext z
      cases z <;> simp [Finset.mem_map, e]
    unfold upHeight
    rw [h, chainSum_map]
    exact chainSum_congr (fun _ _ ↦ inl_le_inl_iff) _
  · refine Finset.sum_congr rfl fun y _ ↦ ?_
    let e : Y ↪ X ⊕ Y := ⟨inr, inr_injective⟩
    have h : Finset.univ.filter ((inr y : X ⊕ Y) < ·) =
        (Finset.univ.filter (y < ·)).map e := by
      ext z
      cases z <;> simp [Finset.mem_map, e]
    unfold upHeight
    rw [h, chainSum_map]
    exact chainSum_congr (fun _ _ ↦ inr_le_inr_iff) _

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

theorem hSpace_sum_iff :
    AdmitsHSpaceStructure (X ⊕ Y) ↔ AdmitsHSpaceStructure X ∨ AdmitsHSpaceStructure Y := by
  rw [Homeomorph.admitsHSpaceStructure_iff
    (IsEmbedding.inl (X := X) (Y := Y)).toHomeomorph,
    Homeomorph.admitsHSpaceStructure_iff (IsEmbedding.inr (X := X) (Y := Y)).toHomeomorph]
  constructor
  · rintro ⟨⟨h⟩⟩
    cases he : h.e with
    | inl x => exact .inl ⟨⟨hSpaceClopenSubtype isClopen_range_inl h ⟨x, he.symm⟩⟩⟩
    | inr y => exact .inr ⟨⟨hSpaceClopenSubtype isClopen_range_inr h ⟨y, he.symm⟩⟩⟩
  · rintro (h | h) <;> obtain ⟨⟨h⟩⟩ := h
    · exact ⟨⟨hSpaceOfClopenSubtype isClopen_range_inl h⟩⟩
    · exact ⟨⟨hSpaceOfClopenSubtype isClopen_range_inr h⟩⟩

/-- Homotopy values on the disjoint sum of two nonempty spaces. -/
def combine (a b : HomotopyValues) : HomotopyValues :=
  ⟨false, a.aspherical && b.aspherical, a.abelianFundamentalGroup && b.abelianFundamentalGroup,
    a.finiteFundamentalGroup && b.finiteFundamentalGroup,
    a.torsionFreeFundamentalGroup && b.torsionFreeFundamentalGroup, false, false,
    a.torsionFreeHomology && b.torsionFreeHomology,
    a.trivialFirstHomology && b.trivialFirstHomology⟩

theorem agrees_sum [Nonempty X] [Nonempty Y] {a b : HomotopyValues}
    (ha : a.Agrees X) (hb : b.Agrees Y) : (combine a b).Agrees (X ⊕ Y) := by
  let U : Bool → Set (X ⊕ Y) := fun i ↦ if i then Set.range inr else Set.range inl
  have hu : ∀ i, IsClopen (U i) := by
    rintro (_ | _)
    · exact isClopen_range_inl
    · exact isClopen_range_inr
  have hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
    rintro (_ | _) (_ | _) h <;> simp [U, Set.disjoint_left] at *
  have hc : ∀ z, ∃ i, z ∈ U i := by
    rintro (x | y)
    · exact ⟨false, x, rfl⟩
    · exact ⟨true, y, rfl⟩
  have hl : a.Agrees (U false) := ha.of_homeomorph IsEmbedding.inl.toHomeomorph.symm
  have hr : b.Agrees (U true) := hb.of_homeomorph IsEmbedding.inr.toHomeomorph.symm
  have hn : ¬ PreconnectedSpace (X ⊕ Y) := not_preconnectedSpace_sum
  refine
    { simplyConnected := iff_of_false (fun _ ↦ hn inferInstance) Bool.false_ne_true
      acyclic := iff_of_false (fun _ ↦ hn CWComplexes.acyclic_connected) Bool.false_ne_true
      rationallyAcyclic := iff_of_false (fun _ ↦ hn CWComplexes.rationallyAcyclic_connected)
        Bool.false_ne_true
      aspherical := (asphericalSpace_iff_forall_isClopen U hu hc).trans ?_
      abelianFundamentalGroup :=
        (abelianFundamentalGroupSpace_iff_forall_isClopen U hu hc).trans ?_
      finiteFundamentalGroup :=
        (finiteFundamentalGroupSpace_iff_forall_isClopen U hu hc).trans ?_
      torsionFreeFundamentalGroup :=
        (torsionFreeFundamentalGroupSpace_iff_forall_isClopen U hu hc).trans ?_
      torsionFreeHomology := (torsionFreeHomologySpace_iff_forall_isClopen U hu hd hc).trans ?_
      trivialFirstHomology :=
        (trivialFirstHomologySpace_iff_forall_isClopen U hu hd hc).trans ?_ }
  all_goals simp only [Bool.forall_bool, combine, Bool.and_eq_true]
  exacts [and_congr hl.aspherical hr.aspherical,
    and_congr hl.abelianFundamentalGroup hr.abelianFundamentalGroup,
    and_congr hl.finiteFundamentalGroup hr.finiteFundamentalGroup,
    and_congr hl.torsionFreeFundamentalGroup hr.torsionFreeFundamentalGroup,
    and_congr hl.torsionFreeHomology hr.torsionFreeHomology,
    and_congr hl.trivialFirstHomology hr.trivialFirstHomology]

theorem abelian_double_iff [PartialOrder X] [Topology.IsUpperSet X] [Finite X] :
    AbelianHomeomorphismGroup (X ⊕ X) ↔ RigidSpace X := by
  refine ⟨fun h ↦ ⟨fun f ↦ ?_⟩,
    fun hr ↦ abelianHomeomorphismGroup_iff.2 (FastReturn.commute (rigidSpace_iff.1 hr))⟩
  ext x
  have hc := DFunLike.congr_fun
    (h.out (f.sumCongr (Homeomorph.refl X)) (Homeomorph.sumComm X X)) (inl x)
  exact inr_injective (show (inr (f x) : X ⊕ X) = inr x from hc)

/-- Row of the sum of two copies of a nondiscrete space. -/
def doubleRow (r : Slices.Row 32) : Slices.Row 32 :=
  ![false, false, false, false, false, false, false, r 6, r 8, r 9, r 10, r 11, r 12,
    false, false, false, false, false, false, false, false, r 21, false, r 23, r 24,
    r 25, r 26, false, false, r 29, r 30, r 31]

private theorem doubled_euler [Finite X] [T0Space X] [PartialOrder X] [Topology.IsUpperSet X] :
    EulerCharacteristicZeroSpace (X ⊕ X) ↔ EulerCharacteristicZeroSpace X := by
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero,
    eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_sum]
  omega

private theorem doubled_homotopy {X : Type} [TopologicalSpace X] [Nonempty X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true) :
    (⟨false, r 23, r 24, r 25, r 26, false, false, r 29, r 30⟩ : HomotopyValues).Agrees
      (X ⊕ X) := by
  have ha : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees X :=
    ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  simpa only [combine, Bool.and_self] using agrees_sum ha ha

theorem double_agrees {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] [T0Space A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true)
    (hd : r 0 = false) :
    ∀ i, (coordinate i).holds (A ⊕ A) ↔ doubleRow r i = true := by
  have hn : ¬ DiscreteTopology A := fun d ↦ Bool.false_ne_true (hd.symm.trans ((h 0).mp d))
  rw [FiniteT0.discreteTopology_iff_le_eq] at hn
  push Not at hn
  obtain ⟨x, y, hxy, hne⟩ := hn
  have : Nonempty A := ⟨x⟩
  have nd : ¬ DiscreteTopology (A ⊕ A) := fun d ↦ hne (inl_injective
    (FiniteT0.discreteTopology_iff_le_eq.mp d _ _ (inl_le_inl_iff.mpr hxy)))
  have na : ¬ AlmostDiscreteSpace (A ⊕ A) := by
    intro ha
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.mp ha
    cases p with
    | inl _ => exact hne ((isMax_inr_iff.mp (hp (inr x) inr_ne_inl)).eq_of_le hxy)
    | inr _ => exact hne ((isMax_inl_iff.mp (hp (inl x) inl_ne_inr)).eq_of_le hxy)
  have ns : ¬ Subsingleton (A ⊕ A) := fun hs ↦ inl_ne_inr (hs.elim (inl x) (inr x))
  have nc : ¬ PreconnectedSpace (A ⊕ A) := not_preconnectedSpace_sum
  have hh := doubled_homotopy h
  intro i
  fin_cases i
  exacts [iff_of_false nd Bool.false_ne_true,
    iff_of_false (fun h ↦ ns (FiniteT0.indiscreteTopology_iff_subsingleton.mp h))
      Bool.false_ne_true,
    iff_of_false (fun h : IsEmpty (A ⊕ A) ↦ h.false (inl x)) Bool.false_ne_true,
    iff_of_false (fun h : Nat.card (A ⊕ A) = 1 ↦
      ns (Finite.card_le_one_iff_subsingleton.mp h.le)) Bool.false_ne_true,
    iff_of_false na Bool.false_ne_true,
    iff_of_false (fun h ↦ nd (uniquelyHomogeneousSpace_iff.mp h).1) Bool.false_ne_true,
    iff_of_false not_rigidSpace_sum_self Bool.false_ne_true,
    abelian_double_iff.trans (h 6),
    normalSpace_sum_iff.trans (and_self_iff.trans (h 8)),
    completelyNormalSpace_sum_iff.trans (and_self_iff.trans (h 9)),
    semiregularSpace_sum_iff.trans (and_self_iff.trans (h 10)),
    extremallyDisconnected_sum_iff.trans (and_self_iff.trans (h 11)),
    dimAtMostOneSpace_sum_iff.trans (and_self_iff.trans (h 12)),
    iff_of_false nc Bool.false_ne_true,
    iff_of_false (fun h : HereditarilyConnectedSpace (A ⊕ A) ↦
      nc ⟨h.isPreconnected _⟩) Bool.false_ne_true,
    iff_of_false (fun _ : PreirreducibleSpace (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : UltraconnectedSpace (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : BiconnectedSpace (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : HasDispersionPoint (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false not_fixedPointProperty_sum Bool.false_ne_true,
    iff_of_false not_homeomorphismFixedPointProperty_sum_self Bool.false_ne_true,
    hSpace_sum_iff.trans (or_self_iff.trans (h 21)),
    hh.simplyConnected, hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
    hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology, doubled_euler.trans (h 31)]

theorem double_mem {r : Slices.Row 32} (hr : r ∈ realisedRows)
    (hd : r 0 = false) : doubleRow r ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact ⟨A ⊕ A, inferInstance, inferInstance, inferInstance,
    double_agrees h hd⟩

theorem double_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (_hc : w.testBit 13 = true) (hd : w.testBit 0 = false)
    (he : ∀ i, doubleRow (wordRow32 w) i = wordRow32 v i) : wordRow32 v ∈ realisedRows :=
  (funext he) ▸ double_mem hw hd

end TopologyByExample.FinitePoset.FastSum
