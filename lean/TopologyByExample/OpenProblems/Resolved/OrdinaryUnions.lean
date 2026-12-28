/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.SuspensionWeak
import all TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# Unions of ordinary polyhedra

A compact polyhedron `L` is ordinary if a normal space is weakly infinite-dimensional modulo `L`
only when it is weakly infinite-dimensional. A disconnected polyhedron is ordinary, since a
point is separated from another point by a continuous function to the two-point space. An arc is not
ordinary: it is an absolute extensor for normal spaces, so every normal space is weakly
infinite-dimensional modulo the arc, but the Hilbert cube is not weakly infinite-dimensional.

Let `L` be an arc with the vertices `0`, `1`, `2`. It is the union of the edge `01` with the point
`2`, and of the edge `12` with the point `0`. These two sets and their intersection are
disconnected, so they are ordinary, but `L` is not ordinary. The disjoint union of an arc and a
point is ordinary. It is the union of the arc and of the set of three vertices, which is ordinary
and meets the arc in the set of two end points, which is ordinary. But the arc is not ordinary.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.OrdinaryPolyhedra

open QagtPartQ1

variable {L X : Type} [TopologicalSpace L] [TopologicalSpace X]

/-! ### Two criteria -/

/-- A disconnected compact polyhedron is ordinary. -/
theorem isOrdinaryANR_of_split (hL : IsCompactPolyhedron L) {σ : L → ℝ} (hσ : Continuous σ)
    (hσ1 : ∀ x, σ x = 0 ∨ σ x = 1) {a b : L} (ha : σ a = 0) (hb : σ b = 1) :
    IsOrdinaryANR L := by
  classical
  intro X _
  have hA := isANRCompact_of_isCompactPolyhedron hL
  have := hA.1
  refine ⟨fun hX ↦ ?_, isLWid_of_isSmirnovWid hA⟩
  obtain ⟨hN, hT, hX⟩ := isLWid_iff.1 hX
  refine ⟨hN, hT, fun A B hAB ↦ ?_⟩
  let f (n : ℕ) (x : X) : L := if x ∈ A n then a else b
  have hfA : ∀ n, EqOn (f n) (fun _ ↦ a) (A n) := fun n x hx ↦ ite_eq_left hx
  have hfB : ∀ n, EqOn (f n) (fun _ ↦ b) (B n) := fun n x hx ↦
    ite_eq_right (Set.disjoint_right.1 (hAB n).2.2 hx)
  obtain ⟨k, idx, hi, U, g, hU, hUc⟩ := hX (fun n ↦ A n ∪ B n) f fun n ↦
    ⟨(hAB n).1.union (hAB n).2.1, (continuousOn_const.congr (hfA n)).union_of_isClosed
      (continuousOn_const.congr (hfB n)) (hAB n).1 (hAB n).2.1⟩
  have hs : ∀ j, ContinuousOn (fun x ↦ σ (g j x)) (U j) := fun j ↦
    hσ.comp_continuousOn (hU j).2.2.1
  refine ⟨k, idx, hi, fun j ↦ U j ∩ (fun x ↦ σ (g j x)) ⁻¹' Iio (1 / 2),
    fun j ↦ U j ∩ (fun x ↦ σ (g j x)) ⁻¹' Ioi (1 / 2), fun j ↦
      ⟨(hs j).isOpen_inter_preimage (hU j).1 isOpen_Iio,
        (hs j).isOpen_inter_preimage (hU j).1 isOpen_Ioi, ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩, ?_⟩
  · exact Set.disjoint_left.2 fun x hx hx' ↦ lt_asymm hx.2 hx'.2
  · refine ⟨(hU j).2.1 (Or.inl hx), ?_⟩
    have : g j x = a := ((hU j).2.2.2 (Or.inl hx)).trans (hfA _ hx)
    simp [this, ha]
  · refine ⟨(hU j).2.1 (Or.inr hx), ?_⟩
    have : g j x = b := ((hU j).2.2.2 (Or.inr hx)).trans (hfB _ hx)
    simp only [mem_preimage, this, hb, mem_Ioi]
    norm_num
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hUc ▸ mem_univ x)
    refine mem_iInter.1 hx j ?_
    rcases hσ1 (g j x) with h | h
    · exact Or.inl ⟨hj, by simp [h]⟩
    · refine Or.inr ⟨hj, ?_⟩
      simp only [mem_preimage, h, mem_Ioi]
      norm_num

theorem not_isSmirnovWid_cube : ¬ IsSmirnovWid (ℕ → unitInterval) := by
  classical
  intro hX
  refine TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
    ⟨fun A B hAB ↦ ?_⟩
  obtain ⟨k, idx, hi, U, V, hUV, he⟩ := hX.2.2 A B hAB
  have h : ∀ n, ∃ U' V' : Set (ℕ → unitInterval), IsOpen U' ∧ IsOpen V' ∧ Disjoint U' V' ∧
      A n ⊆ U' ∧ B n ⊆ V' ∧ ∀ j, idx j = n → U' = U j ∧ V' = V j := fun n ↦ by
    by_cases hn : ∃ j, idx j = n
    · obtain ⟨j, rfl⟩ := hn
      obtain ⟨h1, h2, h3, h4, h5⟩ := hUV j
      exact ⟨U j, V j, h1, h2, h3, h4, h5, fun i h ↦ by rw [hi h]; exact ⟨rfl, rfl⟩⟩
    · obtain ⟨U', V', h1, h2, h3, h4, h5⟩ :=
        normal_separation (hAB n).1 (hAB n).2.1 (hAB n).2.2
      exact ⟨U', V', h1, h2, h5, h3, h4, fun j hj ↦ (hn ⟨j, hj⟩).elim⟩
  choose U' V' h1 h2 h3 h4 h5 h6 using h
  refine ⟨fun n ↦ (U' n ∪ V' n)ᶜ, fun n ↦ ⟨((h1 n).union (h2 n)).isClosed_compl, U' n, V' n, h1 n,
    h2 n, h3 n, h4 n, h5 n, (compl_compl _).symm⟩, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have : x ∈ ⋂ j, (U j ∪ V j)ᶜ := mem_iInter.2 fun j ↦ by
    have := mem_iInter.1 hx (idx j)
    rwa [(h6 _ j rfl).1, (h6 _ j rfl).2] at this
  rw [he] at this
  exact this

/-- A retract of the real line is not ordinary. -/
theorem not_isOrdinaryANR_of_retract {i : L → ℝ} {r : ℝ → L} (hi : Continuous i)
    (hr : Continuous r) (h : ∀ x, r (i x) = x) : ¬ IsOrdinaryANR L := by
  intro hL
  have : Nonempty L := ⟨r 0⟩
  refine not_isSmirnovWid_cube ((hL _).1 (isLWid_iff.2
    ⟨inferInstance, inferInstance, fun F f hf ↦ ?_⟩))
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq (hf 0).1
    ⟨(F 0).domRestrict (i ∘ f 0), (hi.comp_continuousOn (hf 0).2).domRestrict⟩
  refine ⟨1, fun _ ↦ 0, injective_of_subsingleton _, fun _ ↦ univ, fun _ ↦ r ∘ g, fun _ ↦
    ⟨isOpen_univ, subset_univ _, (hr.comp g.continuous).continuousOn, fun x hx ↦ ?_⟩,
    iUnion_const _⟩
  have : g x = i (f 0 x) := DFunLike.congr_fun hg ⟨x, hx⟩
  exact (congrArg r this).trans (h _)

/-! ### Subcomplexes -/

section Subcomplex

variable {n : ℕ} {K K₁ K₂ : Set (Finset (Fin n))}

/-- The realization of a subcomplex as a subset. -/
def sub (K K₁ : Set (Finset (Fin n))) : Set (GeomRealization K) := {x | x.val ∈ GeomRealization K₁}

theorem mem_mono (h : K₁ ⊆ K) {x : Fin n → ℝ} (hx : x ∈ GeomRealization K₁) :
    x ∈ GeomRealization K := by
  obtain ⟨h0, h1, s, hs, hxs⟩ := hx
  exact ⟨h0, h1, s, h hs, hxs⟩

theorem isCompactPolyhedron_sub (hK₁ : IsSimplicialComplex n K₁) (h : K₁ ⊆ K) :
    IsCompactPolyhedron (sub K K₁) :=
  ⟨n, K₁, hK₁, ⟨{ toFun x := ⟨x.val.val, x.property⟩
                  invFun x := ⟨⟨x.val, mem_mono h x.property⟩, x.property⟩
                  left_inv _ := rfl
                  right_inv _ := rfl
                  continuous_toFun := by fun_prop
                  continuous_invFun := by fun_prop }⟩⟩

theorem isClosed_sub (hK₁ : IsSimplicialComplex n K₁) : IsClosed (sub K K₁) := by
  have := (isANRCompact_of_isCompactPolyhedron ⟨n, K₁, hK₁, ⟨.refl _⟩⟩).2.1
  exact (isCompact_iff_compactSpace.2 this).isClosed.preimage continuous_subtypeVal

theorem sub_inter (h₁ : IsSimplicialComplex n K₁) (h₂ : IsSimplicialComplex n K₂) :
    sub K K₁ ∩ sub K K₂ = sub K (K₁ ∩ K₂) := by
  ext x
  refine ⟨?_, fun h ↦ ⟨mem_mono inter_subset_left h, mem_mono inter_subset_right h⟩⟩
  rintro ⟨⟨h0, h1, s, hs, hxs⟩, -, -, t, ht, hxt⟩
  exact ⟨h0, h1, s ∩ t, ⟨h₁.2.2 s hs _ Finset.inter_subset_left,
    h₂.2.2 t ht _ Finset.inter_subset_right⟩, fun i hi ↦ Finset.mem_inter.2 ⟨hxs i hi, hxt i hi⟩⟩

end Subcomplex

/-! ### The arc and its parts -/

/-- The complex on three vertices without the given edges. -/
def cut (E : Set (Fin 3 × Fin 3)) : Set (Finset (Fin 3)) := {s | ∀ e ∈ E, ¬ (e.1 ∈ s ∧ e.2 ∈ s)}

theorem isSimplicialComplex_cut {E : Set (Fin 3 × Fin 3)} (hE : ∀ e ∈ E, e.1 ≠ e.2) :
    IsSimplicialComplex 3 (cut E) := by
  refine ⟨by norm_num, fun i e he h ↦ ?_, fun s hs t ht e he h ↦ hs e he ⟨ht h.1, ht h.2⟩⟩
  exact hE e he ((Finset.mem_singleton.1 h.1).trans (Finset.mem_singleton.1 h.2).symm)

theorem cut_mono {E E' : Set (Fin 3 × Fin 3)} (h : E ⊆ E') : cut E' ⊆ cut E :=
  fun _ hs e he ↦ hs e (h he)

theorem cut_inter (E E' : Set (Fin 3 × Fin 3)) : cut E ∩ cut E' = cut (E ∪ E') := by
  ext s
  exact ⟨fun h e he ↦ he.elim (h.1 e) (h.2 e), fun h ↦ ⟨fun e he ↦ h e (Or.inl he),
    fun e he ↦ h e (Or.inr he)⟩⟩

theorem mem_cut {E : Set (Fin 3 × Fin 3)} {x : Fin 3 → ℝ} : x ∈ GeomRealization (cut E) ↔
    (∀ i, 0 ≤ x i) ∧ x 0 + x 1 + x 2 = 1 ∧ ∀ e ∈ E, x e.1 = 0 ∨ x e.2 = 0 := by
  classical
  constructor
  · rintro ⟨h0, h1, s, hs, hxs⟩
    refine ⟨h0, by rw [← h1, Fin.sum_univ_three], fun e he ↦ ?_⟩
    by_contra! h
    exact hs e he ⟨hxs _ h.1, hxs _ h.2⟩
  · rintro ⟨h0, h1, h⟩
    refine ⟨h0, by rw [← h1, Fin.sum_univ_three], Finset.univ.filter fun i ↦ x i ≠ 0, ?_,
      fun i hi ↦ by simpa using hi⟩
    intro e he h'
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at h'
    exact (h e he).elim h'.1 h'.2

theorem continuous_coord {m : ℕ} {K : Set (Finset (Fin m))} (i : Fin m) :
    Continuous fun x : GeomRealization K ↦ x.val i :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A subset of the realization on which a coordinate is `0` or `1` is ordinary if it is a
polyhedron. -/
theorem isOrdinaryANR_cut {E : Set (Fin 3 × Fin 3)} {S : Set (GeomRealization (cut E))}
    (hS : IsCompactPolyhedron S) (i : Fin 3) (hi : ∀ x ∈ S, x.val i = 0 ∨ x.val i = 1)
    {a b : GeomRealization (cut E)} (ha : a ∈ S) (hb : b ∈ S) (ha0 : a.val i = 0)
    (hb1 : b.val i = 1) : IsOrdinaryANR S :=
  isOrdinaryANR_of_split hS (σ := fun x ↦ x.val.val i)
    ((continuous_coord i).comp continuous_subtypeVal) (fun x ↦ hi _ x.property)
    (a := ⟨a, ha⟩) (b := ⟨b, hb⟩) ha0 hb1

/-- A vertex of the realization. -/
def vtx {E : Set (Fin 3 × Fin 3)} (hE : ∀ e ∈ E, e.1 ≠ e.2) (i : Fin 3) :
    GeomRealization (cut E) := ⟨Pi.single i 1, mem_cut.2 ⟨fun j ↦ by
      by_cases h : j = i <;> simp [h], by fin_cases i <;> simp, fun e he ↦ by
      by_cases h : e.1 = i
      · exact Or.inr (by simp [← h, (hE e he).symm])
      · exact Or.inl (by simp [h])⟩⟩

theorem vtx_mem {E E' : Set (Fin 3 × Fin 3)} (hE : ∀ e ∈ E, e.1 ≠ e.2) (hE' : ∀ e ∈ E', e.1 ≠ e.2)
    (i : Fin 3) : vtx hE i ∈ sub (cut E) (cut E') := (vtx hE' i).property

theorem clamp_sub {a c : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) (h : a + c ≤ 1) (hac : a = 0 ∨ c = 0) :
    min 1 (max (-(c - a)) 0) = a ∧ min 1 (max (c - a) 0) = c := by
  constructor <;> rcases hac with h' | h' <;> simp only [min_def, max_def] <;> split_ifs <;>
    linarith

/-- TBE-OP-4746: the union of two ordinary polyhedra with an ordinary intersection need not be
ordinary. -/
theorem op4746 : ¬ FedorchukUnionOrdinarySubpolyhedraIsOrdinary := by
  intro H
  let E : Set (Fin 3 × Fin 3) := {(0, 2)}
  let E₁ : Set (Fin 3 × Fin 3) := {(0, 2), (1, 2)}
  let E₂ : Set (Fin 3 × Fin 3) := {(0, 2), (0, 1)}
  have hE : ∀ e ∈ E, e.1 ≠ e.2 := by simp [E]
  have hE₁ : ∀ e ∈ E₁, e.1 ≠ e.2 := by simp [E₁]
  have hE₂ : ∀ e ∈ E₂, e.1 ≠ e.2 := by simp [E₂]
  have hE₃ : ∀ e ∈ E₁ ∪ E₂, e.1 ≠ e.2 := fun e he ↦ he.elim (hE₁ e) (hE₂ e)
  have h1 : E ⊆ E₁ := by simp [E, E₁]
  have h2 : E ⊆ E₂ := by simp [E, E₂]
  have hK := isSimplicialComplex_cut hE
  have hK₁ := isSimplicialComplex_cut hE₁
  have hK₂ := isSimplicialComplex_cut hE₂
  have hK₃ := isSimplicialComplex_cut hE₃
  have hi : sub (cut E) (cut E₁) ∩ sub (cut E) (cut E₂) = sub (cut E) (cut (E₁ ∪ E₂)) := by
    rw [sub_inter hK₁ hK₂, cut_inter]
  have hP₁ := isCompactPolyhedron_sub hK₁ (cut_mono h1)
  have hP₂ := isCompactPolyhedron_sub hK₂ (cut_mono h2)
  have hP₃ := isCompactPolyhedron_sub hK₃ (cut_mono (h1.trans subset_union_left))
  have hx₁ : ∀ x ∈ sub (cut E) (cut E₁), x.val 2 = 0 ∨ x.val 2 = 1 := fun x hx ↦ by
    obtain ⟨h0, h1, h⟩ := mem_cut.1 hx
    have ha := h (0, 2) (by simp [E₁])
    have hb := h (1, 2) (by simp [E₁])
    simp only at ha hb
    grind
  have hx₂ : ∀ x ∈ sub (cut E) (cut E₂), x.val 0 = 0 ∨ x.val 0 = 1 := fun x hx ↦ by
    obtain ⟨h0, h1, h⟩ := mem_cut.1 hx
    have ha := h (0, 2) (by simp [E₂])
    have hb := h (0, 1) (by simp [E₂])
    simp only at ha hb
    grind
  have hO₁ := isOrdinaryANR_cut hP₁ 2 hx₁ (vtx_mem hE hE₁ 0) (vtx_mem hE hE₁ 2)
    (by simp [vtx]) (by simp [vtx])
  have hO₂ := isOrdinaryANR_cut hP₂ 0 hx₂ (vtx_mem hE hE₂ 1) (vtx_mem hE hE₂ 0)
    (by simp [vtx]) (by simp [vtx])
  have hO₃ := isOrdinaryANR_cut hP₃ 0 (fun x hx ↦ hx₂ x (hi.symm.subset hx).2)
    (vtx_mem hE hE₃ 1) (vtx_mem hE hE₃ 0) (by simp [vtx]) (by simp [vtx])
  have hL := H (GeomRealization (cut E)) (sub (cut E) (cut E₁)) (sub (cut E) (cut E₂))
    ⟨3, _, hK, ⟨.refl _⟩⟩ (isClosed_sub hK₁) (isClosed_sub hK₂)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨h0, h1, h⟩ := mem_cut.1 x.property
      have ha := h (0, 2) (by simp [E])
      rcases ha with ha | ha
      · exact Or.inr (mem_cut.2 ⟨h0, h1, fun e he ↦ by
          rcases he with rfl | rfl <;> exact Or.inl ha⟩)
      · exact Or.inl (mem_cut.2 ⟨h0, h1, fun e he ↦ by
          rcases he with rfl | rfl <;> exact Or.inr ha⟩))
    hP₁ hP₂ (hi ▸ hP₃) hO₁ hO₂ (hi ▸ hO₃)
  -- the arc is a retract of the line
  let r : ℝ → GeomRealization (cut E) := fun t ↦
    ⟨![min 1 (max (-t) 0), 1 - min 1 (max (-t) 0) - min 1 (max t 0), min 1 (max t 0)],
      mem_cut.2 ⟨fun i ↦ by fin_cases i <;> simp; grind, by simp; ring, fun e he ↦ by
        obtain rfl : e = (0, 2) := he
        simp only [Matrix.cons_val_zero, Matrix.cons_val]
        grind⟩⟩
  refine not_isOrdinaryANR_of_retract (i := fun x ↦ x.val 2 - x.val 0) (r := r)
    ((continuous_coord 2).sub (continuous_coord 0)) ?_ (fun x ↦ ?_) hL
  · refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    fin_cases i <;>
    simp only [Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Fin.mk_one, Matrix.cons_val_one,
      Fin.reduceFinMk, Matrix.cons_val] <;>
    fun_prop
  · obtain ⟨h0, h1, h⟩ := mem_cut.1 x.property
    have he := clamp_sub (h0 0) (h0 2) (by linarith [h0 1]) (h (0, 2) (by simp [E]))
    refine Subtype.ext (funext fun i ↦ ?_)
    fin_cases i
    · exact he.1
    · refine (congrArg₂ (fun a b : ℝ ↦ 1 - a - b) he.1 he.2).trans ?_
      simp only [Fin.mk_one]
      linarith
    · exact he.2

/-- The part of the realization in the plane of the first two coordinates. -/
theorem isCompactPolyhedron_flat {S : Set (GeomRealization (cut {(0, 2), (1, 2)}))}
    {K₀ : Set (Finset (Fin 2))} (hK₀ : IsSimplicialComplex 2 K₀)
    (hS : ∀ x, x ∈ S ↔ x.val 2 = 0 ∧ ![x.val 0, x.val 1] ∈ GeomRealization K₀) :
    IsCompactPolyhedron S := by
  have h : ∀ y ∈ GeomRealization K₀,
      ![y 0, y 1, 0] ∈ GeomRealization (cut {(0, 2), (1, 2)}) := fun y hy ↦ by
    refine mem_cut.2 ⟨fun i ↦ ?_, ?_, fun e he ↦ ?_⟩
    · fin_cases i
      exacts [hy.1 0, hy.1 1, le_rfl]
    · simpa [Fin.sum_univ_two] using hy.2.1
    · rcases he with rfl | rfl <;> exact Or.inr rfl
  have h' : ∀ y : Fin 2 → ℝ, ![y 0, y 1] = y := fun y ↦ by
    ext i
    fin_cases i <;> rfl
  refine ⟨2, K₀, hK₀, ⟨{
    toFun x := ⟨![x.val.val 0, x.val.val 1], ((hS _).1 x.property).2⟩
    invFun y := ⟨⟨![y.val 0, y.val 1, 0], h _ y.property⟩,
      (hS _).2 ⟨rfl, by simp [h']⟩⟩
    left_inv x := ?_
    right_inv y := Subtype.ext (h' _)
    continuous_toFun := ?_
    continuous_invFun := ?_ }⟩⟩
  · refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
    fin_cases i
    exacts [rfl, rfl, ((hS _).1 x.property).1.symm]
  · refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    fin_cases i
    exacts [(continuous_coord 0).comp continuous_subtypeVal,
      (continuous_coord 1).comp continuous_subtypeVal]
  · refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _) _
    fin_cases i
    exacts [continuous_coord 0, continuous_coord 1, continuous_const]

/-- TBE-OP-4736: in an ordinary polyhedron which is the union of two polyhedra, let one of these and
the intersection be ordinary. Then the other one need not be ordinary. -/
theorem op4736 : ¬ FedorchukComplementSubpolyhedronIsOrdinary := by
  intro H
  let E : Set (Fin 3 × Fin 3) := {(0, 2), (1, 2)}
  let E₁ : Set (Fin 3 × Fin 3) := {(0, 2), (1, 2), (0, 1)}
  have hE : ∀ e ∈ E, e.1 ≠ e.2 := by simp [E]
  have hE₁ : ∀ e ∈ E₁, e.1 ≠ e.2 := by simp [E₁]
  have h1 : E ⊆ E₁ := by simp [E, E₁, insert_subset_iff]
  have hK := isSimplicialComplex_cut hE
  have hK₁ := isSimplicialComplex_cut hE₁
  let L₂ : Set (GeomRealization (cut E)) := {x | x.val 2 = 0}
  have hP : IsCompactPolyhedron (GeomRealization (cut E)) := ⟨3, _, hK, ⟨.refl _⟩⟩
  have hx : ∀ x : GeomRealization (cut E), x.val 2 = 0 ∨ x.val 0 = 0 ∧ x.val 1 = 0 ∧ x.val 2 = 1 :=
    fun x ↦ by
      obtain ⟨h0, h1, h⟩ := mem_cut.1 x.property
      have ha := h (0, 2) (by simp [E])
      have hb := h (1, 2) (by simp [E])
      simp only at ha hb
      grind
  have hx' : ∀ x : GeomRealization (cut E), x.val 2 = 0 ∨ x.val 2 = 1 := fun x ↦
    (hx x).imp_right fun h ↦ h.2.2
  have hP₁ := isCompactPolyhedron_sub hK₁ (cut_mono h1)
  have hP₂ : IsCompactPolyhedron L₂ := isCompactPolyhedron_flat (K₀ := univ)
    ⟨by norm_num, fun _ ↦ mem_univ _, fun _ _ _ _ ↦ mem_univ _⟩ fun x ↦
      (and_iff_left_of_imp fun h ↦ by
        obtain ⟨h0, h1, -⟩ := mem_cut.1 x.property
        refine ⟨fun i ↦ ?_, ?_, Finset.univ, mem_univ _, fun i _ ↦ Finset.mem_univ i⟩
        · fin_cases i
          exacts [h0 0, h0 1]
        · have h2 : x.val 2 = 0 := h
          simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one]
          linarith).symm
  have hP₃ : IsCompactPolyhedron ↥(sub (cut E) (cut E₁) ∩ L₂) :=
    isCompactPolyhedron_flat (K₀ := CircleExtensor.twoPoints) (by
      refine ⟨by norm_num, fun i ↦ ?_, fun s hs t ht h ↦ hs ⟨ht h.1, ht h.2⟩⟩
      fin_cases i <;> simp [CircleExtensor.twoPoints]) fun x ↦ by
        obtain ⟨h0, h1, h⟩ := mem_cut.1 x.property
        refine ⟨fun hxS ↦ ⟨hxS.2, ?_⟩, fun hxS ↦ ⟨mem_cut.2 ⟨h0, h1, fun e he ↦ ?_⟩, hxS.1⟩⟩
        · have h2 : x.val 2 = 0 := hxS.2
          have h3 := (mem_cut.1 hxS.1).2.2 (0, 1) (by simp [E₁])
          refine ⟨fun i ↦ ?_, ?_, ?_⟩
          · fin_cases i
            exacts [h0 0, h0 1]
          · simp [Fin.sum_univ_two]
            linarith
          · rcases h3 with h3 | h3
            · refine ⟨{1}, by simp [CircleExtensor.twoPoints], fun i hi ↦ ?_⟩
              fin_cases i
              · exact absurd h3 hi
              · simp
            · refine ⟨{0}, by simp [CircleExtensor.twoPoints], fun i hi ↦ ?_⟩
              fin_cases i
              · simp
              · exact absurd h3 hi
        · rcases he with rfl | rfl | rfl
          · exact Or.inr hxS.1
          · exact Or.inr hxS.1
          · obtain ⟨-, -, s, hs, hxs⟩ := hxS.2
            by_contra! h
            exact hs ⟨hxs 0 h.1, hxs 1 h.2⟩
  have hvtx : ∀ i : Fin 3, i ≠ 2 → vtx hE i ∈ L₂ := fun i hi ↦ by
    simp [L₂, vtx, hi.symm]
  have h01 : ∀ x ∈ sub (cut E) (cut E₁) ∩ L₂, x.val 0 = 0 ∨ x.val 0 = 1 := fun x hxS ↦ by
    have h2 : x.val 2 = 0 := hxS.2
    obtain ⟨-, h1, h⟩ := mem_cut.1 hxS.1
    rcases h (0, 1) (by simp [E₁]) with h3 | h3
    · exact Or.inl h3
    · simp only at h3
      exact Or.inr (by linarith)
  have hL := H (GeomRealization (cut E)) (sub (cut E) (cut E₁)) L₂ hP
    (isOrdinaryANR_of_split hP (σ := fun x ↦ x.val 2) (continuous_coord 2) hx' (a := vtx hE 0)
      (b := vtx hE 2) (by simp [vtx]) (by simp [vtx])) (isClosed_sub hK₁)
    (isClosed_eq (continuous_coord 2) continuous_const)
    (eq_univ_of_forall fun x ↦ by
      rcases hx x with h | h
      · exact Or.inr h
      · obtain ⟨h0, h1, -⟩ := mem_cut.1 x.property
        refine Or.inl (mem_cut.2 ⟨h0, h1, fun e he ↦ ?_⟩)
        rcases he with rfl | rfl | rfl
        exacts [Or.inl h.1, Or.inl h.2.1, Or.inl h.1])
    hP₁ hP₂ hP₃
    (isOrdinaryANR_cut hP₁ 2 (fun x _ ↦ hx' x) (vtx_mem hE hE₁ 0) (vtx_mem hE hE₁ 2)
      (by simp [vtx]) (by simp [vtx]))
    (isOrdinaryANR_cut hP₃ 0 h01 ⟨vtx_mem hE hE₁ 1, hvtx 1 (by decide)⟩
      ⟨vtx_mem hE hE₁ 0, hvtx 0 (by decide)⟩ (by simp [vtx]) (by simp [vtx]))
  let r : ℝ → L₂ := fun t ↦ ⟨⟨![max 0 (min 1 t), 1 - max 0 (min 1 t), 0], mem_cut.2 ⟨fun i ↦ by
    fin_cases i <;> simp, by simp, fun e he ↦ by
      rcases he with rfl | rfl <;> exact Or.inr rfl⟩⟩, rfl⟩
  refine not_isOrdinaryANR_of_retract (i := fun x ↦ x.val.val 0) (r := r)
    ((continuous_coord 0).comp continuous_subtypeVal) ?_ (fun x ↦ ?_) hL
  · refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _) _
    fin_cases i <;>
    simp only [Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Fin.mk_one, Matrix.cons_val_one,
      Fin.reduceFinMk, Matrix.cons_val] <;>
    fun_prop
  · obtain ⟨h0, h1, -⟩ := mem_cut.1 x.val.property
    have h2 : x.val.val 2 = 0 := x.property
    have he : max 0 (min 1 (x.val.val 0)) = x.val.val 0 := by
      rw [min_eq_right (by linarith [h0 1]), max_eq_right (h0 0)]
    refine Subtype.ext (Subtype.ext (funext fun i ↦ ?_))
    fin_cases i
    · exact he
    · refine (congrArg (fun a : ℝ ↦ 1 - a) he).trans ?_
      simp only [Fin.mk_one]
      linarith
    · exact h2.symm

end TopologyByExample.OpenProblems.Resolved.OrdinaryPolyhedra
