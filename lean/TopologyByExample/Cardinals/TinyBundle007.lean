/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.TinyBundle006
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle007`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneTrace
section _Consolidated_001

/-!
# `TopologyByExample.Cardinals.StandardStoneTrace`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneUltra
section _Consolidated_001

/-!
# Cardinalities of ultrafilter bases

A uniform ultrafilter on an infinite set requires strictly more basic
sets than there are points. Given a proposed small basis, recursively
choose two fresh witnesses from each of its members. Both collections
of witnesses must belong to the ultrafilter, contradicting disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X : Type} (p : Ultrafilter X)

/-- The least size of an inclusion basis for an ultrafilter. -/
def ultraCharacter : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
    (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ}

theorem ultraCharacter_le_iff {κ : Cardinal.{0}} :
    ultraCharacter p ≤ κ ↔ ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
      (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B ≤ κ := by
  constructor
  · intro h
    have he : ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = ultraCharacter p :=
      csInf_mem (s := {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ})
        ⟨_, {A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩, rfl⟩
    obtain ⟨B, hb, hs, heq⟩ := he
    exact ⟨B, hb, hs, heq.trans_le h⟩
  · rintro ⟨B, hb, hs, h⟩
    exact le_trans (b := #B) (csInf_le' ⟨B, hb, hs, rfl⟩) h

/-- The full filter gives a basis. -/
theorem ultraCharacter_le : ultraCharacter p ≤ 2 ^ #X := by
  rw [ultraCharacter_le_iff]
  exact ⟨{A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩,
    (mk_set_le _).trans_eq mk_set⟩

private theorem exists_representatives {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hi : ord #I = Ordinal.type ((· < ·) : I → I → Prop))
    (A : I → Set X) (ha : ∀ i, #I ≤ #(A i)) :
    ∃ f : I → X, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  have he (i : I) (g : ∀ j, j < i → X) : ∃ x ∈ A i, ∀ j, ∀ h : j < i, x ≠ g j h := by
    by_contra! h
    have hs : A i ⊆ range (fun j : Iio i ↦ g j j.property) := by
      intro x hx
      obtain ⟨j, hj, he⟩ := h x hx
      exact ⟨⟨j, hj⟩, he.symm⟩
    exact (mk_Iio_lt i hi).not_ge ((ha i).trans ((mk_le_mk_of_subset hs).trans mk_range_le))
  let f : I → X := WellFounded.fix (wellFounded_lt (α := I))
    fun i rec ↦ (he i rec).choose
  have hf (i : I) : f i ∈ A i ∧ ∀ j, j < i → f i ≠ f j := by
    have h : f i = (he i fun j _ ↦ f j).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [h]
    exact (he i fun j _ ↦ f j).choose_spec
  refine ⟨f, ?_, fun i ↦ (hf i).1⟩
  intro i j h
  exact le_antisymm (le_of_not_gt fun hlt ↦ (hf i).2 j hlt h)
    (le_of_not_gt fun hlt ↦ (hf j).2 i hlt h.symm)

/-- A uniform ultrafilter on an infinite set has no basis as small as the set. -/
theorem mk_lt_ultraCharacter [Infinite X] (hp : ∀ A ∈ p, #X ≤ #A) :
    #X < ultraCharacter p := by
  classical
  by_contra! h
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp h
  obtain ⟨b, hB, -⟩ := hs _ Filter.univ_mem
  have : Nonempty B := ⟨⟨b, hB⟩⟩
  let I := (Cardinal.mk X).ord.ToType
  have hi : #I = #X := mk_ord_toType _
  have hle : #(B × Bool) ≤ #I := by
    rw [hi, mk_prod, lift_id, lift_id, mk_bool]
    have hx := aleph0_le_mk X
    have htwo : (2 : Cardinal.{0}) < ℵ₀ := by simp
    exact (mul_le_mul' hc (htwo.le.trans hx)).trans_eq (mul_eq_self hx)
  obtain ⟨e⟩ : Nonempty (B × Bool ↪ I) := hle
  let g := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  obtain ⟨f, hf, hm⟩ := exists_representatives (I := I) (by simp [I])
    (fun i ↦ (g i).1.val) (fun i ↦ hi.trans_le (hp _ (hb _ (g i).1.property)))
  let A (c : Bool) := f '' {i | (g i).2 = c}
  have ha (c : Bool) : A c ∈ p := by
    by_contra hn
    obtain ⟨b, hB, hsub⟩ := hs _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)
    obtain ⟨i, hi⟩ := hg (⟨b, hB⟩, c)
    have hm' := hm i
    rw [hi] at hm'
    exact hsub hm' ⟨i, congrArg Prod.snd hi, rfl⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, j, hj, he⟩ := Ultrafilter.nonempty_of_mem
    (Filter.inter_mem (ha false) (ha true))
  obtain rfl := hf he
  exact Bool.false_ne_true (Eq.trans (Eq.symm hi) hj)

assert_standard_axioms mk_lt_ultraCharacter

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneTrace
section _Consolidated_002

/-!
# Traces of bases on an ultrafilter subspace

At an open copy of the ultrafilter topology even local π-bases encode
an inclusion basis of the ultrafilter. At a limit point of a discrete
copy, neighbourhood bases encode such a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I} {x : X} {ι : I → X}
  {κ : Cardinal.{0}}

/-- A local base at a point inducing an ultrafilter on a distinguished set
gives a basis of the ultrafilter. -/
theorem ultraCharacter_le_character_of_trace (p : Ultrafilter I) (ι : I → X) (x : X)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (hr : ∀ A ∈ p, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ι ⁻¹' V ⊆ A) :
    ultraCharacter p ≤ character X := by
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff (X := X) (aleph0_le_character _)).mp le_rfl x
  rw [ultraCharacter_le_iff]
  refine ⟨Set.preimage ι '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact hm _ (hb V hV).1 (hb V hV).2
  intro A hA
  obtain ⟨V, ho, hx, hr⟩ := hr A hA
  obtain ⟨b, hB, hsub⟩ := hs _ ho hx
  exact ⟨_, mem_image_of_mem _ hB, (preimage_mono hsub).trans hr⟩

/-- A local π-base in an open copy of the ultrafilter topology yields an
ultrafilter basis by deleting a single point from its members. -/
theorem ultraCharacter_le_piCharacter_of_trace [Nonempty I] (hp : (p : Filter I) ≤ cofinite)
    (hi : Function.Injective ι) (ho : ∀ A ∈ p, IsOpen (ι '' A))
    (hm : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ range ι → ι ⁻¹' V ∈ p) :
    ultraCharacter p ≤ piCharacter X := by
  classical
  obtain ⟨o⟩ := ‹Nonempty I›
  obtain ⟨B, ⟨hb, hs⟩, hc⟩ := (piCharacter_le_iff (X := X)
    (aleph0_le_piCharacter _)).mp le_rfl (ι o)
  let g := fun V : Set X ↦ if V ⊆ range ι then (ι ⁻¹' V) ∩ {o}ᶜ else Set.univ
  rw [ultraCharacter_le_iff]
  refine ⟨g '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hV, rfl⟩
    by_cases h : V ⊆ range ι
    · simp only [g, ite_eq_left h]
      exact inter_mem (hm _ (hb V hV).1 (hb V hV).2 h)
        (hp (finite_singleton o).compl_mem_cofinite)
    simp only [g, ite_eq_right h]
    exact univ_mem
  intro A hA
  obtain ⟨V, hV, hsub⟩ := hs _ (ho (insert o A) (mem_of_superset hA (subset_insert _ _)))
    (mem_image_of_mem ι (mem_insert _ _))
  refine ⟨g V, mem_image_of_mem _ hV, ?_⟩
  simp only [g, ite_eq_left (hsub.trans (image_subset_range _ _))]
  intro i hi'
  have h : i ∈ ι ⁻¹' (ι '' insert o A) := hsub hi'.1
  rw [preimage_image_eq _ hi] at h
  exact h.resolve_left hi'.2

/-- A local bound at a point whose neighbourhoods are obtained by adjoining
the point to members of a given ultrafilter. -/
theorem local_base_of_trace (hp : ultraCharacter p ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → ι ⁻¹' V ∈ p)
    (ho : ∀ A ∈ p, IsOpen (insert x (ι '' A))) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp hp
  refine ⟨(fun A ↦ insert x (ι '' A)) '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact ⟨ho b (hb _ hB), mem_insert _ _⟩
  intro U hU hx
  obtain ⟨b, hB, hsub⟩ := hs _ (hm _ hU hx)
  exact ⟨_, mem_image_of_mem _ hB, insert_subset hx (image_subset_iff.mpr hsub)⟩

/-- A cofinite neighbourhood filter on a countable T₁ space admits
a countable local base. -/
theorem local_base_of_cofinite [T1Space X] [Countable X] (hk : ℵ₀ ≤ κ)
    (hm : ∀ V : Set X, IsOpen V → x ∈ V → Vᶜ.Finite) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ := by
  classical
  let g (s : Finset X) := ((↑s : Set X) \ {x})ᶜ
  refine ⟨range g, ?_, ?_, mk_range_le.trans (mk_le_aleph0.trans hk)⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨s.finite_toSet.sdiff.isClosed.isOpen_compl, fun h ↦ h.2 rfl⟩
  intro U hU hx
  refine ⟨_, mem_range_self (hm _ hU hx).toFinset, ?_⟩
  intro y hy
  by_contra hn
  exact hy ⟨(hm _ hU hx).mem_toFinset.mpr hn, fun h ↦ hn (mem_singleton_iff.mp h ▸ hx)⟩

assert_standard_axioms ultraCharacter_le_piCharacter_of_trace

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_002

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneValues
section _Consolidated_002

/-!
# Stone–Čech compactifications of ℕ, ω₁ and the discrete reals

The natural number remainder has strictly larger cellularity than βℕ
and contains a copy of it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open StoneCechRemainder StoneCechNaturals

theorem beta_nat_spread : 𝔠 ≤ spread (Ultrafilter ℕ) := by
  simpa only [mk_nat, two_power_aleph0] using power_le_spread_ultrafilter ℕ

theorem beta_nat_tightness : 𝔠 ≤ tightness (Ultrafilter ℕ) := by
  simpa only [mk_nat, two_power_aleph0] using power_le_tightness_ultrafilter ℕ

theorem beta_one_size : #StoneCechOmegaOne.Space = 2 ^ (2 ^ ℵ₁ : Cardinal.{0}) := by
  simpa only [mk_omegaOne] using (mk_ultrafilter_of_infinite (α := OmegaOne))

theorem beta_one_piWeight : piWeight StoneCechOmegaOne.Space ≤ ℵ₁ := by
  simpa only [mk_omegaOne] using piWeight_ultrafilter_le OmegaOne

theorem beta_one_piCharacter : ℵ₁ ≤ piCharacter StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using mk_le_piCharacter_ultrafilter OmegaOne

theorem beta_one_spread : 2 ^ ℵ₁ ≤ spread StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using power_le_spread_ultrafilter OmegaOne

theorem beta_one_weight : weight StoneCechOmegaOne.Space ≤ 2 ^ ℵ₁ := by
  simpa only [mk_omegaOne] using weight_ultrafilter_le OmegaOne

theorem beta_one_tightness : 2 ^ ℵ₁ ≤ tightness StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using power_le_tightness_ultrafilter OmegaOne

theorem beta_real_size : #StoneCechUncountable.Space = 2 ^ (2 ^ 𝔠 : Cardinal.{0}) := by
  simpa only [mk_real] using (mk_ultrafilter_of_infinite (α := ℝ))

theorem beta_real_cellularity : 𝔠 ≤ cellularity StoneCechUncountable.Space := by
  simpa only [mk_real] using mk_le_cellularity_ultrafilter ℝ

theorem beta_real_piWeight : piWeight StoneCechUncountable.Space ≤ 𝔠 := by
  simpa only [mk_real] using piWeight_ultrafilter_le ℝ

theorem beta_real_piCharacter : 𝔠 ≤ piCharacter StoneCechUncountable.Space := by
  simpa only [mk_real] using mk_le_piCharacter_ultrafilter ℝ

theorem beta_real_spread : 2 ^ 𝔠 ≤ spread StoneCechUncountable.Space := by
  simpa only [mk_real] using power_le_spread_ultrafilter ℝ

theorem beta_real_weight : weight StoneCechUncountable.Space ≤ 2 ^ 𝔠 := by
  simpa only [mk_real] using weight_ultrafilter_le ℝ

theorem beta_real_tightness : 2 ^ 𝔠 ≤ tightness StoneCechUncountable.Space := by
  simpa only [mk_real] using power_le_tightness_ultrafilter ℝ

/-- The almost disjoint family of branches provides continuum many
pairwise disjoint nonempty opens in the remainder. -/
theorem remainder_cellularity : 𝔠 ≤ cellularity StoneCechRemainder := by
  let U := fun f : ℕ → Bool ↦ basicSet (range (branchCode f))
  have hne (f : ℕ → Bool) : (U f).Nonempty :=
    ⟨branchPoint f, range_branchCode_mem f⟩
  have hi : Function.Injective U := by
    intro f g h
    by_contra hfg
    have hd : Disjoint (U f) (U g) := pairwise_disjoint_branch_basic hfg
    rw [h] at hd
    exact (hne g).ne_empty (disjoint_self.mp hd)
  have hc : 𝔠 = #(range U) := by
    rw [mk_range_eq U hi, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
  rw [hc]
  apply mk_le_cellularity
  · rintro _ ⟨f, rfl⟩
    exact ⟨(isClopen_basicSet _).isOpen, hne f⟩
  · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ h
    exact pairwise_disjoint_branch_basic (fun he ↦ h (congrArg U he))

/-- The closed copy of βℕ in the remainder already has full tightness. -/
theorem remainder_tightness : 𝔠 ≤ tightness StoneCechRemainder :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding
    isClosedEmbedding_betaEmbedding.isEmbedding)

assert_standard_axioms remainder_cellularity
assert_standard_axioms remainder_tightness
assert_standard_axioms beta_one_size
assert_standard_axioms beta_real_size

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardTail
section _Consolidated_003

/-!
# Right-order tail extensions

Adjoining the tail forces Lindelöf degree ℵ₁. The original copy is open,
and each new point has a least neighbourhood, so local π-bases transfer.
In any subspace, just one point suffices to make a dense set of the old
part dense in the entire subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open RightOrderOmegaOneTail

variable {X : Type} {κ : Cardinal}

/-- Adding the ordinal tail brings a small space up to ℵ₁. -/
theorem mk_tail (h : #X ≤ ℵ₁) : #(RightOrderOmegaOneTail X) = ℵ₁ := by
  change #(X ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, add_comm, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left h]

/-- In particular this holds for a countable original space. -/
theorem mk_tail_countable [Countable X] : #(RightOrderOmegaOneTail X) = ℵ₁ :=
  mk_tail (mk_le_aleph0.trans aleph0_lt_aleph_one.le)

variable [TopologicalSpace X]

private theorem upTo_subset {U : Set (RightOrderOmegaOneTail X)} {a : OmegaOne}
    (ho : IsOpen U) (ha : inr a ∈ U) : upTo a ⊆ U := by
  rintro (x | b) h
  · exact (specializes_inl_inr x a).mem_open ho ha
  · exact (specializes_inr_inr (show b ≤ a from h)).mem_open ho ha

/-- Selecting one member of a cover at each tail point also covers the entire original copy. -/
theorem lindelofDegree_tail : lindelofDegree (RightOrderOmegaOneTail X) = ℵ₁ := by
  refine le_antisymm ((lindelofDegree_le_iff aleph0_lt_aleph_one.le).mpr ?_) ?_
  · intro U ho hu
    have hex (a : OmegaOne) : ∃ V ∈ U, inr a ∈ V :=
      mem_sUnion.mp (show inr a ∈ ⋃₀ U by rw [hu]; trivial)
    choose V hv ha using hex
    refine ⟨range V, range_subset_iff.mpr hv, mk_range_le.trans_eq mk_omegaOne,
      eq_univ_of_forall ?_⟩
    rintro (x | a)
    · exact mem_sUnion.mpr ⟨V ⊥, mem_range_self _,
        (specializes_inl_inr x ⊥).mem_open (ho _ (hv ⊥)) (ha ⊥)⟩
    · exact mem_sUnion.mpr ⟨V a, mem_range_self _, ha a⟩
  · rw [aleph_one_le_iff]
    by_contra! h
    exact not_lindelofSpace (X := X)
      (lindelofDegree_eq_aleph0_iff.mp (le_antisymm h (aleph0_le_lindelofDegree _)))

/-- Add the least neighbourhood of each tail point to a base of X. -/
theorem weight_tail_le (h : weight X ≤ κ) (hk : ℵ₁ ≤ κ) :
    weight (RightOrderOmegaOneTail X) ≤ κ := by
  obtain ⟨B, hb, hs⟩ := (weight_le_iff (aleph0_lt_aleph_one.le.trans hk)).mp h
  rw [weight_le_iff (aleph0_lt_aleph_one.le.trans hk)]
  refine ⟨(image inl '' B) ∪ range upTo, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans (mk_omegaOne.trans_le hk))).trans_eq
      (add_eq_self (aleph0_lt_aleph_one.le.trans hk)))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨a, rfl⟩)
    · exact isOpenEmbedding_inl.isOpenMap _ (hb.isOpen h)
    · exact isOpen_upTo a
  rintro (x | a) U hx ho
  · obtain ⟨b, h, hxb, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ inl ⁻¹' U from hx) (ho.preimage RightOrderOmegaOneTail.continuous_inl)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hxb, image_subset_iff.mpr hs⟩
  · exact ⟨_, Or.inr (mem_range_self a), show a ≤ a from le_rfl, upTo_subset ho hx⟩

theorem weight_tail_secondCountable [SecondCountableTopology X] :
    weight (RightOrderOmegaOneTail X) ≤ ℵ₁ :=
  weight_tail_le ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le) le_rfl

/-- Adding a tail does not increase local π-base sizes. -/
theorem piCharacter_tail_le : piCharacter (RightOrderOmegaOneTail X) ≤ piCharacter X := by
  rw [piCharacter_le_iff (aleph0_le_piCharacter X)]
  rintro (x | a)
  · obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff (aleph0_le_piCharacter X)).mp le_rfl x
    refine ⟨image inl '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact ⟨isOpenEmbedding_inl.isOpenMap _ (ho b h).1, (ho b h).2.image _⟩
    · intro U hu hx
      obtain ⟨b, h, hs⟩ := hr _ (hu.preimage RightOrderOmegaOneTail.continuous_inl) hx
      exact ⟨_, mem_image_of_mem _ h, image_subset_iff.mpr hs⟩
  · refine ⟨{upTo a}, ⟨?_, ?_⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans (aleph0_le_piCharacter _)⟩
    · rintro _ rfl
      exact ⟨isOpen_upTo _, inr a, show a ≤ a from le_rfl⟩
    · intro U hu hx
      exact ⟨_, mem_singleton _, upTo_subset hu hx⟩

omit [TopologicalSpace X] in
/-- A subspace meeting the tail has a least new point. -/
private theorem least_tail (S : Set (RightOrderOmegaOneTail X)) :
    ∃ T : Set S, T.Subsingleton ∧ ∀ a : OmegaOne, inr a ∈ S →
      ∃ b ≤ a, ∃ hb : inr b ∈ S, (⟨inr b, hb⟩ : S) ∈ T := by
  by_cases h : {a : OmegaOne | inr a ∈ S}.Nonempty
  · obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min _ h
    exact ⟨{⟨inr b, hb⟩}, subsingleton_singleton, fun a ha ↦
      ⟨b, not_lt.mp (hmin a ha), hb, mem_singleton _⟩⟩
  · exact ⟨∅, subsingleton_empty, fun a ha ↦ (h ⟨a, ha⟩).elim⟩

/-- Adjoin at most one tail point to a dense subset of the old part. -/
theorem hereditaryDensity_tail :
    hereditaryDensity (RightOrderOmegaOneTail X) = hereditaryDensity X := by
  have hk := aleph0_le_hereditaryDensity X
  refine le_antisymm ((hereditaryDensity_le_iff hk).mpr ?_)
    (hereditaryDensity_le_of_isEmbedding isOpenEmbedding_inl.isEmbedding)
  intro S
  let A := inl ⁻¹' S
  let f : A → S := fun a ↦ ⟨inl a.val, a.property⟩
  have hf : Continuous f :=
    (RightOrderOmegaOneTail.continuous_inl.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density A
  obtain ⟨T, ht, hm⟩ := least_tail S
  refine (density_le_iff hk).mpr ⟨f '' D ∪ T, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans (hs.trans (density_subspace_le_hereditaryDensity A)))
      ((le_aleph0_iff_set_countable.mpr ht.countable).trans hk)).trans_eq (add_eq_self hk))⟩
  rintro ⟨x | a, hx⟩
  · exact closure_mono subset_union_left (image_closure_subset_closure_image hf
      (mem_image_of_mem f (hd (⟨x, hx⟩ : A))))
  · obtain ⟨b, hb, hs, ht⟩ := hm a hx
    have h : (⟨inr b, hs⟩ : S) ⤳ ⟨inr a, hx⟩ :=
      (subtype_specializes_iff _ _).mpr (specializes_inr_inr hb)
    exact closure_mono (singleton_subset_iff.mpr (Or.inr ht)) h.mem_closure

theorem hereditaryDensity_tail_secondCountable [SecondCountableTopology X] :
    hereditaryDensity (RightOrderOmegaOneTail X) ≤ ℵ₀ :=
  hereditaryDensity_tail.trans_le ((hereditaryDensity_le_weight X).trans_eq
    (weight_eq_aleph0_iff.mpr inferInstance))

theorem hereditaryDensity_tail_countable [Countable X] :
    hereditaryDensity (RightOrderOmegaOneTail X) ≤ ℵ₀ :=
  hereditaryDensity_tail.trans_le ((hereditaryDensity_le_networkWeight X).trans
    ((networkWeight_le_card X).trans_eq (card_eq_aleph0_iff.mpr inferInstance)))

assert_standard_axioms lindelofDegree_tail
assert_standard_axioms weight_tail_le
assert_standard_axioms piCharacter_tail_le
assert_standard_axioms hereditaryDensity_tail

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_003
