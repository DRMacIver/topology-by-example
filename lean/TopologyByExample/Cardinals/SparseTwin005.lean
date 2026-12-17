/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.SparseTwin005`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerPlateauAD
section _Consolidated_001

/-!
# Duplicates of subspaces of a cube

A prescribed number of vertices gives a duplicate with the same cellularity.
Its Lindelöf degree and character are bounded by the width of the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

/-- A duplicate of a subspace of the cube, with one extra summand to
attain the two upper bounds for character and Lindelöf degree. -/
theorem exists_plateauAD_le {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ)
    (hμ : θ ≤ μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, θ, θ, μ] := by
  have : Infinite (CantorCube θ) := CantorCube.infinite hθ
  have hmk : μ ≤ #(CantorCube θ) := by
    rw [← card_eq_mk, CantorCube.card_eq hθ]
    exact hs
  obtain ⟨S, hS⟩ := Cardinal.le_mk_iff_exists_set.mp hmk
  have : Infinite S := aleph0_le_mk_iff.mp (hS.symm ▸ hθ.trans hμ)
  have : Infinite (AlexandroffDup S) := AlexandroffDup.infinite
  have hpow := (cantor θ).le
  have : Infinite (KatetovDenseSub θ θ) := KatetovDenseSub.infinite hθ le_rfl hpow
  have hcard : card S = μ := (card_eq_mk S).trans hS
  have hw := (weight_subtype_le S).trans (CantorCube.weight_eq hθ).le
  have hL := (lindelofDegree_le_weight S).trans hw
  have hχ := (character_le_weight S).trans hw
  refine ⟨AlexandroffDup S ⊕ KatetovDenseSub θ θ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hθ le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
    AlexandroffDup.weight_eq, AlexandroffDup.lindelofDegree_eq, AlexandroffDup.character_eq,
    AlexandroffDup.card_eq, hcard, hμ, hw.trans hμ, hL, hχ, hθ.trans hμ]

/-- The duplicate profile for a subspace larger than the width of a separable cube. -/
theorem exists_plateauAD {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (_hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, θ, θ, μ] :=
  exists_plateauAD_le hθ hμ.le hs

assert_standard_axioms exists_plateauAD

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerPlateauPuncture
section _Consolidated_002

/-!
# Intermediate weights from partial punctures in cubes

For a prescribed weight between the width of a cube and its
cardinality, remove a convergent sequence from the basic neighbourhoods of
its limit in just the chosen fibres. Bounds on density and Lindelöfness follow
by comparison with the space punctured in all eligible fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

namespace PlateauPuncture

open PunctureSeq

variable {κ θ : Cardinal.{0}}

/-- The deleted sequence at a selected limit, and the empty set elsewhere. -/
def removed (S : Set (CantorCube θ)) (x : (Base κ θ)) : Set (Base κ θ) :=
  open scoped Classical in
  if x = limPt κ θ x.1.2 ∧ x.1.2 ∈ S then seqSet κ θ x.1.2 else ∅

/-- The carrier with deletions in the fibres selected by `S`. -/
structure Point (κ : Cardinal.{0}) (S : Set (CantorCube θ)) where
  /-- The underlying ambient point. -/
  val : (Base κ θ)

variable {S : Set (CantorCube θ)}

instance : TopologicalSpace (Point κ S) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Base κ θ), IsOpen V ∧ x.val ∈ V ∧
    Point.val ⁻¹' (V \ removed S x.val) ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter U W hU hW x hx := by
    obtain ⟨V, hv, hxv, hvs⟩ := hU x hx.1
    obtain ⟨Z, hz, hxz, hzs⟩ := hW x hx.2
    exact ⟨V ∩ Z, hv.inter hz, ⟨hxv, hxz⟩, fun _ hy ↦
      ⟨hvs ⟨hy.1.1, hy.2⟩, hzs ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion F hF x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hvs⟩ := hF U hu x hxu
    exact ⟨V, hv, hxv, hvs.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point κ S)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set (Base κ θ), IsOpen V ∧ x.val ∈ V ∧
      Point.val ⁻¹' (V \ removed S x.val) ⊆ U := Iff.rfl

theorem continuous_val : Continuous (Point.val (κ := κ) (S := S)) := by
  rw [continuous_def]
  exact fun V hv ↦ open_iff.mpr fun _ hx ↦ ⟨V, hv, hx, fun _ hy ↦ hy.1⟩

instance : T2Space (Point κ S) :=
  T2Space.of_injective_continuous (by rintro ⟨x⟩ ⟨y⟩ h; cases h; rfl) continuous_val

/-- The comparison with the fully punctured topology. -/
def forget (x : PunctureSeq κ θ) : Point κ S := ⟨x.toBase⟩

theorem continuous_forget (hS : S ⊆ goodIdx κ θ) : Continuous (forget (κ := κ) (S := S)) := by
  have hsub (x : (Base κ θ)) : removed S x ⊆ punctSet κ θ x := by
    unfold removed
    split
    · next h =>
        have hx := h.1
        have ha := hS h.2
        have h0 : x.1.1 = zeroSig κ := congrArg (fun y : (Base κ θ) ↦ y.1.1) hx
        have hz : x.2 = zeroNat := congrArg Prod.snd hx
        simp [punctSet, h0, hz, ha]
    · exact empty_subset _
  rw [continuous_def]
  intro U hu
  apply PunctureSeq.isOpen_iff.mpr
  intro x hx
  obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu (forget x) hx
  exact ⟨V, hv, hxv, fun y hy ↦ hvs (a := forget y) ⟨hy.1, fun h ↦ hy.2 (hsub _ h)⟩⟩

theorem removed_lim {a : (CantorCube θ)} (ha : a ∈ S) :
    removed S (limPt κ θ a) = seqSet κ θ a := by
  simp [removed, limPt, ha]

theorem not_removed (x : (Base κ θ)) : x ∉ removed S x := by
  unfold removed
  split
  · next h => exact fun hx ↦ limPt_not_mem_seqSet κ θ x.1.2 (h.1 ▸ hx)
  · exact notMem_empty _

theorem open_compl_seq {a : (CantorCube θ)} (ha : a ∈ S) :
    IsOpen ((Point.val (κ := κ) (S := S)) ⁻¹' (seqSet κ θ a)ᶜ) := by
  apply open_iff.mpr
  rintro ⟨x⟩ hx
  by_cases he : x = limPt κ θ a
  · subst x
    refine ⟨univ, isOpen_univ, trivial, ?_⟩
    exact fun _ hy ↦ (removed_lim (κ := κ) ha) ▸ hy.2
  · refine ⟨(insert (limPt κ θ a) (seqSet κ θ a))ᶜ,
      (isClosed_insert_seqSet κ θ a).isOpen_compl, fun h ↦ h.elim he hx, ?_⟩
    exact fun _ hy h ↦ hy.1 (Or.inr h)

theorem open_cut (x : (Base κ θ)) {V : Set (Base κ θ)} (hv : IsOpen V) :
    IsOpen ((Point.val (κ := κ) (S := S)) ⁻¹' (V \ removed S x)) := by
  unfold removed
  split
  · next h =>
    exact (hv.preimage continuous_val).inter (open_compl_seq h.2)
  · rw [sdiff_empty]
    exact hv.preimage continuous_val

private theorem ground_weight (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) :
    weight (Base κ θ) = θ := by
  rw [weight_homeomorph (baseHomeomorph (hκ.trans hθ))]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ hθ hc) 2

/-- Deleting the designated sequence at a single point preserves the upper
bound from the ordinary local base. -/
theorem character_le (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) (S : Set (CantorCube θ)) :
    character (Point κ S) ≤ θ := by
  rw [character_le_iff (hκ.trans hθ)]
  intro x
  have hc := (character_le_weight (Base κ θ)).trans (ground_weight hκ hθ hc).le
  obtain ⟨B, ho, hb, hcard⟩ := (character_le_iff (hκ.trans hθ)).mp hc x.val
  let f (V : Set (Base κ θ)) := Point.val (κ := κ) (S := S) ⁻¹' (V \ removed S x.val)
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans hcard⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x.val (ho V hv).1, (ho V hv).2, not_removed x.val⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    exact ⟨f W, ⟨W, hw, rfl⟩, fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩⟩

/-- The ordinary basic sets and their differences with one selected
sequence form a basis of the required size. -/
theorem weight_le (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) (hS : θ ≤ #S) :
    weight (Point κ S) ≤ #S := by
  have hω := hκ.trans (hθ.trans hS)
  rw [weight_le_iff hω]
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Base κ θ)
  have hB := hBC.trans ((ground_weight hκ hθ hc).le.trans hS)
  let f (V : Set (Base κ θ)) := Point.val (κ := κ) (S := S) ⁻¹' V
  let g (p : B × S) := f (p.1.val \ seqSet κ θ p.2.val)
  refine ⟨f '' B ∪ range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨V, hv, rfl⟩ | ⟨⟨V, a⟩, rfl⟩)
    · exact (hb.isOpen hv).preimage continuous_val
    · exact ((hb.isOpen V.property).preimage continuous_val).inter
        (open_compl_seq (κ := κ) a.property)
  · intro x U hx hu
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hxw, hwv⟩ := hb.exists_subset_of_mem_open hxv hv
    refine ⟨f (W \ removed S x.val), ?_, ⟨hxw, not_removed x.val⟩, ?_⟩
    · unfold removed
      split
      · next h => exact Or.inr ⟨(⟨W, hw⟩, ⟨x.val.1.2, h.2⟩), rfl⟩
      · rw [sdiff_empty]
        exact Or.inl ⟨W, hw, rfl⟩
    · exact fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩
  · have hprod : #(B × S) ≤ #S := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hB le_rfl).trans (mul_eq_self hω).le
    exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hB)
      (mk_range_le.trans hprod)).trans (add_eq_self hω).le)

/-- Two fibres cannot choose both the same punctured basic set and the
same ambient basic set. -/
theorem weight_ge (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ) (hS : θ < #S) :
    #S ≤ weight (Point κ S) := by
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Point κ S)
  obtain ⟨D, hd, he⟩ := exists_basis_mk_le_weight (Base κ θ)
  have choose_pair (a : S) : ∃ (U : B) (V : D),
      U.val ⊆ Point.val ⁻¹' (seqSet κ θ a.val)ᶜ ∧ limPt κ θ a.val ∈ V.val ∧
        Point.val ⁻¹' (V.val \ seqSet κ θ a.val) ⊆ U.val := by
    let x : Point κ S := ⟨limPt κ θ a.val⟩
    have hx : x ∈ Point.val ⁻¹' (seqSet κ θ a.val)ᶜ := limPt_not_mem_seqSet _ _ _
    obtain ⟨U, hu, hxu, hus⟩ := hb.exists_subset_of_mem_open hx (open_compl_seq (κ := κ) a.property)
    obtain ⟨W, hw, hxw, hws⟩ := open_iff.mp (hb.isOpen hu) x hxu
    obtain ⟨V, hv, hxv, hvw⟩ := hd.exists_subset_of_mem_open hxw hw
    refine ⟨⟨U, hu⟩, ⟨V, hv⟩, hus, hxv, ?_⟩
    change Point.val ⁻¹' (W \ removed S (limPt κ θ a.val)) ⊆ U at hws
    rw [removed_lim a.property] at hws
    exact fun _ hy ↦ hws ⟨hvw hy.1, hy.2⟩
  choose U V hU hV hsub using choose_pair
  have hinj : Injective (fun a : S ↦ (U a, V a)) := by
    intro a b h
    have hu : U a = U b := congrArg Prod.fst h
    have hv : V a = V b := congrArg Prod.snd h
    by_contra hne
    let f : (ℕ → Bool) → (Base κ θ) := fun t ↦ ((zeroSig κ, b.val), t)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    have ho := (hd.isOpen (V a).property).preimage hf
    have hzero : zeroNat ∈ f ⁻¹' (V a).val := hv.symm ▸ hV b
    obtain ⟨n, hn⟩ := (tendsto_unitNat.eventually (ho.mem_nhds hzero)).exists
    let y : Point κ S := ⟨f (unitNat n)⟩
    have hy : y.val ∉ seqSet κ θ a.val := by
      rintro ⟨m, hm⟩
      exact hne (Subtype.ext (congrArg (fun p : (Base κ θ) ↦ p.1.2) hm))
    have hyb : y ∈ (U b).val := hu ▸ hsub a ⟨hn, hy⟩
    exact hU b hyb ⟨n, rfl⟩
  have hle : #S ≤ weight (Point κ S) * θ := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_mul' hBC (he.trans (ground_weight hκ hθ hc).le)
  rw [mul_eq_max (aleph0_le_weight _) (hκ.trans hθ)] at hle
  exact (le_max_iff.mp hle).resolve_right hS.not_ge

/-- The comparison map is a bijection on the underlying sets. -/
def equiv (S : Set (CantorCube θ)) : PunctureSeq κ θ ≃ Point κ S where
  toFun := forget
  invFun x := ⟨x.val⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The original product as a second summand fixes density and character. -/
theorem exists_vec (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ) (hc : θ ≤ 2 ^ κ)
    (hS : S ⊆ goodIdx κ θ) (hsize : θ < #S) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, κ, #S, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite (PunctureSeq κ θ) := PunctureSeq.infinite hκ
  have : Infinite (Point κ S) := Infinite.of_injective (equiv S) (equiv S).injective
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube θ) := CantorCube.infinite (hκ.trans hθ)
  have hs : Surjective (forget (κ := κ) (S := S)) := (equiv S).surjective
  have hd : density (Point κ S) ≤ κ :=
    (density_le_of_continuous_surjective (continuous_forget hS) hs).trans
      (PunctureSeq.density_eq hκ hθ hc).le
  have hcell : cellularity (Point κ S) ≤ ℵ₀ :=
    (cellularity_le_of_continuous_surjective (continuous_forget hS) hs).trans
      (PunctureSeq.cellularity_eq hκ hθ hc).le
  have hL : lindelofDegree (Point κ S) ≤ ℵ₀ :=
    (lindelofDegree_le_of_continuous_surjective (continuous_forget hS) hs).trans
      PunctureSeq.lindelofDegree_eq.le
  have hw := le_antisymm (weight_le hκ hθ hc hsize.le) (weight_ge hκ hθ hc hsize)
  have hcard : card (Point κ S) = 2 ^ θ := by
    rw [card_eq_mk, ← mk_congr (equiv S), ← card_eq_mk]
    exact PunctureSeq.card_eq hκ hθ
  refine ⟨Point κ S ⊕ (SigmaZero κ × CantorCube θ), inferInstance,
    inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sigmaZero_prod_cantor hκ hθ hc]
  fin_cases i <;> simp [classicSixVec, hd, hcell, hw, hL, hcard, hsize.le, character_le hκ hθ hc S]

end PlateauPuncture

/-- Partial punctures over a dense finite-support subspace give prescribed density,
character and weight while retaining countable cellularity and Lindelöf degree. -/
theorem exists_generalPuncture {κ θ μ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hθ : κ ≤ θ)
    (hc : θ ≤ 2 ^ κ) (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, κ, μ, ℵ₀, θ, 2 ^ θ] := by
  have hmk : μ ≤ #(PunctureSeq.goodIdx κ θ) := by
    rw [PunctureSeq.goodIdx_mk_eq hκ hθ hc]
    exact hs
  obtain ⟨F, hf⟩ := le_mk_iff_exists_set.mp hmk
  let S := Subtype.val '' F
  have hS : S ⊆ PunctureSeq.goodIdx κ θ := by
    rintro _ ⟨a, _, rfl⟩
    exact a.property
  have hcard : #S = μ := (mk_image_eq_of_injOn _ _ Subtype.val_injective.injOn).trans hf
  rw [← hcard] at hμ ⊢
  exact PlateauPuncture.exists_vec hκ hθ hc hS hμ

/-- Partial punctures attain every weight strictly above the width of a separable cube
up to its cardinality, with density and Lindelöf degree countable. -/
theorem exists_plateauPuncture {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) (hμ : θ < μ)
    (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, θ, 2 ^ θ] := by
  exact exists_generalPuncture le_rfl hθ (hc.trans two_power_aleph0.ge) hμ hs

assert_standard_axioms exists_generalPuncture
assert_standard_axioms exists_plateauPuncture

end TopologyByExample.Cardinals

end
end _Consolidated_002
