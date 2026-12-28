/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin014
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Pointwise limits of rational evaluations

Consider additive maps from the rationals to the circle vanishing at one.
The pointwise closure of rational evaluations is compact. Each nonzero
argument takes infinitely many values on this closure. Its individual
fibers have empty interior. In contrast, any null sequence on the domain
converges on the dense family of evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.EssentialCC

/-- A compact group with a nontrivial character of order two. -/
def base : AddSubgroup (ℚ → UnitAddCircle) where
  carrier := {f | (∀ x y, f (x+y) = f x + f y) ∧ f 1 = 0}
  zero_mem' := by simp
  add_mem' := by
    intro f g hf hg
    constructor
    · intro x y
      simp only [Pi.add_apply, hf.1 x y, hg.1 x y]
      abel
    · exact (congrArg₂ (· + ·) hf.2 hg.2).trans (add_zero _)
  neg_mem' := by
    intro f hf
    exact ⟨fun x y ↦ by simp only [Pi.neg_apply, hf.1 x y, neg_add],
      (congrArg Neg.neg hf.2).trans neg_zero⟩

/-- Elements of the compact coefficient group. -/
abbrev B := ↥base

instance : CompactSpace B := by
  have h : IsClosed (base : Set (ℚ → UnitAddCircle)) := by
    change IsClosed {f : ℚ → UnitAddCircle | (∀ x y, f (x+y) = f x + f y) ∧ f 1 = 0}
    simp only [ofPred_and, ofPred_forall]
    refine IsClosed.inter ?_ (isClosed_eq (continuous_apply _) continuous_const)
    exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
      isClosed_eq (continuous_apply _) ((continuous_apply x).add (continuous_apply y))
  exact isCompact_iff_compactSpace.mp h.isCompact

/-- Evaluation at one half. -/
def bit : B →+ UnitAddCircle := AddMonoidHom.mk' (fun x ↦ x.val (1/2)) (fun _ _ ↦ rfl)

theorem continuous_bit : Continuous bit :=
  (continuous_apply (1/2 : ℚ)).comp continuous_subtypeVal

theorem bit_two (x : B) : bit x + bit x = 0 := by
  change x.val _ + x.val _ = 0
  rw [← x.property.1]
  convert x.property.2 using 2
  norm_num

theorem exists_bit : ∃ x : B, bit x ≠ 0 := by
  let g (q : ℚ) : UnitAddCircle := (q : ℝ)
  have hg : g ∈ base := by
    constructor
    · intro x y
      simp only [g, Rat.cast_add, AddCircle.coe_add]
    · simp [g, AddCircle.coe_period]
  refine ⟨⟨g, hg⟩, ?_⟩
  change g (1/2) ≠ 0
  apply norm_ne_zero_iff.mp
  have he : g (1/2) = ((1/2 : ℝ) : UnitAddCircle) := by simp [g]
  rw [he, AddCircle.norm_half_period_eq]
  norm_num

/-- Multiplication by a nonzero integer is injective on the coefficient group. -/
theorem multiple_ne {x : B} (hx : x ≠ 0) {m : ℤ} (hm : m ≠ 0) : m • x ≠ 0 := by
  intro he
  let f : ℚ →+ UnitAddCircle := AddMonoidHom.mk' x.val x.property.1
  apply hx
  apply Subtype.ext
  funext q
  have hy := congrFun (congrArg Subtype.val he) (q / m)
  change m • f (q / m) = 0 at hy
  rwa [← map_zsmul, zsmul_eq_mul, mul_div_cancel₀ _ (Int.cast_ne_zero.mpr hm)] at hy

private theorem infinite_values {x : B} (hx : x ≠ 0) : (range x.val).Infinite := by
  intro hf
  let f : ℚ →+ UnitAddCircle := AddMonoidHom.mk' x.val x.property.1
  have : Finite f.range := hf.to_subtype
  let n := Nat.card f.range
  have hn : (n : ℤ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  apply multiple_ne hx hn
  rw [natCast_zsmul]
  apply Subtype.ext
  funext q
  let y : f.range := ⟨f q, mem_range_self q⟩
  exact congrArg Subtype.val (show n • y = 0 from card_nsmul_eq_zero')

/-- The evaluation homomorphism. -/
def ev : ℚ →+ (B → UnitAddCircle) :=
  AddMonoidHom.mk' (fun q x ↦ x.val q) (fun p q ↦ funext fun x ↦ x.property.1 p q)

/-- The pointwise closure of the evaluations. -/
abbrev Dual := ↥ev.range.topologicalClosure

instance : CompactSpace Dual :=
  isCompact_iff_compactSpace.mp ev.range.isClosed_topologicalClosure.isCompact

/-- Regard an element of this closure as a character. -/
def char (χ : Dual) : B →+ UnitAddCircle := AddMonoidHom.mk' χ.val (by
  intro x y
  have h : closure (ev.range : Set (B → UnitAddCircle)) ⊆
      {f | f (x+y) = f x + f y} := by
    refine closure_minimal ?_ (isClosed_eq (continuous_apply _)
      ((continuous_apply x).add (continuous_apply y)))
    rintro _ ⟨q, rfl⟩
    rfl
  exact h χ.property)

private def point (q : ℚ) : Dual :=
  ⟨ev q, ev.range.le_topologicalClosure (mem_range_self q)⟩

private theorem dense_points : DenseRange point := by
  intro χ
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  have he : Subtype.val '' range point = (ev.range : Set (B → UnitAddCircle)) := by
    rw [← range_comp]
    rfl
  rw [he]
  exact χ.property

private theorem avoid {b : B} (hb : b ≠ 0) (z : UnitAddCircle) :
    Dense {χ : Dual | char χ b ≠ z} := by
  apply dense_iff_inter_open.mpr
  intro U hu hne
  by_contra h
  have eq (χ : Dual) (hx : χ ∈ U) : χ.val b = z :=
    by_contra fun hs ↦ h ⟨χ, hx, hs⟩
  obtain ⟨a, ha⟩ := hne
  let V (d : Dual) := {x | x - d ∈ U}
  have hv (d) : IsOpen (V d) := hu.preimage (continuous_id.sub continuous_const)
  have hc : univ ⊆ ⋃ d, V d :=
    fun x _ ↦ mem_iUnion.mpr ⟨x-a, by simpa [V] using ha⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover _ hv hc
  apply infinite_values hb
  apply (F.finite_toSet.image fun d ↦ z + d.val b).subset
  rintro _ ⟨q, rfl⟩
  obtain ⟨d, hd, hqd⟩ := mem_iUnion₂.mp (hF (mem_univ (point q)))
  exact ⟨d, hd, (sub_eq_iff_eq_add.mp (eq _ hqd)).symm⟩

/-- An array, indexed first by its sequence index and then by its column. -/
abbrev Array := ℕ → ℕ → B

/-- All columns tend to zero in the coefficient group. -/
def Null (s : Array) : Prop := ∀ j, Tendsto (fun n ↦ s n j) atTop (𝓝 0)

/-- The finite test at depth `r`. -/
def Pass (χ : Dual) (s : Array) (r n : ℕ) : Prop :=
  ∀ j ≤ r, ‖char χ (s n j)‖ < 1 / ((r : ℝ) + 1)

private theorem pass_open (s : Array) (r n : ℕ) : IsOpen {χ | Pass χ s r n} := by
  simp only [Pass, ofPred_forall]
  exact (finite_Iic r).isOpen_biInter
    (f := fun j ↦ {χ | ‖char χ (s n j)‖ < 1 / ((r : ℝ) + 1)}) fun j _ ↦
    isOpen_lt
    (((continuous_apply (s n j)).comp continuous_subtypeVal).norm) continuous_const

private theorem eventual_pass {s : Array} (hs : Null s) (q : ℚ) (r : ℕ) :
    ∀ᶠ n in atTop, Pass (point q) s r n := by
  apply (finite_Iic r).eventually_all.mpr
  intro j _
  have hc : Continuous fun x : B ↦ x.val q := (continuous_apply _).comp continuous_subtypeVal
  have ht := (hc.tendsto _).comp (hs j)
  exact ht.norm.eventually (gt_mem_nhds (by
     simp only [ZeroMemClass.coe_zero, Pi.zero_apply, norm_zero]; positivity))

/-- Meet countably many array tests while avoiding a countable family of fibers. -/
theorem choose_char {ι : Type} [Countable ι] (s : ι → Array) (hs : ∀ i, Null (s i))
    (A : ι → Set ℕ) (ha : ∀ i, (A i).Infinite) (D : Set (B × UnitAddCircle))
    (hd : D.Countable) (hn : ∀ p ∈ D, p.1 ≠ 0) :
    ∃ χ : Dual, (∀ p ∈ D, char χ p.1 ≠ p.2) ∧
      ∀ i r, {n ∈ A i | Pass χ (s i) r n}.Infinite := by
  have : Countable D := hd.to_subtype
  let W (d : D) := {χ : Dual | char χ d.val.1 ≠ d.val.2}
  let V (q : ι × ℕ × ℕ) := ⋃ n ∈ A q.1 ∩ Ioi q.2.2, {χ | Pass χ (s q.1) q.2.1 n}
  have ho (d : D) : IsOpen (W d) :=
    isOpen_ne_fun ((continuous_apply d.val.1).comp continuous_subtypeVal) continuous_const
  have hV (q) : IsOpen (V q) := isOpen_biUnion fun _ _ ↦ pass_open _ _ _
  have dense (q : ι × ℕ × ℕ) : Dense (V q) := by
    apply (show Dense (range point) from dense_points).mono
    rintro _ ⟨a, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (eventual_pass (hs q.1) a q.2.1)
    obtain ⟨n, hn, hgt⟩ := (ha q.1).exists_gt (max N q.2.2)
    exact mem_iUnion₂.mpr ⟨n, ⟨hn, (le_max_right _ _).trans_lt hgt⟩,
      hN n ((le_max_left _ _).trans hgt.le)⟩
  let F : D ⊕ (ι × ℕ × ℕ) → Set Dual := Sum.elim W V
  have hopen : ∀ p, IsOpen (F p) := Sum.rec ho hV
  have hden : ∀ p, Dense (F p) := Sum.rec (fun d ↦ avoid (hn _ d.property) _) dense
  obtain ⟨χ, hχ⟩ := (dense_iInter_of_isOpen hopen hden).nonempty
  refine ⟨χ, fun p hp ↦ mem_iInter.mp hχ (.inl ⟨p, hp⟩), fun i r h ↦ ?_⟩
  obtain ⟨k, hk⟩ := h.bddAbove
  obtain ⟨n, ⟨hn, hg⟩, hm⟩ := mem_iUnion₂.mp
    (show χ ∈ V (i,r,k) from mem_iInter.mp hχ (.inr (i,r,k)))
  exact (not_le.mpr hg) (hk ⟨hn, hm⟩)

end TopologyByExample.OpenProblems.Resolved.EssentialCC
