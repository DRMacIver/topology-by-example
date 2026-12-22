/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Topology.Sequences
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle032
public import TopologyByExample.Theorems.TreeIncidenceRealisation

/-!
# The fuzzy Franklin compactum

Let `M = FranklinCompact.madFamily` be a maximal almost-disjoint family of infinite subsets of `ℕ`.
For every finitely supported nonnegative function `f : ℕ → ℝ` with `∑ n, f n ≤ 1`, record its
values `f n` on `ℕ` together with the sums `∑ n ∈ A, f n` for each `A ∈ M`, and take the closure
`K` in `(ℕ ⊕ M) → ℝ`.

Because the image of the finite simplex is convex and lies in the compact cube `[0, 1]^(ℕ ⊕ M)`,
its closure `K` is a compact, convex, arc-connected, locally arc-connected Hausdorff space; finitely
supported rational points form a countable dense subset, so `K` is separable.

Almost-disjointness of `M` forces the excess coordinates `e_A(x) = x(A) - ∑_{n ∈ A} x(n)` to be
nonnegative and satisfy `∑_n x(n) + ∑_A e_A(x) ≤ 1` for every `x ∈ K`. Consequently each point has
countably supported excess, yielding cardinality `𝔠`, sequential compactness via greedy extraction
of escaping mass along `M`, and sequentiality via a two-step closure argument. Finally, the unit
vectors embed Franklin's compactum as a closed subspace of `K`, refuting both the Fréchet–Urysohn
property and complete normality.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open TopologyByExample.FranklinCompact
open scoped unitInterval TopologyByExample

namespace TopologyByExample.FuzzyFranklin

/-- Coordinate index set `ℕ ⊕ madFamily`. -/
abbrev J : Type := ℕ ⊕ ↥madFamily

/-- Ambient product vector space `J → ℝ`. -/
abbrev V : Type := J → ℝ

/-- The unit cube `[0, 1]^J` inside `V`. -/
def Cube : Set V := Set.pi Set.univ fun _ : J ↦ Set.Icc (0 : ℝ) 1

/-- A finitely supported nonnegative weight function on `ℕ` with total mass at most `1`. -/
structure FinSimplex where
  /-- Finite support containing all nonzero entries. -/
  supp : Finset ℕ
  /-- Coordinate weights. -/
  val : ℕ → ℝ
  /-- Nonnegativity of weights. -/
  nonneg : ∀ n, 0 ≤ val n
  /-- Vanishing outside `supp`. -/
  zero_outside : ∀ n, n ∉ supp → val n = 0
  /-- Total mass at most `1`. -/
  sum_le : ∑ n ∈ supp, val n ≤ 1

open Classical in
/-- Evaluation of a finite simplex point on `ℕ ⊕ madFamily`. -/
def eval (f : FinSimplex) : V
  | .inl n => f.val n
  | .inr A => ∑ n ∈ f.supp.filter (· ∈ A.val), f.val n

/-- The fuzzy Franklin compactum: closure of `range eval` in `V`. -/
def K : Set V := closure (range eval)

/-- The underlying type of the fuzzy Franklin compactum. -/
abbrev Space : Type := ↥K

private theorem eval_mem_cube (f : FinSimplex) : eval f ∈ Cube := by
  classical
  intro j _
  cases j with
  | inl n =>
    refine ⟨f.nonneg n, ?_⟩
    by_cases hn : n ∈ f.supp
    · exact (Finset.single_le_sum (fun m _ ↦ f.nonneg m) hn).trans f.sum_le
    · change f.val n ≤ 1; rw [f.zero_outside n hn]; exact zero_le_one
  | inr A =>
    refine ⟨Finset.sum_nonneg fun m _ ↦ f.nonneg m, ?_⟩
    exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      fun m _ _ ↦ f.nonneg m).trans f.sum_le

private theorem isClosed_cube : IsClosed Cube :=
  isClosed_set_pi fun _ _ ↦ isClosed_Icc

private theorem isCompact_cube : IsCompact Cube :=
  isCompact_univ_pi fun _ ↦ isCompact_Icc

private theorem K_subset_cube : K ⊆ Cube :=
  isClosed_cube.closure_subset_iff.mpr (range_subset_iff.mpr eval_mem_cube)

instance : CompactSpace Space :=
  isCompact_iff_compactSpace.mp (isCompact_cube.of_isClosed_subset isClosed_closure K_subset_cube)

private def zeroSimplex : FinSimplex :=
  { supp := ∅
    val := fun _ ↦ 0
    nonneg := fun _ ↦ le_rfl
    zero_outside := fun _ _ ↦ rfl
    sum_le := by simp only [Finset.sum_const_zero, zero_le_one] }

private def zeroPt : Space := ⟨eval zeroSimplex, subset_closure (mem_range_self zeroSimplex)⟩

instance : Nonempty Space := ⟨zeroPt⟩

/-! ### Convexity, arc connectedness, and local arc connectedness -/

private theorem continuous_sum_finset {α β : Type*} [TopologicalSpace α] (s : Finset β)
    (f : β → α → ℝ) (hf : ∀ b ∈ s, Continuous (f b)) :
    Continuous (fun a ↦ ∑ b ∈ s, f b a) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty]; exact continuous_const
  | insert b s hb ih =>
    have heq : (fun a ↦ ∑ c ∈ insert b s, f c a) = fun a ↦ f b a + ∑ c ∈ s, f c a :=
      funext fun a ↦ Finset.sum_insert hb
    rw [heq]
    exact (hf b (Finset.mem_insert_self b s)).add
      (ih fun c hc ↦ hf c (Finset.mem_insert_of_mem hc))

private theorem tendsto_sum_finset {α β : Type*} {l : Filter α} (s : Finset β)
    (f : β → α → ℝ) (g : β → ℝ) (hf : ∀ b ∈ s, Tendsto (f b) l (𝓝 (g b))) :
    Tendsto (fun a ↦ ∑ b ∈ s, f b a) l (𝓝 (∑ b ∈ s, g b)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty]; exact tendsto_const_nhds
  | insert b s hb ih =>
    have heq : (fun a ↦ ∑ c ∈ insert b s, f c a) = fun a ↦ f b a + ∑ c ∈ s, f c a :=
      funext fun a ↦ Finset.sum_insert hb
    rw [heq, Finset.sum_insert hb]
    exact (hf b (Finset.mem_insert_self b s)).add
      (ih fun c hc ↦ hf c (Finset.mem_insert_of_mem hc))

open Classical in
private theorem eval_inr_eq_of_subset {f : FinSimplex} {S : Finset ℕ} (hS : f.supp ⊆ S)
    (A : ↥madFamily) :
    eval f (.inr A) = ∑ n ∈ S.filter (· ∈ A.val), f.val n := by
  change ∑ n ∈ f.supp.filter (· ∈ A.val), f.val n = _
  refine Finset.sum_subset (Finset.filter_subset_filter _ hS) fun n hn hn' ↦ ?_
  have hnS : n ∈ A.val := (Finset.mem_filter.mp hn).2
  have hnnot : n ∉ f.supp := fun h ↦ hn' (Finset.mem_filter.mpr ⟨h, hnS⟩)
  exact f.zero_outside n hnnot

private theorem convex_range_eval : Convex ℝ (range eval) := by
  classical
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ a b ha hb hab
  let h : FinSimplex :=
    { supp := f.supp ∪ g.supp
      val := fun n ↦ a * f.val n + b * g.val n
      nonneg := fun n ↦ add_nonneg (mul_nonneg ha (f.nonneg n)) (mul_nonneg hb (g.nonneg n))
      zero_outside := fun n hn ↦ by
        simp only [Finset.mem_union, not_or] at hn
        rw [f.zero_outside n hn.1, g.zero_outside n hn.2]; ring
      sum_le := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
        have hf : ∑ n ∈ f.supp ∪ g.supp, f.val n = ∑ n ∈ f.supp, f.val n :=
          (Finset.sum_subset Finset.subset_union_left fun n _ hn ↦ f.zero_outside n hn).symm
        have hg : ∑ n ∈ f.supp ∪ g.supp, g.val n = ∑ n ∈ g.supp, g.val n :=
          (Finset.sum_subset Finset.subset_union_right fun n _ hn ↦ g.zero_outside n hn).symm
        rw [hf, hg]
        nlinarith [f.sum_le, g.sum_le] }
  refine ⟨h, funext fun j ↦ ?_⟩
  cases j with
  | inl n => rfl
  | inr A =>
    change ∑ n ∈ (f.supp ∪ g.supp).filter (· ∈ A.val), (a * f.val n + b * g.val n) =
      a * eval f (.inr A) + b * eval g (.inr A)
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      ← eval_inr_eq_of_subset Finset.subset_union_left A,
      ← eval_inr_eq_of_subset Finset.subset_union_right A]

private theorem convex_K : Convex ℝ K := convex_range_eval.closure

private theorem injectivelyPathConnected_of_convex {S : Set Space}
    (hconv : Convex ℝ (Subtype.val '' S)) : InjectivelyPathConnectedSpace S := by
  constructor
  intro x y hxy
  have hx : x.val.val ∈ Subtype.val '' S := ⟨x.val, x.property, rfl⟩
  have hy : y.val.val ∈ Subtype.val '' S := ⟨y.val, y.property, rfl⟩
  have hmem : ∀ t : I, (1 - (t : ℝ)) • x.val.val + (t : ℝ) • y.val.val ∈ Subtype.val '' S :=
    fun t ↦ hconv hx hy (sub_nonneg.mpr t.property.2) t.property.1 (by ring)
  have hmemK : ∀ t : I, (1 - (t : ℝ)) • x.val.val + (t : ℝ) • y.val.val ∈ K := fun t ↦ by
    obtain ⟨z, _, hz⟩ := hmem t
    exact hz ▸ z.property
  have hmemS : ∀ t : I, (⟨(1 - (t : ℝ)) • x.val.val + (t : ℝ) • y.val.val, hmemK t⟩ : Space) ∈ S :=
    fun t ↦ by
      obtain ⟨z, hzS, hz⟩ := hmem t
      have hzeq : (⟨(1 - (t : ℝ)) • x.val.val + (t : ℝ) • y.val.val, hmemK t⟩ : Space) = z :=
        Subtype.ext hz.symm
      exact hzeq ▸ hzS
  let γ : Path x y :=
    { toFun := fun t ↦ ⟨⟨(1 - (t : ℝ)) • x.val.val + (t : ℝ) • y.val.val, hmemK t⟩, hmemS t⟩
      continuous_toFun := by
        have hc : Continuous (fun t : I ↦ (1 - (t : ℝ)) • x.val.val + (t : ℝ) • y.val.val) :=
          ((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
            (continuous_subtypeVal.smul continuous_const)
        exact (hc.subtype_mk hmemK).subtype_mk hmemS
      source' := Subtype.ext (Subtype.ext (by simp))
      target' := Subtype.ext (Subtype.ext (by simp)) }
  refine ⟨γ, fun s t hst ↦ ?_⟩
  have hv : (1 - (s : ℝ)) • x.val.val + (s : ℝ) • y.val.val =
      (1 - (t : ℝ)) • x.val.val + (t : ℝ) • y.val.val :=
    congrArg (fun p : S ↦ p.val.val) hst
  have hneV : y.val.val ≠ x.val.val := fun h ↦ hxy (Subtype.ext (Subtype.ext h.symm))
  have hne_coord : ∃ j : J, y.val.val j ≠ x.val.val j := by
    by_contra hall; push Not at hall; exact hneV (funext hall)
  obtain ⟨j, hj⟩ := hne_coord
  have hvj := congrFun hv j
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hvj
  have hdiff : ((s : ℝ) - (t : ℝ)) * (y.val.val j - x.val.val j) = 0 := by linarith
  rcases mul_eq_zero.mp hdiff with hst0 | hxy0
  · exact Subtype.ext (by linarith)
  · exact (hj (sub_eq_zero.mp hxy0)).elim

/-- `Space` is arc connected. -/
theorem arcConnected : InjectivelyPathConnectedSpace Space := by
  have hconv : Convex ℝ (Subtype.val '' (Set.univ : Set Space)) := by
    have heq : Subtype.val '' (Set.univ : Set Space) = K := by
      ext z; simp only [Space, image_univ, Subtype.range_coe_subtype, ofPred_mem_eq]
    rw [heq]; exact convex_K
  have : InjectivelyPathConnectedSpace (Set.univ : Set Space) :=
    injectivelyPathConnected_of_convex hconv
  let e : (Set.univ : Set Space) ≃ₜ Space :=
    { toFun := Subtype.val
      invFun := fun x ↦ ⟨x, trivial⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_subtypeVal
      continuous_invFun := continuous_id.subtype_mk _ }
  exact injectivelyPathConnectedSpace_of_continuous_bijective e.continuous e.injective e.surjective

/-- `Space` is locally arc connected. -/
theorem locallyArcConnected : LocallyInjectivelyPathConnectedSpace Space := by
  constructor
  intro x U hUo hxU
  obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo
  have hxW : x.val ∈ W := by rwa [← hWU] at hxU
  obtain ⟨Fidx, T, hTo, hIW⟩ := isOpen_pi_iff.mp hWo x.val hxW
  have hex : ∀ j : Fidx, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (x.val j.val) ε ⊆ T j.val := fun j ↦
    Metric.isOpen_iff.mp (hTo j.val j.property).1 (x.val j.val) (hTo j.val j.property).2
  choose ε hεpos hεsub using hex
  let B : Set V := Set.pi (Fidx : Set J) fun j ↦
    if hj : j ∈ Fidx then Metric.ball (x.val j) (ε ⟨j, hj⟩) else Set.univ
  have hBo : IsOpen B := isOpen_set_pi Fidx.finite_toSet fun j hj ↦ by
    have hj' : j ∈ Fidx := hj
    change IsOpen (if hj'' : j ∈ Fidx then Metric.ball (x.val j) (ε ⟨j, hj''⟩) else Set.univ)
    simp only [hj', ↓reduceDIte]
    exact Metric.isOpen_ball
  have hxB : x.val ∈ B := fun j hj ↦ by
    have hj' : j ∈ Fidx := hj
    change x.val j ∈ if hj'' : j ∈ Fidx then Metric.ball (x.val j) (ε ⟨j, hj''⟩) else Set.univ
    simp only [hj', ↓reduceDIte]
    exact Metric.mem_ball_self (hεpos ⟨j, hj'⟩)
  have hBW : B ⊆ W := fun y hy ↦ hIW fun j hj ↦ by
    have hj' : j ∈ Fidx := hj
    have h1 := hy j hj
    change y j ∈ if hj'' : j ∈ Fidx then Metric.ball (x.val j) (ε ⟨j, hj''⟩) else Set.univ at h1
    simp only [hj', ↓reduceDIte] at h1
    exact hεsub ⟨j, hj'⟩ h1
  have hBconv : Convex ℝ B := convex_pi fun j hj ↦ by
    have hj' : j ∈ Fidx := hj
    change Convex ℝ (if hj'' : j ∈ Fidx then Metric.ball (x.val j) (ε ⟨j, hj''⟩) else Set.univ)
    simp only [hj', ↓reduceDIte]
    exact convex_ball _ _
  let V' : Set Space := Subtype.val ⁻¹' B
  have hV'o : IsOpen V' := hBo.preimage continuous_subtypeVal
  have hV'U : V' ⊆ U := fun y hy ↦ by rw [← hWU]; exact hBW hy
  have hconvV' : Convex ℝ (Subtype.val '' V') := by
    have heq : Subtype.val '' V' = K ∩ B := by
      ext z
      simp only [V', mem_image, mem_preimage, mem_inter_iff, Subtype.exists]
      exact ⟨fun ⟨a, ha, haB, haz⟩ ↦ haz ▸ ⟨ha, haB⟩,
        fun ⟨hzK, hzB⟩ ↦ ⟨z, hzK, hzB, rfl⟩⟩
    rw [heq]; exact convex_K.inter hBconv
  exact ⟨V', hV'o, hxB, hV'U, injectivelyPathConnected_of_convex hconvV'⟩

/-! ### Separability -/

private abbrev RatSimplexList :=
  {l : List (ℕ × ℚ) // (∀ p ∈ l, 0 ≤ p.2) ∧ (l.map Prod.snd).sum ≤ 1}

private theorem sum_ratSimplexList_le (l : List (ℕ × ℚ)) (hl : ∀ p ∈ l, 0 ≤ p.2) :
    ∑ n ∈ (l.map Prod.fst).toFinset,
      ∑ p ∈ (l.filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) ≤
      ((l.map Prod.snd).sum : ℝ) := by
  induction l with
  | nil => simp only [List.map_nil, List.toFinset_nil, List.filter_nil, Finset.sum_empty,
      Finset.sum_const_zero, List.sum_nil, Rat.cast_zero, Std.le_refl]
  | cons a t ih =>
    have ha0 : (0 : ℝ) ≤ (a.2 : ℝ) := by exact_mod_cast hl a (List.mem_cons_self ..)
    have ht : ∀ p ∈ t, 0 ≤ p.2 := fun p hp ↦ hl p (List.mem_cons_of_mem _ hp)
    have hih := ih ht
    simp only [List.map_cons, List.sum_cons, Rat.cast_add]
    have hstep : ∑ n ∈ (a.1 :: t.map Prod.fst).toFinset,
        ∑ p ∈ ((a :: t).filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) ≤
        (a.2 : ℝ) + ∑ n ∈ (t.map Prod.fst).toFinset,
          ∑ p ∈ (t.filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) := by
      rw [List.toFinset_cons]
      have hterm : ∀ n : ℕ,
          ∑ p ∈ ((a :: t).filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) ≤
          (if a.1 = n then (a.2 : ℝ) else 0) +
            ∑ p ∈ (t.filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) := by
        intro n
        by_cases han : a.1 = n
        · subst han
          simp only [List.filter_cons, beq_self_eq_true, ↓reduceIte, List.toFinset_cons]
          by_cases hmem : a ∈ (t.filter (fun p ↦ p.1 == a.1)).toFinset
          · rw [Finset.insert_eq_of_mem hmem]; linarith
          · rw [Finset.sum_insert hmem]
        · simp only [List.filter_cons, beq_eq_false_iff_ne.mpr han, han,
            Bool.false_eq_true, ↓reduceIte, zero_add]
          exact le_rfl
      have h1 : ∑ n ∈ insert a.1 (t.map Prod.fst).toFinset,
          ∑ p ∈ ((a :: t).filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) ≤
          ∑ n ∈ insert a.1 (t.map Prod.fst).toFinset,
            ((if a.1 = n then (a.2 : ℝ) else 0) +
              ∑ p ∈ (t.filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ)) :=
        Finset.sum_le_sum fun n _ ↦ hterm n
      rw [Finset.sum_add_distrib] at h1
      refine h1.trans ?_
      have hsum_ite : ∑ n ∈ insert a.1 (t.map Prod.fst).toFinset,
          (if a.1 = n then (a.2 : ℝ) else 0) = (a.2 : ℝ) := by
        rw [Finset.sum_ite_eq]; simp only [Finset.mem_insert, List.mem_toFinset, List.mem_map,
            Prod.exists, exists_and_right, exists_eq_right, true_or, ↓reduceIte]
      have hsum_rest : ∑ n ∈ insert a.1 (t.map Prod.fst).toFinset,
          ∑ p ∈ (t.filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) =
          ∑ n ∈ (t.map Prod.fst).toFinset,
            ∑ p ∈ (t.filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ) := by
        by_cases ha_in : a.1 ∈ (t.map Prod.fst).toFinset
        · rw [Finset.insert_eq_of_mem ha_in]
        · rw [Finset.sum_insert ha_in]
          have hz : ∑ p ∈ (t.filter (fun p ↦ p.1 == a.1)).toFinset, (p.2 : ℝ) = 0 := by
            apply Finset.sum_eq_zero; intro p hp
            have h1 := List.mem_filter.mp (List.mem_toFinset.mp hp)
            exact (ha_in (List.mem_toFinset.mpr (List.mem_map.mpr
              ⟨p, h1.1, beq_iff_eq.mp h1.2⟩))).elim
          rw [hz, zero_add]
      rw [hsum_ite, hsum_rest]
    linarith

private def mkFinRat (q : RatSimplexList) : FinSimplex :=
  { supp := (q.val.map Prod.fst).toFinset
    val := fun n ↦ ∑ p ∈ (q.val.filter (fun p ↦ p.1 == n)).toFinset, (p.2 : ℝ)
    nonneg := fun n ↦ Finset.sum_nonneg fun p hp ↦ by
      have hpm : p ∈ q.val := (List.mem_filter.mp (List.mem_toFinset.mp hp)).1
      exact_mod_cast q.property.1 p hpm
    zero_outside := fun n hn ↦ by
      apply Finset.sum_eq_zero
      intro p hp
      have h1 := List.mem_filter.mp (List.mem_toFinset.mp hp)
      have heq : p.1 = n := beq_iff_eq.mp h1.2
      exact (hn (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, h1.1, heq⟩))).elim
    sum_le := by
      have h1 := sum_ratSimplexList_le q.val q.property.1
      have h2 : ((q.val.map Prod.snd).sum : ℝ) ≤ 1 := by exact_mod_cast q.property.2
      exact h1.trans h2 }

theorem separable : SeparableSpace Space := by
  classical
  have : Countable RatSimplexList := Subtype.countable
  let D : Set Space := range fun q : RatSimplexList ↦
    (⟨eval (mkFinRat q), subset_closure (mem_range_self (mkFinRat q))⟩ : Space)
  refine ⟨⟨D, countable_range _, dense_iff_inter_open.mpr fun U hUo ⟨x, hxU⟩ ↦ ?_⟩⟩
  obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo
  have hxW : x.val ∈ W := by rwa [← hWU] at hxU
  obtain ⟨f, hfW⟩ := mem_closure_iff.mp x.property W hWo hxW
  obtain ⟨f, rfl⟩ := hfW.2
  obtain ⟨Fidx, T, hTo, hIW⟩ := isOpen_pi_iff.mp hWo (eval f) hfW.1
  have hex : ∀ j : Fidx, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (eval f j.val) ε ⊆ T j.val := fun j ↦
    Metric.isOpen_iff.mp (hTo j.val j.property).1 (eval f j.val) (hTo j.val j.property).2
  choose ε hεpos hεsub using hex
  let δ : ℝ := if hne : Fidx.Nonempty then (Fidx.attach.inf' (by
    obtain ⟨j, hj⟩ := hne; exact ⟨⟨j, hj⟩, Finset.mem_attach _ _⟩) ε) else 1
  have hδpos : 0 < δ := by
    dsimp only [δ]
    split_ifs with hne
    · exact (Finset.lt_inf'_iff _).mpr fun j _ ↦ hεpos j
    · exact zero_lt_one
  have hδle : ∀ j : Fidx, δ ≤ ε j := fun j ↦ by
    dsimp only [δ]
    have hne : Fidx.Nonempty := ⟨j.val, j.property⟩
    simp only [hne, ↓reduceDIte]
    exact Finset.inf'_le ε (Finset.mem_attach _ j)
  let N : ℝ := (f.supp.card : ℝ) + 1
  have hNpos : 0 < N := by positivity
  have hrat : ∀ n : ℕ, ∃ r : ℚ, 0 ≤ r ∧ (r : ℝ) ≤ f.val n ∧ f.val n - (r : ℝ) < δ / N := by
    intro n
    by_cases h0 : f.val n = 0
    · refine ⟨0, le_rfl, by simp only [Rat.cast_zero, h0, Std.le_refl], ?_⟩
      rw [h0, Rat.cast_zero, sub_zero]
      exact div_pos hδpos hNpos
    · have hfpos : 0 < f.val n := lt_of_le_of_ne (f.nonneg n) (Ne.symm h0)
      have hlt : max 0 (f.val n - δ / N) < f.val n :=
        max_lt hfpos (sub_lt_self _ (div_pos hδpos hNpos))
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
      exact ⟨r, by exact_mod_cast (le_max_left 0 _).trans hr1.le, hr2.le,
        by linarith [le_max_right 0 (f.val n - δ / N)]⟩
  choose r hr0 hrle hrclose using hrat
  let l : List (ℕ × ℚ) := f.supp.toList.map fun n ↦ (n, r n)
  have hl_nonneg : ∀ p ∈ l, 0 ≤ p.2 := by
    intro p hp
    obtain ⟨n, _, rfl⟩ := List.mem_map.mp hp
    exact hr0 n
  have hl_sum : (l.map Prod.snd).sum ≤ 1 := by
    have hcast : ((l.map Prod.snd).sum : ℝ) ≤ 1 := by
      have heq : (l.map Prod.snd) = f.supp.toList.map r := by simp only [List.map_map,
          List.map_inj_left, Finset.mem_toList, Function.comp_apply, implies_true, l]
      have hsum_eq : (f.supp.toList.map r).sum = ∑ n ∈ f.supp, r n := by simp only [
          Finset.sum_map_toList]
      rw [heq, hsum_eq]
      push_cast
      exact (Finset.sum_le_sum fun n _ ↦ hrle n).trans f.sum_le
    exact_mod_cast hcast
  let q : RatSimplexList := ⟨l, hl_nonneg, hl_sum⟩
  have hval_eq : ∀ n : ℕ, (mkFinRat q).val n = if n ∈ f.supp then (r n : ℝ) else 0 := by
    intro n
    by_cases hn : n ∈ f.supp
    · simp only [hn, ↓reduceIte, mkFinRat]
      have hfilt : (l.filter (fun p ↦ p.1 == n)).toFinset = {(n, r n)} := by
        ext p
        simp only [List.mem_toFinset, List.mem_filter, beq_iff_eq, Finset.mem_singleton, l,
          List.mem_map, Finset.mem_toList]
        constructor
        · rintro ⟨⟨m, _, rfl⟩, rfl⟩; rfl
        · rintro rfl; exact ⟨⟨n, hn, rfl⟩, rfl⟩
      rw [hfilt, Finset.sum_singleton]
    · simp only [hn, ↓reduceIte, mkFinRat]
      apply Finset.sum_eq_zero
      intro p hp
      have h1 := List.mem_filter.mp (List.mem_toFinset.mp hp)
      obtain ⟨m, hm, rfl⟩ := List.mem_map.mp h1.1
      have hmn : m = n := beq_iff_eq.mp h1.2
      exact (hn (hmn ▸ Finset.mem_toList.mp hm)).elim
  have hsupp_eq : (mkFinRat q).supp = f.supp := by
    ext n
    change n ∈ (List.map Prod.fst l).toFinset ↔ n ∈ f.supp
    simp only [l, List.mem_toFinset, List.mem_map, Finset.mem_toList]
    constructor
    · rintro ⟨_, ⟨m, hm, rfl⟩, rfl⟩; exact hm
    · intro hn; exact ⟨(n, r n), ⟨n, hn, rfl⟩, rfl⟩
  have hclose : eval (mkFinRat q) ∈ W := by
    refine hIW fun j hj ↦ hεsub ⟨j, hj⟩ ?_
    rw [Metric.mem_ball, Real.dist_eq]
    cases j with
    | inl n =>
      change |(mkFinRat q).val n - f.val n| < ε ⟨.inl n, hj⟩
      rw [hval_eq n]
      by_cases hn : n ∈ f.supp
      · simp only [hn, ↓reduceIte]
        rw [abs_of_nonpos (sub_nonpos.mpr (hrle n)), neg_sub]
        have hlt : δ / N ≤ δ := by
          rw [div_le_iff₀ hNpos]
          have : (1 : ℝ) ≤ N := by dsimp only [N]; linarith
          nlinarith
        exact (hrclose n).trans_le (hlt.trans (hδle ⟨.inl n, hj⟩))
      · simp only [hn, ↓reduceIte]
        rw [f.zero_outside n hn, sub_self, abs_zero]
        exact hεpos ⟨.inl n, hj⟩
    | inr A =>
      change |∑ n ∈ (mkFinRat q).supp.filter (· ∈ A.val), (mkFinRat q).val n -
        ∑ n ∈ f.supp.filter (· ∈ A.val), f.val n| < ε ⟨.inr A, hj⟩
      rw [hsupp_eq, ← Finset.sum_sub_distrib]
      have hnonpos : ∑ n ∈ f.supp.filter (· ∈ A.val), ((mkFinRat q).val n - f.val n) ≤ 0 :=
        Finset.sum_nonpos fun n hn ↦ by
          have hn' : n ∈ f.supp := (Finset.mem_filter.mp hn).1
          rw [hval_eq n]; simp only [hn', ↓reduceIte]
          exact sub_nonpos.mpr (hrle n)
      rw [abs_of_nonpos hnonpos, ← Finset.sum_neg_distrib]
      have hbound : ∑ n ∈ f.supp.filter (· ∈ A.val), -((mkFinRat q).val n - f.val n) ≤
          ((f.supp.filter (· ∈ A.val)).card : ℝ) * (δ / N) := by
        calc ∑ n ∈ f.supp.filter (· ∈ A.val), -((mkFinRat q).val n - f.val n)
            ≤ ∑ _n ∈ f.supp.filter (· ∈ A.val), (δ / N) := by
              refine Finset.sum_le_sum fun n hn ↦ ?_
              have hn' : n ∈ f.supp := (Finset.mem_filter.mp hn).1
              rw [hval_eq n]; simp only [hn', ↓reduceIte, neg_sub]
              exact (hrclose n).le
          _ = ((f.supp.filter (· ∈ A.val)).card : ℝ) * (δ / N) := by simp only [Finset.sum_const,
              nsmul_eq_mul]
      have hcard_le : ((f.supp.filter (· ∈ A.val)).card : ℝ) < N := by
        have h1 : (f.supp.filter (· ∈ A.val)).card ≤ f.supp.card :=
          Finset.card_le_card (Finset.filter_subset _ _)
        have h2 : ((f.supp.filter (· ∈ A.val)).card : ℝ) ≤ (f.supp.card : ℝ) := by
          exact_mod_cast h1
        dsimp only [N]; linarith
      have hmul_lt : ((f.supp.filter (· ∈ A.val)).card : ℝ) * (δ / N) < δ := by
        calc ((f.supp.filter (· ∈ A.val)).card : ℝ) * (δ / N)
            < N * (δ / N) := mul_lt_mul_of_pos_right hcard_le (div_pos hδpos hNpos)
          _ = δ := mul_div_cancel₀ δ hNpos.ne'
      exact (hbound.trans_lt hmul_lt).trans_le (hδle ⟨.inr A, hj⟩)
  exact ⟨⟨eval (mkFinRat q), subset_closure (mem_range_self (mkFinRat q))⟩,
    by rw [← hWU]; exact hclose, ⟨q, rfl⟩⟩

/-! ### The `ℓ¹`-excess inequality and countable excess support -/

private theorem K_nonneg {x : V} (hx : x ∈ K) (j : J) : 0 ≤ x j :=
  (K_subset_cube hx j trivial).1

private theorem K_le_one {x : V} (hx : x ∈ K) (j : J) : x j ≤ 1 :=
  (K_subset_cube hx j trivial).2

private theorem sum_nat_le_one {x : V} (hx : x ∈ K) (E : Finset ℕ) :
    ∑ n ∈ E, x (.inl n) ≤ 1 := by
  let g : V → ℝ := fun y ↦ ∑ n ∈ E, y (.inl n)
  have hgc : Continuous g := continuous_sum_finset E _ fun n _ ↦ continuous_apply (Sum.inl n)
  have hcl : IsClosed {y : V | g y ≤ 1} := isClosed_le hgc continuous_const
  refine hcl.closure_subset_iff.mpr ?_ hx
  rintro _ ⟨f, rfl⟩
  change ∑ n ∈ E, f.val n ≤ 1
  have hle : ∑ n ∈ E, f.val n ≤ ∑ n ∈ E ∪ f.supp, f.val n :=
    Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left fun n _ _ ↦ f.nonneg n
  have heq : ∑ n ∈ E ∪ f.supp, f.val n = ∑ n ∈ f.supp, f.val n :=
    (Finset.sum_subset Finset.subset_union_right fun n _ hn ↦ f.zero_outside n hn).symm
  exact hle.trans (heq.le.trans f.sum_le)

private theorem summable_nat {x : V} (hx : x ∈ K) : Summable (fun n ↦ x (.inl n)) :=
  summable_of_sum_le (fun n ↦ K_nonneg hx (.inl n)) fun E ↦ sum_nat_le_one hx E

private theorem tsum_nat_le_one {x : V} (hx : x ∈ K) : ∑' n, x (.inl n) ≤ 1 :=
  Real.tsum_le_of_sum_range_le (fun n ↦ K_nonneg hx (.inl n)) fun _ ↦ sum_nat_le_one hx _

open Classical in
/-- The sum of the `ℕ`-coordinates of `x` along a member `A` of the MAD family. -/
def natSum (x : V) (A : ↥madFamily) : ℝ :=
  ∑' n : ℕ, if n ∈ A.val then x (.inl n) else 0

/-- The excess coordinate of `x` at `A ∈ madFamily`. -/
def excess (x : V) (A : ↥madFamily) : ℝ :=
  x (.inr A) - natSum x A

open Classical in
private theorem summable_nat_indicator {x : V} (hx : x ∈ K) (A : Set ℕ) :
    Summable (fun n ↦ if n ∈ A then x (.inl n) else 0) :=
  Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact K_nonneg hx (.inl n); exact le_rfl])
    (fun n ↦ by split_ifs <;> [exact le_rfl; exact K_nonneg hx (.inl n)]) (summable_nat hx)

open Classical in
private theorem sum_filter_le_inr {x : V} (hx : x ∈ K) (A : ↥madFamily) (E : Finset ℕ) :
    ∑ n ∈ E.filter (· ∈ A.val), x (.inl n) ≤ x (.inr A) := by
  let g : V → ℝ := fun y ↦ ∑ n ∈ E.filter (· ∈ A.val), y (.inl n)
  have hgc : Continuous g := continuous_sum_finset _ _ fun n _ ↦ continuous_apply (Sum.inl n)
  have hcl : IsClosed {y : V | g y ≤ y (Sum.inr A)} :=
    isClosed_le hgc (continuous_apply (Sum.inr A))
  refine hcl.closure_subset_iff.mpr ?_ hx
  rintro _ ⟨f, rfl⟩
  change ∑ n ∈ E.filter (· ∈ A.val), f.val n ≤ eval f (.inr A)
  rw [eval_inr_eq_of_subset (S := E ∪ f.supp) Finset.subset_union_right A]
  exact Finset.sum_le_sum_of_subset_of_nonneg
    (Finset.filter_subset_filter _ Finset.subset_union_left) fun n _ _ ↦ f.nonneg n

private theorem excess_nonneg {x : V} (hx : x ∈ K) (A : ↥madFamily) : 0 ≤ excess x A := by
  classical
  unfold excess natSum
  suffices h : ∑' n, (if n ∈ A.val then x (.inl n) else 0) ≤ x (.inr A) by linarith
  refine Real.tsum_le_of_sum_range_le
    (fun n ↦ by split_ifs <;> [exact K_nonneg hx (.inl n); exact le_rfl]) fun N ↦ ?_
  rw [← Finset.sum_filter]
  exact sum_filter_le_inr hx A (Finset.range N)

private theorem finite_overlap_of_finset (F : Finset ↥madFamily) :
    ∃ E : Finset ℕ, ∀ A ∈ F, ∀ B ∈ F, A ≠ B → ∀ n ∈ A.val, n ∈ B.val → n ∈ E := by
  classical
  have hpair : ∀ p : F × F, Set.Finite {n : ℕ | p.1 ≠ p.2 ∧ n ∈ p.1.val.val ∧ n ∈ p.2.val.val} := by
    rintro ⟨A, B⟩
    by_cases hAB : A = B
    · simp only [hAB, ne_eq, not_true_eq_false, and_self, false_and, ofPred_false, finite_empty]
    · have hne : A.val.val ≠ B.val.val := fun h ↦ hAB (Subtype.ext (Subtype.ext h))
      have hf := isMaximalAlmostDisjoint_madFamily.finite_inter A.val.property B.val.property hne
      exact hf.subset fun n hn ↦ ⟨hn.2.1, hn.2.2⟩
  let S : Set ℕ := ⋃ p : F × F, {n : ℕ | p.1 ≠ p.2 ∧ n ∈ p.1.val.val ∧ n ∈ p.2.val.val}
  have hSfin : S.Finite := Set.finite_iUnion hpair
  refine ⟨hSfin.toFinset, fun A hAF B hBF hAB n hnA hnB ↦ ?_⟩
  rw [Set.Finite.mem_toFinset]
  exact mem_iUnion.mpr ⟨(⟨A, hAF⟩, ⟨B, hBF⟩), fun h ↦ hAB (congrArg Subtype.val h), hnA, hnB⟩

open Classical in
private theorem master_finset_ineq {x : V} (hx : x ∈ K) (F : Finset ↥madFamily) (E : Finset ℕ)
    (hE : ∀ A ∈ F, ∀ B ∈ F, A ≠ B → ∀ n ∈ A.val, n ∈ B.val → n ∈ E) :
    ∑ n ∈ E, x (.inl n) +
      ∑ A ∈ F, (x (.inr A) - ∑ n ∈ E.filter (· ∈ A.val), x (.inl n)) ≤ 1 := by
  let g : V → ℝ := fun y ↦ ∑ n ∈ E, y (.inl n) +
    ∑ A ∈ F, (y (.inr A) - ∑ n ∈ E.filter (· ∈ A.val), y (.inl n))
  have hgc : Continuous g := by
    refine (continuous_sum_finset E _ fun _ _ ↦ continuous_apply _).add
      (continuous_sum_finset F _ fun A _ ↦ (continuous_apply _).sub
        (continuous_sum_finset _ _ fun _ _ ↦ continuous_apply _))
  have hcl : IsClosed {y : V | g y ≤ 1} := isClosed_le hgc continuous_const
  refine hcl.closure_subset_iff.mpr ?_ hx
  rintro _ ⟨f, rfl⟩
  change ∑ n ∈ E, f.val n +
    ∑ A ∈ F, (eval f (.inr A) - ∑ n ∈ E.filter (· ∈ A.val), f.val n) ≤ 1
  let S := E ∪ f.supp
  have hterm : ∀ A ∈ F,
      eval f (.inr A) - ∑ n ∈ E.filter (· ∈ A.val), f.val n =
        ∑ n ∈ (S \ E).filter (· ∈ A.val), f.val n := by
    intro A _
    rw [eval_inr_eq_of_subset (S := S) Finset.subset_union_right A]
    have hsplit : S.filter (· ∈ A.val) = E.filter (· ∈ A.val) ∪ (S \ E).filter (· ∈ A.val) := by
      ext n; simp only [Finset.mem_filter, Finset.mem_union, Finset.mem_sdiff, S]; tauto
    have hdisj : Disjoint (E.filter (· ∈ A.val)) ((S \ E).filter (· ∈ A.val)) :=
      Finset.disjoint_left.mpr fun n h1 h2 ↦ (Finset.mem_sdiff.mp (Finset.mem_filter.mp h2).1).2
        (Finset.mem_filter.mp h1).1
    rw [hsplit, Finset.sum_union hdisj, add_sub_cancel_left]
  rw [Finset.sum_congr rfl hterm]
  have hpw : (F : Set ↥madFamily).PairwiseDisjoint (fun A ↦ (S \ E).filter (· ∈ A.val)) := by
    intro A hAF B hBF hAB
    exact Finset.disjoint_left.mpr fun n h1 h2 ↦
      (Finset.mem_sdiff.mp (Finset.mem_filter.mp h1).1).2
        (hE A hAF B hBF hAB n (Finset.mem_filter.mp h1).2 (Finset.mem_filter.mp h2).2)
  rw [← Finset.sum_biUnion hpw]
  have hdisjE : Disjoint E (F.biUnion fun A ↦ (S \ E).filter (· ∈ A.val)) :=
    Finset.disjoint_left.mpr fun n hnE h2 ↦ by
      obtain ⟨_, _, h3⟩ := Finset.mem_biUnion.mp h2
      exact (Finset.mem_sdiff.mp (Finset.mem_filter.mp h3).1).2 hnE
  rw [← Finset.sum_union hdisjE]
  have hsubS : E ∪ F.biUnion (fun A ↦ (S \ E).filter (· ∈ A.val)) ⊆ S := by
    refine Finset.union_subset Finset.subset_union_left (Finset.biUnion_subset.mpr fun A _ ↦ ?_)
    exact (Finset.filter_subset _ _).trans Finset.sdiff_subset
  calc ∑ n ∈ E ∪ F.biUnion (fun A ↦ (S \ E).filter (· ∈ A.val)), f.val n
      ≤ ∑ n ∈ S, f.val n :=
        Finset.sum_le_sum_of_subset_of_nonneg hsubS fun n _ _ ↦ f.nonneg n
    _ = ∑ n ∈ f.supp, f.val n :=
        (Finset.sum_subset Finset.subset_union_right fun n _ hn ↦ f.zero_outside n hn).symm
    _ ≤ 1 := f.sum_le

private theorem sum_excess_le_one {x : V} (hx : x ∈ K) (F : Finset ↥madFamily) :
    (∑' n, x (.inl n)) + ∑ A ∈ F, excess x A ≤ 1 := by
  classical
  obtain ⟨E₀, hE₀⟩ := finite_overlap_of_finset F
  let M : ℕ := E₀.sup id + 1
  have hE₀sub : ∀ N ≥ M, E₀ ⊆ Finset.range N := fun N hN n hn ↦ by
    rw [Finset.mem_range]
    have hle : n ≤ E₀.sup id := Finset.le_sup (f := id) hn
    omega
  have hseq_le : ∀ᶠ N in atTop,
      ∑ n ∈ Finset.range N, x (.inl n) +
        ∑ A ∈ F, (x (.inr A) - ∑ n ∈ (Finset.range N).filter (· ∈ A.val), x (.inl n)) ≤ 1 := by
    filter_upwards [eventually_ge_atTop M] with N hN
    exact master_finset_ineq hx F (Finset.range N)
      fun A hAF B hBF hAB n hnA hnB ↦ hE₀sub N hN (hE₀ A hAF B hBF hAB n hnA hnB)
  have ht1 : Tendsto (fun N ↦ ∑ n ∈ Finset.range N, x (.inl n)) atTop (𝓝 (∑' n, x (.inl n))) :=
    (summable_nat hx).hasSum.tendsto_sum_nat
  have ht2 : Tendsto
      (fun N ↦ ∑ A ∈ F, (x (.inr A) - ∑ n ∈ (Finset.range N).filter (· ∈ A.val), x (.inl n)))
      atTop (𝓝 (∑ A ∈ F, excess x A)) := by
    refine tendsto_sum_finset F _ _ fun A _ ↦ tendsto_const_nhds.sub ?_
    have hsum : Tendsto (fun N ↦ ∑ n ∈ Finset.range N, if n ∈ A.val then x (.inl n) else 0)
        atTop (𝓝 (natSum x A)) := (summable_nat_indicator hx A.val).hasSum.tendsto_sum_nat
    simpa only [Finset.sum_filter] using hsum
  exact le_of_tendsto (ht1.add ht2) hseq_le

/-- The set of MAD family members where `x` has strictly positive excess. -/
def excessSupp (x : V) : Set ↥madFamily := {A | 0 < excess x A}

private theorem countable_excessSupp {x : V} (hx : x ∈ K) : (excessSupp x).Countable := by
  have heq : excessSupp x = ⋃ k : ℕ, {A : ↥madFamily | (1 : ℝ) / ((k : ℝ) + 1) ≤ excess x A} := by
    ext A
    simp only [excessSupp, mem_ofPred_eq, mem_iUnion]
    constructor
    · intro hpos
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
      exact ⟨k, hk.le⟩
    · rintro ⟨k, hk⟩
      exact lt_of_lt_of_le (by positivity) hk
  rw [heq]
  refine countable_iUnion fun k ↦ Set.Finite.countable ?_
  by_contra hinf
  have hInf : {A : ↥madFamily | (1 : ℝ) / ((k : ℝ) + 1) ≤ excess x A}.Infinite := hinf
  obtain ⟨F, hFsub, hFcard⟩ := hInf.exists_subset_card_eq (k + 2)
  have h1 : ((k : ℝ) + 2) * ((1 : ℝ) / ((k : ℝ) + 1)) ≤ ∑ A ∈ F, excess x A := by
    calc ((k : ℝ) + 2) * ((1 : ℝ) / ((k : ℝ) + 1))
        = (F.card : ℝ) * ((1 : ℝ) / ((k : ℝ) + 1)) := by rw [hFcard]; push_cast; ring
      _ = ∑ _A ∈ F, ((1 : ℝ) / ((k : ℝ) + 1)) := by simp only [one_div, Finset.sum_const,
          nsmul_eq_mul]
      _ ≤ ∑ A ∈ F, excess x A := Finset.sum_le_sum fun A hA ↦ hFsub hA
  have h2 : ∑ A ∈ F, excess x A ≤ 1 := by
    have hnat : 0 ≤ ∑' n, x (.inl n) := tsum_nonneg fun n ↦ K_nonneg hx (.inl n)
    linarith [sum_excess_le_one hx F]
  have h3 : (1 : ℝ) < ((k : ℝ) + 2) * ((1 : ℝ) / ((k : ℝ) + 1)) := by
    rw [mul_one_div, one_lt_div (by positivity)]
    linarith
  linarith

/-! ### Cardinality continuum -/

theorem card : #Space = 𝔠 := by
  classical
  apply le_antisymm
  · let C := (ℕ → ℝ) × (ℕ → Option (↥madFamily × ℝ))
    have hC : #C ≤ 𝔠 := by
      have h1 : #(ℕ → ℝ) = 𝔠 := by
        rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_real, lift_id, lift_id,
          continuum_power_aleph0]
      have h2 : #(Option (↥madFamily × ℝ)) ≤ 𝔠 := by
        rw [mk_option, mk_prod, lift_id, lift_id, mk_madFamily, mk_real, continuum_mul_self]
        exact add_le_of_le aleph0_le_continuum le_rfl (one_le_aleph0.trans aleph0_le_continuum)
      have h3 : #(ℕ → Option (↥madFamily × ℝ)) ≤ 𝔠 := by
        rw [Cardinal.mk_arrow, Cardinal.mk_nat, lift_id, lift_id]
        exact (power_le_power_right h2).trans continuum_power_aleph0.le
      rw [mk_prod, lift_id, lift_id, h1]
      exact mul_le_of_le aleph0_le_continuum le_rfl h3
    have hex : ∀ x : Space, ∃ g : ℕ → Option (↥madFamily × ℝ),
        ∀ A : ↥madFamily, A ∈ excessSupp x.val → ∃ k : ℕ, g k = some (A, excess x.val A) := by
      intro x
      have hcnt : (excessSupp x.val).Countable := countable_excessSupp x.property
      by_cases hemp : (excessSupp x.val).Nonempty
      · have : Countable (excessSupp x.val) := hcnt.to_subtype
        have : Nonempty (excessSupp x.val) := hemp.to_subtype
        obtain ⟨e, he⟩ := exists_surjective_nat (excessSupp x.val)
        refine ⟨fun k ↦ some ((e k).val, excess x.val (e k).val), fun A hA ↦ ?_⟩
        obtain ⟨k, hk⟩ := he ⟨A, hA⟩
        exact ⟨k, by dsimp only; rw [hk]⟩
      · refine ⟨fun _ ↦ none, fun A hA ↦ (hemp ⟨A, hA⟩).elim⟩
    choose enc henc using hex
    let Φ : Space → C := fun x ↦ (fun n ↦ x.val (.inl n), fun k ↦
      match enc x k with
      | none => none
      | some (A, _) => if A ∈ excessSupp x.val then some (A, excess x.val A) else none)
    have hΦinj : Function.Injective Φ := by
      intro x y hxy
      have hnat : ∀ n : ℕ, x.val (.inl n) = y.val (.inl n) := fun n ↦
        congrFun (congrArg Prod.fst hxy) n
      have hns : ∀ A : ↥madFamily, natSum x.val A = natSum y.val A := fun A ↦ by
        simp only [natSum, hnat]
      have hpair : ∀ k, (Φ x).2 k = (Φ y).2 k := fun k ↦ congrFun (congrArg Prod.snd hxy) k
      have hexc : ∀ A : ↥madFamily, excess x.val A = excess y.val A := by
        intro A
        by_cases hxA : A ∈ excessSupp x.val
        · obtain ⟨k, hk⟩ := henc x A hxA
          have h1 : (Φ x).2 k = some (A, excess x.val A) := by
            simp only [Φ, hk, hxA, ↓reduceIte]
          rw [hpair k] at h1
          dsimp only [Φ] at h1
          cases hyk : enc y k with
          | none => simp only [hyk, reduceCtorEq] at h1
          | some p =>
            simp only [hyk] at h1
            split_ifs at h1 with hp
            · have h2 := Option.some.inj h1
              have hAeq : p.1 = A := congrArg Prod.fst h2
              have hveq : excess y.val p.1 = excess x.val A := congrArg Prod.snd h2
              rw [hAeq] at hveq; exact hveq.symm
        · by_cases hyA : A ∈ excessSupp y.val
          · obtain ⟨k, hk⟩ := henc y A hyA
            have h1 : (Φ y).2 k = some (A, excess y.val A) := by
              simp only [Φ, hk, hyA, ↓reduceIte]
            rw [← hpair k] at h1
            dsimp only [Φ] at h1
            cases hxk : enc x k with
            | none => simp only [hxk, reduceCtorEq] at h1
            | some p =>
              simp only [hxk] at h1
              split_ifs at h1 with hp
              · have h2 := Option.some.inj h1
                have hAeq : p.1 = A := congrArg Prod.fst h2
                exact (hxA (hAeq ▸ hp)).elim
          · have h1 : excess x.val A = 0 :=
              le_antisymm (not_lt.mp hxA) (excess_nonneg x.property A)
            have h2 : excess y.val A = 0 :=
              le_antisymm (not_lt.mp hyA) (excess_nonneg y.property A)
            rw [h1, h2]
      apply Subtype.ext
      funext j
      cases j with
      | inl n => exact hnat n
      | inr A =>
        have h1 := hexc A
        have h2 := hns A
        unfold excess at h1
        linarith
    exact (mk_le_of_injective hΦinj).trans hC
  · let emb : I → Space := fun t ↦
      ⟨eval { supp := {0}
              val := fun n ↦ if n = 0 then (t : ℝ) else 0
              nonneg := fun n ↦ by split_ifs <;> [exact t.property.1; exact le_rfl]
              zero_outside := fun n hn ↦ by simp only [Finset.mem_singleton.not.mp hn, ↓reduceIte]
              sum_le := by simp [t.property.2] },
        subset_closure (mem_range_self _)⟩
    have hinj : Function.Injective emb := fun t₁ t₂ h ↦ Subtype.ext (by
      have := congrFun (congrArg Subtype.val h) (.inl 0)
      simpa only [eval, ↓reduceIte, emb] using this)
    have hI : #I = 𝔠 := Cardinal.mk_Icc_real zero_lt_one
    rw [← hI]
    exact mk_le_of_injective hinj

/-! ### Sequential compactness -/

private theorem exists_subseq_countable_coords {α : Type*} [Countable α]
    (f : ℕ → α → I) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ a : α, ∃ l : I, Tendsto (fun k ↦ f (φ k) a) atTop (𝓝 l) := by
  have : CompactSpace (α → I) := inferInstance
  have : FirstCountableTopology (α → I) := inferInstance
  obtain ⟨l, _, φ, hφ, ht⟩ :=
    isCompact_univ.isSeqCompact (x := f) fun _ ↦ mem_univ _
  exact ⟨φ, hφ, fun a ↦ ⟨l a, (tendsto_pi_nhds.mp ht) a⟩⟩

private theorem limsup_comp_le {f : ℕ → ℝ} (hf0 : ∀ k, 0 ≤ f k) (hf1 : ∀ k, f k ≤ 1)
    {sub : ℕ → ℕ} (hsub : StrictMono sub) :
    Filter.limsup (f ∘ sub) atTop ≤ Filter.limsup f atTop := by
  have hba : IsBoundedUnder (· ≤ ·) atTop f :=
    ⟨1, eventually_map.mpr (Eventually.of_forall hf1)⟩
  have hbb : IsCoboundedUnder (· ≤ ·) atTop (f ∘ sub) :=
    isCoboundedUnder_le_of_le atTop fun k ↦ hf0 (sub k)
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  have hev : ∀ᶠ k in atTop, f k < Filter.limsup f atTop + ε :=
    eventually_lt_of_limsup_lt (lt_add_of_pos_right _ hε) hba
  have hev' : ∀ᶠ k in atTop, f (sub k) ≤ Filter.limsup f atTop + ε :=
    (hsub.tendsto_atTop.eventually hev).mono fun _ h ↦ h.le
  exact limsup_le_of_le hbb hev'

private theorem tendsto_zero_of_limsup_le_zero {f : ℕ → ℝ} (hf0 : ∀ k, 0 ≤ f k)
    (hf1 : ∀ k, f k ≤ 1) (hle : Filter.limsup f atTop ≤ 0) :
    Tendsto f atTop (𝓝 0) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  have hba : IsBoundedUnder (· ≤ ·) atTop f :=
    ⟨1, eventually_map.mpr (Eventually.of_forall hf1)⟩
  have hev : ∀ᶠ k in atTop, f k < ε :=
    eventually_lt_of_limsup_lt (hle.trans_lt hε) hba
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  exact ⟨N, fun k hk ↦ by
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hf0 k)]
    exact hN k hk⟩

private structure GreedyState (S₀ : Set ↥madFamily) (sumR : ℕ → ↥madFamily → ℝ) where
  ψ : ℕ → ℕ
  ψ_mono : StrictMono ψ
  used : Finset ↥madFamily
  pick : Option ↥madFamily
  c : ℝ
  c_nonneg : 0 ≤ c
  bound : ∀ A, A ∉ S₀ → A ∉ used → Filter.limsup (fun k ↦ sumR (ψ k) A) atTop ≤ 2 * c
  spec : match pick with
    | none => c = 0
    | some A => A ∉ S₀ ∧ A ∈ used ∧ Tendsto (fun k ↦ sumR (ψ k) A) atTop (𝓝 c)

private theorem greedy_step {S₀ : Set ↥madFamily} {sumR : ℕ → ↥madFamily → ℝ}
    (hsumR_bounds : ∀ k A, 0 ≤ sumR k A ∧ sumR k A ≤ 1)
    (ψ : ℕ → ℕ) (hψ : StrictMono ψ) (used : Finset ↥madFamily) :
    ∃ (st : GreedyState S₀ sumR) (sub : ℕ → ℕ),
      StrictMono sub ∧ st.ψ = ψ ∘ sub ∧
      (match st.pick with
       | none => st.used = used
       | some A => A ∉ used ∧ st.used = insert A used) := by
  classical
  let subLimsup (φ : ℕ → ℕ) (A : ↥madFamily) : ℝ := Filter.limsup (fun k ↦ sumR (φ k) A) atTop
  have hba : ∀ (φ : ℕ → ℕ) (A : ↥madFamily),
      IsBoundedUnder (· ≤ ·) atTop (fun k ↦ sumR (φ k) A) := fun φ A ↦
    ⟨1, eventually_map.mpr (Eventually.of_forall fun k ↦ (hsumR_bounds (φ k) A).2)⟩
  have hbb : ∀ (φ : ℕ → ℕ) (A : ↥madFamily),
      IsCoboundedUnder (· ≤ ·) atTop (fun k ↦ sumR (φ k) A) := fun φ A ↦
    isCoboundedUnder_le_of_le atTop fun k ↦ (hsumR_bounds (φ k) A).1
  have hnonneg : ∀ (φ : ℕ → ℕ) (A : ↥madFamily), 0 ≤ subLimsup φ A := fun φ A ↦
    le_limsup_of_le (hba φ A) fun _ hb ↦ by
      obtain ⟨k, hk⟩ := hb.exists; exact (hsumR_bounds (φ k) A).1.trans hk
  have hle1 : ∀ (φ : ℕ → ℕ) (A : ↥madFamily), subLimsup φ A ≤ 1 := fun φ A ↦
    limsup_le_of_le (hbb φ A) (Eventually.of_forall fun k ↦ (hsumR_bounds (φ k) A).2)
  let S := {x : ℝ | ∃ A : ↥madFamily, A ∉ S₀ ∧ A ∉ used ∧ x = subLimsup ψ A}
  let α : ℝ := sSup S
  have hSbd : BddAbove S := ⟨1, by rintro _ ⟨A, _, _, rfl⟩; exact hle1 ψ A⟩
  have hαle : ∀ A, A ∉ S₀ → A ∉ used → subLimsup ψ A ≤ α := fun A h1 h2 ↦
    le_csSup hSbd ⟨A, h1, h2, rfl⟩
  by_cases hαpos : 0 < α
  · have hexA : ∃ A : ↥madFamily, A ∉ S₀ ∧ A ∉ used ∧ α / 2 < subLimsup ψ A := by
      by_contra hall; push Not at hall
      have hSne : S.Nonempty := by
        by_contra hemp
        dsimp only [α] at hαpos
        rw [Set.not_nonempty_iff_eq_empty.mp hemp, Real.sSup_empty] at hαpos
        exact lt_irrefl 0 hαpos
      have hle : α ≤ α / 2 := csSup_le hSne (by rintro _ ⟨A, h1, h2, rfl⟩; exact hall A h1 h2)
      linarith
    obtain ⟨A, hAS₀, hAused, hAgt⟩ := hexA
    let c := subLimsup ψ A
    have hfreq : ∀ n : ℕ, ∃ᶠ k in atTop, |sumR (ψ k) A - c| < 1 / ((n : ℝ) + 1) := by
      intro n
      have h1 : ∃ᶠ k in atTop, c - 1 / ((n : ℝ) + 1) < sumR (ψ k) A :=
        frequently_lt_of_lt_limsup (hbb ψ A) (sub_lt_self c (by positivity))
      have h2 : ∀ᶠ k in atTop, sumR (ψ k) A < c + 1 / ((n : ℝ) + 1) :=
        eventually_lt_of_limsup_lt (lt_add_of_pos_right c (by positivity)) (hba ψ A)
      exact (h1.and_eventually h2).mono fun k ⟨ha, hb⟩ ↦
        abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩
    have hex_next : ∀ (n m : ℕ), ∃ k > m, |sumR (ψ k) A - c| < 1 / ((n : ℝ) + 1) := fun n m ↦ by
      obtain ⟨k, hk1, hk2⟩ := ((hfreq n).and_eventually (eventually_gt_atTop m)).exists
      exact ⟨k, hk2, hk1⟩
    let sub : ℕ → ℕ := Nat.rec (hex_next 0 0).choose fun n prev ↦ (hex_next (n + 1) prev).choose
    have hsubmono : StrictMono sub :=
      strictMono_nat_of_lt_succ fun n ↦ (hex_next (n + 1) (sub n)).choose_spec.1
    have hsubclose : ∀ n, |sumR (ψ (sub n)) A - c| < 1 / ((n : ℝ) + 1) := fun n ↦ by
      cases n with
      | zero => exact (hex_next 0 0).choose_spec.2
      | succ n => exact (hex_next (n + 1) (sub n)).choose_spec.2
    have htend : Tendsto (fun k ↦ sumR (ψ (sub k)) A) atTop (𝓝 c) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun k hk ↦ ?_⟩
      rw [Real.dist_eq]
      have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hk 1)
      exact (hsubclose k).trans (hle.trans_lt hN)
    refine ⟨⟨ψ ∘ sub, hψ.comp hsubmono, insert A used, some A, c, hnonneg ψ A, ?_,
      ⟨hAS₀, Finset.mem_insert_self A used, htend⟩⟩, sub, hsubmono, rfl, ⟨hAused, rfl⟩⟩
    intro B hBS₀ hBins
    have hBused : B ∉ used := fun h ↦ hBins (Finset.mem_insert_of_mem h)
    have hle_comp : subLimsup (ψ ∘ sub) B ≤ subLimsup ψ B :=
      limsup_comp_le (fun k ↦ (hsumR_bounds (ψ k) B).1)
        (fun k ↦ (hsumR_bounds (ψ k) B).2) hsubmono
    exact hle_comp.trans ((hαle B hBS₀ hBused).trans (by linarith))
  · refine ⟨⟨ψ, hψ, used, none, 0, le_rfl, fun B h1 h2 ↦ ?_, rfl⟩, id, strictMono_id, rfl, rfl⟩
    linarith [hαle B h1 h2]

open Classical in
private theorem sumR_finset_le_one {r : ℕ → ℕ → ℝ} (hr0 : ∀ k n, 0 ≤ r k n)
    (hr_sum : ∀ k, Summable (r k)) (hr_le1 : ∀ k, ∑' n, r k n ≤ 1)
    (hr_zero : ∀ n, Tendsto (fun k ↦ r k n) atTop (𝓝 0))
    {F : Finset ↥madFamily} {c : ↥madFamily → ℝ} {d : ℕ → ℕ} (hd : StrictMono d)
    (htend : ∀ A ∈ F, Tendsto (fun k ↦ ∑' n, if n ∈ A.val then r (d k) n else 0) atTop (𝓝 (c A))) :
    ∑ A ∈ F, c A ≤ 1 := by
  obtain ⟨E, hE⟩ := finite_overlap_of_finset F
  have hsum_tend : Tendsto
      (fun k ↦ ∑ A ∈ F, ((∑' n, if n ∈ A.val then r (d k) n else 0) -
        ∑ n ∈ E.filter (· ∈ A.val), r (d k) n))
      atTop (𝓝 (∑ A ∈ F, c A)) := by
    refine tendsto_sum_finset F _ _ fun A hAF ↦ ?_
    have hE0 : Tendsto (fun k ↦ ∑ n ∈ E.filter (· ∈ A.val), r (d k) n) atTop (𝓝 0) := by
      simpa using tendsto_sum_finset (E.filter (· ∈ A.val)) _ _ fun n _ ↦
        (hr_zero n).comp hd.tendsto_atTop
    simpa only [sub_zero] using (htend A hAF).sub hE0
  refine le_of_tendsto hsum_tend (Eventually.of_forall fun k ↦ ?_)
  have hterm : ∀ A ∈ F,
      (∑' n, if n ∈ A.val then r (d k) n else 0) - ∑ n ∈ E.filter (· ∈ A.val), r (d k) n =
        ∑' n, if n ∈ A.val ∧ n ∉ E then r (d k) n else 0 := by
    intro A _
    have hsplit : ∀ n, (if n ∈ A.val then r (d k) n else 0) =
        (if n ∈ A.val ∧ n ∈ E then r (d k) n else 0) +
          (if n ∈ A.val ∧ n ∉ E then r (d k) n else 0) := by
      intro n; by_cases h1 : n ∈ A.val <;> by_cases h2 : n ∈ E <;> simp [h1, h2]
    have hs1 : Summable (fun n ↦ if n ∈ A.val ∧ n ∈ E then r (d k) n else 0) :=
      Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact hr0 (d k) n; exact le_rfl])
        (fun n ↦ by split_ifs <;> [exact le_rfl; exact hr0 (d k) n]) (hr_sum (d k))
    have hs2 : Summable (fun n ↦ if n ∈ A.val ∧ n ∉ E then r (d k) n else 0) :=
      Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact hr0 (d k) n; exact le_rfl])
        (fun n ↦ by split_ifs <;> [exact le_rfl; exact hr0 (d k) n]) (hr_sum (d k))
    have hfin : (∑' n, if n ∈ A.val ∧ n ∈ E then r (d k) n else 0) =
        ∑ n ∈ E.filter (· ∈ A.val), r (d k) n := by
      rw [tsum_eq_sum (s := E.filter (· ∈ A.val))]
      · refine Finset.sum_congr rfl fun n hn ↦ ?_
        have ⟨h1, h2⟩ := Finset.mem_filter.mp hn
        simp only [h2, h1, and_self, ↓reduceIte]
      · intro n hn
        simp only [Finset.mem_filter, not_and] at hn
        by_cases h1 : n ∈ E
        · simp only [hn h1, h1, and_true, ↓reduceIte]
        · simp only [h1, and_false, ↓reduceIte]
    have heq : (∑' n, if n ∈ A.val then r (d k) n else 0) =
        (∑' n, if n ∈ A.val ∧ n ∈ E then r (d k) n else 0) +
          (∑' n, if n ∈ A.val ∧ n ∉ E then r (d k) n else 0) := by
      rw [← hs1.tsum_add hs2]; exact tsum_congr hsplit
    rw [heq, hfin, add_sub_cancel_left]
  rw [Finset.sum_congr rfl hterm]
  have hsA : ∀ A ∈ F, Summable (fun n ↦ if n ∈ A.val ∧ n ∉ E then r (d k) n else 0) := fun A _ ↦
    Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact hr0 (d k) n; exact le_rfl])
      (fun n ↦ by split_ifs <;> [exact le_rfl; exact hr0 (d k) n]) (hr_sum (d k))
  rw [← Summable.tsum_finsetSum hsA]
  have hle_pt : ∀ n, (∑ A ∈ F, if n ∈ A.val ∧ n ∉ E then r (d k) n else 0) ≤ r (d k) n := by
    intro n
    by_cases hex : ∃ A ∈ F, n ∈ A.val ∧ n ∉ E
    · obtain ⟨A₀, hA₀F, hnA₀, hnE⟩ := hex
      have huniq : ∀ A ∈ F, A ≠ A₀ → (if n ∈ A.val ∧ n ∉ E then r (d k) n else 0) = 0 := by
        intro A hAF hne
        have hnA : n ∉ A.val := fun h ↦ hnE (hE A hAF A₀ hA₀F hne n h hnA₀)
        simp only [hnA, false_and, ↓reduceIte]
      rw [Finset.sum_eq_single A₀ huniq (fun h ↦ (h hA₀F).elim)]
      simp only [hnA₀, hnE, not_false_eq_true, and_self, ↓reduceIte, Std.le_refl]
    · push Not at hex
      have h0 : ∑ A ∈ F, (if n ∈ A.val ∧ n ∉ E then r (d k) n else 0) = 0 := by
        apply Finset.sum_eq_zero; intro A hAF
        by_cases h1 : n ∈ A.val
        · simp only [h1, hex A hAF h1, not_true_eq_false, and_false, ↓reduceIte]
        · simp only [h1, false_and, ↓reduceIte]
      rw [h0]; exact hr0 (d k) n
  exact ((summable_sum hsA).tsum_le_tsum hle_pt (hr_sum (d k))).trans (hr_le1 (d k))

private theorem limsup_shift_le {f : ℕ → ℝ} (hf0 : ∀ k, 0 ≤ f k) (hf1 : ∀ k, f k ≤ 1) (j : ℕ) :
    Filter.limsup f atTop ≤ Filter.limsup (fun m ↦ f (j + m)) atTop := by
  have hba : IsBoundedUnder (· ≤ ·) atTop (fun m ↦ f (j + m)) :=
    ⟨1, eventually_map.mpr (Eventually.of_forall fun m ↦ hf1 (j + m))⟩
  have hbb : IsCoboundedUnder (· ≤ ·) atTop f := isCoboundedUnder_le_of_le atTop hf0
  refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
  have hev : ∀ᶠ m in atTop, f (j + m) < Filter.limsup (fun m ↦ f (j + m)) atTop + δ :=
    eventually_lt_of_limsup_lt (lt_add_of_pos_right _ hδ) hba
  obtain ⟨M, hM⟩ := eventually_atTop.mp hev
  refine limsup_le_of_le hbb (eventually_atTop.mpr ⟨j + M, fun k hk ↦ ?_⟩)
  have hk' : j + (k - j) = k := by omega
  rw [← hk']
  exact (hM (k - j) (by omega)).le

open Classical in
private theorem exists_diag_convergent_sumR (S₀ : Set ↥madFamily) {r : ℕ → ℕ → ℝ}
    (hr_nonneg : ∀ k n, 0 ≤ r k n) (hr_summable : ∀ k, Summable (r k))
    (hr_le1 : ∀ k, ∑' n, r k n ≤ 1) (hr_tendsto_zero : ∀ n, Tendsto (fun k ↦ r k n) atTop (𝓝 0)) :
    ∃ diag : ℕ → ℕ, StrictMono diag ∧
      ∀ A : ↥madFamily, A ∉ S₀ →
        ∃ l : ℝ, Tendsto (fun k ↦ ∑' n, if n ∈ A.val then r (diag k) n else 0) atTop (𝓝 l) := by
  let sumR : ℕ → ↥madFamily → ℝ := fun k A ↦ ∑' n, if n ∈ A.val then r k n else 0
  have hsumR_bounds : ∀ k A, 0 ≤ sumR k A ∧ sumR k A ≤ 1 := fun k A ↦ by
    refine ⟨tsum_nonneg fun n ↦ by split_ifs <;> [exact hr_nonneg k n; exact le_rfl], ?_⟩
    have hle : sumR k A ≤ ∑' n, r k n := by
      refine Summable.tsum_le_tsum (fun n ↦ ?_)
        (Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact hr_nonneg k n; exact le_rfl])
          (fun n ↦ by split_ifs <;> [exact le_rfl; exact hr_nonneg k n]) (hr_summable k))
        (hr_summable k)
      split_ifs <;> [exact le_rfl; exact hr_nonneg k n]
    exact hle.trans (hr_le1 k)
  let initPair := greedy_step (S₀ := S₀) hsumR_bounds id strictMono_id ∅
  let nextPair (st : GreedyState S₀ sumR) :=
    greedy_step (S₀ := S₀) hsumR_bounds st.ψ st.ψ_mono st.used
  let tower : ℕ → GreedyState S₀ sumR := Nat.rec initPair.choose fun _ prev ↦ (nextPair prev).choose
  have hstep_sub : ∀ j, ∃ sub : ℕ → ℕ, StrictMono sub ∧ (tower (j + 1)).ψ = (tower j).ψ ∘ sub :=
    fun j ↦ ⟨(nextPair (tower j)).choose_spec.choose,
      (nextPair (tower j)).choose_spec.choose_spec.1,
      (nextPair (tower j)).choose_spec.choose_spec.2.1⟩
  have hle_sub : ∀ j m, ∃ τ : ℕ → ℕ, StrictMono τ ∧ (tower (j + m)).ψ = (tower j).ψ ∘ τ := by
    intro j m
    induction m with
    | zero => exact ⟨id, strictMono_id, rfl⟩
    | succ m ih =>
      obtain ⟨τ₁, hτ₁, h1⟩ := ih
      obtain ⟨sub, hsub, h2⟩ := hstep_sub (j + m)
      exact ⟨τ₁ ∘ sub, hτ₁.comp hsub, by rw [Nat.add_succ, h2, h1]; rfl⟩
  let diag : ℕ → ℕ := fun k ↦ (tower k).ψ k
  have hdiag_mono : StrictMono diag := by
    refine strictMono_nat_of_lt_succ fun k ↦ ?_
    obtain ⟨sub, hsub, hcomp⟩ := hstep_sub k
    change (tower k).ψ k < (tower (k + 1)).ψ (k + 1)
    rw [hcomp, Function.comp_apply]
    exact (tower k).ψ_mono (lt_of_lt_of_le (Nat.lt_succ_self k) (hsub.id_le (k + 1)))
  have hdiag_tail : ∀ j, ∃ τ : ℕ → ℕ, StrictMono τ ∧ ∀ m, diag (j + m) = (tower j).ψ (τ m) := by
    intro j
    have hex : ∀ m, ∃ t : ℕ, diag (j + m) = (tower j).ψ t := fun m ↦ by
      obtain ⟨τ, _, hτ⟩ := hle_sub j m
      exact ⟨τ (j + m), by change (tower (j + m)).ψ (j + m) = _; rw [hτ]; rfl⟩
    choose τ hτ using hex
    refine ⟨τ, strictMono_nat_of_lt_succ fun m ↦ ?_, hτ⟩
    have hlt : (tower j).ψ (τ m) < (tower j).ψ (τ (m + 1)) := by
      rw [← hτ m, ← hτ (m + 1)]
      exact hdiag_mono (Nat.add_lt_add_left (Nat.lt_succ_self m) j)
    exact (tower j).ψ_mono.lt_iff_lt.mp hlt
  have hused_mono : ∀ j, (tower j).used ⊆ (tower (j + 1)).used := fun j ↦ by
    have hspec := (nextPair (tower j)).choose_spec.choose_spec.2.2
    cases hpk : (tower (j + 1)).pick with
    | none => rw [hpk] at hspec; exact hspec.symm.subset
    | some A => rw [hpk] at hspec; exact hspec.2 ▸ Finset.subset_insert A _
  have hused_le : ∀ {i j}, i ≤ j → (tower i).used ⊆ (tower j).used := by
    intro i j hij
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
    induction d with
    | zero => exact Subset.rfl
    | succ d ih => exact (ih (Nat.le_add_right i d)).trans (hused_mono (i + d))
  have hpick_disj : ∀ {i j} {A B : ↥madFamily}, i < j →
      (tower i).pick = some A → (tower j).pick = some B → A ≠ B := by
    intro i j A B hij hi hj hEq
    subst hEq
    have hAi : A ∈ (tower i).used := by
      have hs := (tower i).spec; rw [hi] at hs; exact hs.2.1
    obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
    have hAj' : A ∈ (tower j').used := hused_le (by omega) hAi
    have hspec := (nextPair (tower j')).choose_spec.choose_spec.2.2
    rw [hj] at hspec
    exact hspec.1 hAj'
  have hmadNE : Nonempty ↥madFamily := by
    have hpos : (0 : Cardinal) < #madFamily := by
      rw [mk_madFamily]; exact Cardinal.aleph0_pos.trans aleph0_lt_continuum
    exact Cardinal.mk_ne_zero_iff.mp hpos.ne'
  have hc_sum_le : ∀ N : ℕ, ∑ j ∈ Finset.range N, (tower j).c ≤ 1 := by
    intro N
    let Pidx := (Finset.range N).filter fun j ↦ (tower j).pick.isSome
    let getA : ℕ → ↥madFamily := fun j ↦
      match (tower j).pick with
      | some A => A
      | none => hmadNE.some
    have hinj : Set.InjOn getA (Pidx : Set ℕ) := by
      intro i hi j hj hEq
      have hi' : (tower i).pick.isSome := (Finset.mem_filter.mp hi).2
      have hj' : (tower j).pick.isSome := (Finset.mem_filter.mp hj).2
      obtain ⟨A, hA⟩ := Option.isSome_iff_exists.mp hi'
      obtain ⟨B, hB⟩ := Option.isSome_iff_exists.mp hj'
      have hAB : A = B := by simpa [getA, hA, hB] using hEq
      rcases lt_trichotomy i j with hlt | rfl | hgt
      · exact (hpick_disj hlt hA hB hAB).elim
      · rfl
      · exact (hpick_disj hgt hB hA hAB.symm).elim
    let F : Finset ↥madFamily := Pidx.image getA
    let cF : ↥madFamily → ℝ := fun A ↦
      if h : ∃ j ∈ Pidx, getA j = A then (tower h.choose).c else 0
    have hsum_eq : ∑ j ∈ Finset.range N, (tower j).c = ∑ A ∈ F, cF A := by
      have h1 : ∑ j ∈ Finset.range N, (tower j).c = ∑ j ∈ Pidx, (tower j).c := by
        refine (Finset.sum_subset (Finset.filter_subset _ _) fun j hj hnot ↦ ?_).symm
        have hnone : (tower j).pick = none := by
          by_contra hne
          exact hnot (Finset.mem_filter.mpr ⟨hj, Option.isSome_iff_ne_none.mpr hne⟩)
        have hs := (tower j).spec; rw [hnone] at hs; exact hs
      rw [h1, Finset.sum_image hinj]
      refine Finset.sum_congr rfl fun j hj ↦ ?_
      have hex : ∃ i ∈ Pidx, getA i = getA j := ⟨j, hj, rfl⟩
      simp only [cF, hex, ↓reduceDIte]
      have heqi : hex.choose = j := hinj hex.choose_spec.1 hj hex.choose_spec.2
      rw [heqi]
    rw [hsum_eq]
    refine sumR_finset_le_one hr_nonneg hr_summable hr_le1 hr_tendsto_zero hdiag_mono fun A hAF ↦ ?_
    obtain ⟨j, hjP, rfl⟩ := Finset.mem_image.mp hAF
    have hex : ∃ i ∈ Pidx, getA i = getA j := ⟨j, hjP, rfl⟩
    have heqi : hex.choose = j := hinj hex.choose_spec.1 hjP hex.choose_spec.2
    have hcF_eq : cF (getA j) = (tower j).c := by simp only [cF, hex, ↓reduceDIte, heqi]
    rw [hcF_eq]
    obtain ⟨B, hB⟩ := Option.isSome_iff_exists.mp (Finset.mem_filter.mp hjP).2
    have hget : getA j = B := by simp only [hB, getA]
    rw [hget]
    have hs := (tower j).spec; rw [hB] at hs
    obtain ⟨τ, hτmono, hτeq⟩ := hdiag_tail j
    have hshift : Tendsto (fun m ↦ sumR (diag (m + j)) B) atTop (𝓝 (tower j).c) := by
      have heq : (fun m ↦ sumR (diag (m + j)) B) = (fun k ↦ sumR ((tower j).ψ k) B) ∘ τ :=
        funext fun m ↦ by rw [Function.comp_apply, Nat.add_comm, hτeq m]
      rw [heq]; exact hs.2.2.comp hτmono.tendsto_atTop
    exact (tendsto_add_atTop_iff_nat j).mp hshift
  have hc_zero : Tendsto (fun j ↦ (tower j).c) atTop (𝓝 0) :=
    (summable_of_sum_le (fun j ↦ (tower j).c_nonneg) fun E ↦ by
      let N := E.sup id + 1
      have hsub : E ⊆ Finset.range N := fun j hj ↦
        Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hj))
      exact (Finset.sum_le_sum_of_subset_of_nonneg hsub fun j _ _ ↦ (tower j).c_nonneg).trans
        (hc_sum_le N)).tendsto_atTop_zero
  refine ⟨diag, hdiag_mono, fun A hAS₀ ↦ ?_⟩
  by_cases hAused : ∃ j, A ∈ (tower j).used
  · let j₀ := Nat.find hAused
    have hj₀ : A ∈ (tower j₀).used := Nat.find_spec hAused
    have hpickA : (tower j₀).pick = some A := by
      cases hj₀eq : j₀ with
      | zero =>
        have hspec := initPair.choose_spec.choose_spec.2.2
        have hu0 : (tower 0).used = initPair.choose.used := rfl
        rw [hj₀eq] at hj₀
        cases hpk : initPair.choose.pick with
        | none =>
          rw [hpk] at hspec; rw [hu0, hspec] at hj₀
          exact (Finset.notMem_empty A hj₀).elim
        | some B =>
          rw [hpk] at hspec; rw [hu0, hspec.2, Finset.mem_insert] at hj₀
          rcases hj₀ with rfl | hbot
          · rfl
          · exact (Finset.notMem_empty A hbot).elim
      | succ m =>
        have hnotm : A ∉ (tower m).used := Nat.find_min hAused (by omega)
        have hspec := (nextPair (tower m)).choose_spec.choose_spec.2.2
        rw [hj₀eq] at hj₀
        cases hpk : (tower (m + 1)).pick with
        | none => rw [hpk] at hspec; rw [hspec] at hj₀; exact (hnotm hj₀).elim
        | some B =>
          rw [hpk] at hspec; rw [hspec.2, Finset.mem_insert] at hj₀
          rcases hj₀ with rfl | hmem
          · rfl
          · exact (hnotm hmem).elim
    have hs := (tower j₀).spec; rw [hpickA] at hs
    obtain ⟨τ, hτmono, hτeq⟩ := hdiag_tail j₀
    refine ⟨(tower j₀).c, (tendsto_add_atTop_iff_nat j₀).mp ?_⟩
    have heq : (fun m ↦ sumR (diag (m + j₀)) A) = (fun k ↦ sumR ((tower j₀).ψ k) A) ∘ τ :=
      funext fun m ↦ by rw [Function.comp_apply, Nat.add_comm, hτeq m]
    change Tendsto (fun m ↦ sumR (diag (m + j₀)) A) atTop (𝓝 (tower j₀).c)
    rw [heq]; exact hs.2.2.comp hτmono.tendsto_atTop
  · push Not at hAused
    have hlimsup0 : Filter.limsup (fun k ↦ sumR (diag k) A) atTop ≤ 0 := by
      refine le_of_forall_pos_le_add fun ε hε ↦ ?_
      obtain ⟨j, hj⟩ := Metric.tendsto_atTop.mp hc_zero (ε / 2) (by positivity)
      have hcj : (tower j).c < ε / 2 := by
        have h1 := hj j le_rfl
        rw [Real.dist_eq, sub_zero, abs_of_nonneg (tower j).c_nonneg] at h1
        exact h1
      obtain ⟨τ, hτmono, hτeq⟩ := hdiag_tail j
      have hshift_le : Filter.limsup (fun k ↦ sumR (diag k) A) atTop ≤
          Filter.limsup (fun m ↦ sumR (diag (j + m)) A) atTop :=
        limsup_shift_le (fun k ↦ (hsumR_bounds (diag k) A).1)
          (fun k ↦ (hsumR_bounds (diag k) A).2) j
      have heq : (fun m ↦ sumR (diag (j + m)) A) = (fun k ↦ sumR ((tower j).ψ k) A) ∘ τ :=
        funext fun m ↦ by rw [Function.comp_apply, hτeq m]
      rw [heq] at hshift_le
      have h1 := limsup_comp_le (fun k ↦ (hsumR_bounds ((tower j).ψ k) A).1)
        (fun k ↦ (hsumR_bounds ((tower j).ψ k) A).2) hτmono
      have h2 := (tower j).bound A hAS₀ (hAused j)
      linarith
    exact ⟨0, tendsto_zero_of_limsup_le_zero (fun k ↦ (hsumR_bounds (diag k) A).1)
      (fun k ↦ (hsumR_bounds (diag k) A).2) hlimsup0⟩

private theorem seqCompact_aux (u : ℕ → Space) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ z : Space, Tendsto (u ∘ φ) atTop (𝓝 z) := by
  classical
  let S₀ : Set ↥madFamily := ⋃ k : ℕ, excessSupp (u k).val
  have hS₀cnt : S₀.Countable := countable_iUnion fun k ↦ countable_excessSupp (u k).property
  have : Countable S₀ := hS₀cnt.to_subtype
  let f₀ : ℕ → (ℕ ⊕ S₀) → I := fun k i ↦
    match i with
    | .inl n => ⟨(u k).val (.inl n), K_nonneg (u k).property (.inl n),
        K_le_one (u k).property (.inl n)⟩
    | .inr A => ⟨(u k).val (.inr A.val), K_nonneg (u k).property (.inr A.val),
        K_le_one (u k).property (.inr A.val)⟩
  obtain ⟨φ₀, hφ₀, hl₀⟩ := exists_subseq_countable_coords f₀
  choose lim₀ hlim₀ using hl₀
  let v : ℕ → Space := u ∘ φ₀
  let zNat : ℕ → ℝ := fun n ↦ (lim₀ (.inl n) : ℝ)
  have hzNat_tendsto : ∀ n, Tendsto (fun k ↦ (v k).val (.inl n)) atTop (𝓝 (zNat n)) := fun n ↦
    (continuous_subtypeVal.tendsto _).comp (hlim₀ (.inl n))
  have hzNat_nonneg : ∀ n, 0 ≤ zNat n := fun n ↦ (lim₀ (.inl n)).property.1
  have hzNat_sum_le : ∀ E : Finset ℕ, ∑ n ∈ E, zNat n ≤ 1 := fun E ↦
    le_of_tendsto (tendsto_sum_finset E _ _ fun n _ ↦ hzNat_tendsto n)
      (Eventually.of_forall fun k ↦ sum_nat_le_one (v k).property E)
  have hzNat_summable : Summable zNat := summable_of_sum_le hzNat_nonneg hzNat_sum_le
  let r : ℕ → ℕ → ℝ := fun k n ↦ max ((v k).val (.inl n) - zNat n) 0
  let dneg : ℕ → ℕ → ℝ := fun k n ↦ max (zNat n - (v k).val (.inl n)) 0
  have hdneg_tendsto : Tendsto (fun k ↦ ∑' n, dneg k n) atTop (𝓝 0) := by
    have hpt : ∀ n, Tendsto (fun k ↦ dneg k n) atTop (𝓝 0) := fun n ↦ by
      have hsub : Tendsto (fun k ↦ zNat n - (v k).val (.inl n)) atTop (𝓝 0) := by
        simpa only [sub_self] using (tendsto_const_nhds (x := zNat n)).sub (hzNat_tendsto n)
      simpa only [max_self] using hsub.max (tendsto_const_nhds (x := (0 : ℝ)))
    have hbound : ∀ k n, ‖dneg k n‖ ≤ zNat n := fun k n ↦ by
      rw [Real.norm_of_nonneg (le_max_right _ _)]
      exact max_le (by linarith [K_nonneg (v k).property (.inl n)]) (hzNat_nonneg n)
    simpa using tendsto_tsum_of_dominated_convergence hzNat_summable hpt
      (Eventually.of_forall hbound)
  have hr_nonneg : ∀ k n, 0 ≤ r k n := fun _ _ ↦ le_max_right _ _
  have hr_le : ∀ k n, r k n ≤ (v k).val (.inl n) := fun k n ↦
    max_le (by linarith [hzNat_nonneg n]) (K_nonneg (v k).property (.inl n))
  have hr_summable : ∀ k, Summable (r k) := fun k ↦
    Summable.of_nonneg_of_le (hr_nonneg k) (hr_le k) (summable_nat (v k).property)
  have hr_le1 : ∀ k, ∑' n, r k n ≤ 1 := fun k ↦
    ((hr_summable k).tsum_le_tsum (hr_le k) (summable_nat (v k).property)).trans
      (tsum_nat_le_one (v k).property)
  have hr_tendsto_zero : ∀ n, Tendsto (fun k ↦ r k n) atTop (𝓝 0) := fun n ↦ by
    have hsub : Tendsto (fun k ↦ (v k).val (.inl n) - zNat n) atTop (𝓝 0) := by
      simpa only [sub_self] using (hzNat_tendsto n).sub (tendsto_const_nhds (x := zNat n))
    simpa only [max_self] using hsub.max (tendsto_const_nhds (x := (0 : ℝ)))
  let zNatA (A : ↥madFamily) : ℝ := ∑' n, if n ∈ A.val then zNat n else 0
  have hdiff_eq : ∀ k (A : ↥madFamily), A ∉ S₀ →
      |(v k).val (.inr A) - zNatA A - (∑' n, if n ∈ A.val then r k n else 0)| ≤
        ∑' n, dneg k n := by
    intro k A hAS₀
    have hexc0 : excess (v k).val A = 0 := by
      have hnot : A ∉ excessSupp (v k).val := fun h ↦ hAS₀ (mem_iUnion.mpr ⟨φ₀ k, h⟩)
      exact le_antisymm (not_lt.mp hnot) (excess_nonneg (v k).property A)
    have hinr : (v k).val (.inr A) = natSum (v k).val A := by unfold excess at hexc0; linarith
    have hs1 : Summable (fun n ↦ if n ∈ A.val then (v k).val (.inl n) else 0) :=
      summable_nat_indicator (v k).property A.val
    have hs2 : Summable (fun n ↦ if n ∈ A.val then zNat n else 0) :=
      Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact hzNat_nonneg n; exact le_rfl])
        (fun n ↦ by split_ifs <;> [exact le_rfl; exact hzNat_nonneg n]) hzNat_summable
    have hs3 : Summable (fun n ↦ if n ∈ A.val then r k n else 0) :=
      Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact hr_nonneg k n; exact le_rfl])
        (fun n ↦ by split_ifs <;> [exact hr_le k n; exact K_nonneg (v k).property (.inl n)])
        (summable_nat (v k).property)
    have hs4 : Summable (fun n ↦ if n ∈ A.val then dneg k n else 0) :=
      Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> [exact le_max_right _ _; exact le_rfl])
        (fun n ↦ by
          split_ifs
          · exact max_le (by linarith [K_nonneg (v k).property (.inl n)]) (hzNat_nonneg n)
          · exact hzNat_nonneg n) hzNat_summable
    have hpt_eq : ∀ n, (if n ∈ A.val then (v k).val (.inl n) else 0) -
        (if n ∈ A.val then zNat n else 0) - (if n ∈ A.val then r k n else 0) =
        -(if n ∈ A.val then dneg k n else 0) := by
      intro n
      by_cases hn : n ∈ A.val
      · simp only [hn, ↓reduceIte, r, dneg]
        rcases le_total ((v k).val (.inl n)) (zNat n) with hle | hle
        · rw [max_eq_right (sub_nonpos.mpr hle), max_eq_left (sub_nonneg.mpr hle)]; ring
        · rw [max_eq_left (sub_nonneg.mpr hle), max_eq_right (sub_nonpos.mpr hle)]; ring
      · simp only [hn, ↓reduceIte, sub_self, neg_zero]
    have htsum_eq : (v k).val (.inr A) - zNatA A - (∑' n, if n ∈ A.val then r k n else 0) =
        -(∑' n, if n ∈ A.val then dneg k n else 0) := by
      rw [hinr]
      change (∑' n, if n ∈ A.val then (v k).val (.inl n) else 0) -
        (∑' n, if n ∈ A.val then zNat n else 0) -
        (∑' n, if n ∈ A.val then r k n else 0) = _
      rw [← hs1.tsum_sub hs2, ← (hs1.sub hs2).tsum_sub hs3, ← tsum_neg]
      exact tsum_congr hpt_eq
    rw [htsum_eq, abs_neg, abs_of_nonneg (tsum_nonneg fun n ↦ by
      split_ifs <;> [exact le_max_right _ _; exact le_rfl])]
    have hsDneg : Summable (dneg k) :=
      Summable.of_nonneg_of_le (fun _ ↦ le_max_right _ _)
        (fun n ↦ max_le (by linarith [K_nonneg (v k).property (.inl n)]) (hzNat_nonneg n))
        hzNat_summable
    exact hs4.tsum_le_tsum (fun n ↦ by split_ifs <;> [exact le_rfl; exact le_max_right _ _]) hsDneg
  obtain ⟨diag, hdiag_mono, hdiag_conv⟩ :=
    exists_diag_convergent_sumR S₀ hr_nonneg hr_summable hr_le1 hr_tendsto_zero
  have hcoord : ∀ j : J, ∃ l : ℝ, Tendsto (fun k ↦ (v (diag k)).val j) atTop (𝓝 l) := by
    intro j
    cases j with
    | inl n => exact ⟨zNat n, (hzNat_tendsto n).comp hdiag_mono.tendsto_atTop⟩
    | inr A =>
      by_cases hAS₀ : A ∈ S₀
      · exact ⟨(lim₀ (.inr ⟨A, hAS₀⟩) : ℝ),
          ((continuous_subtypeVal.tendsto _).comp (hlim₀ (.inr ⟨A, hAS₀⟩))).comp
            hdiag_mono.tendsto_atTop⟩
      · obtain ⟨lR, hlR⟩ := hdiag_conv A hAS₀
        refine ⟨zNatA A + lR, ?_⟩
        have hlim_diff : Tendsto
            (fun k ↦ (v (diag k)).val (.inr A) - zNatA A -
              (∑' n, if n ∈ A.val then r (diag k) n else 0)) atTop (𝓝 0) :=
          squeeze_zero_norm (fun k ↦ by
            rw [Real.norm_eq_abs]; exact hdiff_eq (diag k) A hAS₀)
            (hdneg_tendsto.comp hdiag_mono.tendsto_atTop)
        have hre : (fun k ↦ (v (diag k)).val (.inr A)) =
            fun k ↦ ((v (diag k)).val (.inr A) - zNatA A -
              (∑' n, if n ∈ A.val then r (diag k) n else 0)) +
              (zNatA A + (∑' n, if n ∈ A.val then r (diag k) n else 0)) := funext fun k ↦ by ring
        rw [hre]
        have hsum := hlim_diff.add ((tendsto_const_nhds (x := zNatA A)).add hlR)
        simpa only [sub_add_add_cancel, sub_add_cancel, zero_add] using hsum
  choose zV hzV using hcoord
  have htendV : Tendsto (fun k ↦ (u (φ₀ (diag k))).val) atTop (𝓝 zV) :=
    tendsto_pi_nhds.mpr hzV
  have hzVK : zV ∈ K := isClosed_closure.mem_of_tendsto htendV
    (Eventually.of_forall fun k ↦ (u (φ₀ (diag k))).property)
  exact ⟨φ₀ ∘ diag, hφ₀.comp hdiag_mono, ⟨zV, hzVK⟩, tendsto_subtype_rng.mpr htendV⟩

theorem seqCompactSpace : SeqCompactSpace Space :=
  ⟨fun u _ ↦ by
    obtain ⟨φ, hφ, z, hz⟩ := seqCompact_aux u
    exact ⟨z, mem_univ z, φ, hφ, hz⟩⟩

/-! ### Sequentiality -/

theorem sequentialSpace : SequentialSpace Space := by
  classical
  refine ⟨fun F hFseq ↦ ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro y hyF
  let Fy : Set Space :=
    {z ∈ F | (∀ n : ℕ, z.val (.inl n) = y.val (.inl n)) ∧
      (∀ A ∈ excessSupp y.val, z.val (.inr A) = y.val (.inr A))}
  -- Step 1: `y ∈ closure Fy`.
  have hyFy : y ∈ closure Fy := by
    rw [mem_closure_iff]
    intro U hUo hyU
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨Fidx, T, hTo, hIW⟩ := isOpen_pi_iff.mp hWo y.val (by rwa [← hWU] at hyU)
    have hexε : ∀ j : Fidx, ∃ ε : ℝ, 0 < ε ∧ Metric.closedBall (y.val j.val) ε ⊆ T j.val :=
      fun j ↦ by
        obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hTo j.val j.property).1 (y.val j.val)
          (hTo j.val j.property).2
        exact ⟨δ / 2, half_pos hδ, (Metric.closedBall_subset_ball (half_lt_self hδ)).trans hball⟩
    choose ε hεpos hεsub using hexε
    let B : Set Space := {z : Space | ∀ j : Fidx, dist (z.val j.val) (y.val j.val) ≤ ε j}
    have hBcl : IsClosed B := by
      have heq : B = ⋂ j : Fidx, {z : Space | dist (z.val j.val) (y.val j.val) ≤ ε j} := by
        ext z; simp only [Subtype.forall, Sum.forall, mem_ofPred_eq, mem_iInter, B]
      rw [heq]
      refine isClosed_iInter fun j ↦ isClosed_le ?_ continuous_const
      exact ((continuous_apply j.val).comp continuous_subtypeVal).dist continuous_const
    have hBU : B ⊆ U := fun z hz ↦ by
      rw [← hWU]; exact hIW fun j hj ↦ hεsub ⟨j, hj⟩ (hz ⟨j, hj⟩)
    -- Enumerate `ℕ ⊕ excessSupp y.val`.
    have hScnt : (excessSupp y.val).Countable := countable_excessSupp y.property
    have : Countable (ℕ ⊕ excessSupp y.val) := by
      have : Countable (excessSupp y.val) := hScnt.to_subtype
      infer_instance
    obtain ⟨e, he⟩ := exists_surjective_nat (ℕ ⊕ excessSupp y.val)
    let coord : ℕ → J := fun m ↦ match e m with
      | .inl n => .inl n
      | .inr A => .inr A.val
    have hex_seq : ∀ k : ℕ, ∃ z ∈ F, (∀ j : Fidx, dist (z.val j.val) (y.val j.val) < ε j) ∧
        (∀ m ≤ k, dist (z.val (coord m)) (y.val (coord m)) < 1 / ((k : ℝ) + 1)) := by
      intro k
      let O1 : Set Space := ⋂ j : Fidx, {z : Space | dist (z.val j.val) (y.val j.val) < ε j}
      let O2 : Set Space := ⋂ m ∈ Finset.range (k + 1),
        {z : Space | dist (z.val (coord m)) (y.val (coord m)) < 1 / ((k : ℝ) + 1)}
      have hO1o : IsOpen O1 := isOpen_iInter_of_finite fun j ↦
        isOpen_lt (((continuous_apply j.val).comp continuous_subtypeVal).dist continuous_const)
          continuous_const
      have hO2o : IsOpen O2 := isOpen_biInter_finset fun m _ ↦
        isOpen_lt (((continuous_apply (coord m)).comp continuous_subtypeVal).dist continuous_const)
          continuous_const
      have hyO1 : y ∈ O1 := mem_iInter.mpr fun j ↦ by simpa using hεpos j
      have hyO2 : y ∈ O2 := mem_iInter₂.mpr fun m _ ↦ by
        simp only [mem_ofPred_eq, dist_self]; positivity
      obtain ⟨z, ⟨hz1, hz2⟩, hzF⟩ := mem_closure_iff.mp hyF (O1 ∩ O2) (hO1o.inter hO2o) ⟨hyO1, hyO2⟩
      exact ⟨z, hzF, fun j ↦ mem_iInter.mp hz1 j, fun m hm ↦
        mem_iInter₂.mp hz2 m (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))⟩
    choose x hxF hxB hxclose using hex_seq
    obtain ⟨φ, hφ, z, hz⟩ := seqCompact_aux x
    have hzF : z ∈ F := hFseq (fun k ↦ hxF (φ k)) hz
    have hzB : z ∈ B := hBcl.mem_of_tendsto hz (Eventually.of_forall fun k j ↦ (hxB (φ k) j).le)
    have hzEq : ∀ m : ℕ, z.val (coord m) = y.val (coord m) := by
      intro m
      have ht1 : Tendsto (fun k ↦ dist ((x (φ k)).val (coord m)) (y.val (coord m)))
          atTop (𝓝 (dist (z.val (coord m)) (y.val (coord m)))) := by
        have hc : Continuous (fun w : Space ↦ dist (w.val (coord m)) (y.val (coord m))) :=
          ((continuous_apply (coord m)).comp continuous_subtypeVal).dist continuous_const
        exact (hc.tendsto z).comp hz
      have ht2 : Tendsto (fun k ↦ dist ((x (φ k)).val (coord m)) (y.val (coord m)))
          atTop (𝓝 0) := by
        refine squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
          (tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ.tendsto_atTop)
        filter_upwards [eventually_ge_atTop m] with k hk
        exact (hxclose (φ k) m (hk.trans (hφ.id_le k))).le
      exact dist_eq_zero.mp (tendsto_nhds_unique ht1 ht2)
    have hzFy : z ∈ Fy := by
      refine ⟨hzF, fun n ↦ ?_, fun A hA ↦ ?_⟩
      · obtain ⟨m, hm⟩ := he (.inl n)
        simpa [coord, hm] using hzEq m
      · obtain ⟨m, hm⟩ := he (.inr ⟨A, hA⟩)
        simpa [coord, hm] using hzEq m
    exact ⟨z, hBU hzB, hzFy⟩
  -- Step 2: Build a sequence in `Fy` converging to `y` by enumerating supports on the fly.
  have henum : ∀ z : Space, ∃ g : ℕ → Option ↥madFamily,
      ∀ A ∈ excessSupp z.val, ∃ m, g m = some A := by
    intro z
    by_cases hne : (excessSupp z.val).Nonempty
    · have : Countable (excessSupp z.val) := (countable_excessSupp z.property).to_subtype
      have : Nonempty (excessSupp z.val) := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat (excessSupp z.val)
      exact ⟨fun m ↦ some (e m).val, fun A hA ↦ by
        obtain ⟨m, hm⟩ := he ⟨A, hA⟩; exact ⟨m, by dsimp only; rw [hm]⟩⟩
    · exact ⟨fun _ ↦ none, fun A hA ↦ (hne ⟨A, hA⟩).elim⟩
  choose suppEnum hsuppEnum using henum
  have hex_next : ∀ (k : ℕ) (prev : Fin k → Space),
      ∃ w ∈ Fy, ∀ (j : Fin k) (m : ℕ), m < k →
        match suppEnum (prev j) m with
        | none => True
        | some A => dist (w.val (.inr A)) (y.val (.inr A)) < 1 / ((k : ℝ) + 1) := by
    intro k prev
    let FinA : Finset ↥madFamily :=
      (Finset.univ : Finset (Fin k × Fin k)).biUnion fun p ↦
        match suppEnum (prev p.1) p.2.val with
        | none => ∅
        | some A => {A}
    let O : Set Space := ⋂ A ∈ FinA,
      {w : Space | dist (w.val (.inr A)) (y.val (.inr A)) < 1 / ((k : ℝ) + 1)}
    have hOo : IsOpen O := isOpen_biInter_finset fun A _ ↦
      isOpen_lt (((continuous_apply (Sum.inr A)).comp continuous_subtypeVal).dist continuous_const)
        continuous_const
    have hyO : y ∈ O := mem_iInter₂.mpr fun A _ ↦ by
      simp only [mem_ofPred_eq, dist_self]; positivity
    obtain ⟨w, hwO, hwFy⟩ := mem_closure_iff.mp hyFy O hOo hyO
    refine ⟨w, hwFy, fun j m hm ↦ ?_⟩
    cases hs : suppEnum (prev j) m with
    | none => trivial
    | some A =>
      have hAFin : A ∈ FinA := Finset.mem_biUnion.mpr ⟨(j, ⟨m, hm⟩), Finset.mem_univ _, by
        simp only [hs, Finset.mem_singleton]⟩
      exact mem_iInter₂.mp hwO A hAFin
  -- Define `w : ℕ → Space` via finite prefixes `prefixSeq : ∀ k, Fin k → Space`.
  let prefixSeq : ∀ k : ℕ, Fin k → Space :=
    Nat.rec Fin.elim0 fun k prev i ↦
      if h : i.val < k then prev ⟨i.val, h⟩ else (hex_next k prev).choose
  let w : ℕ → Space := fun k ↦ (hex_next k (prefixSeq k)).choose
  have hprefix_eq : ∀ k (j : Fin k), prefixSeq k j = w j.val := by
    intro k
    induction k with
    | zero => intro j; exact j.elim0
    | succ k ih =>
      intro j
      change (if h : j.val < k then prefixSeq k ⟨j.val, h⟩ else (hex_next k (prefixSeq k)).choose) =
        w j.val
      by_cases h : j.val < k
      · simp only [h, ↓reduceDIte]; exact ih ⟨j.val, h⟩
      · have hj : j.val = k := by omega
        simp only [h, ↓reduceDIte]
        rw [hj]
  have hwFy : ∀ k, w k ∈ Fy := fun k ↦ (hex_next k (prefixSeq k)).choose_spec.1
  have hwClose : ∀ k (j : Fin k) (m : ℕ), m < k →
      match suppEnum (w j.val) m with
      | none => True
      | some A => dist ((w k).val (.inr A)) (y.val (.inr A)) < 1 / ((k : ℝ) + 1) := by
    intro k j m hm
    have h := (hex_next k (prefixSeq k)).choose_spec.2 j m hm
    rwa [hprefix_eq k j] at h
  have hwtend : Tendsto w atTop (𝓝 y) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    intro j
    cases j with
    | inl n =>
      have hconst : (fun k ↦ (w k).val (.inl n)) = fun _ ↦ y.val (.inl n) :=
        funext fun k ↦ (hwFy k).2.1 n
      rw [hconst]; exact tendsto_const_nhds
    | inr A =>
      by_cases hyA : A ∈ excessSupp y.val
      · have hconst : (fun k ↦ (w k).val (.inr A)) = fun _ ↦ y.val (.inr A) :=
          funext fun k ↦ (hwFy k).2.2 A hyA
        rw [hconst]; exact tendsto_const_nhds
      · by_cases hwA : ∃ r, A ∈ excessSupp (w r).val
        · obtain ⟨r, hr⟩ := hwA
          obtain ⟨m, hm⟩ := hsuppEnum (w r) A hr
          rw [Metric.tendsto_atTop]
          intro ε hε
          obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
          refine ⟨max (max (r + 1) (m + 1)) N, fun k hk ↦ ?_⟩
          have hrk : r < k := by omega
          have hmk : m < k := by omega
          have hNk : N ≤ k := by omega
          have h1 := hwClose k ⟨r, hrk⟩ m hmk
          rw [hm] at h1
          have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
            one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hNk 1)
          exact h1.trans (hle.trans_lt hN)
        · push Not at hwA
          have hconst : (fun k ↦ (w k).val (.inr A)) = fun _ ↦ y.val (.inr A) := by
            funext k
            have h1 : excess (w k).val A = 0 :=
              le_antisymm (not_lt.mp (hwA k)) (excess_nonneg (w k).property A)
            have h2 : excess y.val A = 0 :=
              le_antisymm (not_lt.mp hyA) (excess_nonneg y.property A)
            have hns : natSum (w k).val A = natSum y.val A := by
              simp only [natSum, (hwFy k).2.1]
            unfold excess at h1 h2; linarith
          rw [hconst]; exact tendsto_const_nhds
  exact hFseq (fun k ↦ (hwFy k).1) hwtend

/-! ### Closed embedding of Franklin's compactum -/

open Classical in
private def franklinMap (x : FranklinCompact.Space) : V
  | .inl n => if x = OnePoint.some (.nat n) then 1 else 0
  | .inr A => if x ∈ OnePoint.some '' nhdSet A ∅ then 1 else 0

private theorem franklinMap_mem_K (x : FranklinCompact.Space) : franklinMap x ∈ K := by
  classical
  induction x using OnePoint.rec with
  | infty =>
    have h0 : franklinMap OnePoint.infty = eval zeroSimplex := by
      funext j
      cases j with
      | inl n => simp only [franklinMap, OnePoint.infty_ne_coe, ↓reduceIte, eval, zeroSimplex]
      | inr A =>
        simp only [franklinMap, eval, zeroSimplex, Finset.filter_empty, Finset.sum_empty]
        rw [ite_eq_right]
        rintro ⟨y, _, hy⟩
        exact (OnePoint.coe_ne_infty y hy).elim
    rw [h0]
    exact subset_closure (mem_range_self zeroSimplex)
  | coe u =>
    cases u with
    | nat n =>
      let f : FinSimplex :=
        { supp := {n}
          val := fun m ↦ if m = n then 1 else 0
          nonneg := fun m ↦ by split_ifs <;> norm_num
          zero_outside := fun m hm ↦ by simp only [Finset.mem_singleton.not.mp hm, ↓reduceIte]
          sum_le := by simp }
      have hf : franklinMap (OnePoint.some (.nat n)) = eval f := by
        funext j
        cases j with
        | inl m =>
          simp only [franklinMap, eval, f]
          by_cases hmn : m = n
          · subst hmn; simp only [↓reduceIte]
          · have hne : (OnePoint.some (Psi.nat n) : FranklinCompact.Space) ≠
                OnePoint.some (.nat m) :=
              fun h ↦ hmn (Psi.nat.inj (OnePoint.coe_injective h)).symm
            simp only [hne, ↓reduceIte, hmn]
        | inr A =>
          simp only [franklinMap, eval, f, OnePoint.coe_injective.mem_set_image, nhdSet]
          by_cases hnA : n ∈ A.val
          · simp only [sdiff_empty, singleton_union, mem_insert_iff, reduceCtorEq, mem_image,
              Psi.nat.injEq, exists_eq_right, hnA, or_true, ↓reduceIte, Finset.sum_ite_eq',
              Finset.mem_filter, Finset.mem_singleton, and_self]
          · simp only [sdiff_empty, singleton_union, mem_insert_iff, reduceCtorEq, mem_image,
              Psi.nat.injEq, exists_eq_right, hnA, or_self, ↓reduceIte, Finset.sum_ite_eq',
              Finset.mem_filter, Finset.mem_singleton, and_false]
      rw [hf]
      exact subset_closure (mem_range_self f)
    | mad A =>
      -- Limit of unit vectors `eval (e_n)` as `n ∈ A` goes to infinity.
      rw [K, mem_closure_iff]
      intro W hWo hAW
      obtain ⟨Fidx, T, hTo, hIW⟩ :=
        isOpen_pi_iff.mp hWo (franklinMap (OnePoint.some (.mad A))) hAW
      let badN : Set ℕ :=
        {n : ℕ | (.inl n : J) ∈ Fidx} ∪
          ⋃ B ∈ {B : ↥madFamily | (.inr B : J) ∈ Fidx ∧ B ≠ A}, (A.val ∩ B.val)
      have hbadFin : badN.Finite := by
        refine Set.Finite.union ?_ ?_
        · exact (Fidx.finite_toSet.preimage (fun _ _ _ _ h ↦ Sum.inl.inj h))
        · refine Set.Finite.biUnion ?_ fun B hB ↦
            isMaximalAlmostDisjoint_madFamily.finite_inter A.property B.property
              (fun h ↦ hB.2 (Subtype.ext h.symm))
          exact (Fidx.finite_toSet.preimage (fun _ _ _ _ h ↦ Sum.inr.inj h)).subset
            fun B hB ↦ hB.1
      have hAinf : A.val.Infinite :=
        isMaximalAlmostDisjoint_madFamily.infinite_members A.val A.property
      obtain ⟨n, hnA, hnbad⟩ := (hAinf.sdiff hbadFin).nonempty
      let f : FinSimplex :=
        { supp := {n}
          val := fun m ↦ if m = n then 1 else 0
          nonneg := fun m ↦ by split_ifs <;> norm_num
          zero_outside := fun m hm ↦ by simp only [Finset.mem_singleton.not.mp hm, ↓reduceIte]
          sum_le := by simp }
      refine ⟨eval f, hIW fun j hj ↦ ?_, ⟨f, rfl⟩⟩
      have heq : eval f j = franklinMap (OnePoint.some (.mad A)) j := by
        cases j with
        | inl m =>
          have hmn : m ≠ n := by
            rintro rfl; exact hnbad (Or.inl hj)
          have hne : (OnePoint.some (Psi.mad A) : FranklinCompact.Space) ≠ OnePoint.some (.nat m) :=
            fun h ↦ by cases OnePoint.coe_injective h
          simp only [eval, hmn, ↓reduceIte, franklinMap, hne, f]
        | inr B =>
          simp only [franklinMap, eval, f, OnePoint.coe_injective.mem_set_image, nhdSet]
          by_cases hBA : B = A
          · subst hBA; simp only [Finset.sum_ite_eq', Finset.mem_filter, Finset.mem_singleton, hnA,
              and_self, ↓reduceIte, sdiff_empty, singleton_union, mem_insert_iff, mem_image,
              reduceCtorEq, and_false, exists_const, or_false]
          · have hnB : n ∉ B.val := fun h ↦
              hnbad (Or.inr (mem_iUnion₂.mpr ⟨B, ⟨hj, hBA⟩, hnA, h⟩))
            have hAB : A ≠ B := Ne.symm hBA
            simp only [Finset.sum_ite_eq', Finset.mem_filter, Finset.mem_singleton, hnB, and_false,
                ↓reduceIte, sdiff_empty, singleton_union, mem_insert_iff, Psi.mad.injEq, hAB,
                mem_image, reduceCtorEq, exists_const, or_self]
      rw [heq]
      exact (hTo j hj).2

private theorem continuous_franklinMap : Continuous franklinMap := by
  classical
  refine continuous_pi fun j ↦ ?_
  have hclopen : ∀ (S : Set Psi), IsOpen S → IsCompact S →
      IsClopen (OnePoint.some '' S : Set FranklinCompact.Space) := fun S ho hc ↦
    ⟨(hc.image OnePoint.isOpenEmbedding_coe.continuous).isClosed,
      OnePoint.isOpenEmbedding_coe.isOpenMap S ho⟩
  cases j with
  | inl n =>
    have hcl : IsClopen ({OnePoint.some (.nat n)} : Set FranklinCompact.Space) := by
      simpa using hclopen {Psi.nat n} (isOpen_singleton_nat n) isCompact_singleton
    refine continuous_const.if ?_ continuous_const
    intro x hx; exact (hcl.frontier_eq ▸ hx : x ∈ (∅ : Set FranklinCompact.Space)).elim
  | inr A =>
    have hcl : IsClopen (OnePoint.some '' nhdSet A ∅ : Set FranklinCompact.Space) :=
      hclopen (nhdSet A ∅) (isOpen_nhdSet A finite_empty) (isCompact_nhdSet A ∅)
    refine continuous_const.if ?_ continuous_const
    intro x hx; exact (hcl.frontier_eq ▸ hx : x ∈ (∅ : Set FranklinCompact.Space)).elim

private theorem franklinMap_injective : Function.Injective franklinMap := by
  classical
  intro x y hxy
  have hnat : ∀ n, (x = OnePoint.some (.nat n) ↔ y = OnePoint.some (.nat n)) := fun n ↦ by
    have h := congrFun hxy (.inl n)
    simp only [franklinMap] at h
    by_cases hx : x = OnePoint.some (.nat n) <;> by_cases hy : y = OnePoint.some (.nat n) <;>
      simp [hx, hy] at h ⊢
  have hmad : ∀ A : ↥madFamily,
      (x ∈ OnePoint.some '' nhdSet A ∅ ↔ y ∈ OnePoint.some '' nhdSet A ∅) := fun A ↦ by
    have h := congrFun hxy (.inr A)
    simp only [franklinMap] at h
    by_cases hx : x ∈ OnePoint.some '' nhdSet A ∅ <;>
      by_cases hy : y ∈ OnePoint.some '' nhdSet A ∅ <;>
      simp [hx, hy] at h ⊢
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe v =>
      cases v with
      | nat n =>
        have := (hnat n).mpr rfl
        exact (OnePoint.coe_ne_infty _ this.symm).elim
      | mad A =>
        have h1 : OnePoint.some (Psi.mad A) ∈ OnePoint.some '' nhdSet A ∅ :=
          ⟨Psi.mad A, Or.inl rfl, rfl⟩
        obtain ⟨u, _, hu⟩ := (hmad A).mpr h1
        exact (OnePoint.coe_ne_infty u hu).elim
  | coe u =>
    cases u with
    | nat n => exact ((hnat n).mp rfl).symm
    | mad A =>
      have h1 : OnePoint.some (Psi.mad A) ∈ OnePoint.some '' nhdSet A ∅ :=
        ⟨Psi.mad A, Or.inl rfl, rfl⟩
      obtain ⟨v, hv, rfl⟩ := (hmad A).mp h1
      cases v with
      | nat n =>
        have h2 := (hnat n).mpr rfl
        cases OnePoint.coe_injective h2
      | mad B =>
        rcases hv with h | ⟨m, _, hm⟩
        · rw [Psi.mad.inj h]
        · cases hm

private def franklinEmb : FranklinCompact.Space → Space :=
  fun x ↦ ⟨franklinMap x, franklinMap_mem_K x⟩

private theorem isClosedEmbedding_franklinEmb : IsClosedEmbedding franklinEmb :=
  (continuous_franklinMap.subtype_mk franklinMap_mem_K).isClosedEmbedding fun _ _ h ↦
    franklinMap_injective (congrArg Subtype.val h)

theorem not_frechetUrysohn : ¬FrechetUrysohnSpace Space :=
  fun _ ↦ FranklinCompact.not_frechetUrysohnSpace
    isClosedEmbedding_franklinEmb.isInducing.frechetUrysohnSpace

theorem not_completelyNormal : ¬CompletelyNormalSpace Space :=
  fun _ ↦ FranklinCompact.not_completelyNormalSpace
    isClosedEmbedding_franklinEmb.isInducing.completelyNormalSpace

end TopologyByExample.FuzzyFranklin
