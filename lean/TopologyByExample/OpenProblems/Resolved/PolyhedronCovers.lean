/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Fine covers of locally finite polyhedra with bounded multiplicity

Let `P` be a locally finite polyhedron. There are a set `V` and numbers `b v` for `v` in `V` with
the following property. If open covers `𝒜 v` of `P` are given for all `v`, then there is a locally
finite open cover of `P` whose members are labelled by elements of `V` such that a member with label
`v` is contained in a member of `𝒜 v`, and no point of it belongs to more than `b v` members. The
point is that the numbers do not depend on the covers.

Here `V` is the set of vertices. The barycentric coordinates that belong to the vertices of the star
of `v` embed the closed star of `v` in a Euclidean space, and the members with label `v` are given
by small cubes from a grid in this space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PolyhedronCovers

open QagtPartQ2

/-- Abstract barycentric coordinates on a locally finite polyhedron. -/
private theorem exists_coordinates {P : Type} [TopologicalSpace P]
    (hP : IsLocallyFinitePolyhedron P) : ∃ (V : Type) (c : V → P → ℝ) (F : V → Finset V)
      (T : V → Set P), (∀ v, Continuous (c v)) ∧ (∀ v p, 0 ≤ c v p) ∧ (∀ v p, c v p ≤ 1) ∧
      (∀ p, ∃ v, 0 < c v p ∧ ∀ w, c w p ≤ c v p) ∧
      (∀ p v w, 0 < c v p → 0 < c w p → w ∈ F v) ∧ (∀ v, IsCompact (T v)) ∧
      (∀ v p, 0 < c v p → p ∈ T v) ∧
      ∀ v, ∀ p ∈ T v, ∀ q ∈ T v, (∀ w ∈ F v, c w p = c w q) → p = q := by
  classical
  obtain ⟨V, K, hK, hfin, ⟨e⟩⟩ := hP
  let R := SimplicialRealization V K
  let f : P → R := e.toFun
  let g : R → P := e.invFun
  have hf : @Continuous P R _ (whiteheadTopology V K) f :=
    @Homeomorph.continuous_toFun _ _ _ (whiteheadTopology V K) e
  have hg : @Continuous R P (whiteheadTopology V K) _ g :=
    @Homeomorph.continuous_invFun _ _ _ (whiteheadTopology V K) e
  have hgf (p : P) : g (f p) = p := e.left_inv p
  have hfg (t : R) : f (g t) = t := e.right_inv t
  let F (v : V) : Finset V := (hfin v).toFinset.biUnion id
  have hF {v w : V} {σ : Finset V} (hσ : σ ∈ K) (hv : v ∈ σ) (hw : w ∈ σ) : w ∈ F v :=
    Finset.mem_biUnion.mpr ⟨σ, by simpa using ⟨hσ, hv⟩, hw⟩
  let T (v : V) : Set P := ⋃ σ ∈ {σ ∈ K | v ∈ σ}, {p | ∀ w, (f p).val w ≠ 0 → w ∈ σ}
  have hz {t : R} {σ : Finset V} (h : ∀ v, t.val v ≠ 0 → v ∈ σ) {w : V} (hw : w ∉ σ) :
      t.val w = 0 := by_contra fun h' => hw (h w h')
  have hle (t : R) (w : V) : t.val w ≤ 1 := by
    obtain ⟨h0, σ, -, h1, h2⟩ := t.property
    by_cases hw : w ∈ σ
    · exact (Finset.single_le_sum (fun i _ => h0 i) hw).trans_eq h2
    · exact (hz h1 hw).trans_le zero_le_one
  refine ⟨V, fun v p => (f p).val v, F, T, fun v => ?_, fun v p => (f p).property.1 v,
    fun v p => hle _ _, fun p => ?_, fun p v w hv hw => ?_, fun v => ?_, fun v p hv => ?_,
    fun v p hp q hq h => ?_⟩
  · have h : @Continuous R ℝ (whiteheadTopology V K) _ fun t => t.val v := by
      refine @Continuous.mk _ _ (whiteheadTopology V K) _ _ fun O hO => ?_
      refine TopologicalSpace.isOpen_generateFrom_of_mem fun σ _ => ?_
      exact hO.preimage ((continuous_apply v).comp (continuous_subtypeVal.comp
        continuous_subtypeVal))
    exact @Continuous.comp _ _ _ _ (whiteheadTopology V K) _ _ _ h hf
  · obtain ⟨h0, σ, hσ, h1, h2⟩ := (f p).property
    obtain ⟨v, hv, hmax⟩ := σ.exists_max_image (f p).val (hK σ hσ).1
    have h3 : 0 < (f p).val v := by
      by_contra! h
      have : σ.sum (f p).val ≤ 0 := Finset.sum_nonpos fun w hw => (hmax w hw).trans h
      linarith
    refine ⟨v, h3, fun w => ?_⟩
    by_cases hw : w ∈ σ
    · exact hmax w hw
    · exact (hz h1 hw).trans_le h3.le
  · obtain ⟨h0, σ, hσ, h1, h2⟩ := (f p).property
    exact hF hσ (h1 v hv.ne') (h1 w hw.ne')
  · refine (hfin v).isCompact_biUnion fun σ hσ => ?_
    let C : Set (V → ℝ) := {t | (∀ w, 0 ≤ t w) ∧ (∀ w, w ∉ σ → t w = 0) ∧ σ.sum t = 1}
    have hC : IsCompact C := by
      have h : IsCompact (univ.pi fun _ : V => Icc (0 : ℝ) 1) :=
        isCompact_univ_pi fun _ => isCompact_Icc
      refine h.of_isClosed_subset ?_ fun t ht w _ => ⟨ht.1 w, ?_⟩
      · have h1 : IsClosed {t : V → ℝ | ∀ w, 0 ≤ t w} := by
          simp only [ofPred_forall]
          exact isClosed_iInter fun w => isClosed_le continuous_const (continuous_apply w)
        have h2 : IsClosed {t : V → ℝ | ∀ w, w ∉ σ → t w = 0} := by
          simp only [ofPred_forall]
          exact isClosed_iInter fun w => isClosed_iInter fun _ =>
            isClosed_eq (continuous_apply w) continuous_const
        have h3 : IsClosed {t : V → ℝ | σ.sum t = 1} :=
          isClosed_eq (continuous_finsetSum _ fun w _ => continuous_apply w) continuous_const
        exact h1.inter (h2.inter h3)
      · by_cases hw : w ∈ σ
        · exact (Finset.single_le_sum (fun i _ => ht.1 i) hw).trans_eq ht.2.2
        · rw [ht.2.1 w hw]
          exact zero_le_one
    have hmem (t : C) : (∀ w, 0 ≤ t.val w) ∧ ∃ σ ∈ K, (∀ w, t.val w ≠ 0 → w ∈ σ) ∧
        σ.sum t.val = 1 :=
      ⟨t.property.1, σ, hσ.1, fun w h => by_contra fun h' => h (t.property.2.1 w h'),
        t.property.2.2⟩
    let i : C → R := fun t => ⟨t.val, hmem t⟩
    have hi : @Continuous C R _ (whiteheadTopology V K) i := by
      refine continuous_generateFrom_iff.mpr fun U hU => ?_
      have h1 := hU σ hσ.1
      refine h1.preimage (f := fun t : C => ⟨i t, fun w h => by_contra fun h' =>
        h (t.property.2.1 w h')⟩) ?_
      exact (continuous_subtypeVal.subtype_mk _).subtype_mk _
    have hgi : Continuous (g ∘ i) := @Continuous.comp _ _ _ _ (whiteheadTopology V K) _ _ _ hg hi
    have : CompactSpace C := isCompact_iff_compactSpace.mp hC
    convert isCompact_range hgi with p
    constructor
    · intro hp
      obtain ⟨h0, τ, hτ, h1, h2⟩ := (f p).property
      have h3 : σ.sum (f p).val = 1 :=
        (Finset.sum_subset (Finset.subset_union_left (s₁ := σ) (s₂ := τ)) fun w _ h =>
          hz hp h).trans ((Finset.sum_subset (Finset.subset_union_right (s₁ := σ) (s₂ := τ))
            fun w _ h => hz h1 h).symm.trans h2)
      exact ⟨⟨(f p).val, h0, fun w hw => by_contra fun h => hw (hp w h), h3⟩, hgf p⟩
    · rintro ⟨t, rfl⟩ w hw
      change (f (g (i t))).val w ≠ 0 at hw
      rw [hfg] at hw
      exact by_contra fun h => hw (t.property.2.1 w h)
  · obtain ⟨h0, σ, hσ, h1, h2⟩ := (f p).property
    exact mem_biUnion (show σ ∈ {σ ∈ K | v ∈ σ} from ⟨hσ, h1 v hv.ne'⟩) h1
  · obtain ⟨σ, hσ, hp⟩ := mem_iUnion₂.mp hp
    obtain ⟨τ, hτ, hq⟩ := mem_iUnion₂.mp hq
    have h1 : f p = f q := by
      refine Subtype.ext (funext fun w => ?_)
      by_cases hw : w ∈ F v
      · exact h w hw
      · rw [hz hp fun h => hw (hF hσ.1 hσ.2 h), hz hq fun h => hw (hF hτ.1 hτ.2 h)]
    rw [← hgf p, h1, hgf]

/-- Fine covers with multiplicities that are bounded in advance. -/
theorem exists_cover {P : Type} [TopologicalSpace P] (hP : IsLocallyFinitePolyhedron P) :
    ∃ (V : Type) (b : V → ℕ), ∀ 𝒜 : V → Set (Set P), (∀ v, ∀ A ∈ 𝒜 v, IsOpen A) →
      (∀ v p, ∃ A ∈ 𝒜 v, p ∈ A) → ∃ (J : Type) (l : J → V) (W : J → Set P),
        (∀ j, IsOpen (W j)) ∧ (∀ p, ∃ j, p ∈ W j) ∧ LocallyFinite W ∧
        (∀ j, (W j).Nonempty → ∃ A ∈ 𝒜 (l j), W j ⊆ A) ∧
        ∀ (σ : Finset J) (p : P), (∀ j ∈ σ, p ∈ W j) → ∀ j ∈ σ, σ.card ≤ b (l j) := by
  classical
  obtain ⟨V, c, F, T, hc, hc0, hc1, hmax, hF, hT, hcT, hinj⟩ := exists_coordinates hP
  refine ⟨V, fun u => ∑ v ∈ F u, 2 ^ (F v).card, fun 𝒜 h𝒜 h𝒜' => ?_⟩
  let x (v : V) (p : P) : F v → ℝ := fun w => c w p
  have hx (v : V) : Continuous (x v) := continuous_pi fun w => hc w
  let A (v : V) : Set P := {p | ∀ w, c w p ≤ c v p}
  have hpos {v : V} {p : P} (hp : p ∈ A v) : 0 < c v p := by
    obtain ⟨w, hw, -⟩ := hmax p
    exact hw.trans_le (hp w)
  have hA (v : V) : IsCompact (A v) := by
    refine (hT v).of_isClosed_subset ?_ fun p hp => hcT v p (hpos hp)
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun w => isClosed_le (hc w) (hc v)
  have hδ (v : V) : ∃ δ > 0, ∀ p ∈ A v, ∃ B ∈ 𝒜 v, ∀ q ∈ T v, dist (x v q) (x v p) < δ →
      q ∈ B := by
    have := isCompact_iff_compactSpace.mp (hT v)
    have hemb : IsClosedEmbedding fun p : T v => x v p :=
      ((hx v).comp continuous_subtypeVal).isClosedEmbedding fun p q h =>
        Subtype.ext (hinj v p p.property q q.property fun w hw => congrFun h ⟨w, hw⟩)
    have h1 (B : 𝒜 v) : ∃ O : Set (F v → ℝ), IsOpen O ∧ ∀ p ∈ T v, x v p ∈ O ↔ p ∈ B.val := by
      obtain ⟨O, hO, hO'⟩ := hemb.isInducing.isOpen_iff.mp
        ((h𝒜 v B B.property).preimage continuous_subtypeVal)
      exact ⟨O, hO, fun p hp => Set.ext_iff.mp hO' ⟨p, hp⟩⟩
    choose O hO hO' using h1
    obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric ((hA v).image (hx v)) hO (by
      rintro _ ⟨p, hp, rfl⟩
      obtain ⟨B, hB, hpB⟩ := h𝒜' v p
      exact mem_iUnion.mpr ⟨⟨B, hB⟩, (hO' ⟨B, hB⟩ p (hcT v p (hpos hp))).mpr hpB⟩)
    refine ⟨δ, hδ, fun p hp => ?_⟩
    obtain ⟨B, hB⟩ := h2 _ (mem_image_of_mem _ hp)
    exact ⟨B, B.property, fun q hq hqp => (hO' B q hq).mp (hB hqp)⟩
  choose δ hδ hδ' using hδ
  let η (v : V) : ℝ := δ v / 2
  have hη (v : V) : 0 < η v := half_pos (hδ v)
  let Q (j : Σ v, F v → ℤ) : Set P :=
    {p | 0 < c j.1 p ∧ ∀ w : F j.1, |c w p - η j.1 * j.2 w| < η j.1}
  let W (j : Σ v, F v → ℤ) : Set P := if (Q j ∩ A j.1).Nonempty then Q j else ∅
  have hW {j : Σ v, F v → ℤ} {p : P} (h : p ∈ W j) : p ∈ Q j ∧ (Q j ∩ A j.1).Nonempty := by
    by_cases h' : (Q j ∩ A j.1).Nonempty
    · exact ⟨by simpa only [W, ite_eq_left h'] using h, h'⟩
    · simp only [W, ite_eq_right h', mem_empty_iff_false] at h
  have hround (v : V) (r : ℝ) (z : ℤ) (h : |r - η v * z| < η v) :
      z ∈ ({⌊r / η v⌋, ⌊r / η v⌋ + 1} : Finset ℤ) := by
    have h1 : |r / η v - z| < 1 := by
      rw [show r / η v - z = (r - η v * z) / η v by field_simp [(hη v).ne'], abs_div,
        abs_of_pos (hη v), div_lt_one (hη v)]
      exact h
    rw [abs_lt] at h1
    have h2 : ⌊r / η v⌋ ≤ z := Int.floor_le_iff.mpr (by linarith)
    have h3 : z ≤ ⌊r / η v⌋ + 1 := by
      have := Int.lt_floor_add_one (r / η v)
      have h4 : (z : ℝ) < ⌊r / η v⌋ + 1 + 1 := by linarith
      exact Int.lt_add_one_iff.mp (by exact_mod_cast h4)
    simp only [Finset.mem_insert, Finset.mem_singleton]
    lia
  refine ⟨Σ v, F v → ℤ, Sigma.fst, W, fun j => ?_, fun p => ?_, fun p => ?_, fun j hj => ?_,
    fun σ p hσ j hj => ?_⟩
  · by_cases h : (Q j ∩ A j.1).Nonempty
    · have h1 : W j = Q j := ite_eq_left h
      have h2 : Q j = {p | 0 < c j.1 p} ∩ ⋂ w : F j.1, {p | |c w p - η j.1 * j.2 w| < η j.1} := by
        ext p
        simp [Q]
      rw [h1, h2]
      refine (isOpen_lt continuous_const (hc _)).inter (isOpen_iInter_of_finite fun w => ?_)
      exact isOpen_lt ((hc w).sub continuous_const).abs continuous_const
    · simp only [W, ite_eq_right h, isOpen_empty]
  · obtain ⟨v, hv, hv'⟩ := hmax p
    have h1 : p ∈ Q ⟨v, fun w => ⌊c w p / η v⌋⟩ := by
      refine ⟨hv, fun w => ?_⟩
      have h2 := Int.floor_le (c w p / η v)
      have h3 := Int.lt_floor_add_one (c w p / η v)
      rw [le_div_iff₀ (hη v)] at h2
      rw [div_lt_iff₀ (hη v)] at h3
      rw [abs_lt]
      constructor <;> nlinarith [hη v]
    have h2 : (Q ⟨v, fun w => ⌊c w p / η v⌋⟩ ∩ A v).Nonempty := ⟨p, h1, hv'⟩
    exact ⟨⟨v, fun w => ⌊c w p / η v⌋⟩, by simpa only [W, ite_eq_left h2] using h1⟩
  · obtain ⟨u, hu, -⟩ := hmax p
    refine ⟨{q | 0 < c u q}, (isOpen_lt continuous_const (hc u)).mem_nhds hu, ?_⟩
    have h1 (v : V) : {z : F v → ℤ | (Q ⟨v, z⟩).Nonempty}.Finite := by
      refine (Set.Finite.pi' fun _ : F v => finite_Icc (-1 : ℤ) (⌈1 / η v⌉ + 1)).subset ?_
      rintro z ⟨q, -, hq⟩ w
      have h2 := abs_lt.mp (hq w)
      have h3 := hc0 w q
      have h4 := hc1 w q
      dsimp only at h2
      constructor
      · have : (-1 : ℝ) < z w := by
          by_contra! h
          nlinarith [hη v]
        exact_mod_cast this.le
      · have h5 : (z w : ℝ) < 1 / η v + 1 := by
          rw [← sub_lt_iff_lt_add, lt_div_iff₀ (hη v)]
          linarith
        have h6 := Int.le_ceil (1 / η v)
        have h7 : (z w : ℝ) < (⌈1 / η v⌉ + 1 : ℤ) := by push_cast; linarith
        exact (Int.cast_lt.mp h7).le
    refine ((F u).finite_toSet.biUnion fun v _ => (h1 v).image (Sigma.mk v)).subset ?_
    rintro ⟨v, z⟩ ⟨q, hq, hqu⟩
    obtain ⟨hq, -⟩ := hW hq
    exact mem_biUnion (hF q u v hqu hq.1) ⟨z, ⟨q, hq⟩, rfl⟩
  · obtain ⟨q, hq⟩ := hj
    obtain ⟨-, p, hp, hpA⟩ := hW hq
    obtain ⟨B, hB, hB'⟩ := hδ' j.1 p hpA
    refine ⟨B, hB, fun q hq => hB' q ?_ ?_⟩
    · exact hcT _ _ (hW hq).1.1
    · refine (dist_pi_lt_iff (hδ _)).mpr fun w => ?_
      have h1 := abs_lt.mp ((hW hq).1.2 w)
      have h2 := abs_lt.mp (hp.2 w)
      rw [Real.dist_eq, abs_lt]
      simp only [x, η] at h1 h2 ⊢
      constructor <;> linarith
  · have h1 : σ ⊆ (F j.1).sigma fun v => Fintype.piFinset fun w : F v =>
        ({⌊c w p / η v⌋, ⌊c w p / η v⌋ + 1} : Finset ℤ) := by
      intro i hi
      have h2 := (hW (hσ i hi)).1
      refine Finset.mem_sigma.mpr ⟨hF p j.1 i.1 (hW (hσ j hj)).1.1 h2.1, ?_⟩
      exact Fintype.mem_piFinset.mpr fun w => hround _ _ _ (h2.2 w)
    refine (Finset.card_le_card h1).trans ?_
    rw [Finset.card_sigma]
    refine Finset.sum_le_sum fun v _ => ?_
    rw [Fintype.card_piFinset]
    refine (Finset.prod_le_pow_card _ _ 2 fun w _ => Finset.card_le_two).trans ?_
    simp

end TopologyByExample.OpenProblems.Resolved.PolyhedronCovers
