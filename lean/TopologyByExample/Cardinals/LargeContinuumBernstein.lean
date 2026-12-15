/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSix
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.MetricSpace.Perfect
import TopologyByExample.Theorems.BernsteinRecursion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A first-countable Lindelöf ccc space of density continuum

Label reals by finite subsets of the line, with every label occurring in every
uncountable closed set. At each real retain only those points of its ordinary
neighbourhoods whose labels extend its own. The empty label ensures Lindelöfness,
finite unions give the countable chain condition, and the singleton labels force
density continuum even when the continuum is singular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.Cardinals.BernsteinLabels

/-- A request specifies a finite label and a closed set via a dense sequence. -/
private abbrev Request := Finset ℝ × (ℕ → ℝ)

private theorem mk_request : #Request = 𝔠 := by
  simp only [Request, mk_prod, mk_finset_of_infinite, mk_arrow, lift_id, mk_nat, mk_real,
    continuum_power_aleph0, continuum_mul_self]

private theorem mk_closed {K : Set ℝ} (hK : IsClosed K) (hu : ¬K.Countable) : #K = 𝔠 := by
  refine le_antisymm ((mk_set_le K).trans_eq mk_real) ?_
  obtain ⟨f, hf, -, hinj⟩ := hK.exists_nat_bool_injection_of_not_countable hu
  let g : (ℕ → Bool) → K := fun v ↦ ⟨f v, hf (mem_range_self v)⟩
  have hg : Function.Injective g := fun _ _ h ↦ hinj (congrArg Subtype.val h)
  have hc : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
  exact hc.ge.trans (mk_le_of_injective hg)

/-- Choose a fresh real for each request, then extend the prescribed labels to the line. -/
theorem exists_label : ∃ L : ℝ → Finset ℝ, ∀ K : Set ℝ, IsClosed K → ¬K.Countable →
    ∀ F : Finset ℝ, ∃ x ∈ K, L x = F := by
  classical
  let e : Request ≃ BernsteinRecursion.Index :=
    (Cardinal.eq.mp (mk_request.trans BernsteinRecursion.cardinal_index.symm)).some
  let C (i : Request) : Set ℝ :=
    if (closure (range i.2)).Countable then univ else closure (range i.2)
  have hc (i : Request) : #(C i) = 𝔠 := by
    unfold C
    split
    · rw [mk_univ, mk_real]
    · exact mk_closed isClosed_closure ‹_›
  let T := C ∘ e.symm
  have hT : ∀ a, #(T a) = 𝔠 := fun a ↦ hc (e.symm a)
  let p (i : Request) := (BernsteinRecursion.pairs T hT (e i)).1
  have hp : Function.Injective p :=
    (BernsteinRecursion.first_injective T hT).comp e.injective
  refine ⟨Function.extend p Prod.fst (fun _ ↦ ∅), ?_⟩
  intro K hK hu F
  obtain ⟨s, hs, hsk, hks⟩ := exists_countable_dense_subset K
  have he : closure s = K := (closure_minimal hsk hK).antisymm hks
  have hn : s.Nonempty := by
    by_contra! h
    exact hu (by rw [← he, h, closure_empty]; exact countable_empty)
  obtain ⟨f, rfl⟩ := hs.exists_eq_range hn
  refine ⟨p (F, f), ?_, hp.extend_apply _ _ _⟩
  simpa only [p, T, Function.comp_apply, Equiv.symm_apply_apply, C, he, hu, ↓reduceIte] using
    (BernsteinRecursion.pairs_spec T hT (e (F, f))).1

/-- The finite label of a real. -/
def label : ℝ → Finset ℝ := exists_label.choose

/-- Every label occurs in every uncountable closed set. -/
theorem label_closed {K : Set ℝ} (hK : IsClosed K) (hu : ¬K.Countable) (F : Finset ℝ) :
    ∃ x ∈ K, label x = F := exists_label.choose_spec K hK hu F

/-- Every label occurs in every nonempty open interval. -/
theorem label_open {U : Set ℝ} (hU : IsOpen U) (hn : U.Nonempty) (F : Finset ℝ) :
    ∃ x ∈ U, label x = F := by
  obtain ⟨a, ha⟩ := hn
  obtain ⟨b, hab, hsub⟩ := mem_nhdsGE_iff_exists_Icc_subset.mp
    (nhdsWithin_le_nhds (hU.mem_nhds ha))
  have hu : ¬(Icc a b).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_Icc_real hab]
    exact aleph0_lt_continuum.not_ge
  obtain ⟨x, hx, h⟩ := label_closed isClosed_Icc hu F
  exact ⟨x, hsub hx, h⟩

/-- The real line with its topology refined by inclusion of the finite labels. -/
structure Point where
  /-- The underlying real. -/
  val : ℝ

/-- Forgetting the refinement gives a bijection with the ordinary real line. -/
def equiv : Point ≃ ℝ := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance : Infinite Point := Infinite.of_injective _ equiv.symm.injective

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ V : Set ℝ, IsOpen V ∧ x.val ∈ V ∧
    ∀ y : Point, label x.val ⊆ label y.val → y.val ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy ↦ ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy ↦ mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

/-- A neighbourhood requires an ordinary neighbourhood and extension of the label. -/
theorem isOpen_iff {U : Set Point} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set ℝ, IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point, label x.val ⊆ label y.val → y.val ∈ V → y ∈ U := Iff.rfl

/-- Restricting an ordinary open set to the labels containing a given finite set is open. -/
theorem isOpen_cone (F : Finset ℝ) {V : Set ℝ} (hV : IsOpen V) :
    IsOpen {y : Point | F ⊆ label y.val ∧ y.val ∈ V} :=
  isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx.2, fun _ hxy hy ↦ ⟨hx.1.trans hxy, hy⟩⟩

/-- The projection to the ordinary line is continuous. -/
theorem continuous_val : Continuous Point.val :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ _ hy ↦ hy⟩

instance : T2Space Point where
  t2 a b hne := by
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation (equiv.injective.ne hne)
    exact ⟨Point.val ⁻¹' U, Point.val ⁻¹' V, hU.preimage continuous_val, hV.preimage continuous_val,
      ha, hb, hdisj.preimage _⟩

/-- At the points labelled by the empty set the local topology is unchanged.
An ordinary open cover there leaves at most countably many points. -/
instance : LindelofSpace Point := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  let Y := {x : ℝ | label x = ∅}
  have h (x : Y) : ∃ (i : ι) (V : Set ℝ), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point, y.val ∈ V → y ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (Point.mk x.val)))
    obtain ⟨V, hv, hx, hs⟩ := isOpen_iff.mp (hU i) _ hi
    exact ⟨i, V, hv, hx, fun y ↦ hs y (show label x.val ⊆ _ from
      x.property.symm ▸ Finset.empty_subset _)⟩
  choose i V hV hx hs using h
  have hY : Y ⊆ ⋃ x, V x := fun x hxy ↦ mem_iUnion.mpr ⟨⟨x, hxy⟩, hx _⟩
  obtain ⟨t, ht, htY⟩ := (HereditarilyLindelofSpace.isLindelof Y).elim_countable_subcover
    V hV hY
  let K := (⋃ x ∈ t, V x)ᶜ
  have hK : K.Countable := by
    by_contra hu
    have hc : IsClosed K := (isOpen_biUnion fun x _ ↦ hV x).isClosed_compl
    obtain ⟨y, hy, hyY⟩ := label_closed hc hu ∅
    exact hy (htY hyY)
  obtain ⟨s, hs', hsc⟩ := (hK.image Point.mk).isLindelof.elim_countable_subcover U hU
    ((subset_univ _).trans hcov)
  refine ⟨i '' t ∪ s, (ht.image _).union hs', ?_⟩
  intro y _
  by_cases hy : y.val ∈ K
  · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hsc (mem_image_of_mem Point.mk hy))
    exact mem_biUnion (Or.inr hj : j ∈ i '' t ∪ s) hyj
  · obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (not_not.mp hy)
    exact mem_biUnion (Or.inl (mem_image_of_mem i hxt) : i x ∈ i '' t ∪ s) (hs x y hyx)

/-- Intersecting a countable local base with a fixed label cone suffices. -/
theorem character_eq : character Point = ℵ₀ := by
  have hr : character ℝ ≤ ℵ₀ := (character_eq_aleph0_iff.mpr inferInstance).le
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro x
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff le_rfl).mp hr x.val
  let cut (V : Set ℝ) := {y : Point | label x.val ⊆ label y.val ∧ y.val ∈ V}
  refine ⟨cut '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨b, hb', rfl⟩
    exact ⟨isOpen_cone _ (ho b hb').1, Finset.Subset.refl _, (ho b hb').2⟩
  · intro U hU hxU
    obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨b, hb', hbv⟩ := hb V hv hxv
    exact ⟨cut b, mem_image_of_mem cut hb', fun y hy ↦ hs y hy.1 (hbv hy.2)⟩

/-- Two cones over the same ordinary basic set meet at a point labelled by the union. -/
theorem cellularity_eq : cellularity Point = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro S ho hd
  have hr : weight ℝ ≤ ℵ₀ := (weight_eq_aleph0_iff.mpr inferInstance).le
  obtain ⟨B, hb, hc⟩ := (weight_le_iff le_rfl).mp hr
  have h (U : S) : ∃ (F : Finset ℝ) (b : B), b.val.Nonempty ∧
      ∀ y : Point, F ⊆ label y.val → y.val ∈ b.val → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp (ho _ U.property).1 x hx
    obtain ⟨b, hB, hxb, hbv⟩ := hb.exists_subset_of_mem_open hxv hv
    exact ⟨label x.val, ⟨b, hB⟩, ⟨x.val, hxb⟩, fun y hy hyb ↦ hs y hy (hbv hyb)⟩
  choose F b hn hs using h
  refine (mk_le_of_injective (f := b) ?_).trans hc
  intro U V he
  by_contra hne
  have hd' := disjoint_left.mp (hd U.property V.property (fun h ↦ hne (Subtype.ext h)))
  obtain ⟨y, hy, hyF⟩ := label_open (hb.isOpen (b U).property) (hn U) (F U ∪ F V)
  have h₁ : F U ⊆ label y := by rw [hyF]; exact Finset.subset_union_left
  have h₂ : F V ⊆ label y := by rw [hyF]; exact Finset.subset_union_right
  exact hd' (hs U ⟨y⟩ h₁ hy) (hs V ⟨y⟩ h₂ (he ▸ hy))

/-- The set of points has cardinality continuum. -/
theorem card_eq : card Point = 𝔠 := by
  rw [card_eq_mk, mk_congr equiv, mk_real]

/-- The union of the finite labels on a dense subset must contain every real. -/
theorem density_eq : density Point = 𝔠 := by
  refine le_antisymm ((density_le_card _).trans_eq card_eq) ?_
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density Point
  have hcov : (univ : Set ℝ) ⊆ ⋃ x : D, (label x.val.val : Set ℝ) := by
    intro a _
    obtain ⟨x, _, hx⟩ := label_open isOpen_univ univ_nonempty {a}
    have hne : {y : Point | {a} ⊆ label y.val ∧ y.val ∈ (univ : Set ℝ)}.Nonempty :=
      ⟨⟨x⟩, by simp [hx]⟩
    obtain ⟨y, hy, hyD⟩ := dense_iff_inter_open.mp hd _ (isOpen_cone {a} isOpen_univ) hne
    exact mem_iUnion.mpr ⟨⟨y, hyD⟩, hy.1 (Finset.mem_singleton_self _)⟩
  calc
    𝔠 = #(univ : Set ℝ) := by rw [mk_univ, mk_real]
    _ ≤ #(⋃ x : D, (label x.val.val : Set ℝ)) := mk_le_mk_of_subset hcov
    _ ≤ #D * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun x ↦ (lt_aleph0_of_finite _).le))
    _ ≤ density Point * ℵ₀ := mul_le_mul' hc le_rfl
    _ = density Point := Cardinal.mul_eq_left (aleph0_le_density _)
      (aleph0_le_density _) aleph0_ne_zero

/-- The local bases give the matching upper bound on weight. -/
theorem weight_eq : weight Point = 𝔠 := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (density_eq.ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left aleph0_lt_continuum.le]

/-- There is a first-countable ccc Lindelöf Hausdorff space of density continuum in ZFC. -/
theorem exists_vec :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠] := by
  refine ⟨Point, inferInstance, inferInstance, inferInstance, ?_⟩
  have hL : lindelofDegree Point = ℵ₀ := lindelofDegree_eq_aleph0_iff.mpr inferInstance
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_eq, density_eq, weight_eq, hL,
    character_eq, card_eq]

assert_standard_axioms exists_vec

end TopologyByExample.Cardinals.BernsteinLabels
