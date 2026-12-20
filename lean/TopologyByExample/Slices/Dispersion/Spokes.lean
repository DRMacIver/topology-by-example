/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Order.Separable
import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith

/-!
# Ordered spokes

In this topology every point of an earlier spoke may serve as the initial point of
a later one. There is a fixed-point-free shift moving the vertex to the tip of the
first spoke. In particular, the argument by arm retractions for an ordinary star does
not apply to this space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.PilotSpokes

/-- The ordered spokes, numbered from zero. -/
inductive Space where
  | vertex
  | pt (i : ℕ) (r : I) (hr : r ≠ 0)

open Space

/-- The level of a point, with the vertex on level zero. -/
def level : Space → ℕ
  | vertex => 0
  | pt i _ _ => i + 1

/-- The radial coordinate. -/
def radius : Space → I
  | vertex => 0
  | pt _ t _ => t

/-- The parametrization of a spoke with a prescribed initial point. -/
def arm (i : ℕ) (x : Space) (t : I) : Space :=
  if h : t = 0 then x else pt i t h

/-- At zero the parameterization picks out the assigned origin. -/
@[simp] lemma arm_zero (i : ℕ) (x : Space) : arm i x 0 = x := by simp [arm]

/-- Positive times do not depend on the choice of origin. -/
lemma arm_ne (i : ℕ) (x : Space) {t : I} (ht : t ≠ 0) : arm i x t = pt i t ht := by
  simp [arm, ht]

/-- Every earlier point is the origin of a continuous parametrization. In addition each
nonempty open set contains all sufficiently late spokes. -/
instance : TopologicalSpace Space where
  IsOpen U := (∀ (i : ℕ) (x : Space), level x ≤ i → IsOpen (arm i x ⁻¹' U)) ∧
    (U.Nonempty → ∃ N : ℕ, ∀ y, N < level y → y ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ by simp, fun _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i x hx ↦ (hU.1 i x hx).inter (hV.1 i x hx), ?_⟩
    rintro ⟨y, hy, hy'⟩
    obtain ⟨m, hm⟩ := hU.2 ⟨y, hy⟩
    obtain ⟨n, hn⟩ := hV.2 ⟨y, hy'⟩
    exact ⟨max m n, fun z hz ↦ ⟨hm z (lt_of_le_of_lt (le_max_left _ _) hz),
      hn z (lt_of_le_of_lt (le_max_right _ _) hz)⟩⟩
  isOpen_sUnion Us h := by
    constructor
    · intro i x hx
      rw [sUnion_eq_biUnion, preimage_iUnion]
      exact isOpen_iUnion fun U ↦ by
        rw [preimage_iUnion]
        exact isOpen_iUnion fun hU ↦ (h U hU).1 i x hx
    · rintro ⟨y, V, hV, hy⟩
      obtain ⟨m, hm⟩ := (h V hV).2 ⟨y, hy⟩
      exact ⟨m, fun z hz ↦ mem_sUnion_of_mem (hm z hz) hV⟩

/-- Open sets pass the arm and tail tests. -/
lemma isOpen_iff (U : Set Space) : IsOpen U ↔
    (∀ (i : ℕ) (x : Space), level x ≤ i → IsOpen (arm i x ⁻¹' U)) ∧
    (U.Nonempty → ∃ N : ℕ, ∀ y, N < level y → y ∈ U) := Iff.rfl

/-- Send the vertex to the first tip, and every arm to its successor. -/
def shift : Space → Space
  | vertex => pt 0 1 one_ne_zero
  | pt i t h => pt (i + 1) t h

/-- The shift raises levels by one. -/
lemma level_shift (x : Space) : level (shift x) = level x + 1 := by cases x <;> rfl

/-- Shifting an arm amounts to shifting the origin and incrementing the index. -/
lemma shift_arm (i : ℕ) (x : Space) :
    shift ∘ arm i x = arm (i + 1) (shift x) := by
  ext t
  by_cases ht : t = 0
  · subst t; simp
  · simp [arm_ne, ht, shift]

/-- The start point maps to an earlier level than the image of any arm starting there. -/
theorem continuous_shift : Continuous shift := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff] at hU ⊢
  constructor
  · intro i x hx
    rw [← preimage_comp, shift_arm]
    exact hU.1 _ _ (by simpa [level_shift])
  · rintro ⟨x, hx⟩
    obtain ⟨N, hN⟩ := hU.2 ⟨shift x, hx⟩
    exact ⟨N, fun y hy ↦ hN (shift y) (by rw [level_shift]; omega)⟩

/-- No point is fixed since each level increases strictly. -/
theorem shift_ne (x : Space) : shift x ≠ x := by
  intro h
  have := level_shift x
  rw [h] at this
  omega

/-- The ordered spokes do not have the fixed-point property. -/
theorem not_fixedPointProperty : ¬ FixedPointProperty Space := by
  intro h
  obtain ⟨x, hx⟩ := h.out _ continuous_shift
  exact shift_ne x hx

/-- A closed gluing of the ordered prism along its vertex interval still fails the
fixed-point property. Here the final topology is stated as the open set test. -/
theorem not_fixedPointProperty_glue {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (p : Space × I → X) (j : Y → X) (hp : Continuous p) (hi : Injective p)
    (hglue : ∀ a y, p a = j y → a.1 = vertex)
    (hopen : ∀ U : Set X, IsOpen (p ⁻¹' U) → IsOpen (j ⁻¹' U) → IsOpen U) :
    ¬ FixedPointProperty X := by
  classical
  let r : X → Space := fun x ↦ if h : x ∈ range p then h.choose.1 else vertex
  have hrp (a : Space × I) : r (p a) = a.1 := by
    have h : p a ∈ range p := mem_range_self _
    simp only [r, dite_eq_left h, hi h.choose_spec]
  have hrj (y : Y) : r (j y) = vertex := by
    dsimp [r]
    split
    · next h => exact hglue _ y h.choose_spec
    · rfl
  have hr : Continuous r := by
    rw [continuous_def]
    intro U hU
    apply hopen
    · rw [← preimage_comp, show r ∘ p = Prod.fst from funext hrp]
      exact hU.preimage continuous_fst
    · rw [← preimage_comp, show r ∘ j = fun _ ↦ vertex from funext hrj]
      exact hU.preimage continuous_const
  intro hF
  obtain ⟨x, hx⟩ := hF.out _ (hp.comp ((continuous_shift.comp hr).prodMk
    (continuous_const (y := (0 : I)))))
  apply shift_ne (r x)
  exact (hrp (shift (r x), 0)).symm.trans (congrArg r hx)

/-- Each open set tests the parametrized arms. -/
theorem continuous_arm (i : ℕ) (x : Space) (hx : level x ≤ i) : Continuous (arm i x) :=
  continuous_def.mpr fun U h ↦ ((isOpen_iff U).mp h).1 i x hx

/-- Test the radius on arm i. Lower levels inherit the answer at zero, and later
levels are admitted unconditionally. -/
def test (i : ℕ) (U : Set I) : Set Space :=
  {x | (level x ≤ i → 0 ∈ U) ∧ (level x = i + 1 → radius x ∈ U)}

/-- An arm sees precisely the given test set of parameters. -/
lemma arm_preimage_test (i : ℕ) (x : Space) (hx : level x ≤ i) (U : Set I) :
    arm i x ⁻¹' test i U = U := by
  ext t
  by_cases ht : t = 0
  · subst t
    simp [test, hx, show level x ≠ i + 1 by omega]
  · simp [arm_ne _ _ ht, test, level, radius]

/-- An open test of the corresponding parameter defines an open set in the whole space. -/
lemma isOpen_test (i : ℕ) {U : Set I} (hU : IsOpen U) : IsOpen (test i U) := by
  rw [isOpen_iff]
  constructor
  · intro j x hx
    rcases lt_trichotomy j i with h | rfl | h
    · have e : arm j x ⁻¹' test i U = {t : I | 0 ∈ U} := by
        ext t
        by_cases ht : t = 0
        · subst t
          simp [test, show level x ≤ i by omega, show level x ≠ i + 1 by omega]
        · simp [arm_ne _ _ ht, test, level, h.ne, show j + 1 ≤ i by omega]
      rw [e]
      exact hU.preimage (continuous_const (y := (0 : I)))
    · rwa [arm_preimage_test _ _ hx]
    · by_cases hx' : x ∈ test i U
      · suffices arm j x ⁻¹' test i U = univ by rw [this]; exact isOpen_univ
        ext t
        by_cases ht : t = 0
        · simp [ht, hx']
        · simp [arm_ne _ _ ht, test, level, h.ne', show ¬j + 1 ≤ i by omega]
      · suffices arm j x ⁻¹' test i U = {0}ᶜ by rw [this]; exact isClosed_singleton.isOpen_compl
        ext t
        by_cases ht : t = 0
        · simp [ht, hx']
        · simp [arm_ne _ _ ht, ht, test, level, h.ne', show ¬j + 1 ≤ i by omega]
  · exact fun _ ↦ ⟨i + 1, fun y hy ↦ ⟨fun h ↦ False.elim (by omega),
      fun h ↦ False.elim (by omega)⟩⟩

/-- All the assigned parametrizations are genuine embedded arcs. -/
theorem isEmbedding_arm (i : ℕ) (x : Space) (hx : level x ≤ i) : IsEmbedding (arm i x) := by
  constructor
  · rw [isInducing_iff]
    apply le_antisymm
    · exact continuous_iff_le_induced.mp (continuous_arm i x hx)
    · exact fun U hU ↦ isOpen_induced_iff.mpr
        ⟨test i U, isOpen_test i hU, arm_preimage_test i x hx U⟩
  · intro s t h
    have hs : s ∈ arm i x ⁻¹' test i {t} := by
      rw [mem_preimage, h]
      exact show t ∈ arm i x ⁻¹' test i {t} from by rw [arm_preimage_test i x hx]; rfl
    rw [arm_preimage_test i x hx] at hs
    exact hs


/-! ### Compactness and category -/

instance : T1Space Space where
  t1 y := by
    rw [← isOpen_compl_iff]
    cases y with
    | vertex =>
      rw [isOpen_iff]
      refine ⟨fun i x _ ↦ ?_, fun _ ↦ ⟨0, fun y hy h ↦ ?_⟩⟩
      · cases x with
        | vertex =>
          suffices arm i vertex ⁻¹' ({vertex}ᶜ : Set Space) = {0}ᶜ by
            rw [this]; exact isClosed_singleton.isOpen_compl
          ext t
          by_cases ht : t = 0
          · simp [ht]
          · simp [arm_ne _ _ ht, ht]
        | pt j r hr =>
          suffices arm i (pt j r hr) ⁻¹' ({vertex}ᶜ : Set Space) = univ by
            rw [this]; exact isOpen_univ
          ext t
          by_cases ht : t = 0
          · simp [ht]
          · simp [arm_ne _ _ ht]
      · change y = vertex at h
        subst y
        exact (lt_irrefl 0) hy
    | pt i r hr =>
      suffices ({pt i r hr}ᶜ : Set Space) = test i {r}ᶜ by
        rw [this]; exact isOpen_test _ isClosed_singleton.isOpen_compl
      ext x
      cases x <;> simp [test, level, radius, hr.symm, imp_iff_not_or]

/-- Higher spokes witness intersections of arbitrary nonempty opens. -/
instance : PreirreducibleSpace Space := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hU hV hu hv
  obtain ⟨m, hm⟩ := ((isOpen_iff U).mp hU).2 hu
  obtain ⟨n, hn⟩ := ((isOpen_iff V).mp hV).2 hv
  exact ⟨pt (m + n) 1 one_ne_zero, hm _ (by simp [level]),
    hn _ (by simp [level])⟩

instance : Nonempty Space := ⟨vertex⟩

/-- One open covering the vertex leaves at most finitely many compact spoke intervals
to cover. -/
instance : CompactSpace Space where
  isCompact_univ := by
    classical
    rw [isCompact_iff_finite_subcover]
    intro ι U ho hu
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hu (mem_univ vertex))
    obtain ⟨N, hN⟩ := ((isOpen_iff _).mp (ho j)).2 ⟨vertex, hj⟩
    have hc : IsCompact (⋃ i : Fin N, range (arm i.val vertex)) :=
      isCompact_iUnion fun i ↦ isCompact_range (continuous_arm _ vertex (Nat.zero_le i.val))
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover U ho (fun x _ ↦ hu (mem_univ x))
    refine ⟨insert j t, fun x _ ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    cases x with
    | vertex => exact Or.inl hj
    | pt i r hr =>
      by_cases h : i < N
      · apply Or.inr
        exact ht (mem_iUnion.mpr ⟨⟨i, h⟩, r, arm_ne i vertex hr⟩)
      · exact Or.inl (hN _ (by simp [level]; omega))

/-- A closed part of a single level has empty interior. -/
theorem nowhereDense_level {F : Set Space} (hc : IsClosed F) (i : ℕ)
    (hi : ∀ x ∈ F, level x = i) : IsNowhereDense F := by
  rw [hc.isNowhereDense_iff]
  by_contra h
  obtain ⟨m, hm⟩ := ((isOpen_iff _).mp isOpen_interior).2 (ne_empty_iff_nonempty.mp h)
  have he := hi _ (interior_subset (hm (pt (m+i) 1 one_ne_zero) (by simp [level])))
  simp only [level] at he
  omega

/-- Truncate a single spoke at a positive distance from the vertex. -/
def trunc (i k : ℕ) : Set Space :=
  (test i {r : I | (r : ℝ) < 1 / (k + 1 : ℝ)})ᶜ

/-- The truncated arm is closed. -/
theorem isClosed_trunc (i k : ℕ) : IsClosed (trunc i k) :=
  (isOpen_test _ (isOpen_lt continuous_subtypeVal continuous_const)).isClosed_compl

/-- A truncated arm is contained in a single level. -/
lemma level_trunc (i k : ℕ) (x : Space) (h : x ∈ trunc i k) : level x = i + 1 := by
  by_contra hn
  exact h ⟨fun _ ↦ show ((0 : I) : ℝ) < 1 / (k + 1 : ℝ) by simp only [Icc.coe_zero]; positivity,
    fun he ↦ False.elim (hn he)⟩

/-- The truncated arms and vertex cover. -/
theorem cover : (univ : Set Space) ⊆ {vertex} ∪ ⋃ i, ⋃ k, trunc i k := by
  rintro (_ | ⟨i, r, hr⟩) _
  · exact Or.inl rfl
  · have hpos : 0 < (r : ℝ) := lt_of_le_of_ne r.property.1 (fun h ↦ hr (Subtype.ext h.symm))
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
    exact Or.inr (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨k, fun h ↦ hk.not_ge (h.2 rfl).le⟩⟩)

/-- Ordered spokes are of first category. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  refine IsMeagre.mono cover (IsMeagre.union ?_ ?_)
  · exact (nowhereDense_level isClosed_singleton 0 (by rintro _ rfl; rfl)).isMeagre
  · exact isMeagre_iUnion fun i ↦ isMeagre_iUnion fun k ↦
      (nowhereDense_level (isClosed_trunc i k) (i + 1) (level_trunc i k)).isMeagre

/-- Ordered spokes fail the Baire property. -/
theorem not_baireSpace : ¬ BaireSpace Space :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty meagre


/-! ### A countable basis -/

private lemma exists_test {B : Set (Set I)} (hb : IsTopologicalBasis B)
    (i : ℕ) {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V ∈ insert ∅ B, x ∈ test i V ∧
      (∀ y ∈ test i V, level y = i + 1 → y ∈ U) ∧ (level x = i + 1 → 0 ∉ V) := by
  rcases lt_trichotomy (level x) (i + 1) with h|h|h
  · obtain ⟨V, hV, h0, hs⟩ := hb.exists_subset_of_mem_open
      (show 0 ∈ arm i x ⁻¹' U by simpa using hx)
      (ho.preimage (continuous_arm i x (by omega)))
    refine ⟨V, Or.inr hV, ⟨fun _ ↦ h0, fun h' ↦ (h.ne h').elim⟩, ?_, fun h' ↦ (h.ne h').elim⟩
    rintro (_ | ⟨j, r, hr⟩) hy hy'
    · simp [level] at hy'
    · simp only [level, Nat.add_right_cancel_iff] at hy'
      subst j
      have hz : arm i x r ∈ U := hs (hy.2 rfl)
      rwa [arm_ne _ _ hr] at hz
  · cases x with
    | vertex => simp [level] at h
    | pt j r hr =>
      simp only [level, Nat.add_right_cancel_iff] at h
      subst j
      obtain ⟨V, hV, ht, hs⟩ := hb.exists_subset_of_mem_open
        (show r ∈ (arm i vertex ⁻¹' U) \ {0} from ⟨by simpa [arm_ne _ _ hr] using hx, hr⟩)
        ((ho.preimage (continuous_arm i vertex (Nat.zero_le i))).sdiff isClosed_singleton)
      refine ⟨V, Or.inr hV, ⟨fun h' ↦ (Nat.not_succ_le_self _ h').elim, fun _ ↦ ht⟩,
        ?_, fun _ h0 ↦ (hs h0).2 rfl⟩
      rintro (_ | ⟨k, t, ht⟩) hy hy'
      · simp [level] at hy'
      · simp only [level, Nat.add_right_cancel_iff] at hy'
        subst k
        have hz : arm i vertex t ∈ U := (hs (hy.2 rfl)).1
        rwa [arm_ne _ _ ht] at hz
  · exact ⟨∅, Or.inl rfl, ⟨fun h' ↦ False.elim (by omega), fun h' ↦ (h.ne' h').elim⟩,
      fun _ hy he ↦ (hy.2 he).elim, fun _ ↦ notMem_empty _⟩

/-- Intersect tests on an initial block of arms. -/
def block {B : Set (Set I)} (p : Σ n, Fin n → ↥(insert ∅ B)) : Set Space :=
  ⋂ i : Fin p.1, test i (p.2 i).val

/-- A basis of the unit interval gives a basis by finite intersections of arm tests. -/
theorem block_basis {B : Set (Set I)} (hb : IsTopologicalBasis B) :
    IsTopologicalBasis (range (@block B)) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨⟨n, F⟩, rfl⟩
    apply isOpen_iInter_of_finite
    intro i
    apply isOpen_test
    rcases (F i).property with h | h
    · rw [h]; exact isOpen_empty
    · exact hb.isOpen h
  · intro x U hx ho
    obtain ⟨N, hn⟩ := ((isOpen_iff U).mp ho).2 ⟨x, hx⟩
    choose V hV ht hs hv using fun i ↦ exists_test hb i ho hx
    let p : Σ n, Fin n → ↥(insert ∅ B) := ⟨N + level x, fun i ↦ ⟨V i, hV i⟩⟩
    refine ⟨block p, mem_range_self _, mem_iInter.mpr fun i ↦ ht i, ?_⟩
    rintro (_ | ⟨i, t, hr⟩) hy
    · cases x with
      | vertex => exact hx
      | pt j r hr =>
        have hj : vertex ∈ test j (V j) := mem_iInter.mp hy ⟨j, by simp only [p, level]; omega⟩
        exact (hv j rfl (hj.1 (Nat.zero_le j))).elim
    · by_cases h : i < N
      · exact hs i _ (mem_iInter.mp hy ⟨i, by dsimp [p]; omega⟩) rfl
      · exact hn _ (by simp only [level]; omega)

instance : SecondCountableTopology Space := by
  have : Countable ↥(insert ∅ (countableBasis I)) :=
    ((countable_countableBasis I).insert ∅).to_subtype
  exact (block_basis (isBasis_countableBasis I)).secondCountableTopology (countable_range _)


/-! ### Arcs on basic open sets -/

private lemma test_ordConnected (i : ℕ) {U : Set I} (hu : U.OrdConnected)
    (j : ℕ) (x : Space) (hx : level x ≤ j) : (arm j x ⁻¹' test i U).OrdConnected := by
  rcases lt_trichotomy j i with h|rfl|h
  · refine ordConnected_iff.mpr fun a ha _ _ _ b _ ↦ ?_
    have hz : 0 ∈ U := ha.1 (by
      by_cases ha' : a = 0
      · rw [ha', arm_zero]; omega
      · rw [arm_ne _ _ ha']; simp only [level]; omega)
    refine ⟨fun _ ↦ hz, fun h' ↦ ?_⟩
    by_cases hb : b = 0
    · rw [hb, arm_zero] at h'; omega
    · rw [arm_ne _ _ hb] at h'; simp only [level] at h'; omega
  · rwa [arm_preimage_test j x hx]
  · refine ordConnected_iff.mpr fun a ha _ _ _ b hb ↦ ?_
    by_cases hb' : b = 0
    · have ha' := le_antisymm (hb.1.trans_eq hb') unitInterval.nonneg'
      rwa [hb', ← ha']
    · rw [mem_preimage, arm_ne _ _ hb']
      simp [test, level, h.ne', show ¬j + 1 ≤ i by omega]

private lemma embedding_convexComb {a b : I} (h : a ≠ b) :
    IsEmbedding (Icc.convexComb a b) := by
  apply IsClosedEmbedding.isEmbedding
  apply Continuous.isClosedEmbedding (Icc.continuous_convexComb a b)
  intro s t e
  have he := congrArg (fun x : I ↦ (x : ℝ)) e
  simp only [Icc.coe_convexComb] at he
  have hp : ((s : ℝ) - t) * ((a : ℝ) - b) = 0 := by linarith
  rcases mul_eq_zero.mp hp with h'|h'
  · exact Subtype.ext (sub_eq_zero.mp h')
  · exact (h (Subtype.ext (sub_eq_zero.mp h'))).elim

private lemma comb_mem {V : Set I} (hc : V.OrdConnected) {a b : I} (ha : a ∈ V) (hb : b ∈ V)
    (t : I) : Icc.convexComb a b t ∈ V := by
  rcases le_total a b with h | h
  · exact hc.out ha hb ⟨Icc.le_convexComb h _, Icc.convexComb_le h _⟩
  · rw [← Icc.convexComb_symm]
    exact hc.out hb ha ⟨Icc.le_convexComb h _, Icc.convexComb_le h _⟩

private lemma arc_on_arm {V : Set Space} {a b : V} (hne : a ≠ b)
    (i : ℕ) (x : Space) (hx : level x ≤ i) (hc : (arm i x ⁻¹' V).OrdConnected)
    (s t : I) (hs : arm i x s = a.val) (ht : arm i x t = b.val) :
    ∃ p : Path a b, IsEmbedding p := by
  have hst : s ≠ t := by
    rintro rfl
    exact hne (Subtype.ext (hs.symm.trans ht))
  have hmem (z : I) : arm i x (Icc.convexComb s t z) ∈ V :=
    comb_mem hc (show s ∈ arm i x ⁻¹' V by rw [mem_preimage, hs]; exact a.property)
      (show t ∈ arm i x ⁻¹' V by rw [mem_preimage, ht]; exact b.property) z
  let f : I → V := fun z ↦ ⟨_, hmem z⟩
  have he := (isEmbedding_arm i x hx).comp (embedding_convexComb hst)
  have hf : Continuous f := he.continuous.subtype_mk hmem
  refine ⟨⟨⟨f, hf⟩, Subtype.ext ?_, Subtype.ext ?_⟩,
    IsEmbedding.of_comp hf continuous_subtypeVal he⟩
  · exact (congrArg (arm i x) (Icc.convexComb_zero s t)).trans hs
  · exact (congrArg (arm i x) (Icc.convexComb_one s t)).trans ht

private lemma arc_ascending {V : Set Space}
    (h : ∀ i x, level x ≤ i → (arm i x ⁻¹' V).OrdConnected)
    (a b : V) (hne : a ≠ b) (hle : level a ≤ level b) :
    ∃ p : Path a b, IsEmbedding p := by
  rcases a with ⟨a, ha⟩
  rcases b with ⟨b, hb⟩
  change level a ≤ level b at hle
  cases b with
  | vertex =>
    cases a with
    | vertex => exact (hne rfl).elim
    | pt i t ht => simp [level] at hle
  | pt i t ht =>
    change level a ≤ i + 1 at hle
    by_cases h' : level a ≤ i
    · exact arc_on_arm hne i a h' (h _ _ h') 0 t (arm_zero ..) (arm_ne i a ht)
    cases a with
    | vertex => exact (h' (Nat.zero_le _)).elim
    | pt j s hs =>
      have heq : j = i := by simp only [level] at hle h'; omega
      subst j
      exact arc_on_arm hne i vertex (Nat.zero_le i) (h _ _ (Nat.zero_le i))
        s t (arm_ne i vertex hs) (arm_ne i vertex ht)

/-- It suffices to meet each parametrized spoke in an interval. -/
theorem arcConnected_of_traces {V : Set Space}
    (h : ∀ i x, level x ≤ i → (arm i x ⁻¹' V).OrdConnected) : ArcConnectedSpace V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases le_total (level x) (level y) with h'|h'
  · exact arc_ascending h x y hxy h'
  · obtain ⟨p, hp⟩ := arc_ascending h y x hxy.symm h'
    exact ⟨p.symm, hp.comp unitInterval.symmHomeomorph.isEmbedding⟩

/-- The whole space is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace Space :=
  arcConnectedSpace_of_homeomorph (Homeomorph.Set.univ Space)
    (arcConnected_of_traces fun i x _ ↦ by rw [preimage_univ]; exact ordConnected_univ)

/-- The ordered spokes have a basis of arc connected open sets. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Space := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, ⟨p, rfl⟩, hxv, hvu⟩ :=
    (block_basis isTopologicalBasis_isOpen_ordConnected).exists_subset_of_mem_open hx hu
  refine ⟨_, (block_basis isTopologicalBasis_isOpen_ordConnected).isOpen (mem_range_self p),
    hxv, hvu, arcConnected_of_traces ?_⟩
  intro j y hy
  rw [block, preimage_iInter]
  apply ordConnected_iInter
  intro i
  apply test_ordConnected _ _ _ _ hy
  rcases (p.2 i).property with h | h
  · rw [h]; exact ordConnected_empty
  · exact h.2

/-- The ordered spokes have both arc properties, but fail both Baire and fixed points. -/
theorem profile :
    ArcConnectedSpace Space ∧ LocallyArcConnectedSpace Space ∧ ¬BaireSpace Space ∧
    ¬FixedPointProperty Space :=
  ⟨arcConnectedSpace, locallyArcConnectedSpace, not_baireSpace, not_fixedPointProperty⟩

end TopologyByExample.PilotSpokes
