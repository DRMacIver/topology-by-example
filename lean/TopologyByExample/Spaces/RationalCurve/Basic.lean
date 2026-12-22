/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.NumberTheory.Real.Irrational
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Connectedness

/-!
# A curve in an uncountable product of lines

Let `κ` be a set. The *rational curve* `RationalCurve κ` is the subspace of the product `ℝ ^ κ`
formed by the points `x` for which `x j = √2` for all but countably many `j` and `x j` is rational
for at most one `j`.

It has a base of connected open sets, the products of finitely many intervals with rational ends.
It is the union of countably many zero-dimensional subspaces, one for each rational number `q`: the
points with no rational coordinate different from `q`. If `κ` is uncountable, no point has a
countable local `π`-base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function Cardinal

namespace TopologyByExample

/-- The points of `ℝ ^ κ` with at most one rational coordinate which take the value `√2` at all
but countably many places. -/
def RationalCurve (κ : Type*) : Type _ :=
  {x : κ → ℝ // {j | x j ≠ √2}.Countable ∧ {j | ¬Irrational (x j)}.Subsingleton}

namespace RationalCurve

variable {κ : Type*}

instance : TopologicalSpace (RationalCurve κ) := instTopologicalSpaceSubtype

instance : CoeFun (RationalCurve κ) fun _ ↦ κ → ℝ := ⟨Subtype.val⟩

@[ext] theorem ext {x y : RationalCurve κ} (h : ∀ j, x j = y j) : x = y := Subtype.ext (funext h)

theorem isEmbedding_val : IsEmbedding (Subtype.val : RationalCurve κ → κ → ℝ) := .subtypeVal

theorem continuous_coord (j : κ) : Continuous fun x : RationalCurve κ ↦ x j :=
  (continuous_apply j).comp continuous_subtypeVal

instance : T2Space (RationalCurve κ) := isEmbedding_val.t2Space
instance : RegularSpace (RationalCurve κ) := isEmbedding_val.isInducing.regularSpace

/-- The point all of whose coordinates are `√2`. -/
noncomputable def base (κ : Type*) : RationalCurve κ :=
  ⟨fun _ ↦ √2, by simp, by simp [irrational_sqrt_two, Set.Subsingleton]⟩

instance : Nonempty (RationalCurve κ) := ⟨base κ⟩

/-- Changing one coordinate keeps a point on the curve, provided that at most one coordinate is
rational afterwards. -/
def set [DecidableEq κ] (x : RationalCurve κ) (j : κ) (t : ℝ)
    (h : Irrational t ∨ ∀ i, i ≠ j → Irrational (x i)) : RationalCurve κ := by
  refine ⟨update x.val j t, (x.property.1.insert j).mono fun i hi ↦ ?_, ?_⟩
  · by_cases hij : i = j
    · exact Or.inl hij
    · right
      simpa [update_of_ne hij] using hi
  · intro a ha b hb
    simp only [mem_ofPred_eq] at ha hb
    rcases h with h | h
    · have hn {i : κ} (hi : ¬Irrational (update x.val j t i)) : ¬Irrational (x i) := by
        by_cases hij : i = j
        · subst hij
          exact (hi (by simpa using h)).elim
        · simpa [update_of_ne hij] using hi
      exact x.property.2 (hn ha) (hn hb)
    · have hn {i : κ} (hi : ¬Irrational (update x.val j t i)) : i = j := by
        by_contra hij
        exact hi (by simpa [update_of_ne hij] using h i hij)
      rw [hn ha, hn hb]

section set

variable [DecidableEq κ] (x : RationalCurve κ) (j : κ) (t : ℝ)
  (h : Irrational t ∨ ∀ i, i ≠ j → Irrational (x i))

@[simp] theorem set_same : x.set j t h j = t := update_self ..

theorem set_of_ne {i : κ} (hi : i ≠ j) : x.set j t h i = x i := update_of_ne hi ..

end set

/-- The points whose coordinates in a finite set lie in prescribed intervals. -/
def box (F : Finset κ) (r s : κ → ℝ) : Set (RationalCurve κ) := {x | ∀ j ∈ F, x j ∈ Ioo (r j) (s j)}

theorem isOpen_box (F : Finset κ) (r s : κ → ℝ) : IsOpen (box F r s) := by
  have : box F r s = ⋂ j ∈ F, (fun x : RationalCurve κ ↦ x j) ⁻¹' Ioo (r j) (s j) := by
    ext
    simp [box]
  rw [this]
  exact isOpen_biInter_finset fun j _ ↦ isOpen_Ioo.preimage (continuous_coord j)

/-- Boxes with rational ends form a base. -/
theorem exists_box {x : RationalCurve κ} {U : Set (RationalCurve κ)} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ (F : Finset κ) (r s : κ → ℚ), (∀ j, (r j : ℝ) < x j ∧ x j < s j) ∧
      box F (fun j ↦ r j) (fun j ↦ s j) ⊆ U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, huW⟩ := isOpen_pi_iff.1 hW x.val hx
  have key (j : κ) : ∃ r s : ℚ, ((r : ℝ) < x j ∧ x j < s) ∧ (j ∈ F → Ioo (r : ℝ) s ⊆ u j) := by
    by_cases hj : j ∈ F
    · obtain ⟨a, b, hab, h⟩ := mem_nhds_iff_exists_Ioo_subset.1 ((hu j hj).1.mem_nhds (hu j hj).2)
      obtain ⟨r, h1, h2⟩ := exists_rat_btwn hab.1
      obtain ⟨s, h3, h4⟩ := exists_rat_btwn hab.2
      exact ⟨r, s, ⟨h2, h3⟩, fun _ ↦ (Ioo_subset_Ioo h1.le h4.le).trans h⟩
    · obtain ⟨r, h1⟩ := exists_rat_lt (x j)
      obtain ⟨s, h2⟩ := exists_rat_gt (x j)
      exact ⟨r, s, ⟨h1, h2⟩, fun h ↦ (hj h).elim⟩
  choose r s h1 h2 using key
  exact ⟨F, r, s, h1, fun y hy ↦ huW fun j hj ↦ h2 j hj (hy j hj)⟩

/-- Every nonempty open set contains a point without rational coordinates. -/
theorem exists_irrational {U : Set (RationalCurve κ)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, ∀ j, Irrational (x j) := by
  classical
  obtain ⟨x, hx⟩ := hne
  by_cases h : ∀ j, Irrational (x j)
  · exact ⟨x, hx, h⟩
  push Not at h
  obtain ⟨j, hj⟩ := h
  obtain ⟨F, r, s, hrs, hF⟩ := exists_box hU hx
  obtain ⟨t, ht, h1, h2⟩ := exists_irrational_btwn ((hrs j).1.trans (hrs j).2)
  refine ⟨x.set j t (.inl ht), hF fun i _ ↦ ?_, fun i ↦ ?_⟩ <;> by_cases hij : i = j
  · subst hij
    simpa using ⟨h1, h2⟩
  · rw [set_of_ne _ _ _ _ hij]
    exact hrs i
  · subst hij
    simpa using ht
  · rw [set_of_ne _ _ _ _ hij]
    by_contra hi
    exact hij (x.property.2 hi hj)

/-- Moving one coordinate along an interval stays in one connected component of a box. -/
private theorem line_subset [DecidableEq κ] {F : Finset κ} {r s : κ → ℝ} {x : RationalCurve κ}
    (hx : x ∈ box F r s) (j : κ) (h : ∀ i, i ≠ j → Irrational (x i)) {t : ℝ}
    (ht : j ∈ F → t ∈ Ioo (r j) (s j)) :
    x.set j t (.inr h) ∈ connectedComponentIn (box F r s) x := by
  let f (t : ℝ) : RationalCurve κ := x.set j t (.inr h)
  have hf : Continuous f := continuous_induced_rng.2 (continuous_const.update j continuous_id)
  have hfx : f (x j) = x := ext fun i ↦ by
    by_cases hij : i = j
    · subst hij
      exact set_same ..
    · exact set_of_ne _ _ _ _ hij
  let I : Set ℝ := {u | j ∈ F → u ∈ Ioo (r j) (s j)}
  have hI : IsPreconnected I := by
    by_cases hj : j ∈ F
    · have : I = Ioo (r j) (s j) := by
        ext
        simp [I, hj]
      exact this ▸ isPreconnected_Ioo
    · simpa [I, hj] using isPreconnected_univ
  refine (hI.image f hf.continuousOn).subset_connectedComponentIn ⟨x j, fun hj ↦ hx j hj, hfx⟩ ?_
    ⟨t, ht, rfl⟩
  rintro _ ⟨u, hu, rfl⟩ i hi
  by_cases hij : i = j
  · subst hij
    simpa [f] using hu hi
  · simpa [f, set_of_ne _ _ _ _ hij] using hx i hi

theorem isPreconnected_box (F : Finset κ) (r s : κ → ℝ) : IsPreconnected (box F r s) := by
  classical
  let C := connectedComponentIn (box F r s)
  have closed {x y : RationalCurve κ} (hy : y ∈ box F r s) (h : y ∈ closure (C x)) : y ∈ C x := by
    by_cases hx : x ∈ box F r s
    · have : IsPreconnected (insert y (C x)) :=
        isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
          (insert_subset h subset_closure)
      exact this.subset_connectedComponentIn (mem_insert_of_mem _ (mem_connectedComponentIn hx))
        (insert_subset hy (connectedComponentIn_subset _ _)) (mem_insert _ _)
    · rw [show C x = ∅ from connectedComponentIn_eq_empty hx] at h
      simp at h
  -- Two points without rational coordinates lie in the same component.
  have irr {x y : RationalCurve κ} (hx : x ∈ box F r s) (hy : y ∈ box F r s)
      (hxi : ∀ j, Irrational (x j)) (hyi : ∀ j, Irrational (y j)) : y ∈ C x := by
    have mix (G : Finset κ) : ∃ z ∈ C x, (∀ j, Irrational (z j)) ∧
        ∀ j, z j = if j ∈ G then y j else x j := by
      induction G using Finset.induction_on with
      | empty => exact ⟨x, mem_connectedComponentIn hx, hxi, by simp⟩
      | insert a G ha ih =>
        obtain ⟨z, hz, hzi, he⟩ := ih
        have hzb := connectedComponentIn_subset _ _ hz
        have := line_subset hzb a (fun i _ ↦ hzi i) (hy a)
        rw [← connectedComponentIn_eq hz] at this
        refine ⟨_, this, fun j ↦ ?_, fun j ↦ ?_⟩ <;> by_cases hj : j = a
        · subst hj
          simpa using hyi j
        · rw [set_of_ne _ _ _ _ hj]
          exact hzi j
        · subst hj
          simp
        · rw [set_of_ne _ _ _ _ hj, he]
          simp [hj]
    refine closed hy (mem_closure_iff.2 fun U hU hyU ↦ ?_)
    obtain ⟨G, r', s', hrs, hG⟩ := exists_box hU hyU
    obtain ⟨z, hz, -, he⟩ := mix G
    refine ⟨z, hG fun j hj ↦ ?_, hz⟩
    rw [he, ite_eq_left hj]
    exact hrs j
  -- Every point can be joined to one without rational coordinates.
  have join {x : RationalCurve κ} (hx : x ∈ box F r s) :
      ∃ y ∈ box F r s, (∀ j, Irrational (y j)) ∧ C y = C x := by
    by_cases h : ∀ j, Irrational (x j)
    · exact ⟨x, hx, h, rfl⟩
    push Not at h
    obtain ⟨j, hj⟩ := h
    have hi (i : κ) (hij : i ≠ j) : Irrational (x i) := by
      by_contra hi
      exact hij (x.property.2 hi hj)
    obtain ⟨t, ht, hti⟩ : ∃ t, (j ∈ F → t ∈ Ioo (r j) (s j)) ∧ Irrational t := by
      by_cases hjF : j ∈ F
      · obtain ⟨t, ht, h⟩ := exists_irrational_btwn ((hx j hjF).1.trans (hx j hjF).2)
        exact ⟨t, fun _ ↦ h, ht⟩
      · exact ⟨√2, fun h ↦ (hjF h).elim, irrational_sqrt_two⟩
    have := line_subset hx j hi ht
    refine ⟨_, connectedComponentIn_subset _ _ this, fun i ↦ ?_,
      (connectedComponentIn_eq this).symm⟩
    by_cases hij : i = j
    · subst hij
      simpa using hti
    · rw [set_of_ne _ _ _ _ hij]
      exact hi i hij
  refine isPreconnected_of_forall_pair fun x hx y hy ↦ ?_
  obtain ⟨x', hx', hxi, hxC⟩ := join hx
  obtain ⟨y', hy', hyi, hyC⟩ := join hy
  refine ⟨C x, connectedComponentIn_subset _ _, mem_connectedComponentIn hx, ?_,
    isPreconnected_connectedComponentIn⟩
  have h1 : C x' = C y' := connectedComponentIn_eq (irr hx' hy' hxi hyi)
  rw [← hxC, h1, hyC]
  exact mem_connectedComponentIn hy

instance locallyConnectedSpace : LocallyConnectedSpace (RationalCurve κ) := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun x U hU ↦ ?_
  obtain ⟨F, r, s, hrs, hF⟩ := exists_box isOpen_interior (mem_interior_iff_mem_nhds.2 hU)
  exact ⟨_, (isOpen_box F _ _).mem_nhds fun j _ ↦ hrs j, isPreconnected_box F _ _,
    hF.trans interior_subset⟩

/-- No point is isolated. -/
theorem not_isOpen_singleton [Infinite κ] (x : RationalCurve κ) : ¬IsOpen {x} := by
  classical
  intro h
  obtain ⟨F, r, s, hrs, hF⟩ := exists_box h rfl
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset F
  obtain ⟨t, ht, h1, -⟩ := exists_irrational_btwn (lt_add_one (x j))
  have : x.set j t (.inl ht) = x := hF fun i hi ↦ by
    rw [set_of_ne _ _ _ _ (ne_of_mem_of_not_mem hi hj)]
    exact hrs i
  have he := set_same x j t (.inl ht)
  rw [this] at he
  exact h1.ne he

theorem not_countablePiCharacter [Uncountable κ] : ¬CountablePiCharacter (RationalCurve κ) := by
  classical
  rintro ⟨h⟩
  obtain ⟨B, hB, hc⟩ := h (base κ)
  have key (V : Set (RationalCurve κ)) (hV : V ∈ B) :
      ∃ F : Finset κ, ∀ j ∉ F, ∃ y ∈ V, y j = √2 + 2 := by
    obtain ⟨y, hy⟩ := (hB.1 V hV).2
    obtain ⟨F, r, s, hrs, hF⟩ := exists_box (hB.1 V hV).1 hy
    refine ⟨F, fun j hj ↦ ⟨y.set j (√2 + 2) (.inl ?_), hF fun i hi ↦ ?_, set_same ..⟩⟩
    · exact_mod_cast irrational_sqrt_two.add_natCast 2
    · rw [set_of_ne _ _ _ _ (ne_of_mem_of_not_mem hi hj)]
      exact hrs i
  choose! F hF using key
  have hu : (⋃ V ∈ B, (F V : Set κ)).Countable :=
    hc.biUnion fun V _ ↦ (F V).countable_toSet
  obtain ⟨j, hj⟩ : ∃ j, j ∉ ⋃ V ∈ B, (F V : Set κ) := by
    by_contra! h
    exact not_countable_univ (hu.mono fun j _ ↦ h j)
  obtain ⟨V, hV, hVU⟩ := hB.2 _ (isOpen_Ioo.preimage (continuous_coord j))
    (show base κ j ∈ Ioo (√2 - 1) (√2 + 1) by simp [base])
  obtain ⟨y, hy, he⟩ := hF V hV j fun h ↦ hj (mem_iUnion₂.2 ⟨V, hV, h⟩)
  have := (hVU hy).2
  simp only [he] at this
  linarith

/-- The curve has at most `𝔠` points when the index set has. -/
theorem mk_le (h : #κ ≤ 𝔠) : #(RationalCurve κ) ≤ 𝔠 := by
  have key (x : RationalCurve κ) : ∃ f : ℕ → Option (κ × ℝ),
      range f = insert none (some '' ((fun j ↦ (j, x j)) '' {j | x j ≠ √2})) := by
    obtain ⟨f, hf⟩ := (((x.property.1.image fun j ↦ (j, x j)).image some).insert
      none).exists_eq_range (insert_nonempty _ _)
    exact ⟨f, hf.symm⟩
  choose f hf using key
  have hi : Injective f := by
    have sub {x y : RationalCurve κ} (h : f x = f y) {j : κ} (hj : x j ≠ √2) : x j = y j := by
      have : some (j, x j) ∈ range (f x) := by
        rw [hf]
        exact Or.inr ⟨_, ⟨j, hj, rfl⟩, rfl⟩
      rw [h, hf] at this
      obtain h | ⟨_, ⟨i, -, rfl⟩, h⟩ := this
      · cases h
      · simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, h⟩ := h
        exact h.symm
    intro x y h
    refine ext fun j ↦ ?_
    by_cases hx : x j = √2
    · by_cases hy : y j = √2
      · rw [hx, hy]
      · exact (sub h.symm hy).symm
    · exact sub h hx
  refine (mk_le_of_injective hi).trans ?_
  have h1 : #(Option (κ × ℝ)) ≤ 𝔠 := by
    rw [mk_option, mk_prod]
    refine add_le_of_le aleph0_le_continuum ?_ (one_le_aleph0.trans aleph0_le_continuum)
    refine mul_le_of_le aleph0_le_continuum ?_ ?_
    · rwa [lift_uzero]
    · rw [mk_real, lift_continuum]
  simpa using power_le_power_right (c := ℵ₀) h1

end RationalCurve

end TopologyByExample
