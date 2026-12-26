/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.PlankLower
import TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import TopologyByExample.OpenProblems.Resolved.PolyhedronInd
import TopologyByExample.OpenProblems.Resolved.Triangle

/-!
# Inductive dimension modulo the boundary of a triangle and modulo its realization

Let `K` be the complex of the proper faces of a triangle. There is a compact Hausdorff space whose
large inductive dimension modulo `K` is at most one, while its large inductive dimension modulo the
realization of `K`, a circle, is greater than one. The same holds for the transfinite dimensions.

That these dimensions may differ is a result of J. Krzempek, *On dimensions modulo a compact metric
ANR and modulo a simplicial complex*, Topology Appl. 159 (2012); the space used here is a variant of
the space in that paper.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Triangle

open QagtPartQ1 Attach Polyhedron CircleExtensor

/-- The complex of the proper faces of a triangle. -/
def tri : Set (Finset (Fin 3)) := {s | s ≠ Finset.univ}

theorem isSimplicialComplex_tri : IsSimplicialComplex 3 tri :=
  ⟨by norm_num, fun i ↦ by
    change ({i} : Finset (Fin 3)) ≠ _
    revert i
    decide, fun s hs t hts ht ↦ hs (Finset.univ_subset_iff.1 (ht ▸ hts))⟩

theorem isAbsExtensor_tri {X : Type} [TopologicalSpace X] [NormalSpace X]
    (hX : TopologyByExample.CoveringDimLe X 1) : IsAbsExtensor X (GeomRealization tri) := by
  refine isAbsExtensor_of_joined isSimplicialComplex_tri (fun v w ↦ ?_) hX
  obtain ⟨γ, -⟩ := exists_segment isSimplicialComplex_tri (v := v) (w := w) (by
    change ({v, w} : Finset (Fin 3)) ≠ _
    revert v w
    decide)
  exact ⟨γ⟩

/-! ### The realization and the polygonal circle -/

/-- The least of the three coordinates. -/
noncomputable def least (p : ℝ × ℝ) : ℝ := min p.1 (min p.2 (-p.1 - p.2))

theorem least_neg {p : ℝ × ℝ} (hp : p ≠ 0) : least p < 0 := by
  by_contra! h
  have h1 : 0 ≤ p.1 := h.trans (min_le_left _ _)
  have h2 : 0 ≤ p.2 := h.trans ((min_le_right _ _).trans (min_le_left _ _))
  have h3 : 0 ≤ -p.1 - p.2 := h.trans ((min_le_right _ _).trans (min_le_right _ _))
  exact hp (Prod.ext (by change p.1 = 0; linarith) (by change p.2 = 0; linarith))

theorem sq_ne_zero (p : Sq) : p.val ≠ 0 := by
  intro h
  have hp : |p.val.1| + |p.val.2| = 1 := p.property
  simp [h] at hp

/-- The map of the polygonal circle to the boundary of the triangle. -/
noncomputable def toTri (p : Sq) : GeomRealization tri := by
  refine ⟨![(p.val.1 - least p.val) / (-3 * least p.val), (p.val.2 - least p.val) /
    (-3 * least p.val), (-p.val.1 - p.val.2 - least p.val) / (-3 * least p.val)], ?_⟩
  have hm := least_neg (sq_ne_zero p)
  have hm' : 0 < -3 * least p.val := by linarith
  have h1 : least p.val ≤ p.val.1 := min_le_left _ _
  have h2 : least p.val ≤ p.val.2 := (min_le_right _ _).trans (min_le_left _ _)
  have h3 : least p.val ≤ -p.val.1 - p.val.2 := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨fun i ↦ ?_, ?_, Finset.univ.filter fun i ↦ (![(p.val.1 - least p.val) /
    (-3 * least p.val), (p.val.2 - least p.val) / (-3 * least p.val),
    (-p.val.1 - p.val.2 - least p.val) / (-3 * least p.val)] : Fin 3 → ℝ) i ≠ 0, ?_, by simp⟩
  · fin_cases i
    exacts [div_nonneg (by linarith) hm'.le, div_nonneg (by linarith) hm'.le,
      div_nonneg (by linarith) hm'.le]
  · rw [Fin.sum_univ_three]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    rw [← add_div, ← add_div, div_eq_one_iff_eq hm'.ne']
    ring
  · intro h
    have h' := fun i ↦ (Finset.filter_eq_self.1 h) i (Finset.mem_univ i)
    have e0 := h' 0
    have e1 := h' 1
    have e2 := h' 2
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, ne_eq,
      div_eq_zero_iff, hm'.ne', or_false, sub_eq_zero] at e0 e1 e2
    rcases min_choice p.val.1 (min p.val.2 (-p.val.1 - p.val.2)) with h | h
    · exact e0 h.symm
    · rcases min_choice p.val.2 (-p.val.1 - p.val.2) with h' | h'
      · exact e1 (h.trans h').symm
      · exact e2 (h.trans h').symm

theorem continuous_toTri : Continuous toTri := by
  have h0 : Continuous fun p : Sq ↦ least p.val := by unfold least; fun_prop
  have h1 : ∀ p : Sq, -3 * least p.val ≠ 0 := fun p ↦ by
    have := least_neg (sq_ne_zero p)
    linarith
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  fin_cases i
  · exact Continuous.div (by fun_prop) (by fun_prop) h1
  · exact Continuous.div (by fun_prop) (by fun_prop) h1
  · exact Continuous.div (by fun_prop) (by fun_prop) h1

theorem center_ne (x : GeomRealization tri) : (x.val 0 - 1 / 3, x.val 1 - 1 / 3) ≠ (0 : ℝ × ℝ) := by
  intro h
  have h0 : x.val 0 - 1 / 3 = 0 := congrArg Prod.fst h
  have h1 : x.val 1 - 1 / 3 = 0 := congrArg Prod.snd h
  obtain ⟨-, hs, s, hsK, hx⟩ := x.property
  rw [Fin.sum_univ_three] at hs
  refine hsK (Finset.eq_univ_iff_forall.2 fun i ↦ hx i ?_)
  fin_cases i
  · change x.val 0 ≠ 0
    intro h; linarith
  · change x.val 1 ≠ 0
    intro h; linarith
  · change x.val 2 ≠ 0
    intro h; linarith

/-- The retraction to the polygonal circle. -/
noncomputable def toSq (x : GeomRealization tri) : Sq := radial _ (center_ne x)

theorem continuous_toSq : Continuous toSq := by
  refine continuous_radial (f := fun x : GeomRealization tri ↦ (x.val 0 - 1 / 3, x.val 1 - 1 / 3))
    ?_ center_ne
  have h : ∀ i, Continuous fun x : GeomRealization tri ↦ x.val i := fun i ↦
    (continuous_apply i).comp continuous_subtypeVal
  exact ((h 0).sub continuous_const).prodMk ((h 1).sub continuous_const)

theorem toSq_toTri (p : Sq) : toSq (toTri p) = p := by
  have hm := least_neg (sq_ne_zero p)
  have hm3 : -3 * least p.val ≠ 0 := by linarith
  have hc : 0 < (-3 * least p.val)⁻¹ := inv_pos.2 (by linarith)
  have hp : |p.val.1| + |p.val.2| = 1 := p.property
  have h : ((toTri p).val 0 - 1 / 3, (toTri p).val 1 - 1 / 3) =
      ((-3 * least p.val)⁻¹ * p.val.1, (-3 * least p.val)⁻¹ * p.val.2) := by
    refine Prod.ext ?_ ?_
    · change (p.val.1 - least p.val) / (-3 * least p.val) - 1 / 3 = _ * p.val.1
      rw [inv_mul_eq_div, div_sub_div _ _ hm3 three_ne_zero, div_eq_div_iff (by simpa using hm.ne)
        hm3]
      ring
    · change (p.val.2 - least p.val) / (-3 * least p.val) - 1 / 3 = _ * p.val.2
      rw [inv_mul_eq_div, div_sub_div _ _ hm3 three_ne_zero, div_eq_div_iff (by simpa using hm.ne)
        hm3]
      ring
  have key : ∀ (q : ℝ × ℝ) (hq : q ≠ 0) (c : ℝ), 0 < c → q = (c * p.val.1, c * p.val.2) →
      radial q hq = p := by
    rintro _ hq c hc rfl
    have hs : |c * p.val.1| + |c * p.val.2| = c := by
      rw [abs_mul, abs_mul, abs_of_pos hc, ← mul_add, hp, mul_one]
    refine Subtype.ext (Prod.ext ?_ ?_)
    · change c * p.val.1 / (|c * p.val.1| + |c * p.val.2|) = p.val.1
      rw [hs, mul_div_cancel_left₀ _ hc.ne']
    · change c * p.val.2 / (|c * p.val.1| + |c * p.val.2|) = p.val.2
      rw [hs, mul_div_cancel_left₀ _ hc.ne']
  exact key _ _ _ hc h

theorem isAbsExtensor_sq_of_tri {X : Type} [TopologicalSpace X]
    (h : IsAbsExtensor X (GeomRealization tri)) : IsAbsExtensor X Sq := by
  intro F hF f hf
  obtain ⟨g, hg, hgf⟩ := h F hF (toTri ∘ f) (continuous_toTri.comp hf)
  exact ⟨toSq ∘ g, continuous_toSq.comp hg, fun x ↦ by simp [hgf, toSq_toTri]⟩

/-! ### Lower bound -/

instance : CompactSpace Sq := by
  refine isCompact_iff_compactSpace.1 (Metric.isCompact_of_isClosed_isBounded ?_ ?_)
  · exact isClosed_eq (by fun_prop) continuous_const
  · refine (Metric.isBounded_closedBall (x := (0 : ℝ × ℝ)) (r := 1)).subset fun p hp ↦ ?_
    have hp' : |p.1| + |p.2| = 1 := hp
    rw [mem_closedBall_zero_iff, Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
    exact max_le (by linarith [abs_nonneg p.2]) (by linarith [abs_nonneg p.1])

/-- The space of the example. -/
abbrev Z : Type := Plank Attach.Sqr Attach.Sqr

theorem lower_bound (h : ∀ F : Set Z, IsClosed F →
    ∀ f : ↥(univ ∩ F) → GeomRealization tri, Continuous f → ∃ U : Set Z, IsOpen U ∧ univ ∩ F ⊆ U ∧
      (∃ g : ↥(univ ∩ U) → GeomRealization tri, Continuous g ∧
        ∀ (x : Z) (hx : x ∈ univ ∩ F) (hu : x ∈ univ ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧
      IsAbsExtensor ↥(univ \ U) (GeomRealization tri)) : False := by
  have h0 := not_isAbsExtensor_sq_prod
  change ¬ ∀ F : Set (unitInterval × unitInterval), _ at h0
  push Not at h0
  obtain ⟨F, hF, f, hf, hfe⟩ := h0
  have hp : ∀ x : ↥(univ ∩ base (plankMap Attach.Sqr Attach.Sqr) '' F), proj _ x.val ∈ F := by
    rintro ⟨_, -, y, hy, rfl⟩
    exact hy
  obtain ⟨U, hU, hFU, ⟨g, hg, hgf⟩, hd⟩ := h _ (isClosedEmbedding_base.isClosedMap F hF)
    (fun x ↦ toTri (f ⟨_, hp x⟩)) (continuous_toTri.comp (hf.comp
      (((continuous_proj _).comp continuous_subtypeVal).subtype_mk _)))
  have hFU' : ∀ x ∈ F, base _ x ∈ U := fun x hx ↦ hFU ⟨mem_univ _, x, hx, rfl⟩
  refine not_isAbsExtensor_compl hF hf (by
    rintro ⟨g, hg, hgf⟩
    obtain ⟨x, hx⟩ := hfe g hg
    exact hx (hgf x)) hU hFU' (g := fun x ↦ toSq (g ⟨x.val, mem_univ _, x.property⟩))
    (continuous_toSq.comp (hg.comp (continuous_subtypeVal.subtype_mk _))) (fun x ↦ ?_)
    (compl_eq_univ_sdiff U ▸ isAbsExtensor_sq_of_tri hd)
  exact (congrArg toSq (hgf _ ⟨mem_univ _, x.val, x.property, rfl⟩ _)).trans (toSq_toTri _)

theorem isAbsExtensor_of_step {X L : Type} [TopologicalSpace X] [TopologicalSpace L] {S : Set X}
    (hS : IsClosed S) (h : ∀ F : Set X, IsClosed F → ∀ f : ↥(S ∩ F) → L, Continuous f →
      ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧ (∃ g : ↥(S ∩ U) → L, Continuous g ∧
        ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧ S \ U = ∅) :
    IsAbsExtensor S L := by
  intro F hF f hf
  have hx : ∀ x : ↥(S ∩ (↑) '' F), (⟨x.val, x.property.1⟩ : S) ∈ F := by
    rintro ⟨_, -, y, hy, rfl⟩
    exact hy
  obtain ⟨U, -, -, ⟨g, hg, hgf⟩, hd⟩ := h _ (hS.isClosedEmbedding_subtypeVal.isClosedMap F hF)
    (fun x ↦ f ⟨_, hx x⟩) (hf.comp ((continuous_subtypeVal.subtype_mk _).subtype_mk _))
  have hSU : S ⊆ U := sdiff_eq_empty.1 hd
  exact ⟨fun x ↦ g ⟨x.val, x.property, hSU x.property⟩,
    hg.comp (continuous_subtypeVal.subtype_mk _),
    fun x ↦ hgf _ ⟨x.val.property, x.val, x.property, rfl⟩ _⟩

theorem isAbsExtensor_of_empty {X L : Type} [TopologicalSpace X] [TopologicalSpace L] {S : Set X}
    (hS : S = ∅) : IsAbsExtensor S L := by
  subst hS
  exact fun F _ f _ ↦ ⟨fun x ↦ x.property.elim, continuous_of_const fun x ↦ x.property.elim,
    fun x ↦ x.val.property.elim⟩

theorem not_lIndLe : ¬ LIndLe 1 (GeomRealization tri) Z := by
  rintro ⟨R, hR, h0, h⟩
  refine lower_bound fun F hF f hf ↦ ?_
  obtain ⟨U, hU, hFU, hg, hd⟩ := h 1 univ hR F hF f hf
  refine ⟨U, hU, hFU, hg, isAbsExtensor_of_step (isClosed_univ.sdiff hU) fun F hF f hf ↦ ?_⟩
  obtain ⟨U', hU', hFU', hg', hd'⟩ := h 0 _ hd F hF f hf
  exact ⟨U', hU', hFU', hg', h0 _ hd'⟩

theorem not_trLIndLe : ¬ TrLIndLe 1 (GeomRealization tri) Z := by
  rintro ⟨R, hR, h0, h⟩
  refine lower_bound fun F hF f hf ↦ ?_
  obtain ⟨U, hU, hFU, hg, γ, hγ, hd⟩ := h _ univ (zero_lt_one.trans_le le_self_add) hR F hF f hf
  refine ⟨U, hU, hFU, hg, ?_⟩
  rcases eq_or_ne γ 0 with rfl | hγ0
  · exact isAbsExtensor_of_empty (h0 _ hd)
  have hγ1 : γ ≤ 1 := by
    rw [one_add_one_eq_two, ← one_add_one_eq_two, ← Order.succ_eq_add_one] at hγ
    exact Order.lt_succ_iff.1 hγ
  refine isAbsExtensor_of_step (isClosed_univ.sdiff hU) fun F hF f hf ↦ ?_
  obtain ⟨U', hU', hFU', hg', δ, hδ, hd'⟩ := h γ _ (pos_iff_ne_zero.2 hγ0) hd F hF f hf
  obtain rfl : δ = 0 := Order.lt_one_iff.1 (hδ.trans_le hγ1)
  exact ⟨U', hU', hFU', hg', h0 _ hd'⟩

/-! ### Upper bound -/

theorem system_iff {X : Type} {S : Set X} {F : Fin 3 → Set X} :
    (∀ s ∉ tri, ⋂ i ∈ s, S ∩ F i = ∅) ↔ ∀ x ∈ S, ∃ i, x ∉ F i := by
  constructor
  · intro h x hx
    by_contra! hcon
    exact (h Finset.univ (fun h ↦ h rfl)).subset (mem_iInter₂.2 fun i _ ↦ ⟨hx, hcon i⟩)
  · intro h s hs
    obtain rfl : s = Finset.univ := not_not.1 hs
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hx' := fun i ↦ mem_iInter₂.1 hx i (Finset.mem_univ i)
    obtain ⟨i, hi⟩ := h x (hx' 0).1
    exact hi (hx' i).2

theorem kIndLe : KIndLe 1 tri Z := by
  have := compactSpace (continuous_plankMap Attach.Sqr Attach.Sqr)
  refine ⟨fun k S ↦ (k = 0 ∧ S = ∅) ∨ (k = 1 ∧ IsClosed S ∧ TopologyByExample.CoveringDimLe S 1) ∨
    (k = 2 ∧ S = univ), Or.inr (Or.inr ⟨rfl, rfl⟩), ?_, ?_⟩
  · rintro S (h | h | h)
    · exact h.2
    · exact absurd h.1 (by norm_num)
    · exact absurd h.1 (by norm_num)
  rintro k S (⟨h, -⟩ | ⟨h, hS, hd⟩ | ⟨h, rfl⟩) F hF hFK
  · exact absurd h (by omega)
  · obtain rfl : k = 0 := by omega
    have := hS.isClosedEmbedding_subtypeVal.normalSpace
    rw [system_iff] at hFK
    obtain ⟨U, hU, hUK, hUc⟩ := exists_open_system isSimplicialComplex_tri (isAbsExtensor_tri hd)
      (F := fun i ↦ ((↑) : S → Z) ⁻¹' F i) (fun i ↦ (hF i).preimage continuous_subtypeVal) (by
        have := (system_iff (S := (univ : Set S)) (F := fun i ↦ ((↑) : S → Z) ⁻¹' F i)).2
          fun x _ ↦ hFK x x.property
        simpa only [univ_inter] using this)
    choose O hO hOU using fun i ↦ isOpen_induced_iff.1 (hU i).1
    have hOU' : ∀ i (x : S), x.val ∈ O i ↔ x ∈ U i := fun i x ↦ Set.ext_iff.1 (hOU i) x
    refine ⟨O, fun i ↦ ⟨hO i, fun x hx ↦ (hOU' i ⟨x, hx.1⟩).2 ((hU i).2 hx.2)⟩,
      system_iff.2 fun x hx ↦ ?_, Or.inl ⟨rfl, ?_⟩⟩
    · have h1 := (system_iff (S := (univ : Set S)) (F := U)).1
        (by simpa only [univ_inter] using hUK) ⟨x, hx⟩ (mem_univ _)
      obtain ⟨i, hi⟩ := h1
      exact ⟨i, fun h ↦ hi ((hOU' i ⟨x, hx⟩).1 h)⟩
    · refine sdiff_eq_empty.2 fun x hx ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hUc ▸ mem_univ (⟨x, hx⟩ : S))
      exact mem_iUnion.2 ⟨i, (hOU' i ⟨x, hx⟩).2 hi⟩
  · obtain rfl : k = 1 := by omega
    rw [system_iff] at hFK
    obtain ⟨U, hU, hFU, hUs, hd⟩ := exists_swelling hF fun x ↦ hFK x (mem_univ x)
    refine ⟨U, fun i ↦ ⟨hU i, inter_subset_right.trans (hFU i)⟩, system_iff.2 fun x _ ↦ hUs x,
      Or.inr (Or.inl ⟨rfl, isClosed_univ.sdiff (isOpen_iUnion hU), ?_⟩)⟩
    rw [← compl_eq_univ_sdiff]
    exact hd

/-- Finite bounds give transfinite bounds. -/
theorem trKIndLe_of_kIndLe {X : Type} [TopologicalSpace X] {m n : ℕ} {K : Set (Finset (Fin m))}
    (h : KIndLe n K X) : TrKIndLe n K X := by
  obtain ⟨R, hR, h0, h⟩ := h
  refine ⟨fun β S ↦ ∃ k : ℕ, β = k ∧ R k S, ⟨n + 1, by push_cast; rw [Nat.cast_add_one_comm], hR⟩,
    ?_, ?_⟩
  · rintro S ⟨k, hk, hS⟩
    obtain rfl : k = 0 := by exact_mod_cast hk.symm
    exact h0 S hS
  · rintro _ S hβ ⟨k, rfl, hS⟩ F hF hFK
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by
      have : 0 < k := by exact_mod_cast hβ
      omega⟩
    obtain ⟨U, h1, h2, h3⟩ := h j S hS F hF hFK
    exact ⟨U, h1, h2, j, by exact_mod_cast Nat.lt_succ_self j, j, rfl, h3⟩

/-! ### The questions -/

/-- The large inductive dimension modulo a complex differs from the dimension modulo its
realization. -/
theorem op4494 : ¬ FedorchukTriangulationIndEqualsPolyhedronInd := by
  have := compactSpace (continuous_plankMap Attach.Sqr Attach.Sqr)
  exact fun h ↦ not_lIndLe ((h 3 1 tri Z isSimplicialComplex_tri inferInstance inferInstance).1
    kIndLe)

/-- The transfinite large inductive dimension modulo a complex differs from the dimension modulo its
realization. -/
theorem op4710 : ¬ FedorchukTriangulationTrIndEqualsPolyhedronTrInd := by
  have := compactSpace (continuous_plankMap Attach.Sqr Attach.Sqr)
  intro h
  have h1 := trKIndLe_of_kIndLe kIndLe
  rw [Nat.cast_one] at h1
  exact not_trLIndLe ((h 3 tri Z 1 isSimplicialComplex_tri inferInstance inferInstance).1 h1)

end TopologyByExample.OpenProblems.Resolved.Triangle
