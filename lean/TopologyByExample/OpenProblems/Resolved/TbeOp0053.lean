/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.OpenProblems.Resolved.IsometryGroup
import TopologyByExample.Cardinals.ProductWeight
import TopologyByExample.Cardinals.Operators
import TopologyByExample.Spaces.MADPsiSpace
import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# The obstruction to a universal group of weight ℵ₁ under CH

Under CH, test the proposed host on isometry groups of metric spaces of cardinality
at most the continuum. For each ideal of subsets of the natural numbers use bounded
arrays supported on finitely many blocks, with rows in the ideal and an extra padding
row. The ideal determines which families of sign changes are small at each vector.

A continuous isometric action of the host and a point of this action detect translations
of norm at least one. Work in a block whose symmetries move the point very little.
For a set of rows in the ideal, fill these rows and the padding row with infinitely many
copies of each dyadic value up to a given scale. Subtracting one of the rows leaves
the same multiplicities as adding it at half the scale. A coordinate permutation
therefore compares the two translation lengths. Telescoping detects each chosen row
by a distance gap at one of finitely many scales. Conversely, continuity at the test
points for the gap shows that the detected rows lie in the ideal.

Thus a countable sequence of orbit points determines the ideal. There are at most
continuum many codes but strictly more ideals, using the almost disjoint branches
of the binary tree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ
open scoped ENNReal lp

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0053

private abbrev Branch := ℕ → Bool

private def Small (S : Set Branch) (A : Set ℕ) : Prop :=
  ∃ F : Set Branch, F.Finite ∧ F ⊆ S ∧ (A \ ⋃ f ∈ F, (Ellentuck.branch f).val).Finite

variable {S : Set Branch} {A B : Set ℕ}

private theorem Small.mono (h : Small S A) (e : B ⊆ A) : Small S B := by
  obtain ⟨F, hf, hs, ha⟩ := h
  exact ⟨F, hf, hs, ha.subset (sdiff_subset_sdiff_left e)⟩

private theorem Small.union (h : Small S A) (g : Small S B) : Small S (A ∪ B) := by
  obtain ⟨F, hf, hs, ha⟩ := h
  obtain ⟨G, hg, ht, hb⟩ := g
  refine ⟨F ∪ G, hf.union hg, union_subset hs ht, (ha.union hb).subset ?_⟩
  rintro x ⟨hx|hx, hn⟩
  · exact .inl ⟨hx, fun h ↦ hn (biUnion_subset_biUnion_left subset_union_left h)⟩
  exact .inr ⟨hx, fun h ↦ hn (biUnion_subset_biUnion_left subset_union_right h)⟩

private theorem small_finite (h : A.Finite) : Small S A :=
  ⟨∅, finite_empty, empty_subset _, h.subset sdiff_subset⟩

private theorem branch_iff (x : Branch) : Small S (Ellentuck.branch x).val ↔ x ∈ S := by
  constructor
  · rintro ⟨F, hf, hs, hx⟩
    by_contra hn
    have hh (f : Branch) (h : f ∈ F) :
        ((Ellentuck.branch x).val ∩ (Ellentuck.branch f).val).Finite :=
      almostDisjoint_binaryBranchFamily.finite_inter (mem_range_self _) (mem_range_self _)
        (injective_binaryBranch.ne (fun e ↦ hn (e ▸ hs h)))
    apply (Ellentuck.branch x).property
    refine (hx.union (hf.biUnion hh)).subset fun i hi ↦ ?_
    by_cases h : i ∈ ⋃ f ∈ F, (Ellentuck.branch f).val
    · obtain ⟨f, hf, he⟩ := mem_iUnion₂.mp h
      exact .inr (mem_iUnion₂.mpr ⟨f, hf, hi, he⟩)
    exact .inl ⟨hi, h⟩
  intro hx
  exact ⟨{x}, finite_singleton _, singleton_subset_iff.mpr hx, by simp⟩

private def outside (S : Set Branch) : Filter ℕ where
  sets := {A | Small S Aᶜ}
  univ_sets := small_finite (by simp)
  sets_of_superset h e := Small.mono h (compl_subset_compl.mpr e)
  inter_sets h g := by
    change Small S (_ ∩ _)ᶜ
    rw [compl_inter]
    exact Small.union h g

private abbrev Idx := ℕ × ℕ × ℕ × ℕ
private abbrev D := ℓ^∞(Idx, ℝ)

private def sp (S : Set Branch) : AddSubgroup D where
  carrier := {x | (∀ᶠ b in atTop, ∀ j k l, x (b, j, k, l) = 0) ∧
    ∀ᶠ i in outside S, ∀ b k l, x (b, i+1, k, l) = 0}
  zero_mem' := ⟨.of_forall fun _ _ _ _ ↦ rfl, .of_forall fun _ _ _ _ ↦ rfl⟩
  add_mem' := by
    rintro x y ⟨h, h'⟩ ⟨g, g'⟩
    constructor
    · filter_upwards [h, g] with b hb gb j k l
      exact (congrArg₂ (· + ·) (hb j k l) (gb j k l)).trans (add_zero _)
    filter_upwards [h', g'] with i hi gi b k l
    exact (congrArg₂ (· + ·) (hi b k l) (gi b k l)).trans (add_zero _)
  neg_mem' := by
    rintro x ⟨h, g⟩
    constructor
    · filter_upwards [h] with b hb j k l
      exact (congrArg Neg.neg (hb j k l)).trans neg_zero
    filter_upwards [g] with i hi b k l
    exact (congrArg Neg.neg (hi b k l)).trans neg_zero

private abbrev E (S : Set Branch) := ↥(sp S)
private abbrev H (S : Set Branch) := E S ≃ᵢ E S
attribute [local instance] IsometryGroup.pointwise IsometryGroup.isTopologicalGroup
  IsometryGroup.t2Space

private def zone (b : ℕ) (A : Set ℕ) (p : Idx) :=
  p.1 = b ∧ (p.2.1 = 0 ∨ p.2.1 - 1 ∈ A)

private theorem vanishes (h : Small S A) : ∀ᶠ i in outside S, i ∉ A :=
  show Small S Aᶜᶜ from by simpa

private theorem supported (b : ℕ) (ha : Small S A) (x : D)
    (hx : ∀ p, ¬zone b A p → x p = 0) : x ∈ sp S := by
  constructor
  · filter_upwards [eventually_gt_atTop b] with i hi j k l
    exact hx _ fun h ↦ hi.ne' h.1
  filter_upwards [vanishes ha] with i hi n k l
  exact hx _ fun h ↦ hi (h.2.resolve_left (Nat.succ_ne_zero i))

private abbrev val (x : E S) (i : Idx) : ℝ := x.val i

private theorem ext {x y : E S} (h : ∀ i, val x i = val y i) : x = y :=
  Subtype.ext (lp.ext (funext h))

private def ZeroBlock (b : ℕ) (x : E S) := ∀ j k l, val x (b, j, k, l) = 0
private def Local (b : ℕ) (g : H S) := ∀ x, ZeroBlock b x → g x = x

open scoped Classical in
private theorem motion (b : ℕ) (ha : Small S A) (σ : Equiv.Perm Idx)
    (hσ : ∀ i, ¬zone b A i → σ i = i) (s : Idx → Prop)
    (hs : ∀ i, s i → zone b A i) :
    ∃ g : H S, Local b g ∧ (∀ x y, g (x + y) = g x + g y) ∧
      ∀ x i, val (g x) i = if s i then -val x (σ i) else val x (σ i) := by
  classical
  have build (τ : Equiv.Perm Idx) (ht : ∀ i, ¬zone b A i → τ i = i)
      (r : Idx → Prop) (hr : ∀ i, r i → zone b A i) (x : E S) :
      ∃ y : E S, ∀ i, val y i = if r i then -val x (τ i) else val x (τ i) := by
    let u (i : Idx) := if r i then -val x (τ i) else val x (τ i)
    have hu : Memℓp u ∞ := by
      apply memℓp_infty
      refine ⟨‖x.val‖, forall_mem_range.mpr (fun i ↦ ?_)⟩
      simp only [u, apply_ite Norm.norm, norm_neg, ite_self]
      exact lp.norm_apply_le_norm ENNReal.top_ne_zero _ _
    let y : D := ⟨u, hu⟩
    have hy : y - x.val ∈ sp S := by
      apply supported b ha
      intro i hi
      change u i - val x i = 0
      simp [u, mt (hr i) hi, ht i hi]
    exact ⟨⟨y, sub_add_cancel y x.val ▸ (sp S).add_mem hy x.property⟩, fun _ ↦ rfl⟩
  have inv (i) (h : ¬zone b A i) : σ.symm i = i := σ.symm_apply_eq.mpr (hσ i h).symm
  have hs' (i) (h : s (σ.symm i)) : zone b A i :=
    by_contra fun hn ↦ hn (hs i (by rwa [inv i hn] at h))
  choose f hf using build σ hσ s hs
  choose g hg using build σ.symm inv (s ∘ σ.symm) hs'
  have h1 : LeftInverse g f := by
    intro x
    exact ext fun i ↦ by by_cases h : s (σ.symm i) <;> simp [hg, hf, comp_apply, h]
  have h2 : RightInverse g f := by
    intro x
    exact ext fun i ↦ by by_cases h : s i <;> simp [hf, hg, comp_apply, h]
  have hd (x y : E S) : dist (f x) (f y) = dist x y := by
    rw [dist_eq_norm, dist_eq_norm]
    have h (i) : ‖(f x - f y).val i‖ = ‖(x-y).val (σ i)‖ := by
      change ‖val (f x) i - val (f y) i‖ = ‖val x _ - val y _‖
      rw [hf, hf]
      split
      · rw [neg_sub_neg, norm_sub_rev]
      rfl
    apply le_antisymm
    · exact lp.norm_le_of_forall_le (norm_nonneg (x-y)) fun i ↦
        (h i).trans_le (lp.norm_apply_le_norm ENNReal.top_ne_zero _ _)
    exact lp.norm_le_of_forall_le (norm_nonneg (f x-f y)) fun i ↦ by
      obtain ⟨j, rfl⟩ := σ.surjective i
      exact (h j).symm.trans_le (lp.norm_apply_le_norm ENNReal.top_ne_zero _ _)
  refine ⟨⟨⟨f, g, h1, h2⟩, Isometry.of_dist_eq hd⟩, ?_, ?_, hf⟩
  · intro x hx
    change f x = x
    apply ext
    intro i
    rw [hf]
    by_cases h : zone b A i
    · have hh : zone b A (σ i) := by_contra fun hn ↦ hn (by rwa [σ.injective (hσ _ hn)])
      have hz (p : Idx) (hp : zone b A p) : val x p = 0 := by
        obtain ⟨n, j, k, l⟩ := p
        obtain rfl : n = b := hp.1
        exact hx _ _ _
      simp [hz i h, hz _ hh]
    simp [hσ i h, mt (hs i) h]
  intro x y
  change f (x+y) = f x + f y
  apply ext
  intro i
  change val (f (x+y)) i = val (f x) i + val (f y) i
  rw [hf, hf, hf]
  change (if s i then -(val x _ + val y _) else val x _ + val y _) = _
  split <;> simp [add_comm]

private def dy (n : ℕ) : ℝ := (1 / 2)^n

private theorem dypos (n : ℕ) : 0 < dy n := by unfold dy; positivity

private theorem dysucc (n : ℕ) : dy (n+1) + dy (n+1) = dy n := by
  unfold dy
  rw [pow_succ]
  ring

open scoped Classical in
private theorem vector (b : ℕ) (ha : Small S A) (n : ℕ) :
    ∃ x : E S, ∀ p, val x p = if zone b A p then
      if p.2.2.1 = 0 then 0 else dy (n + (p.2.2.1 - 1)) else 0 := by
  classical
  let u (p : Idx) := if zone b A p then
    if p.2.2.1 = 0 then 0 else dy (n + (p.2.2.1 - 1)) else 0
  have hu : Memℓp u ∞ := by
    apply memℓp_infty
    refine ⟨1, forall_mem_range.mpr fun p ↦ ?_⟩
    unfold u
    split
    · split
      · simp
      rw [Real.norm_of_nonneg (dypos _).le]
      exact pow_le_one₀ (by norm_num) (by norm_num)
    simp
  let x : D := ⟨u, hu⟩
  exact ⟨⟨x, supported b ha x fun p h ↦ ite_eq_right h⟩, fun _ ↦ rfl⟩

private def row (b i : ℕ) (p : Idx) := p.1 = b ∧ p.2.1 = i+1
private def profile (n k : ℕ) : ℝ := if k = 0 then 0 else dy (n + (k-1))

open scoped Classical in
private def pad (b : ℕ) (ha : Small S A) (n : ℕ) := (vector b ha n).choose

open scoped Classical in
private theorem pad_val (b : ℕ) (ha : Small S A) (n : ℕ) (p : Idx) :
    val (pad b ha n) p = if zone b A p then profile n p.2.2.1 else 0 :=
  (vector b ha n).choose_spec p

private def spike (S : Set Branch) (b i n : ℕ) : E S :=
  pad b (small_finite (finite_singleton i)) n - pad b (small_finite finite_empty) n

open scoped Classical in
private theorem spike_val (S : Set Branch) (b i n : ℕ) (p : Idx) :
    val (spike S b i n) p = if row b i p then profile n p.2.2.1 else 0 := by
  classical
  change val (pad b (small_finite (S := S) (finite_singleton i)) n) p -
    val (pad b (small_finite (S := S) finite_empty) n) p = _
  rw [pad_val, pad_val]
  by_cases h : row b i p
  · have h₁ : zone b {i} p := ⟨h.1, Or.inr (by simp [h.2])⟩
    have h₂ : ¬zone b ∅ p := by simp [zone, h.2]
    simp only [ite_eq_left h₁, ite_eq_right h₂, ite_eq_left h, sub_zero]
  have he : zone b {i} p ↔ zone b ∅ p := by
    refine ⟨fun h₁ ↦ ⟨h₁.1, Or.inl ?_⟩, fun h₁ ↦ ⟨h₁.1, ?_⟩⟩
    · rcases h₁.2 with h₀|h₀
      · exact h₀
      have h₂ : p.2.1 - 1 = i := h₀
      have h₃ : p.2.1 ≠ i+1 := fun hh ↦ h ⟨h₁.1, hh⟩
      omega
    exact h₁.2.imp_right (fun hh ↦ hh.elim)
  simp only [ite_eq_right h, he, sub_self]

private theorem row_zone {i b : ℕ} {p : Idx} (hi : i ∈ A) (h : row b i p) : zone b A p :=
  ⟨h.1, Or.inr (by rw [h.2, Nat.add_sub_cancel]; exact hi)⟩

private theorem flip (S : Set Branch) (b i : ℕ) :
    ∃ g : H S, Local b g ∧ (∀ x y, g (x+y) = g x + g y) ∧
      (∀ n, g (spike S b i n) = -spike S b i n) ∧
      (∀ x, (∀ b k l, val x (b, i+1, k, l) = 0) → g x = x) := by
  classical
  obtain ⟨g, hg, hadd, hv⟩ := motion b (small_finite (S := S) (finite_singleton i))
    (Equiv.refl _) (fun _ _ ↦ rfl) (row b i) (fun _ ↦ row_zone (mem_singleton _))
  refine ⟨g, hg, hadd, fun n ↦ ext fun p ↦ ?_, fun x h ↦ ext fun p ↦ ?_⟩
  · change val (g _) p = -val (spike S b i n) p
    rw [hv, Equiv.refl_apply, spike_val]
    split <;> simp
  rw [hv, Equiv.refl_apply]
  split
  next hs =>
    obtain ⟨a, j, k, l⟩ := p
    obtain rfl : j = i+1 := hs.2
    simp [h]
  rfl

private def Palette (b : ℕ) (A : Set ℕ) (n : ℕ) (x : E S) : Prop :=
  (∀ p, ¬zone b A p → val x p = 0) ∧
  (∀ p, zone b A p → val x p ∈ range (profile n)) ∧
  ∀ c : ℝ, c ∈ range (profile n) ↔ Infinite {p : Subtype (zone b A) // val x p = c}

private theorem palette {b n : ℕ} {x : E S}
    (h0 : ∀ p, ¬zone b A p → val x p = 0)
    (h1 : ∀ p, zone b A p → val x p ∈ range (profile n))
    (h2 : ∀ k, ∃ j, ∀ l, zone b A (b, j, k, l) ∧ val x (b, j, k, l) = profile n k) :
    Palette b A n x := by
  refine ⟨h0, h1, fun c ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨k, rfl⟩
    obtain ⟨j, hj⟩ := h2 k
    exact Infinite.of_injective (fun l ↦
      (⟨⟨(b,j,k,l), (hj l).1⟩, (hj l).2⟩ :
        {p : Subtype (zone b A) // val x p = profile n k}))
      (fun _ _ e ↦ congrArg (fun p ↦ p.val.val.2.2.2) e)
  intro hi
  obtain ⟨p, hp⟩ := Classical.arbitrary {p : Subtype (zone b A) // val x p = c}
  exact hp ▸ h1 p p.property

private theorem near {i : ℕ} (b n : ℕ) (ha : Small S A) (hi : i ∈ A) :
    Palette b A n (pad b ha n - spike S b i n) := by
  classical
  have hv (p : Idx) : val (pad b ha n - spike S b i n) p =
      (if zone b A p then profile n p.2.2.1 else 0) -
      (if row b i p then profile n p.2.2.1 else 0) :=
    congrArg₂ (· - ·) (pad_val b ha n p) (spike_val S b i n p)
  apply palette
  · intro p h
    simp [hv, h, mt (row_zone hi) h]
  · intro p h
    rw [hv, ite_eq_left h]
    split
    · exact ⟨0, by simp [profile]⟩
    rw [sub_zero]; exact mem_range_self _
  intro k
  exact ⟨0, fun l ↦ by simp [hv, zone, row]⟩

private theorem far {i : ℕ} (b n : ℕ) (ha : Small S A) (hi : i ∈ A) :
    Palette b A n (pad b ha (n+1) + spike S b i (n+1)) := by
  classical
  have hv (p : Idx) : val (pad b ha (n+1) + spike S b i (n+1)) p =
      (if zone b A p then profile (n+1) p.2.2.1 else 0) +
      (if row b i p then profile (n+1) p.2.2.1 else 0) :=
    congrArg₂ (· + ·) (pad_val b ha _ p) (spike_val S b i _ p)
  have hh (k : ℕ) : profile (n+1) k + profile (n+1) k = profile n k := by
    cases k with
    | zero => simp [profile]
    | succ k => simpa [profile, Nat.add_right_comm n 1 k] using dysucc (n+k)
  apply palette
  · intro p h
    simp [hv, h, mt (row_zone hi) h]
  · intro p h
    rw [hv, ite_eq_left h]
    split
    · rw [hh]; exact mem_range_self _
    rw [add_zero]
    cases p.2.2.1 with
    | zero => exact ⟨0, by simp [profile]⟩
    | succ k => exact ⟨k+2, by simp [profile, Nat.add_right_comm n 1 k, Nat.add_assoc]⟩
  intro k
  exact ⟨i+1, fun l ↦ by simp [hv, zone, row, hi, hh]⟩

private theorem match_vectors {b n : ℕ} {x y : E S} (ha : Small S A)
    (hx : Palette b A n x) (hy : Palette b A n y) :
    ∃ g : H S, Local b g ∧ (∀ v w, g (v+w) = g v + g w) ∧ g x = y := by
  classical
  let f (p : Subtype (zone b A)) := val x p
  let t (p : Subtype (zone b A)) := val y p
  have hf (c : ℝ) : Nonempty ({p // t p = c} ≃ {p // f p = c}) := by
    by_cases h : c ∈ range (profile n)
    · have : Infinite {p // t p = c} := (hy.2.2 c).mp h
      have : Infinite {p // f p = c} := (hx.2.2 c).mp h
      exact nonempty_equiv_of_countable
    have he (z : E S) (hz : Palette b A n z) (p : Subtype (zone b A)) :
        val z p ≠ c := by
      intro hp
      exact h (hp ▸ hz.2.1 p p.property)
    have : IsEmpty {p // t p = c} := ⟨fun p ↦ he _ hy p.val p.property⟩
    have : IsEmpty {p // f p = c} := ⟨fun p ↦ he _ hx p.val p.property⟩
    exact ⟨Equiv.equivOfIsEmpty _ _⟩
  let e := fun c ↦ (hf c).some
  let σ := Equiv.Perm.ofSubtype (Equiv.ofFiberEquiv e)
  have hs (p : Idx) (hp : ¬zone b A p) : σ p = p :=
    Equiv.Perm.ofSubtype_apply_of_not_mem _ hp
  obtain ⟨g, hg, hadd, he⟩ := motion b ha σ hs (fun _ ↦ False) (by simp)
  refine ⟨g, hg, hadd, ext fun p ↦ ?_⟩
  rw [he, ite_eq_right (not_false)]
  by_cases h : zone b A p
  · rw [show σ p = _ from Equiv.Perm.ofSubtype_apply_of_mem _ h]
    exact Equiv.ofFiberEquiv_map e ⟨p, h⟩
  rw [hs p h, hx.1 _ h, hy.1 _ h]

private theorem near_big {i : ℕ} (b : ℕ) (ha : Small S A) (_hi : i ∈ A) :
    1 ≤ ‖pad b ha 0 - spike S b i 0‖ := by
  have h := lp.norm_apply_le_norm ENNReal.top_ne_zero
    (pad b ha 0 - spike S b i 0).val (b,0,1,0)
  change ‖val (pad b ha 0) _ - val (spike S b i 0) _‖ ≤ _ at h
  simpa [pad_val, spike_val, profile, dy, row, zone] using! h

private theorem near_small {i : ℕ} (b n : ℕ) (ha : Small S A) (hi : i ∈ A) :
    ‖pad b ha n - spike S b i n‖ ≤ dy n := by
  apply lp.norm_le_of_forall_le (dypos n).le
  intro p
  obtain ⟨h0, h1, _⟩ := near b n ha hi
  change ‖val (pad b ha n - spike S b i n) p‖ ≤ _
  by_cases h : zone b A p
  · obtain ⟨k, he⟩ := h1 p h
    rw [← he, profile]
    split
    · rw [norm_zero]; exact (dypos n).le
    rw [Real.norm_of_nonneg (dypos _).le]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  rw [h0 _ h, norm_zero]
  exact (dypos n).le

open Cardinals in
private theorem weight_bound (S : Set Branch) : topWeight (H S) ≤ 𝔠 := by
  have hc : #(E S) ≤ 𝔠 := by
    have hi : Injective (val (S := S)) := fun _ _ he ↦ ext (congrFun he)
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_arrow, mk_real, lift_id, lift_id, mk_eq_aleph0, continuum_power_aleph0]
  have hw : weight (E S) ≤ 𝔠 := by
    rw [weight_eq_density]
    exact (density_le_card _).trans ((card_le_iff aleph0_le_continuum).mpr hc)
  have hπ : weight (E S → E S) ≤ 𝔠 := weight_pi_le aleph0_le_continuum
    (by simpa using hc) (fun _ ↦ by simpa using hw)
  have h := lift_weight_le_of_isInducing (IsometryGroup.isClosedEmbedding_pair
    (E := E S)).isInducing
  rw [lift_id, lift_id, weight_prod, max_self] at h
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight (H S)
  exact (csInf_le' (s := {κ : Cardinal.{0} | ∃ B : Set (Set (H S)),
    IsTopologicalBasis B ∧ #B = κ}) ⟨B, hb, rfl⟩).trans (hB.trans (h.trans hπ))

private theorem tends_one {T : Type} {l : Filter T} {g : T → H S}
    (h : ∀ x, ∀ᶠ i in l, g i x = x) : Tendsto g l (𝓝 1) := by
  apply IsometryGroup.isClosedEmbedding_pair.isInducing.tendsto_nhds_iff.mpr
  apply Tendsto.prodMk_nhds
  · apply tendsto_pi_nhds.mpr
    intro x
    exact tendsto_const_nhds.congr' ((h x).mono fun i hi ↦ hi.symm)
  apply tendsto_pi_nhds.mpr
  intro x
  exact tendsto_const_nhds.congr' ((h x).mono fun i hi ↦
    ((g i).symm_apply_eq.mpr hi.symm).symm)

private theorem fresh {U : Set (H S)} (hU : U ∈ 𝓝 1) :
    ∃ b, ∀ g : H S, Local b g → g ∈ U := by
  by_contra! h
  choose g hg hn using h
  have ht : Tendsto g atTop (𝓝 1) :=
    tends_one fun x ↦ x.property.1.mono (fun b hb ↦ hg b x hb)
  obtain ⟨b, hb⟩ := (ht.eventually hU).exists
  exact hn b hb

private def shift (x : E S) : H S := IsometryEquiv.addLeft x

private theorem shift_cont : Continuous (shift (S := S)) := by
  apply IsometryGroup.isClosedEmbedding_pair.isInducing.continuous_iff.mpr
  apply Continuous.prodMk
  · exact continuous_pi fun x ↦ continuous_id.add continuous_const
  exact continuous_pi fun x ↦ continuous_neg.add continuous_const

private theorem shift_zero : shift (0 : E S) = 1 := IsometryEquiv.ext fun _ ↦ zero_add _

private theorem shift_comm (g : H S) (ha : ∀ x y, g (x + y) = g x + g y) (v : E S) :
    g * shift v = shift (g v) * g := IsometryEquiv.ext fun x ↦ ha v x

section Action

variable {X : Type} [MetricSpace X] (R : H S →* (X ≃ᵢ X)) (x : X)

private def len (v : E S) := dist (R (shift v) x) x

private theorem displacement (u v : E S) :
    dist (R (shift u) x) (R (shift v) x) = len R x (u-v) := by
  have he : shift v * shift (u-v) = shift u := by
    apply IsometryEquiv.ext
    intro z
    change v + ((u-v) + z) = u + z
    abel
  conv_lhs =>
    lhs
    rw [← he, map_mul, IsometryEquiv.mul_apply]
  exact (R (shift v)).dist_eq _ _

private theorem close_moved {g : H S} (h : ∀ u v, g (u + v) = g u + g v) (v : E S) :
    dist (R g (R (shift v) x)) (R (shift (g v)) x) = dist (R g x) x := by
  rw [← IsometryEquiv.mul_apply, ← map_mul, shift_comm g h, map_mul, IsometryEquiv.mul_apply,
    IsometryEquiv.dist_eq]

private theorem close_len {g : H S} (h : ∀ u v, g (u + v) = g u + g v) (v : E S) :
    len R x v ≤ len R x (g v) + 2 * dist (R g x) x := by
  have ht := dist_triangle4 (R g (R (shift v) x)) (R (shift (g v)) x) x (R g x)
  rw [IsometryEquiv.dist_eq, close_moved R x h, dist_comm x] at ht
  unfold len
  linarith

private def tol (N : ℕ) : ℝ := 1 / (100 * (N + 1 : ℝ))

private theorem tol_pos (N : ℕ) : 0 < tol N := by unfold tol; positivity

private theorem gap (b N : ℕ) (ha : Small S A) {i : ℕ} (hi : i ∈ A)
    (hbig : ∀ v, 1 ≤ ‖v‖ → 1 ≤ len R x v)
    (hsmall : ∀ v, ‖v‖ ≤ dy N → len R x v < 1 / 4)
    (hb : ∀ g : H S, Local b g → dist (R g x) x < tol N) :
    ∃ n ≤ N, dist (R (shift (pad b ha n)) x) (R (shift (spike S b i n)) x) + 3 * tol N <
      dist (R (shift (pad b ha n)) x) (R (shift (-spike S b i n)) x) := by
  by_contra! hn
  simp only [displacement, sub_neg_eq_add] at hn
  let d (n : ℕ) := len R x (pad b ha n - spike S b i n)
  have ht (n : ℕ) (hle : n ≤ N) : 1 ≤ d n + n * (5 * tol N) := by
    induction n with
    | zero => simpa [d] using hbig _ (near_big b ha hi)
    | succ n ih =>
      obtain ⟨g, hg, hadd, he⟩ := match_vectors ha (near b n ha hi) (far b n ha hi)
      have hh := close_len R x hadd (pad b ha n - spike S b i n)
      rw [he] at hh
      have ih' := ih (by omega)
      unfold d at *
      rw [Nat.cast_succ]
      linarith [hn _ hle, hb _ hg]
  have hd := ht N le_rfl
  unfold d at hd
  have he : 100 * ((N : ℝ) + 1) * tol N = 1 := by
    rw [tol, mul_one_div_cancel (by positivity)]
  linarith [hsmall _ (near_small b N ha hi), tol_pos N]

private def detects (N : ℕ) (p q : ℕ → ℕ → X) (A : Set ℕ) :=
  ∃ z : ℕ → X, ∀ i ∈ A, ∃ n ≤ N, dist (z n) (p i n) + 3 * tol N < dist (z n) (q i n)

private theorem decode (hc : ∀ y, Continuous fun g ↦ R g y)
    (hbig : ∀ v, 1 ≤ ‖v‖ → 1 ≤ len R x v) :
    ∃ b N, ∀ A, Small S A ↔ detects N
      (fun i n ↦ R (shift (spike S b i n)) x)
      (fun i n ↦ R (shift (-spike S b i n)) x) A := by
  have hl : Continuous (len R x) := ((hc x).comp shift_cont).dist continuous_const
  have h0 : len R x 0 = 0 := by simp [len, shift_zero]
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp
    (isOpen_lt hl (continuous_const (y := (1/4 : ℝ))) |>.mem_nhds
      (show len R x 0 < 1 / 4 by rw [h0]; norm_num))
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hδ (show (1/2 : ℝ) < 1 by norm_num)
  have hsmall (v : E S) (hv : ‖v‖ ≤ dy N) : len R x v < 1/4 :=
    hd (Metric.mem_ball.mpr (by rw [dist_zero_right]; exact hv.trans_lt hN))
  have hub (y : X) : {g | dist (R g y) y < tol N} ∈ 𝓝 (1 : H S) :=
    (hc y).continuousAt.preimage_mem_nhds (by
      simpa using Metric.ball_mem_nhds y (tol_pos N) :
        Metric.ball y (tol N) ∈ 𝓝 (R 1 y))
  obtain ⟨b, hb⟩ := fresh (hub x)
  refine ⟨b, N, fun A ↦ ⟨fun ha ↦ ⟨fun n ↦ R (shift (pad b ha n)) x, fun i hi ↦
    gap R x b N ha hi hbig hsmall hb⟩, ?_⟩⟩
  rintro ⟨z, hz⟩
  choose g hg hadd hf hfix using fun i ↦ flip S b i
  have ht : Tendsto g (outside S) (𝓝 1) :=
    tends_one fun v ↦ v.property.2.mono (fun i hi ↦ hfix i _ hi)
  have he : ∀ᶠ i in outside S, i ∉ A := by
    have hall : ∀ᶠ i in outside S, ∀ n ∈ Finset.range (N+1), dist (R (g i) (z n)) (z n) < tol N :=
      (eventually_all_finset _).mpr fun n _ ↦ ht.eventually (hub _)
    filter_upwards [hall] with i hi ha
    obtain ⟨n, hn, hh⟩ := hz i ha
    have hd := close_moved R x (hadd i) (spike S b i n)
    rw [hf] at hd
    have hl := dist_triangle4 (z n) (R (g i) (z n))
      (R (g i) (R (shift (spike S b i n)) x)) (R (shift (-spike S b i n)) x)
    rw [dist_comm (z n) (R (g i) (z n)), IsometryEquiv.dist_eq, hd] at hl
    have hx : dist (R (g i) x) x < tol N := hb _ (hg i)
    linarith [hi n (Finset.mem_range.mpr (by omega)), tol_pos N]
  change Small S Aᶜᶜ at he
  simpa using he

end Action

private theorem too_many {X C : Type} [MetricSpace X] (hc : #C ≤ 𝔠) (r : C → X)
    (h : ∀ S : Set Branch, ∃ (N : ℕ) (p q : ℕ → ℕ → C), ∀ A, Small S A ↔
      detects N (fun i n ↦ r (p i n)) (fun i n ↦ r (q i n)) A) : False := by
  choose N p q he using h
  have hi : Injective (fun S ↦ (N S, p S, q S)) := by
    intro S T hh
    obtain ⟨hn, hpq⟩ := Prod.mk.inj hh
    obtain ⟨hp, hq⟩ := Prod.mk.inj hpq
    ext x
    rw [← branch_iff, he S, ← branch_iff, he T, hn, hp, hq]
  have hm : #(ℕ → ℕ → C) ≤ 𝔠 := by
    simp only [mk_arrow, lift_id, mk_nat]
    apply (power_le_power_right (power_le_power_right hc)).trans
    rw [continuum_power_aleph0, continuum_power_aleph0]
  have hl := mk_le_of_injective hi
  rw [mk_set, show #Branch = 𝔠 by simp [Branch, two_power_aleph0], mk_prod,
    lift_id, lift_id, mk_nat, mk_prod, lift_id] at hl
  exact (Cardinal.cantor 𝔠).not_ge (hl.trans ((mul_le_mul' aleph0_le_continuum
    ((mul_le_mul' hm hm).trans_eq (mul_eq_self aleph0_le_continuum))).trans_eq
      (mul_eq_self aleph0_le_continuum)))

open IsometryGroup

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem orbit_codes {B : Type} (hB : #B ≤ 𝔠) (x : B → luc G)
    (D : Set G) (hd : Dense D) (hs : #D ≤ 𝔠) :
    ∃ (C : Type) (r : C → luc G), #C ≤ 𝔠 ∧ ∀ b g, ∃ c, r c = hom g (x b) := by
  let C := B × (ℕ → D)
  have : Nonempty (luc G) := ⟨(exists_luc (R := G) univ_mem).choose⟩
  let r (c : C) := limUnder atTop (fun n ↦ hom (c.2 n).val (x c.1))
  refine ⟨C, r, ?_, fun b g ↦ ?_⟩
  · have h : #(ℕ → D) ≤ 𝔠 := by
      rw [mk_arrow, lift_id, lift_id, mk_nat]
      exact (power_le_power_right hs).trans_eq continuum_power_aleph0
    rw [show #C = _ from mk_prod _ _, lift_id, lift_id]
    exact (mul_le_mul' hB h).trans_eq (mul_eq_self aleph0_le_continuum)
  have hc : Continuous (fun g : G ↦ hom g (x b)) := continuous_translate _
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp
    (image_closure_subset_closure_image hc ⟨g, hd g, rfl⟩)
  choose y hy hy' using hu
  refine ⟨(b, fun n ↦ ⟨y n, hy n⟩), ?_⟩
  exact (ht.congr' (Eventually.of_forall fun n ↦ (hy' n).symm)).limUnder_eq

private theorem action_point {U : Set G} (hu : U ∈ 𝓝 1) :
    ∃ x : luc G, ∀ g ∉ U, 1 ≤ dist (hom g x) x := by
  obtain ⟨x, hx, h⟩ := exists_luc hu
  refine ⟨x, fun g hg ↦ ?_⟩
  have hl := BoundedContinuousFunction.dist_coe_le_dist
    (f := (hom g x).val) (g := x.val) (1 : G)
  rw [hom_apply, translate_apply, one_mul, hx, dist_zero_right, Real.norm_eq_abs] at hl
  exact ((le_of_not_gt (mt (h g) hg)).trans (le_abs_self _)).trans hl

private theorem no_host (hw : topWeight G ≤ 𝔠)
    (h : ∀ S, ∃ φ : H S →* G, IsEmbedding (φ : H S → G)) : False := by
  obtain ⟨B, hb, hc⟩ := csInf_mem (s := {κ : Cardinal.{0} | ∃ B : Set (Set G),
    IsTopologicalBasis B ∧ #B = κ}) ⟨_, _, isTopologicalBasis_opens, rfl⟩
  have hB : #B ≤ 𝔠 := hc.le.trans hw
  have hw' := (Cardinals.weight_le_iff aleph0_le_continuum).mpr ⟨B, hb, hB⟩
  obtain ⟨D, hd, hD⟩ := Cardinals.exists_dense_mk_le_density G
  let I := {U : B // (1 : G) ∈ U.val}
  choose x hx using fun i : I ↦ action_point ((hb.isOpen i.val.property).mem_nhds i.property)
  obtain ⟨C, r, hr, hr'⟩ := orbit_codes ((mk_subtype_le _).trans hB) x D hd
    (hD.trans ((Cardinals.density_le_weight _).trans hw'))
  apply too_many hr r
  intro S
  obtain ⟨φ, he⟩ := h S
  let V : Set (H S) := {g | ‖g 0‖ < 1}
  have hv : V ∈ 𝓝 (1 : H S) :=
    (isOpen_lt (continuous_eval 0).norm continuous_const).mem_nhds
      (show ‖(0 : E S)‖ < 1 by simp)
  rw [he.isInducing.nhds_eq_comap, map_one, mem_comap] at hv
  obtain ⟨T, ht, hs⟩ := hv
  obtain ⟨U, hu, ho, hsub⟩ := hb.mem_nhds_iff.mp ht
  let i : I := ⟨⟨U, hu⟩, ho⟩
  let R : H S →* (luc G ≃ᵢ luc G) := hom.comp φ
  have hbig (v : E S) (hv : 1 ≤ ‖v‖) : 1 ≤ len R (x i) v := by
    apply hx i
    intro hm
    have h₁ : ‖shift v 0‖ < 1 := hs (hsub hm)
    exact hv.not_gt (by simpa [shift] using h₁)
  have hcont (z : luc G) : Continuous fun g ↦ R g z := (continuous_translate z).comp he.continuous
  obtain ⟨b, N, ha⟩ := decode R (x i) hcont hbig
  choose p hp using fun j n ↦ hr' i (φ (shift (spike S b j n)))
  choose q hq using fun j n ↦ hr' i (φ (shift (-spike S b j n)))
  exact ⟨N, p, q, fun A ↦ by simp only [hp, hq]; exact ha A⟩

/-- Under CH there is no universal Hausdorff topological group of weight ℵ₁. -/
public theorem disproved (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ TopologicalGroups.UspenskijUniversalTopologicalGroupWeightAlephOne := by
  rintro ⟨G, hg, t, ht, _, hw, hu⟩
  exact no_host (G := G) (hw.trans hCH.symm).le fun S ↦
    hu (H S) isTopologicalGroup t2Space ((weight_bound S).trans_eq hCH)

end TopologyByExample.OpenProblems.Resolved.TbeOp0053
