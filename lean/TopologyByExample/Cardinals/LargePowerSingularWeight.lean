/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Raising weight with a convergent sequence

Puncture the product with a convergent sequence in selected fibres. The
result projects continuously onto the original space. It is also a
continuous image of countably many disjoint copies of the original space.
This fixes cellularity, density and Lindelöf degree on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace Filter Topology

namespace TopologyByExample.Cardinals

namespace SequencePuncture

open PunctureSeq

/-- A convergent sequence together with its limit. -/
abbrev K := ↥(insert zeroNat (range unitNat))

/-- The limit of the sequence. -/
def lim : K := ⟨zeroNat, Or.inl rfl⟩

/-- The term indexed by n. -/
def term (n : ℕ) : K := ⟨unitNat n, Or.inr (mem_range_self _)⟩

theorem tends : Tendsto term atTop (𝓝 lim) :=
  tendsto_subtype_rng.mpr tendsto_unitNat

/-- Enumerate the sequence space, starting with its limit. -/
def enum : ℕ → K
  | 0 => lim
  | n + 1 => term n

theorem onto : Surjective enum := by
  rintro ⟨x, rfl | ⟨n, rfl⟩⟩
  · exact ⟨0, rfl⟩
  · exact ⟨n + 1, rfl⟩

instance : Nonempty K := ⟨lim⟩

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- The vertical sequence above a, with its limit omitted. -/
def seqSet (a : X) : Set (X × K) := {y | y.1 = a ∧ y.2 ≠ lim}

/-- The set deleted from neighbourhoods at the selected limit points. -/
def removed (S : Set X) (x : X × K) : Set (X × K) := by
  classical
  exact if x.2 = lim ∧ x.1 ∈ S then seqSet x.1 else ∅

/-- The carrier with deletions in the fibres selected by `S`. -/
structure Point (S : Set X) where
  /-- The underlying ambient point. -/
  val : (X × K)

variable {S : Set X}

instance : TopologicalSpace (Point S) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (X × K), IsOpen V ∧ x.val ∈ V ∧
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

omit [T2Space X] in
theorem open_iff {U : Set (Point S)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set (X × K), IsOpen V ∧ x.val ∈ V ∧
      Point.val ⁻¹' (V \ removed S x.val) ⊆ U := Iff.rfl

omit [T2Space X] in
theorem continuous_val : Continuous (Point.val (S := S)) := by
  rw [continuous_def]
  exact fun V hv ↦ open_iff.mpr fun _ hx ↦ ⟨V, hv, hx, fun _ hy ↦ hy.1⟩

instance : T2Space (Point S) :=
  T2Space.of_injective_continuous (by rintro ⟨x⟩ ⟨y⟩ h; cases h; rfl) continuous_val

omit [TopologicalSpace X] [T2Space X] in
theorem removed_lim {a : X} (ha : a ∈ S) :
    removed S (a, lim) = seqSet a := by simp [removed, ha]

omit [TopologicalSpace X] [T2Space X] in
theorem not_removed (x : X × K) : x ∉ removed S x := by
  unfold removed
  split
  · next h => exact fun hx ↦ hx.2 h.1
  · exact notMem_empty _

theorem open_compl_seq {a : X} (ha : a ∈ S) :
    IsOpen ((Point.val (S := S)) ⁻¹' (seqSet a)ᶜ) := by
  apply open_iff.mpr
  rintro ⟨⟨x, t⟩⟩ hx
  by_cases he : x = a
  · subst x
    have ht : t = lim := by_contra fun h ↦ hx ⟨rfl, h⟩
    subst t
    refine ⟨univ, isOpen_univ, trivial, ?_⟩
    exact fun _ hy ↦ (removed_lim ha) ▸ hy.2
  · refine ⟨Prod.fst ⁻¹' ({a}ᶜ : Set X), isClosed_singleton.isOpen_compl.preimage continuous_fst,
      he, ?_⟩
    exact fun _ hy h ↦ hy.1 h.1

theorem open_cut (x : (X × K)) {V : Set (X × K)} (hv : IsOpen V) :
    IsOpen ((Point.val (S := S)) ⁻¹' (V \ removed S x)) := by
  unfold removed
  split
  · next h =>
    exact (hv.preimage continuous_val).inter (open_compl_seq h.2)
  · rw [sdiff_empty]
    exact hv.preimage continuous_val

variable [Infinite X]

private theorem ground_weight (X : Type) [TopologicalSpace X] [Infinite X] :
    weight (X × K) = weight X := by
  rw [weight_prod, weight_eq_aleph0_iff.mpr (inferInstance : SecondCountableTopology K),
    max_eq_left (aleph0_le_weight _)]

/-- Deleting the designated sequence at a single point preserves the upper
bound from the ordinary local base. -/
theorem character_le (h : character X = ℵ₀) (S : Set X) :
    character (Point S) ≤ ℵ₀ := by
  rw [character_le_iff le_rfl]
  intro x
  have hc : character (X × K) ≤ ℵ₀ := by
    rw [character_prod, h, character_eq_aleph0_iff.mpr (inferInstance : FirstCountableTopology K),
      max_self]
  obtain ⟨B, ho, hb, hcard⟩ := (character_le_iff le_rfl).mp hc x.val
  let f (V : Set (X × K)) := Point.val (S := S) ⁻¹' (V \ removed S x.val)
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans hcard⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x.val (ho V hv).1, (ho V hv).2, not_removed x.val⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    exact ⟨f W, ⟨W, hw, rfl⟩, fun _ hy ↦ hvs ⟨hwv hy.1, hy.2⟩⟩

/-- The ordinary basic sets and their differences with one selected
sequence form a basis of the required size. -/
theorem weight_le (hS : weight X ≤ #S) : weight (Point S) ≤ #S := by
  have hω := (aleph0_le_weight X).trans hS
  rw [weight_le_iff hω]
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (X × K)
  have hB := hBC.trans ((ground_weight X).le.trans hS)
  let f (V : Set (X × K)) := Point.val (S := S) ⁻¹' V
  let g (p : B × S) := f (p.1.val \ seqSet p.2.val)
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
      · next h => exact Or.inr ⟨(⟨W, hw⟩, ⟨x.val.1, h.2⟩), rfl⟩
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
theorem weight_ge (hS : weight X < #S) : #S ≤ weight (Point S) := by
  obtain ⟨B, hb, hBC⟩ := exists_basis_mk_le_weight (Point S)
  obtain ⟨D, hd, he⟩ := exists_basis_mk_le_weight (X × K)
  have choose_pair (a : S) : ∃ (U : B) (V : D),
      U.val ⊆ Point.val ⁻¹' (seqSet a.val)ᶜ ∧ (a.val, lim) ∈ V.val ∧
        Point.val ⁻¹' (V.val \ seqSet a.val) ⊆ U.val := by
    let x : Point S := ⟨(a.val, lim)⟩
    have hx : x ∈ Point.val ⁻¹' (seqSet a.val)ᶜ := fun h ↦ h.2 rfl
    obtain ⟨U, hu, hxu, hus⟩ := hb.exists_subset_of_mem_open hx (open_compl_seq a.property)
    obtain ⟨W, hw, hxw, hws⟩ := open_iff.mp (hb.isOpen hu) x hxu
    obtain ⟨V, hv, hxv, hvw⟩ := hd.exists_subset_of_mem_open hxw hw
    refine ⟨⟨U, hu⟩, ⟨V, hv⟩, hus, hxv, ?_⟩
    change Point.val ⁻¹' (W \ removed S ((a.val, lim))) ⊆ U at hws
    rw [removed_lim a.property] at hws
    exact fun _ hy ↦ hws ⟨hvw hy.1, hy.2⟩
  choose U V hU hV hsub using choose_pair
  have hinj : Injective (fun a : S ↦ (U a, V a)) := by
    intro a b h
    have hu : U a = U b := congrArg Prod.fst h
    have hv : V a = V b := congrArg Prod.snd h
    by_contra hne
    let f : K → X × K := fun t ↦ (b.val, t)
    have hf : Continuous f := continuous_const.prodMk continuous_id
    have ho := (hd.isOpen (V a).property).preimage hf
    have hzero : lim ∈ f ⁻¹' (V a).val := hv.symm ▸ hV b
    obtain ⟨n, hn⟩ := (tends.eventually (ho.mem_nhds hzero)).exists
    let y : Point S := ⟨f (term n)⟩
    have hy : y.val ∉ seqSet a.val := fun h ↦ hne (Subtype.ext h.1.symm)
    have hyb : y ∈ (U b).val := hu ▸ hsub a ⟨hn, hy⟩
    exact hU b hyb ⟨rfl, fun he ↦ unitNat_ne_zeroNat n (congrArg Subtype.val he)⟩
  have hle : #S ≤ weight (Point S) * weight X := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_mul' hBC (he.trans (ground_weight X).le)
  rw [mul_eq_max (aleph0_le_weight _) (aleph0_le_weight X)] at hle
  exact (le_max_iff.mp hle).resolve_right hS.not_ge

/-- Cover the refined product by the countably many horizontal copies of X. -/
def cover (x : ℕ × X) : Point S := ⟨x.2, enum x.1⟩

omit [TopologicalSpace X] [T2Space X] [Infinite X] in
theorem surjective_cover (S : Set X) : Surjective (cover (S := S)) := by
  rintro ⟨x, t⟩
  obtain ⟨n, rfl⟩ := onto t
  exact ⟨(n, x), rfl⟩

omit [T2Space X] [Infinite X] in
theorem continuous_cover (S : Set X) : Continuous (cover (S := S)) := by
  rw [continuous_def]
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨n, x⟩ hx
  obtain ⟨V, hv, hxv, hsub⟩ := open_iff.mp hu _ hx
  let f (y : X) := (y, enum n)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  refine ⟨{n} ×ˢ (f ⁻¹' V), ?_, (isOpen_discrete _).prod (hv.preimage hf), rfl, hxv⟩
  rintro ⟨m, y⟩ ⟨hm, hy⟩
  change m = n at hm
  subst m
  refine hsub (a := cover (n, y)) ⟨hy, ?_⟩
  unfold removed
  split
  · next h => exact fun hz ↦ hz.2 h.1
  · exact notMem_empty _

instance (S : Set X) : Infinite (Point S) :=
  Infinite.of_surjective (fun x : Point S ↦ x.val.1) (fun a ↦ ⟨⟨a, lim⟩, rfl⟩)

theorem vec (S : Set X) (hw : weight X < #S) (hf : character X = ℵ₀) :
    classicSixVec (Point S) =
      ![cellularity X, density X, #S, lindelofDegree X, ℵ₀, card X] := by
  let p (u : Point S) := u.val.1
  have hp : Continuous p := continuous_fst.comp continuous_val
  have hs : Surjective p := fun a ↦ ⟨⟨a, lim⟩, rfl⟩
  have hω : card ℕ = ℵ₀ := card_eq_aleph0_iff.mpr inferInstance
  have hc : cellularity (Point S) = cellularity X := by
    refine le_antisymm ((cellularity_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (cellularity_le_of_continuous_surjective hp hs)
    rw [cellularity_prod_discrete_left, hω, max_eq_right (aleph0_le_cellularity X)]
  have hd : density (Point S) = density X := by
    refine le_antisymm ((density_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (density_le_of_continuous_surjective hp hs)
    rw [density_prod_discrete_left, hω, max_eq_right (aleph0_le_density X)]
  have hL : lindelofDegree (Point S) = lindelofDegree X := by
    refine le_antisymm ((lindelofDegree_le_of_continuous_surjective (continuous_cover S)
      (surjective_cover S)).trans ?_) (lindelofDegree_le_of_continuous_surjective hp hs)
    rw [lindelofDegree_prod_discrete_left, hω, max_eq_right (aleph0_le_lindelofDegree X)]
  have hk : card (Point S) = card X := by
    have : Countable K := ((Set.countable_range unitNat).insert zeroNat).to_subtype
    let e : Point S ≃ X × K := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [card_congr e, card_prod, card_eq_aleph0_iff.mpr this, max_eq_left (aleph0_le_card X)]
  have hw' := le_antisymm (weight_le hw.le) (weight_ge hw)
  have hf' := le_antisymm (character_le hf S) (aleph0_le_character _)
  funext i
  fin_cases i <;> simp [classicSixVec, hc, hd, hL, hk, hw', hf']

end SequencePuncture

/-- All intermediate weights can be attained without changing the other five values. -/
theorem SingularTests.exists_weight {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X]
    {c μ L θ ν : Cardinal.{0}} (hv : classicSixVec X = ![c, μ, μ, L, ℵ₀, θ])
    (hμ : μ < ν) (hs : ν ≤ θ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      classicSixVec Y = ![c, μ, ν, L, ℵ₀, θ] := by
  have hX : #X = θ := (card_eq_mk (X := X)).symm.trans (congrFun hv 5)
  obtain ⟨S, he⟩ := le_mk_iff_exists_set.mp (hs.trans_eq hX.symm)
  have hw : weight X < #S := (show weight X = μ from congrFun hv 2).trans_lt (hμ.trans_eq he.symm)
  refine ⟨SequencePuncture.Point S, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [SequencePuncture.vec S hw (congrFun hv 4), he, show cellularity X = c from congrFun hv 0,
    show density X = μ from congrFun hv 1, show lindelofDegree X = L from congrFun hv 3,
    show card X = θ from congrFun hv 5]

assert_standard_axioms SingularTests.exists_weight

end TopologyByExample.Cardinals
