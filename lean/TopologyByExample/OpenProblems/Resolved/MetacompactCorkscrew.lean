/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorkscrewSequences
public import TopologyByExample.Spaces.ThomasCorkscrew
public import TopologyByExample.Theorems.Metacompactness

/-!
# A regular, metacompact, strongly connected space that is not Baire

A *point-finite assignment* on a space gives each point `x` an open neighbourhood `A x` such that
each point lies in only finitely many of the sets `A x`. The Thomas corkscrew has one: a
neighbourhood of a point of the Thomas plank fixes its finite coordinates.

Let `Z` be a `T₁` space with a point-finite assignment and let `a ≠ b` be points of `Z`. The space
of sequences in `Z` that are eventually `a`, in which coordinates before the last value `b` are
irrelevant, is metacompact. Indeed, make those irrelevant coordinates equal to `a`, and restrict
the coordinate `i` of a neighbourhood of `x` to `A (x i)`, where `a ∉ A z` for `z ≠ a`. If `y` is
equal to `a` from the index `n` on and lies in the neighbourhood of `x`, then so is `x`, and each of
the first `n` coordinates of `x` has finitely many possible values.

For the Thomas corkscrew and its two ends this space is regular, not a Baire space, and every
continuous real function on it is constant. It is therefore pseudocompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Solutions.MetacompactCorkscrew

open CorkscrewSequences

/-- A space in which each point has an open neighbourhood such that each point lies in only
finitely many of them. -/
def PointFinite (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ A : X → Set X, (∀ x, IsOpen (A x)) ∧ (∀ x, x ∈ A x) ∧ ∀ y, {x | y ∈ A x}.Finite

/-- Closed images inherit point-finite assignments. -/
theorem PointFinite.of_isClosedMap {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : PointFinite X) {q : X → Y} (hq : IsClosedMap q) (hs : Function.Surjective q) :
    PointFinite Y := by
  obtain ⟨A, ho, hm, hf⟩ := h
  refine ⟨fun y ↦ kernImage q (⋃ x ∈ q ⁻¹' {y}, A x), fun y ↦
    isClosedMap_iff_kernImage.mp hq (isOpen_biUnion fun x _ ↦ ho x),
    fun y x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hm x⟩, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  refine ((hf x).image q).subset fun z hz ↦ ?_
  obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.mp (hz (show q x = q x from rfl))
  exact ⟨w, hxw, hw⟩

/-- The double Jones construction preserves point-finite assignments. -/
theorem PointFinite.doubleJones {Y : Type*} [TopologicalSpace Y] (h : PointFinite Y)
    (d : DoubleJones.Data Y) : PointFinite (DoubleJones.Space d) := by
  obtain ⟨A, ho, hm, hf⟩ := h
  refine PointFinite.of_isClosedMap ?_ d.isClosedMap d.surjective_quotient
  let V : DoubleJones.Raw Y → Set (DoubleJones.Raw Y)
    | .layer n y => DoubleJones.Raw.layer n '' A y
    | _ => univ
  refine ⟨V, ?_, ?_, ?_⟩
  · rintro (_ | _ | ⟨n, y⟩)
    exacts [isOpen_univ, isOpen_univ, DoubleJones.Raw.isOpenMap_layer n _ (ho y)]
  · rintro (_ | _ | ⟨n, y⟩)
    exacts [mem_univ _, mem_univ _, mem_image_of_mem _ (hm y)]
  · have he : ({DoubleJones.Raw.neg, DoubleJones.Raw.pos} : Set (DoubleJones.Raw Y)).Finite := by
      simp
    rintro (_ | _ | ⟨n, y⟩)
    · refine he.subset ?_
      rintro (_ | _ | ⟨m, z⟩) h <;> simp_all [V]
    · refine he.subset ?_
      rintro (_ | _ | ⟨m, z⟩) h <;> simp_all [V]
    · refine (((hf y).image (DoubleJones.Raw.layer n)).union he).subset ?_
      rintro (_ | _ | ⟨m, z⟩) h
      · simp
      · simp
      · obtain ⟨w, hw, hh⟩ := h
        obtain ⟨rfl, rfl⟩ := DoubleJones.Raw.layer.inj hh
        exact Or.inl ⟨z, hw, rfl⟩

/-- Fixing the finite coordinates of a point gives a point-finite assignment on the Thomas plank. -/
theorem pointFinite_plank : PointFinite ThomasPlank := by
  refine ⟨fun x ↦ {y | (x.val.1 ≠ ∞ → y.val.1 = x.val.1) ∧ (x.val.2 ≠ ∞ → y.val.2 = x.val.2)},
    fun x ↦ ?_, fun _ ↦ ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩, fun y ↦ ?_⟩
  · have h (c : OnePoint (WithDiscreteTopology ℝ)) :
        IsOpen {y : ThomasPlank | c ≠ ∞ → y.val.1 = c} := by
      cases c using OnePoint.rec with
      | infty => simp
      | coe c =>
        have hc : Continuous (fun y : ThomasPlank ↦ y.val.1) :=
          continuous_fst.comp continuous_subtypeVal
        convert (FortSpaces.isOpen_singleton_coe c).preimage hc using 1
        ext y
        exact ⟨fun h ↦ h (coe_ne_infty c), fun h _ ↦ h⟩
    have k (c : OnePoint ℕ) : IsOpen {y : ThomasPlank | c ≠ ∞ → y.val.2 = c} := by
      cases c using OnePoint.rec with
      | infty => simp
      | coe c =>
        have hc : Continuous (fun y : ThomasPlank ↦ y.val.2) :=
          continuous_snd.comp continuous_subtypeVal
        convert (FortSpaces.isOpen_singleton_coe c).preimage hc using 1
        ext y
        exact ⟨fun h ↦ h (coe_ne_infty c), fun h _ ↦ h⟩
    exact (h x.val.1).inter (k x.val.2)
  · apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((show ({y.val.1, ∞} : Set _).Finite by simp).prod
      (show ({y.val.2, ∞} : Set _).Finite by simp)).subset
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨or_iff_not_imp_right.mpr (fun hn ↦ (hx.1 hn).symm),
      or_iff_not_imp_right.mpr (fun hn ↦ (hx.2 hn).symm)⟩

variable {Z : Type*} [TopologicalSpace Z] {a b : Z}

/-- Make the coordinates before the start equal to `a`. -/
def reduce (x : Seqs False a b) : Seqs False a b :=
  open Classical in
  ⟨fun i ↦ if i < start x then a else x.val i, by
    obtain ⟨n, hn⟩ := x.property
    exact ⟨n, fun i hi ↦ by beta_reduce; split_ifs <;> first | rfl | exact hn i hi⟩⟩

omit [TopologicalSpace Z] in
theorem reduce_of_ge (x : Seqs False a b) {i : ℕ} (h : start x ≤ i) :
    (reduce x).val i = x.val i := ite_eq_right (not_lt.mpr h)

omit [TopologicalSpace Z] in
theorem reduce_of_lt (x : Seqs False a b) {i : ℕ} (h : i < start x) : (reduce x).val i = a :=
  ite_eq_left h

omit [TopologicalSpace Z] in
theorem start_reduce (hab : a ≠ b) (x : Seqs False a b) : start (reduce x) = start x := by
  rcases start_eq_zero_or hab x with h | h
  · have : reduce x = x := Subtype.ext (funext fun i ↦ reduce_of_ge x (by omega))
    rw [this]
  · refine start_eq hab _ (fun i hi ↦ ?_) ((reduce_of_ge x le_rfl).trans h)
    rw [reduce_of_ge x hi.le]
    exact ne_of_start_lt hab x hi

/-- The space of sequences over a space with a point-finite assignment is metacompact. -/
theorem metacompactSpace [T1Space Z] (hab : a ≠ b) (hZ : PointFinite Z) :
    MetacompactSpace (Seqs False a b) := by
  classical
  obtain ⟨A, hAo, hAm, hAf⟩ := hZ
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex (x : Seqs False a b) : ∃ u ∈ U, ∃ O : ℕ → Set Z,
      (∀ i, IsOpen (O i)) ∧ x ∈ box (start x) O ∧ box (start x) O ⊆ u := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hU ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨O, hO, -, h⟩ := isOpen_iff.mp (hUo u hu) x hx
    exact ⟨u, hu, O, hO, h⟩
  choose u hu O hO hxO hOu using hex
  let P (x : Seqs False a b) (i : ℕ) : Set Z :=
    O x i ∩ A (x.val i) ∩ {z | start x < i → z ≠ b} ∩ {z | x.val i ≠ a → z ≠ a}
  have hP (x : Seqs False a b) (i : ℕ) : IsOpen (P x i) := by
    refine (((hO x i).inter (hAo _)).inter ?_).inter ?_
    · by_cases h : start x < i
      · simpa [h] using isOpen_ne
      · simp [h]
    · by_cases h : x.val i ≠ a
      · simpa [h] using isOpen_ne
      · simp [h]
  let N (x : Seqs False a b) : Set (Seqs False a b) := box (start x) (P x)
  have hxN (x : Seqs False a b) : x ∈ N x := fun i hi ↦
    ⟨⟨⟨hxO x i hi, hAm _⟩, fun h ↦ ne_of_start_lt hab x h⟩, fun h ↦ h⟩
  refine ⟨range fun x ↦ N (reduce x), ?_, ?_, fun y ↦ ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact isOpen_box hab (hP _) (fun h ↦ h.elim) fun i hi hb ↦ hb.1.2 hi rfl
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, ⟨x, rfl⟩, fun i hi ↦ ?_⟩
    have h := hxN (reduce x) i hi
    rwa [reduce_of_ge x (start_reduce hab x ▸ hi)] at h
  · obtain ⟨n, hn⟩ := y.property
    let F (i : Fin n) : Set Z := insert a {z | y.val i ∈ A z}
    let g (w : Fin n → Z) : Seqs False a b := cut n fun i ↦ if h : i < n then w ⟨i, h⟩ else a
    have hF : (Set.pi univ F).Finite := Set.Finite.pi fun i ↦ (hAf (y.val i)).insert a
    refine Set.Finite.of_finite_image (f := Subtype.val) (((hF.image g).image N).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨_, x, rfl⟩, hy, rfl⟩
    refine ⟨reduce x, ⟨fun i ↦ (reduce x).val i, fun i _ ↦ ?_, ?_⟩, rfl⟩
    · by_cases hi : (i : ℕ) < start x
      · exact Or.inl (reduce_of_lt x hi)
      · exact Or.inr (hy i (by rw [start_reduce hab]; omega)).1.1.2
    · refine Eq.trans ?_ (cut_eq (k := n) (reduce x) fun i hi ↦ ?_)
      · refine Subtype.ext (funext fun i ↦ ?_)
        by_cases hi : i < n
        · simp only [g]
          rw [cut_of_lt hi, cut_of_lt hi, dite_eq_left hi]
        · simp only [g]
          rw [cut_of_ge (not_lt.mp hi), cut_of_ge (not_lt.mp hi)]
      · by_cases hs : i < start x
        · exact reduce_of_lt x hs
        · by_contra h
          exact (hy i (by rw [start_reduce hab]; omega)).2 h (hn i hi)
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, hu (reduce x), fun y hy ↦ hOu _ fun i hi ↦ (hy i hi).1.1.1⟩

/-! ### The Thomas corkscrew -/

open DoubleJones

private theorem pos_ne_neg : (Space.pos : ThomasCorkscrew.Space) ≠ Space.neg := by simp

instance neBot_nhdsNE_pos : (𝓝[≠] (Space.pos : ThomasCorkscrew.Space)).NeBot := by
  have ht := ThomasCorkscrew.gluing.tendsto_pos fun _ ↦ ThomasPlank.mkNat ∞ 0
  exact (tendsto_nhdsWithin_iff.mpr ⟨ht, Eventually.of_forall fun n h ↦ by
    simp [Data.chart] at h⟩).neBot

/-- The Kolmogorov quotient of the space of sequences in the Thomas corkscrew that are eventually
its upper end. -/
abbrev ThomasSeqs : Type :=
  SeparationQuotient (Seqs False (Space.pos : ThomasCorkscrew.Space) Space.neg)

instance : T3Space ThomasSeqs :=
  have : T3Space ThomasCorkscrew.Space := { }
  have := regularSpace (u := False) pos_ne_neg
  inferInstance

instance : MetacompactSpace ThomasSeqs :=
  KolmogorovQuotient.metacompactSpace_iff.mpr
    (metacompactSpace pos_ne_neg (pointFinite_plank.doubleJones _))

instance : StronglyConnectedSpace ThomasSeqs :=
  KolmogorovQuotient.stronglyConnectedSpace_iff.mpr
    (stronglyConnectedSpace pos_ne_neg fun _ hf ↦ (ThomasCorkscrew.ideal_values_eq hf).symm)

instance : PseudocompactSpace ThomasSeqs where
  bddAbove_and_bddBelow_range f := by
    have h (x : ThomasSeqs) : f x = f (SeparationQuotient.mk ⟨fun _ ↦ .pos, 0, fun _ _ ↦ rfl⟩) :=
      StronglyConnectedSpace.apply_eq_apply f _ _
    exact ⟨⟨_, forall_mem_range.mpr fun x ↦ (h x).le⟩, ⟨_, forall_mem_range.mpr fun x ↦ (h x).ge⟩⟩

/-- A regular, metacompact, pseudocompact space need not be a Baire space, even if it is also
Hausdorff and strongly connected. -/
theorem exists_t3_metacompact_pseudocompact_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), T3Space X ∧ MetacompactSpace X ∧
      PseudocompactSpace X ∧ StronglyConnectedSpace X ∧ ¬ BaireSpace X :=
  ⟨ThomasSeqs, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, fun h ↦
    not_baireSpace pos_ne_neg (KolmogorovQuotient.baireSpace_iff.mp h)⟩

end TopologyByExample.OpenProblems.Solutions.MetacompactCorkscrew
