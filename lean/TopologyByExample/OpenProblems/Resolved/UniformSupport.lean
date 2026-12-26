/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.TietzeExtension

/-!
# Finite supports of uniformly continuous functionals

A real function `l` on the continuous functions on `X` is controlled by a finite set `F` if the
values at `f` and `g` differ by at most a constant whenever `f` and `g` differ by less than one on
`F`. If `l` is uniformly continuous for the topology of pointwise convergence, then there is such a
set. For a family `l z` of functions of this kind depending continuously on a point `z` of a Baire
space, there is a nonempty open set on which the smallest controlling sets with a given constant
have the same number of points and depend continuously on `z`. This goes back to Gul'ko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.UniformSupport

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- The values of `l` at two functions which differ by less than one on `F` differ by at most
`m`. -/
@[expose] def Ctrl (l : C(X, ℝ) → ℝ) (F : Set X) (m : ℝ) : Prop :=
  ∀ f g : C(X, ℝ), (∀ x ∈ F, |f x - g x| < 1) → |l f - l g| ≤ m

theorem Ctrl.mono {l : C(X, ℝ) → ℝ} {F G : Set X} {m m' : ℝ} (h : Ctrl l F m) (hF : F ⊆ G)
    (hm : m ≤ m') : Ctrl l G m' :=
  fun f g hfg ↦ (h f g fun x hx ↦ hfg x (hF hx)).trans hm

/-- Functions which differ by more can be joined by a chain. -/
theorem chain {l : C(X, ℝ) → ℝ} {F : Set X} {m d : ℝ}
    (h : ∀ f g : C(X, ℝ), (∀ x ∈ F, |f x - g x| < d) → |l f - l g| ≤ m) {N : ℕ} (hN : 0 < N)
    {f g : C(X, ℝ)} (hfg : ∀ x ∈ F, |f x - g x| < N * d) : |l f - l g| ≤ N * m := by
  have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hN
  let p (k : ℕ) : C(X, ℝ) := f + ((k : ℝ) / N) • (g - f)
  have h1 (k : ℕ) : |l f - l (p k)| ≤ k * m := by
    induction k with
    | zero => simp [p]
    | succ k ih =>
      have h2 : |l (p k) - l (p (k + 1))| ≤ m := by
        refine h _ _ fun x hx ↦ ?_
        have h3 : p k x - p (k + 1) x = (f x - g x) / N := by
          simp only [p, ContinuousMap.add_apply, ContinuousMap.smul_apply,
            ContinuousMap.sub_apply, smul_eq_mul]
          push_cast
          field_simp
          ring
        rw [h3, abs_div, abs_of_pos hN', div_lt_iff₀ hN', mul_comm]
        exact hfg x hx
      push_cast
      linarith [abs_sub_le (l f) (l (p k)) (l (p (k + 1)))]
  have h4 : p N = g := by
    ext x
    simp [p, hN'.ne']
  simpa only [h4] using h1 N

/-- Values on a finite set can be prescribed. -/
theorem exists_eqOn [CompactSpace X] [T2Space X] {F : Set X} (hF : F.Finite) (v : X → ℝ) :
    ∃ f : C(X, ℝ), ∀ x ∈ F, f x = v x := by
  have := hF.to_subtype
  obtain ⟨f, hf⟩ := ContinuousMap.exists_restrict_eq hF.isClosed
    (⟨fun x : F ↦ v x, continuous_of_discreteTopology⟩ : C(F, ℝ))
  exact ⟨f, fun x hx ↦ DFunLike.congr_fun hf ⟨x, hx⟩⟩

theorem Ctrl.inter [CompactSpace X] [T2Space X] {l : C(X, ℝ) → ℝ} {F G : Set X} {m m' : ℝ}
    (h : Ctrl l F m) (h' : Ctrl l G m') (hF : F.Finite) (hG : G.Finite) :
    Ctrl l (F ∩ G) (m + m') := by
  classical
  intro f g hfg
  obtain ⟨k, hk⟩ := exists_eqOn (hF.union hG) fun x ↦ if x ∈ G then g x else f x
  have h1 := h f k fun x hx ↦ by
    rw [hk x (.inl hx)]
    split_ifs with hxG
    · exact hfg x ⟨hx, hxG⟩
    · simp
  have h2 := h' k g fun x hx ↦ by
    rw [hk x (.inr hx), ite_eq_left hx]
    simp
  linarith [abs_sub_le (l f) (l k) (l g)]

/-- The finite sequences whose terms control the functions form a closed set. -/
private theorem isClosed_ctrl {l : Z → C(X, ℝ) → ℝ} (hl : ∀ f, Continuous fun z ↦ l z f) (n : ℕ)
    (m : ℝ) : IsClosed {p : Z × (Fin n → X) | Ctrl (l p.1) (range p.2) m} := by
  have h1 : {p : Z × (Fin n → X) | Ctrl (l p.1) (range p.2) m} =
      ⋂ (f : C(X, ℝ)) (g : C(X, ℝ)), ((⋂ i, {p | |f (p.2 i) - g (p.2 i)| < 1})ᶜ ∪
        {p | |l p.1 f - l p.1 g| ≤ m}) := by
    ext p
    simp only [Ctrl, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff]
    refine forall₂_congr fun f g ↦ ?_
    rw [imp_iff_not_or, forall_mem_range]
  rw [h1]
  refine isClosed_iInter fun f ↦ isClosed_iInter fun g ↦ .union ?_ ?_
  · exact (isOpen_iInter_of_finite fun i ↦ isOpen_lt (by fun_prop) continuous_const).isClosed_compl
  · exact isClosed_le (((hl f).comp continuous_fst).sub ((hl g).comp continuous_fst)).abs
      continuous_const

omit [TopologicalSpace X] in
private theorem exists_range {k : ℕ} {S : Set X} (hS : S.Finite) (hk : S.ncard ≤ k) [Nonempty X] :
    ∃ u : Fin k → X, S ⊆ range u := by
  have := hS.to_subtype
  let e := Finite.equivFin S
  have h : Nat.card S ≤ k := hk
  refine ⟨fun i ↦ if h : i.val < Nat.card S then e.symm ⟨i, h⟩ else Classical.arbitrary X,
    fun x hx ↦ ⟨⟨e ⟨x, hx⟩, (e ⟨x, hx⟩).isLt.trans_le h⟩, ?_⟩⟩
  simpa using congrArg Subtype.val (e.symm_apply_apply ⟨x, hx⟩)

/-- On a nonempty open set the smallest controlling sets depend continuously on the point. -/
private theorem exists_support_aux [CompactSpace X] [T2Space X] [BaireSpace Z] [Nonempty Z]
    {l : Z → C(X, ℝ) → ℝ} (hl : ∀ f, Continuous fun z ↦ l z f)
    (hfin : ∀ z, ∃ F : Set X, F.Finite ∧ ∃ m, Ctrl (l z) F m) :
    ∃ (W : Set Z) (n : ℕ) (m : ℝ) (φ : Z → Fin n → X), IsOpen W ∧ W.Nonempty ∧
      ContinuousOn φ W ∧ ∀ z ∈ W, Injective (φ z) ∧ Ctrl (l z) (range (φ z)) m ∧
        ∀ u : Fin n → X, Ctrl (l z) (range u) m → range u = range (φ z) := by
  classical
  let A (n : ℕ) (m : ℝ) : Set Z := {z | ∃ u : Fin n → X, Ctrl (l z) (range u) m}
  have hA (n : ℕ) (m : ℝ) : IsClosed (A n m) := by
    have h1 := isClosedMap_fst_of_compactSpace _ (isClosed_ctrl hl n m)
    convert h1
    ext z
    simp [A]
  have h1 : ∃ n, ∃ m : ℕ, (interior (A n m)).Nonempty := by
    obtain ⟨p, hp⟩ := nonempty_interior_of_iUnion_of_closed
      (f := fun p : ℕ × ℕ ↦ A p.1 p.2) (fun p ↦ hA _ _) (eq_univ_of_forall fun z ↦ by
        obtain ⟨F, hF, m, hm⟩ := hfin z
        obtain ⟨m', hm'⟩ := exists_nat_ge m
        have := hF.to_subtype
        refine mem_iUnion.2 ⟨(Nat.card F, m'), fun i ↦ (Finite.equivFin F).symm i, hm.mono ?_ hm'⟩
        intro x hx
        exact ⟨Finite.equivFin F ⟨x, hx⟩,
          congrArg Subtype.val ((Finite.equivFin F).symm_apply_apply ⟨x, hx⟩)⟩)
    exact ⟨p.1, p.2, hp⟩
  obtain ⟨n, hn⟩ : ∃ n, Nat.find h1 = n := ⟨_, rfl⟩
  obtain ⟨m, hm⟩ := Nat.find_spec h1
  rw [hn] at hm
  -- the points with fewer controlling points are removed
  obtain ⟨U, hUo, ⟨z₀, hz₀⟩, hUA, hUn⟩ : ∃ U : Set Z, IsOpen U ∧ U.Nonempty ∧ U ⊆ A n m ∧
      ∀ z ∈ U, ∀ S : Set X, S.Finite → Ctrl (l z) S (m + m) → n ≤ S.ncard := by
    rcases Nat.eq_zero_or_pos n with h0 | h0
    · exact ⟨_, isOpen_interior, hm, interior_subset, fun z _ S _ _ ↦ by omega⟩
    · have h2 : ¬ interior (A n m) ⊆ A (n - 1) ((m + m : ℕ) : ℝ) := fun h ↦
        Nat.find_min h1 (m := n - 1) (by omega)
          ⟨m + m, hm.mono (interior_maximal h isOpen_interior)⟩
      obtain ⟨z, hz, hz'⟩ := not_subset.1 h2
      refine ⟨interior (A n m) \ A (n - 1) ((m + m : ℕ) : ℝ), isOpen_interior.sdiff (hA _ _),
        ⟨z, hz, hz'⟩, sdiff_subset.trans interior_subset, fun z hz S hS hSm ↦ ?_⟩
      by_contra! hSn
      obtain ⟨u, -⟩ := interior_subset hz.1
      have : Nonempty X := ⟨u ⟨0, h0⟩⟩
      obtain ⟨v, hv⟩ := exists_range hS (k := n - 1) (by omega)
      exact hz.2 ⟨v, hSm.mono hv (by push_cast; exact le_rfl)⟩
  have hm0 : (m : ℝ) ≤ m + m := by linarith [Nat.cast_nonneg (α := ℝ) m]
  have hinj {z : Z} (hz : z ∈ U) {u : Fin n → X} (hu : Ctrl (l z) (range u) m) :
      Injective u := by
    have h2 := hUn z hz _ (finite_range u) (hu.mono subset_rfl hm0)
    rw [← image_univ] at h2
    refine injOn_univ.1 (injOn_of_ncard_image_eq (le_antisymm ?_ ?_))
    · exact ncard_image_le finite_univ
    · simpa using h2
  have huniq {z : Z} (hz : z ∈ U) {u v : Fin n → X} (hu : Ctrl (l z) (range u) m)
      (hv : Ctrl (l z) (range v) m) : range u = range v := by
    have h2 := hUn z hz _ ((finite_range u).inter_of_left _)
      (hu.inter hv (finite_range u) (finite_range v))
    have h3 {w : Fin n → X} (hw : Injective w) : (range w).ncard = n := by
      rw [← image_univ, ncard_image_of_injective _ hw]
      simp
    exact (eq_of_subset_of_ncard_le inter_subset_left ((h3 (hinj hz hu)).le.trans h2)
      (finite_range u)).symm.trans
        (eq_of_subset_of_ncard_le inter_subset_right ((h3 (hinj hz hv)).le.trans h2)
          (finite_range v))
  obtain ⟨u₀, hu₀⟩ := hUA hz₀
  obtain ⟨O, hO, hOd⟩ := (finite_range u₀).t2_separation
  have hOd' {i j : Fin n} (hij : i ≠ j) : Disjoint (O (u₀ i)) (O (u₀ j)) :=
    hOd ⟨i, rfl⟩ ⟨j, rfl⟩ ((hinj hz₀ hu₀).ne hij)
  let T : Set (Fin n → X) := ⋃ i, ⋂ j, {u | u j ∈ (O (u₀ i))ᶜ}
  have hT : IsClosed T := isClosed_iUnion_of_finite fun i ↦ isClosed_iInter fun j ↦
    (hO _).2.isClosed_compl.preimage (continuous_apply j)
  let B : Set Z := Prod.fst '' ({p : Z × (Fin n → X) | Ctrl (l p.1) (range p.2) m} ∩
    Prod.snd ⁻¹' T)
  have hB : IsClosed B := isClosedMap_fst_of_compactSpace _
    ((isClosed_ctrl hl n m).inter (hT.preimage continuous_snd))
  have hz₀B : z₀ ∉ B := by
    rintro ⟨⟨z, u⟩, ⟨hu, huT⟩, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 huT
    obtain ⟨j, hj⟩ : u₀ i ∈ range u := huniq hz₀ hu₀ hu ▸ mem_range_self i
    have h2 : u j ∈ (O (u₀ i))ᶜ := mem_iInter.1 hi j
    exact h2 (hj ▸ (hO _).1)
  have h2 (z : Z) (hz : z ∈ U \ B) : ∃ u : Fin n → X, Ctrl (l z) (range u) m ∧
      ∀ i, u i ∈ O (u₀ i) := by
    obtain ⟨u, hu⟩ := hUA hz.1
    have h3 : ∀ i, ∃ j, u j ∈ O (u₀ i) := by
      by_contra! h
      obtain ⟨i, hi⟩ := h
      exact hz.2 ⟨(z, u), ⟨hu, mem_iUnion.2 ⟨i, mem_iInter.2 hi⟩⟩, rfl⟩
    choose σ hσ using h3
    have h4 : Injective σ := fun i j hij ↦ by
      by_contra h
      exact disjoint_left.1 (hOd' h) (hσ i) (hij ▸ hσ j)
    refine ⟨u ∘ σ, ?_, hσ⟩
    rwa [(Finite.injective_iff_surjective.1 h4).range_comp]
  have : Nonempty (Fin n → X) := ⟨u₀⟩
  choose! φ hφ using h2
  refine ⟨U \ B, n, m, φ, hUo.sdiff hB, ⟨z₀, hz₀, hz₀B⟩, ?_, fun z hz ↦
    ⟨hinj hz.1 (hφ z hz).1, (hφ z hz).1, fun u hu ↦ huniq hz.1 hu (hφ z hz).1⟩⟩
  rw [continuousOn_iff_continuous_domRestrict]
  refine continuous_of_isClosed_graph ?_
  have h5 : ((U \ B).domRestrict φ).graph = (fun p : ↥(U \ B) × (Fin n → X) ↦ (p.1.val, p.2)) ⁻¹'
      {p : Z × (Fin n → X) | Ctrl (l p.1) (range p.2) m} ∩
        ⋂ i, {p | p.2 i ∈ closure (O (u₀ i))} := by
    ext ⟨⟨z, hz⟩, u⟩
    simp only [Function.mem_graph, domRestrict_apply, mem_inter_iff, mem_preimage, mem_ofPred_eq,
      mem_iInter]
    refine ⟨?_, fun ⟨h, h'⟩ ↦ ?_⟩
    · rintro rfl
      exact ⟨(hφ z hz).1, fun i ↦ subset_closure ((hφ z hz).2 i)⟩
    · funext i
      obtain ⟨j, hj⟩ : u i ∈ range (φ z) := huniq hz.1 h (hφ z hz).1 ▸ mem_range_self i
      by_cases hij : i = j
      · subst hij
        exact hj
      · exact (disjoint_left.1 ((hOd' hij).closure_left (hO _).2) (h' i)
          (hj ▸ (hφ z hz).2 j)).elim
  rw [h5]
  exact ((isClosed_ctrl hl n m).preimage (by fun_prop)).inter
    (isClosed_iInter fun i ↦ isClosed_closure.preimage (by fun_prop))

/-- On a nonempty open subset of a given open set the smallest controlling sets depend continuously
on the point. -/
theorem exists_support [CompactSpace X] [T2Space X] [BaireSpace Z] {V : Set Z} (hV : IsOpen V)
    (hne : V.Nonempty) {l : Z → C(X, ℝ) → ℝ} (hl : ∀ f, ContinuousOn (fun z ↦ l z f) V)
    (hfin : ∀ z ∈ V, ∃ F : Set X, F.Finite ∧ ∃ m, Ctrl (l z) F m) :
    ∃ (W : Set Z) (n : ℕ) (m : ℝ) (φ : Z → Fin n → X), IsOpen W ∧ W.Nonempty ∧ W ⊆ V ∧
      ContinuousOn φ W ∧ ∀ z ∈ W, Injective (φ z) ∧ Ctrl (l z) (range (φ z)) m ∧
        ∀ u : Fin n → X, Ctrl (l z) (range u) m → range u = range (φ z) := by
  have := hV.baireSpace
  have := hne.to_subtype
  obtain ⟨W, n, m, φ, hW, ⟨w, hw⟩, hφ, h⟩ := exists_support_aux (Z := V) (l := fun z ↦ l z)
    (fun f ↦ continuousOn_iff_continuous_domRestrict.1 (hl f)) fun z ↦ hfin z z.property
  refine ⟨Subtype.val '' W, n, m, extend Subtype.val φ fun _ ↦ φ w,
    hV.isOpenMap_subtypeVal _ hW, ⟨w, w, hw, rfl⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨z, -, rfl⟩
    exact z.property
  · rintro _ ⟨z, hz, rfl⟩
    refine ContinuousAt.continuousWithinAt ?_
    rw [← hV.isOpenEmbedding_subtypeVal.continuousAt_iff]
    rw [Function.extend_comp Subtype.val_injective]
    exact hφ.continuousAt (hW.mem_nhds hz)
  · rintro _ ⟨z, hz, rfl⟩
    rw [Subtype.val_injective.extend_apply]
    exact h z hz

end TopologyByExample.OpenProblems.Resolved.UniformSupport
