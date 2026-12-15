/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Intermediate weights from partial punctures in separable cubes

For a prescribed weight between the width of a separable cube and its
cardinality, remove a convergent sequence from the basic neighbourhoods of
its limit in just the chosen fibres. Separability and Lindelöfness follow
by comparison with the space punctured in all eligible fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

namespace PlateauPuncture

open PunctureSeq

variable {θ : Cardinal.{0}}


/-- The deleted sequence at a selected limit, and the empty set elsewhere. -/
def removed (S : Set (CantorCube θ)) (x : (Base ℵ₀ θ)) : Set (Base ℵ₀ θ) :=
  open scoped Classical in
  if x = limPt ℵ₀ θ x.1.2 ∧ x.1.2 ∈ S then seqSet ℵ₀ θ x.1.2 else ∅

/-- The carrier with deletions in the fibres selected by `S`. -/
structure Point (S : Set (CantorCube θ)) where
  /-- The underlying ambient point. -/
  val : (Base ℵ₀ θ)

variable {S : Set (CantorCube θ)}

instance : TopologicalSpace (Point S) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Base ℵ₀ θ), IsOpen V ∧ x.val ∈ V ∧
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

theorem open_iff {U : Set (Point S)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set (Base ℵ₀ θ), IsOpen V ∧ x.val ∈ V ∧
      Point.val ⁻¹' (V \ removed S x.val) ⊆ U := Iff.rfl

theorem continuous_val : Continuous (Point.val (S := S)) := by
  rw [continuous_def]
  exact fun V hv ↦ open_iff.mpr fun _ hx ↦ ⟨V, hv, hx, fun _ hy ↦ hy.1⟩

instance : T2Space (Point S) :=
  T2Space.of_injective_continuous (by rintro ⟨x⟩ ⟨y⟩ h; cases h; rfl) continuous_val

/-- The comparison with the fully punctured topology. -/
def forget (x : PunctureSeq ℵ₀ θ) : Point S := ⟨x.toBase⟩

theorem continuous_forget (hS : S ⊆ goodIdx ℵ₀ θ) : Continuous (forget (S := S)) := by
  have hsub (x : (Base ℵ₀ θ)) : removed S x ⊆ punctSet ℵ₀ θ x := by
    unfold removed
    split
    · next h =>
        have hx := h.1
        have ha := hS h.2
        have h0 : x.1.1 = zeroSig ℵ₀ := congrArg (fun y : (Base ℵ₀ θ) ↦ y.1.1) hx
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
    removed S (limPt ℵ₀ θ a) = seqSet ℵ₀ θ a := by
  simp [removed, limPt, ha]

theorem not_removed (x : (Base ℵ₀ θ)) : x ∉ removed S x := by
  unfold removed
  split
  · next h => exact fun hx ↦ limPt_not_mem_seqSet ℵ₀ θ x.1.2 (h.1 ▸ hx)
  · exact notMem_empty _

theorem open_compl_seq {a : (CantorCube θ)} (ha : a ∈ S) :
    IsOpen ((Point.val (S := S)) ⁻¹' (seqSet ℵ₀ θ a)ᶜ) := by
  apply open_iff.mpr
  rintro ⟨x⟩ hx
  by_cases he : x = limPt ℵ₀ θ a
  · subst x
    refine ⟨univ, isOpen_univ, trivial, ?_⟩
    exact fun _ hy ↦ (removed_lim ha) ▸ hy.2
  · refine ⟨(insert (limPt ℵ₀ θ a) (seqSet ℵ₀ θ a))ᶜ,
      (isClosed_insert_seqSet ℵ₀ θ a).isOpen_compl, fun h ↦ h.elim he hx, ?_⟩
    exact fun _ hy h ↦ hy.1 (Or.inr h)

theorem open_cut (x : (Base ℵ₀ θ)) {V : Set (Base ℵ₀ θ)} (hv : IsOpen V) :
    IsOpen ((Point.val (S := S)) ⁻¹' (V \ removed S x)) := by
  unfold removed
  split
  · next h =>
    exact (hv.preimage continuous_val).inter (open_compl_seq h.2)
  · rw [sdiff_empty]
    exact hv.preimage continuous_val

private theorem ground_weight (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) : weight (Base ℵ₀ θ) = θ := by
  rw [weight_homeomorph (baseHomeomorph hθ)]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor le_rfl hθ
    (hc.trans two_power_aleph0.ge)) 2

/-- Deleting the designated sequence at a single point preserves the upper
bound from the ordinary local base. -/
theorem character_le (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) (S : Set (CantorCube θ)) :
    character (Point S) ≤ θ := by
  rw [character_le_iff hθ]
  intro x
  have hc := (character_le_weight (Base ℵ₀ θ)).trans (ground_weight hθ hc).le
  obtain ⟨B, ho, hb, hcard⟩ := (character_le_iff hθ).mp hc x.val
  let f (V : Set (Base ℵ₀ θ)) := Point.val (S := S) ⁻¹' (V \ removed S x.val)
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans hcard⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x.val (ho V hv).1, (ho V hv).2, not_removed x.val⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    exact ⟨f W, ⟨W, hw, rfl⟩, fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩⟩

/-- The ordinary basic sets and their differences with one selected
sequence form a basis of the required size. -/
theorem weight_le (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) (hS : θ ≤ #S) : weight (Point S) ≤ #S := by
  have hω := hθ.trans hS
  rw [weight_le_iff hω]
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Base ℵ₀ θ)
  have hB := hBC.trans ((ground_weight hθ hc).le.trans hS)
  let f (V : Set (Base ℵ₀ θ)) := Point.val (S := S) ⁻¹' V
  let g (p : B × S) := f (p.1.val \ seqSet ℵ₀ θ p.2.val)
  refine ⟨f '' B ∪ range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨V, hv, rfl⟩ | ⟨⟨V, a⟩, rfl⟩)
    · exact (hb.isOpen hv).preimage continuous_val
    · exact ((hb.isOpen V.property).preimage continuous_val).inter (open_compl_seq a.property)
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
theorem weight_ge (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) (hS : θ < #S) : #S ≤ weight (Point S) := by
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Point S)
  obtain ⟨D, hd, he⟩ := exists_basis_mk_le_weight (Base ℵ₀ θ)
  have choose_pair (a : S) : ∃ (U : B) (V : D),
      U.val ⊆ Point.val ⁻¹' (seqSet ℵ₀ θ a.val)ᶜ ∧ limPt ℵ₀ θ a.val ∈ V.val ∧
        Point.val ⁻¹' (V.val \ seqSet ℵ₀ θ a.val) ⊆ U.val := by
    let x : Point S := ⟨limPt ℵ₀ θ a.val⟩
    have hx : x ∈ Point.val ⁻¹' (seqSet ℵ₀ θ a.val)ᶜ := limPt_not_mem_seqSet _ _ _
    obtain ⟨U, hu, hxu, hus⟩ := hb.exists_subset_of_mem_open hx (open_compl_seq a.property)
    obtain ⟨W, hw, hxw, hws⟩ := open_iff.mp (hb.isOpen hu) x hxu
    obtain ⟨V, hv, hxv, hvw⟩ := hd.exists_subset_of_mem_open hxw hw
    refine ⟨⟨U, hu⟩, ⟨V, hv⟩, hus, hxv, ?_⟩
    change Point.val ⁻¹' (W \ removed S (limPt ℵ₀ θ a.val)) ⊆ U at hws
    rw [removed_lim a.property] at hws
    exact fun _ hy ↦ hws ⟨hvw hy.1, hy.2⟩
  choose U V hU hV hsub using choose_pair
  have hinj : Injective (fun a : S ↦ (U a, V a)) := by
    intro a b h
    have hu : U a = U b := congrArg Prod.fst h
    have hv : V a = V b := congrArg Prod.snd h
    by_contra hne
    let f : (ℕ → Bool) → (Base ℵ₀ θ) := fun t ↦ ((zeroSig ℵ₀, b.val), t)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    have ho := (hd.isOpen (V a).property).preimage hf
    have hzero : zeroNat ∈ f ⁻¹' (V a).val := hv.symm ▸ hV b
    obtain ⟨n, hn⟩ := (tendsto_unitNat.eventually (ho.mem_nhds hzero)).exists
    let y : Point S := ⟨f (unitNat n)⟩
    have hy : y.val ∉ seqSet ℵ₀ θ a.val := by
      rintro ⟨m, hm⟩
      exact hne (Subtype.ext (congrArg (fun p : (Base ℵ₀ θ) ↦ p.1.2) hm))
    have hyb : y ∈ (U b).val := hu ▸ hsub a ⟨hn, hy⟩
    exact hU b hyb ⟨n, rfl⟩
  have hle : #S ≤ weight (Point S) * θ := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_mul' hBC (he.trans (ground_weight hθ hc).le)
  rw [mul_eq_max (aleph0_le_weight _) hθ] at hle
  exact (le_max_iff.mp hle).resolve_right hS.not_ge

/-- The comparison map is a bijection on the underlying sets. -/
def equiv (S : Set (CantorCube θ)) : PunctureSeq ℵ₀ θ ≃ Point S where
  toFun := forget
  invFun x := ⟨x.val⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- Adding the countable dense cube makes the character bound exact. -/
theorem exists_vec (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) (hS : S ⊆ goodIdx ℵ₀ θ) (hsize : θ < #S) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, #S, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite (PunctureSeq ℵ₀ θ) := PunctureSeq.infinite le_rfl
  have : Infinite (Point S) := Infinite.of_injective (equiv S) (equiv S).injective
  have : Infinite (CountableDenseCube θ hc) :=
    CountableDenseCube.infinite hθ hc
  have hs : Surjective (forget (S := S)) := (equiv S).surjective
  have hd : density (Point S) = ℵ₀ :=
    le_antisymm ((density_le_of_continuous_surjective (continuous_forget hS) hs).trans
      (PunctureSeq.density_eq le_rfl hθ (hc.trans two_power_aleph0.ge)).le) (aleph0_le_density _)
  have hcell := le_antisymm ((cellularity_le_density (Point S)).trans hd.le)
    (aleph0_le_cellularity _)
  have hL : lindelofDegree (Point S) = ℵ₀ :=
    le_antisymm ((lindelofDegree_le_of_continuous_surjective (continuous_forget hS) hs).trans
      PunctureSeq.lindelofDegree_eq.le) (aleph0_le_lindelofDegree _)
  have hw := le_antisymm (weight_le hθ hc hsize.le) (weight_ge hθ hc hsize)
  have hcard : card (Point S) = 2 ^ θ := by
    rw [card_eq_mk, ← mk_congr (equiv S), ← card_eq_mk]
    exact PunctureSeq.card_eq le_rfl hθ
  have hv : classicSixVec (CountableDenseCube θ hc) =
      ![ℵ₀, ℵ₀, θ, ℵ₀, θ, ℵ₀] := by
    ext i
    fin_cases i <;> simp [classicSixVec, CountableDenseCube.cellularity_eq hc,
      CountableDenseCube.density_eq hc, CountableDenseCube.weight_eq hθ hc,
      CountableDenseCube.lindelofDegree_eq hc, CountableDenseCube.character_eq hθ hc,
      CountableDenseCube.card_eq hc]
  refine ⟨Point S ⊕ CountableDenseCube θ hc, inferInstance,
    inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, hv]
  fin_cases i <;> simp [classicSixVec, hd, hcell, hw, hL, hcard, hsize.le, character_le hθ hc S,
    hθ.trans (cantor _).le]

end PlateauPuncture

/-- Partial punctures attain every weight strictly above the width of a separable cube
up to its cardinality, with density and Lindelöf degree countable. -/
theorem exists_plateauPuncture {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) (hμ : θ < μ)
    (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, θ, 2 ^ θ] := by
  have hmk : μ ≤ #(PunctureSeq.goodIdx ℵ₀ θ) := by
    rw [PunctureSeq.goodIdx_mk_eq le_rfl hθ (hc.trans two_power_aleph0.ge)]
    exact hs
  obtain ⟨F, hf⟩ := le_mk_iff_exists_set.mp hmk
  let S := Subtype.val '' F
  have hS : S ⊆ PunctureSeq.goodIdx ℵ₀ θ := by
    rintro _ ⟨a, _, rfl⟩
    exact a.property
  have hcard : #S = μ := (mk_image_eq_of_injOn _ _ Subtype.val_injective.injOn).trans hf
  rw [← hcard] at hμ ⊢
  exact PlateauPuncture.exists_vec hθ hc hS hμ

assert_standard_axioms exists_plateauPuncture

end TopologyByExample.Cardinals
