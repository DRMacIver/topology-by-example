/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Spaces.TodorcevicPairs.Cylinders
import TopologyByExample.Spaces.TodorcevicPairs.Matching
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# Noncosmic spaces with the pointed ccc in all countable powers

Take the rows of the strong colouring at the bounding number, giving every diagonal
entry the same value. A finite list of rows and columns tests a basic neighbourhood.
The matching theorem finds two lists with the same colours both internally and across
the two lists. When the bounding number is ℵ₁ this gives the pointed ccc, even in
the countable power. Changing the diagonal colour produces two spaces whose product
fails the pointed ccc, and rules out a countable network on the first space.
The construction is due to Todorčević (*Partition Problems in Topology*, Theorem 3.5 and the
remark after it).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.Pointed

open Set Filter Topology TopologicalSpace Order
open Cardinal hiding univ
open CardinalCharacteristics TodorcevicPairs CardinalInvariantsAndPartitions
open Solutions.MooreLSpace

local notation "Γ" => BoundingIndex
attribute [local instance] Scale.nonempty

private noncomputable abbrev X (d : ℕ) := range (Scale.shade d)

private noncomputable def row (d : ℕ) (a : Γ) : X d := ⟨_, a, rfl⟩

private def test (d : ℕ) (a : Γ) := {x : X d | x.val a = d}

private theorem open_test (d : ℕ) (a : Γ) : IsOpen (test d a) := by
  exact (isOpen_discrete ({d} : Set ℕ)).preimage
    (show Continuous (fun x : X d ↦ x.val a) from (continuous_apply a).comp continuous_subtypeVal)

private theorem row_mem (d : ℕ) (a : Γ) : row d a ∈ test d a := by
  change Scale.shade d a a = d
  simp [Scale.shade]

private theorem tests {I : Type} {d : ℕ} {x : I → X d} {U : Set (I → X d)}
    (hU : U ∈ 𝓝 x) :
    ∃ (F : Finset I) (G : Finset Γ), ∀ y : I → X d,
      (∀ i ∈ F, ∀ j ∈ G, (y i).val j = (x i).val j) → y ∈ U := by
  classical
  rw [nhds_pi] at hU
  obtain ⟨F, V, hV, hv⟩ := Filter.mem_pi'.mp hU
  choose G hg using fun i ↦ finite_tests
    (show IsInducing (Subtype.val : X d → Γ → ℕ) from IsInducing.subtypeVal)
    (hV i)
  refine ⟨F, F.biUnion G, fun y hy ↦ hv fun i hi ↦ hg i (y i) fun j hj ↦ ?_⟩
  exact hy i hi j (Finset.mem_biUnion.mpr ⟨i, hi, hj⟩)

private theorem mutual_pair {I : Type} [Countable I] {d : ℕ}
    (x : Γ → I → X d) (U : Γ → Set (I → X d)) (hU : ∀ a, U a ∈ 𝓝 (x a)) :
    ∃ a b, a ≠ b ∧ x a ∈ U b ∧ x b ∈ U a := by
  classical
  choose F G ht using fun a ↦ tests (hU a)
  obtain ⟨s, _, hs, ⟨R, n⟩, he⟩ := stabilize Scale.uncountable_cof IsCofinal.univ
    (fun a ↦ (F a, (G a).card))
  choose r hr using fun a i ↦ (x a i).property
  have hG (a : Γ) (ha : a ∈ s) : (G a).card = n := congrArg Prod.snd (he a ha)
  let z (a : Γ) (j : Fin n) : Γ :=
    if ha : a ∈ s then ((G a).equivFinOfCardEq (hG a ha)).symm j else a
  have hz (a : Γ) (ha : a ∈ s) (j : Γ) (hj : j ∈ G a) : ∃ k, z a k = j := by
    refine ⟨(G a).equivFinOfCardEq (hG a ha) ⟨j, hj⟩, ?_⟩
    simp [z, ha]
  let y (a : Γ) : R ⊕ Fin n → Γ := Sum.elim (fun i ↦ r a i.val) (z a)
  have hit (a b : Γ) (hb : b ∈ s)
      (h : ∀ i j, Scale.shade d (y a i) (y b j) = Scale.shade d (y b i) (y b j)) :
      x a ∈ U b := by
    apply ht b
    intro i hi j hj
    have hi' : i ∈ R := (show F b = R from congrArg Prod.fst (he b hb)) ▸ hi
    obtain ⟨k, rfl⟩ := hz b hb j hj
    rw [← hr a i, ← hr b i]
    exact h (.inl ⟨i, hi'⟩) (.inr k)
  obtain ⟨a, ha, b, hb, hne, h⟩ := Scale.matching hs y d
  refine ⟨a, b, hne, hit a b hb (fun i j ↦ (h i j).2), hit b a ha (fun i j ↦ ?_)⟩
  rw [Scale.shade_comm, Scale.shade_comm d (y a i)]
  exact (h j i).1

private theorem not_cosmic : ¬ IsCosmicSpace (X 0) := by
  rintro ⟨_, _, N, hn, hN⟩
  choose V hv hx hs using fun a ↦ hN _ (open_test 0 a) _ (row_mem 0 a)
  have := hn.to_subtype
  obtain ⟨s, _, hco, v, he⟩ := stabilize Scale.uncountable_cof IsCofinal.univ
    (fun a ↦ (⟨V a, hv a⟩ : N))
  obtain ⟨a, ha, b, hb, hne, hm⟩ := Scale.matching hco (fun a (_ : Unit) ↦ a) 1
  have hv' : V a = V b := congrArg Subtype.val ((he a ha).trans (he b hb).symm)
  have h0 : Scale.shade 0 a b = 0 := hs b (hv' ▸ hx a)
  have h1 : Scale.shade 1 a b = Scale.shade 1 a a := (hm () ()).1
  simp only [Scale.shade, ite_eq_right hne, ite_true] at h0 h1
  exact zero_ne_one (h0.symm.trans h1)

private noncomputable abbrev Index := Iio (Ordinal.omega 1 : Ordinal.{0})

private theorem index_equiv (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    Nonempty (Γ ≃ Index) := by
  have hw : #Γ = #((Ordinal.omega 1 : Ordinal.{0}).ToType) := by
    rw [cardinal_boundingIndex, mk_toType, Ordinal.card_omega, h]
  obtain ⟨e⟩ := Cardinal.eq.mp hw
  exact ⟨e.trans Ordinal.ToType.mk.symm.toEquiv⟩

private theorem pointed (d : ℕ) (e : Γ ≃ Index) (x : Index → X d) (U : Index → Set (X d))
    (h : ∀ a, IsOpen (U a) ∧ x a ∈ U a) :
    ∃ a b, a ≠ b ∧ x a ∈ U b ∧ x b ∈ U a := by
  obtain ⟨a, b, hne, ha, hb⟩ := mutual_pair (fun a (_ : Unit) ↦ x (e a))
    (fun a ↦ (fun y : Unit → X d ↦ y ()) ⁻¹' U (e a))
    (fun a ↦ ((h _).1.preimage (continuous_apply ())).mem_nhds (h _).2)
  exact ⟨e a, e b, e.injective.ne hne, ha, hb⟩

/-- The negative consistency direction of TBE-OP-0353. -/
public theorem noncosmic (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    ¬ TodorcevicPointedCccImpliesCosmic := by
  obtain ⟨e⟩ := index_equiv h
  exact fun H ↦ not_cosmic (H _ inferInstance inferInstance (pointed 0 e))

/-- The negative consistency direction of TBE-OP-2097. -/
public theorem product (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    ¬ JuhaszPointedCccProductive := by
  obtain ⟨e⟩ := index_equiv h
  intro H
  obtain ⟨a, b, hne, ⟨ha, hb⟩, _⟩ := H (X 0) (X 1) inferInstance inferInstance
    inferInstance inferInstance (pointed 0 e) (pointed 1 e)
    (fun i ↦ (row 0 (e.symm i), row 1 (e.symm i)))
    (fun i ↦ test 0 (e.symm i) ×ˢ test 1 (e.symm i))
    (fun _ ↦ ⟨(open_test _ _).prod (open_test _ _), row_mem _ _, row_mem _ _⟩)
  change Scale.shade 0 (e.symm a) (e.symm b) = 0 at ha
  change Scale.shade 1 (e.symm a) (e.symm b) = 1 at hb
  simp only [Scale.shade, ite_eq_right (e.symm.injective.ne hne)] at ha hb
  exact zero_ne_one (ha.symm.trans hb)

/-- The negative consistency direction of TBE-OP-1682. -/
public theorem finite_powers (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    ¬ PorterWoodsMonkSetTheory.NoUncountableWeaklySeparatedFinitePowersImpliesCosmic := by
  intro H
  apply not_cosmic
  apply H _ inferInstance
  rintro n Y ⟨V, hv, hs⟩
  by_contra hn
  have hle : #Γ ≤ #Y := by
    rw [cardinal_boundingIndex, h, aleph_one_le_iff]
    exact lt_of_not_ge (hn ∘ le_aleph0_iff_set_countable.mp)
  obtain ⟨e⟩ := hle
  obtain ⟨a, b, hne, ha, hb⟩ := mutual_pair (fun a ↦ (e a).val) (fun a ↦ V (e a))
    (fun a ↦ (hv _).1.mem_nhds (hv _).2)
  exact (hs _ _ (e.injective.ne hne)).elim (fun h ↦ h ha) (fun h ↦ h hb)

private theorem countable_power_separable (e : Γ ≃ OmegaOne) :
    HereditarilySeparableSpace (ℕ → X 0) := by
  constructor
  intro S
  by_contra h
  obtain ⟨x, hx⟩ := Szentmiklossy.exists_leftSeparated h
  choose U hu he using fun i ↦ isOpen_induced_iff.mp
    (isClosed_closure (s := x '' Iio i)).isOpen_compl
  have hn (a : Γ) : U (e a) ∈ 𝓝 (x (e a)).val := by
    apply (hu _).mem_nhds
    change x (e a) ∈ Subtype.val ⁻¹' U (e a)
    rw [he]
    exact hx _
  obtain ⟨a, b, hne, ha, hb⟩ := mutual_pair (fun a ↦ (x (e a)).val) (fun a ↦ U (e a)) hn
  have hnot (i j : OmegaOne) (hij : i < j) (hm : (x i).val ∈ U j) : False := by
    change x i ∈ Subtype.val ⁻¹' U j at hm
    rw [he] at hm
    exact hm (subset_closure (mem_image_of_mem x hij))
  exact (lt_or_gt_of_ne (e.injective.ne hne)).elim
    (fun h ↦ hnot _ _ h ha) (fun h ↦ hnot _ _ h hb)

private theorem countable_power_lindelof (e : Γ ≃ OmegaOne) :
    HereditarilyLindelofSpace (ℕ → X 0) := by
  by_contra h
  obtain ⟨x, U, ho, hx, hs⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  obtain ⟨a, b, hne, ha, hb⟩ := mutual_pair (x ∘ e) (U ∘ e) (fun a ↦ (ho _).mem_nhds (hx _))
  exact (lt_or_gt_of_ne (e.injective.ne hne)).elim
    (fun h ↦ hs _ _ h hb) (fun h ↦ hs _ _ h ha)

/-- The negative consistency direction of TBE-OP-1246. -/
public theorem countable_power (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    ¬ TodorcevicCountablePowerHsHlImpliesCosmic := by
  have hw : #Γ = #OmegaOne := by
    change #Γ = #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [cardinal_boundingIndex, h, mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.mp hw
  exact fun H ↦ not_cosmic (H _ inferInstance inferInstance (countable_power_separable e)
    (countable_power_lindelof e))

end TopologyByExample.OpenProblems.Resolved.Pointed
