/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesCore
public import TopologyByExample.Cardinals.SpacesFrontier
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.LargePowerSplit`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerIndependent
section _Consolidated_001

/-!
# Independent sets in cubes of power-set width

In the binary cube on 2^κ coordinates, choose a set of the same size as the
whole cube on which every assignment of bits to at most κ points is read
off by one coordinate. For any κ indices, at most κ pairwise comparisons
suffice to distinguish all their traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals

namespace IndependentCube

/-- A coordinate specifies a list of tests and a labelled list of possible traces. -/
private abbrev Code (I J : Type) :=
  (I × I → J) × (I → I × I → Bool) × (I → Bool)

private theorem mk_code {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {J : Type} (hJ : #J = 2 ^ κ) :
    #(Code κ.out J) = #J := by
  have hμ := hκ.trans (Cardinal.cantor κ).le
  simp only [Code, mk_prod, mk_arrow, lift_id, mk_bool, mk_out, hJ, ← Cardinal.power_mul,
    Cardinal.mul_eq_self hκ, Cardinal.mul_eq_self hμ]

variable {I J : Type}

/-- Test membership of the given trace in the list of positively labelled traces. -/
private def row (e : J ≃ Code I J) (b : J → Bool) (j : J) : Bool := by
  classical
  exact decide (∃ i : I, (e j).2.2 i = true ∧ b ∘ (e j).1 = (e j).2.1 i)

/-- A single coordinate reads any assignment on at most `#I` rows. -/
private theorem prescribe [Nonempty J] (e : J ≃ Code I J) {S : Set (J → Bool)}
    (hS : #S ≤ #I) (f : S → Bool) :
    ∃ j : J, ∀ b : S, row e b.val j = f b := by
  classical
  by_cases h : Nonempty S
  · obtain ⟨a⟩ := Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hS)
    let d := invFun a
    have hd : Surjective d := invFun_surjective a.injective
    have test (p : I × I) : ∃ j : J, (d p.1).val j = (d p.2).val j → d p.1 = d p.2 := by
      by_cases hne : d p.1 = d p.2
      · exact ⟨Classical.arbitrary _, fun _ ↦ hne⟩
      have hne' : (d p.1).val ≠ (d p.2).val := fun h ↦ hne (Subtype.ext h)
      obtain ⟨j, hj⟩ := Function.ne_iff.mp hne'
      exact ⟨j, fun he ↦ (hj he).elim⟩
    choose g hg using test
    let u (i : I) := (d i).val ∘ g
    obtain ⟨j, hj⟩ := e.surjective (g, u, f ∘ d)
    refine ⟨j, fun b ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hd b
    apply Bool.eq_iff_iff.mpr
    simp only [row, hj, decide_eq_true_eq, Function.comp_apply]
    constructor
    · rintro ⟨k, hk, he⟩
      rwa [hg (i, k) (congrFun he (i, k))]
    · exact fun hi ↦ ⟨i, hi, rfl⟩
  · exact ⟨Classical.arbitrary _, fun b ↦ (h ⟨b⟩).elim⟩

/-- Every assignment of bits on at most κ points of this full-size family is a
coordinate projection. -/
theorem exists_set {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {J : Type} (hJ : #J = 2 ^ κ) :
    ∃ A : Set (J → Bool), #A = 2 ^ #J ∧
      ∀ S ⊆ A, #S ≤ κ → ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s := by
  classical
  have : Infinite J := Cardinal.aleph0_le_mk_iff.mp (hJ.symm ▸ hκ.trans (Cardinal.cantor κ).le)
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_code hκ hJ).symm
  have hinj : Injective (row e) := by
    intro b c he
    let S : Set (J → Bool) := {b, c}
    have hS : #S ≤ #κ.out := by
      rw [mk_out]
      exact (lt_aleph0_of_finite S).le.trans hκ
    obtain ⟨j, hj⟩ := prescribe e hS (fun a ↦ decide (a.val = b))
    have hb := hj ⟨b, by simp [S]⟩
    have hc := hj ⟨c, by simp [S]⟩
    rw [he] at hb
    exact (show c = b from by simpa using hc.symm.trans hb).symm
  refine ⟨range (row e), ?_, ?_⟩
  · rw [mk_range_eq _ hinj, mk_arrow, lift_id, lift_id, mk_bool]
  · intro S hS hs f
    let B := row e ⁻¹' S
    have hB : #B ≤ #κ.out := by
      rw [mk_out]
      exact (mk_preimage_of_injective _ _ hinj).trans hs
    obtain ⟨j, hj⟩ := prescribe e hB (fun b ↦ f ⟨_, b.property⟩)
    refine ⟨j, ?_⟩
    rintro ⟨s, hs⟩
    obtain ⟨b, rfl⟩ := hS hs
    exact hj ⟨b, hs⟩

assert_standard_axioms exists_set

end IndependentCube

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerClosure
section _Consolidated_002

/-!
# Closures of independent subsets of a Cantor cube

When every subset of an infinite set of points is cut out by a coordinate,
project onto coordinates that code all finite subsets of the index set.
The projected closure is compact and contains the dense finite-support set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

/-- If coordinate projections on `S` realise every Boolean function, the
closure of `S` in its cube is strictly larger than `S`. -/
theorem large_closure_of_independent {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) {J : Type}
    {S : Set (J → Bool)} (hs : #S = κ)
    (h : ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s) :
    κ < #(closure S : Set (J → Bool)) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hk
  have he : #S = #(SigmaZero κ) := by
    rw [hs, ← card_eq_mk, SigmaZero.card_eq hk]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  choose j hj using fun i : κ.out ↦ h (fun s ↦ (e s).val i)
  let p : (J → Bool) → CantorCube κ := fun x i ↦ x (j i)
  have hp : Continuous p := continuous_pi fun i ↦ continuous_apply (j i)
  have hc : IsClosed (p '' closure S) := (isClosed_closure.isCompact.image hp).isClosed
  have hd : Dense (p '' closure S) := by
    refine (SigmaZero.dense κ).mono ?_
    intro x hx
    obtain ⟨s, hs'⟩ := e.surjective (⟨x, hx⟩ : SigmaZero κ)
    refine ⟨s.val, subset_closure s.property, ?_⟩
    exact (funext fun i ↦ hj i s).trans (congrArg Subtype.val hs')
  have hall := hd.closure_eq
  rw [hc.closure_eq] at hall
  calc
    κ < 2 ^ κ := Cardinal.cantor _
    _ = #(CantorCube κ) := by simp [CantorCube]
    _ = #(p '' closure S) := by rw [hall, mk_univ]
    _ ≤ #(closure S : Set (J → Bool)) := mk_image_le

end TopologyByExample.Cardinals

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerSplit
section _Consolidated_003

/-!
# Splitting a large cube around a small set

In a binary cube of width 2^κ take a full-size family on which every assignment
of bits to at most κ members occurs on one coordinate. The closure of a set
of κ members contains no further member of this family, but has size greater
than κ. Thus even after adjoining a fixed set of size κ the family cannot
contain a closed set of size greater than κ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals

namespace IndependentCube

variable {κ : Cardinal.{0}} {J : Type} {A : Set (J → Bool)}

/-- A coordinate separates a small subfamily from any other member. -/
private theorem closure_inter (hκ : ℵ₀ ≤ κ)
    (hA : ∀ S ⊆ A, #S ≤ κ → ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s)
    {S : Set (J → Bool)} (hs : S ⊆ A) (hm : #S = κ) : closure S ∩ A ⊆ S := by
  classical
  intro x hx
  by_contra hn
  have hi : #(insert x S : Set (J → Bool)) ≤ κ := by
    refine mk_insert_le.trans ?_
    rw [hm, Cardinal.add_eq_left hκ (one_le_aleph0.trans hκ)]
  obtain ⟨j, hj⟩ := hA (insert x S) (insert_subset hx.2 hs) hi
    (fun a ↦ decide (a.val = x))
  have hclosed : IsClosed {a : J → Bool | a j = false} :=
    isClosed_eq (continuous_apply _) continuous_const
  have hsub : S ⊆ {a : J → Bool | a j = false} := by
    intro y hy
    have hne : y ≠ x := fun he ↦ hn (he ▸ hy)
    simpa [hne] using hj ⟨y, Or.inr hy⟩
  have hxj : x j = false := closure_minimal hsub hclosed hx.1
  have hxt : x j = true := by simpa using hj ⟨x, Or.inl rfl⟩
  exact Bool.false_ne_true (hxj.symm.trans hxt)

/-- A closed subset of the union of the independent family and a small set is small. -/
private theorem closed_small (hκ : ℵ₀ ≤ κ)
    (hA : ∀ S ⊆ A, #S ≤ κ → ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s)
    {D K : Set (J → Bool)} (hD : #D ≤ κ) (hK : IsClosed K) (hsub : K ⊆ A ∪ D) :
    #(K ∩ A : Set (J → Bool)) < κ := by
  by_contra! h
  obtain ⟨S, hs, hm⟩ := le_mk_iff_exists_subset.mp h
  have hsA := hs.trans inter_subset_right
  have hcl : closure S ⊆ S ∪ D := by
    intro x hx
    rcases hsub (closure_minimal (hs.trans inter_subset_left) hK hx) with ha | hd
    · exact Or.inl (closure_inter hκ hA hsA hm ⟨hx, ha⟩)
    · exact Or.inr hd
  apply (large_closure_of_independent hκ hm (hA S hsA hm.le)).not_ge
  calc
    #(closure S : Set (J → Bool)) ≤ #(S ∪ D : Set (J → Bool)) := mk_le_mk_of_subset hcl
    _ ≤ #S + #D := mk_union_le _ _
    _ ≤ κ + κ := add_le_add hm.le hD
    _ = κ := Cardinal.add_eq_self hκ

/-- In a space admitting a continuous injection of a cube with 2^κ coordinates,
split the complement of a fixed small set into a large family and a set meeting
every closed set of size greater than κ. -/
theorem exists_split (hκ : ℵ₀ ≤ κ) (hJ : #J = 2 ^ κ)
    {X : Type} [TopologicalSpace X] {p : (J → Bool) → X} (hp : Continuous p)
    (hinj : Injective p) {D : Set X} (hD : #D ≤ κ) :
    ∃ E Z : Set X, Disjoint E D ∧ Disjoint Z D ∧ Disjoint E Z ∧
      #E = 2 ^ ((2 : Cardinal.{0}) ^ κ) ∧ ∀ K : Set X, IsClosed K → Disjoint K Z → #K ≤ κ := by
  obtain ⟨A, hm, hA⟩ := exists_set hκ hJ
  let E := (p '' A) \ D
  let Z := (E ∪ D)ᶜ
  have hsize : #(p '' A) = 2 ^ ((2 : Cardinal.{0}) ^ κ) := by rw [mk_image_eq hinj, hm, hJ]
  have hlt : κ < #(p '' A) := hsize.symm ▸ (Cardinal.cantor κ).trans (Cardinal.cantor _)
  refine ⟨E, Z, disjoint_left.mpr (fun _ hx hd ↦ hx.2 hd),
    disjoint_left.mpr (fun _ hx hd ↦ hx (Or.inr hd)),
    disjoint_left.mpr (fun _ he hz ↦ hz (Or.inl he)), ?_, ?_⟩
  · have hi : (p '' A).Infinite := by simpa using hκ.trans hlt.le
    exact (mk_sdiff_eq_left hi (hD.trans_lt hlt)).trans hsize
  · intro K hK hd
    have hs : K ⊆ p '' A ∪ D := by
      intro x hx
      by_cases hxd : x ∈ D
      · exact Or.inr hxd
      · left
        by_contra hxa
        exact disjoint_left.mp hd hx (fun h ↦ h.elim (fun he ↦ hxa he.1) hxd)
    have hpre : p ⁻¹' K ⊆ A ∪ p ⁻¹' D := by
      intro x hx
      rcases hs hx with ⟨y, hy, hxy⟩ | hxd
      · exact Or.inl (hinj hxy ▸ hy)
      · exact Or.inr hxd
    have hsmall := closed_small hκ hA ((mk_preimage_of_injective p D hinj).trans hD)
      (hK.preimage hp) hpre
    have hcov : K ⊆ p '' (p ⁻¹' K ∩ A) ∪ D := by
      intro x hx
      rcases hs hx with ⟨a, ha, rfl⟩ | hxd
      · exact Or.inl ⟨a, ⟨hx, ha⟩, rfl⟩
      · exact Or.inr hxd
    exact (mk_le_mk_of_subset hcov).trans ((mk_union_le _ _).trans
      ((add_le_add (mk_image_le.trans hsmall.le) hD).trans_eq (Cardinal.add_eq_self hκ)))

end IndependentCube

/-- Partition the remainder of the dense set in the product used for the
discrete witness. The split takes place in one fiber of the projection onto
the finite-support factor. -/
theorem exists_independent_sigCant {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ E Z : Set (KatetovDenseSig.Base κ),
      Disjoint E (sigCantDenseSet κ) ∧
      Disjoint Z (sigCantDenseSet κ) ∧
      Disjoint E Z ∧
      #E = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ∧
      ∀ K : Set (KatetovDenseSig.Base κ), IsClosed K → Disjoint K Z →
        #K ≤ (2 : Cardinal.{0}) ^ κ := by
  let J := ((2 : Cardinal.{0}) ^ κ).out
  let y : SigmaZero κ := ⟨fun _ ↦ false, by simp⟩
  let p (x : J → Bool) : KatetovDenseSig.Base κ := (y, x)
  have hp : Continuous p := continuous_const.prodMk continuous_id
  have hi : Injective p := fun _ _ h ↦ congrArg Prod.snd h
  obtain ⟨E, Z, hE, hZ, hd, hm, hc⟩ := IndependentCube.exists_split hκ
    (mk_out (2 ^ κ)) hp hi (sigCantDenseSet_mk_le hκ)
  exact ⟨E, Z, hE, hZ, hd, hm, fun K hK h ↦ (hc K hK h).trans (Cardinal.cantor κ).le⟩

assert_standard_axioms exists_independent_sigCant

end TopologyByExample.Cardinals

end
end _Consolidated_003
