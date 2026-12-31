/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.SierpinskiRationals
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Data.Nat.Pairing

/-!
# A closed partial section for the countable box power of the rationals

Represent a rational as an eventually zero row of natural numbers. Give every row
a distinct natural number as label. In the section, the zeroth row is supported
at position zero. Every next row ends with a nonzero digit that encodes the label
of the preceding row, in a position bounded by that label.

The digit recovers the past, giving uniqueness modulo finite changes of rows. The
bound makes each successive row locally determined, giving closedness. For density,
insert the final digit just after the prescribed finite prefix. Spare information
in this digit allows arbitrarily large labels, so we can accommodate the required
prefix of the next row. Only the zeroth row needs to be changed in the quotient.

This answers Lawrence's question P29 (TBE-OP-4262). The related result for the
irrationals, P30, uses a different coding with infinite rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Resolved.RationalSection

private abbrev Row := {x : ℕ → ℕ // ∃ k, ∀ i ≥ k, x i = 0}

private theorem rows_countable : Countable Row := by
  let f (x : Row) : List ℕ := (List.range x.property.choose).map x.val
  have key (x : Row) (i : ℕ) : ((f x)[i]?).getD 0 = x.val i := by
    by_cases h : i < x.property.choose
    · rw [List.getElem?_eq_getElem (show i < (f x).length by simpa [f] using h)]
      simp [f]
    · have he := x.property.choose_spec i (not_lt.mp h)
      rw [List.getElem?_eq_none (show (f x).length ≤ i by simpa [f] using not_lt.mp h)]
      exact he.symm
  refine Function.Injective.countable (f := f) fun x y h ↦ Subtype.ext (funext fun i ↦ ?_)
  rw [← key x, ← key y, h]

private def appendDigit (x : ℕ → ℕ) (k v : ℕ) : Row :=
  ⟨fun n ↦ if n < k then x n else if n = k then v else 0,
   k + 1, fun n hn ↦ by simp [show ¬n < k by omega, show n ≠ k by omega]⟩

private theorem cylinders {U : Set Row} (ho : IsOpen U) {x : Row} (hx : x ∈ U) :
    ∃ k, ∀ y : Row, (∀ i < k, y.val i = x.val i) → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨_, ⟨z, k, rfl⟩, hz, h⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open
      (show x.val ∈ V from hx) hv
  refine ⟨k, fun y hy ↦ h ?_⟩
  exact PiNat.mem_cylinder_iff.mpr fun i hi ↦
    (hy i hi).trans (PiNat.mem_cylinder_iff.mp hz i hi)

private theorem rows_homeomorphic : Nonempty (Row ≃ₜ ℚ) := by
  have := rows_countable
  have : Nonempty Row := ⟨appendDigit 0 0 0⟩
  have : MetrizableSpace Row :=
    (show IsEmbedding (Subtype.val : Row → ℕ → ℕ) from IsEmbedding.subtypeVal).metrizableSpace
  refine SierpinskiRationals.nonempty_homeomorph_rat fun x hx ↦ ?_
  obtain ⟨k, h⟩ := cylinders hx (mem_singleton x)
  have eq : appendDigit x.val k (x.val k + 1) = x := h _ fun i hi ↦ by simp [appendDigit, hi]
  have hk := congrArg (fun z : Row ↦ z.val k) eq
  simp [appendDigit] at hk

private noncomputable def label : Row ↪ ℕ := by
  have := rows_countable
  exact ⟨_, (Countable.exists_injective_nat Row).choose_spec⟩

/-- The final digit of the next row records the preceding label. -/
private def Follows (a b : Row) : Prop :=
  ∃ k ≤ label a, ∃ v, b.val k = Nat.pair (label a) v + 1 ∧ ∀ i > k, b.val i = 0

private theorem previous {a a' b : Row} (h : Follows a b) (h' : Follows a' b) : a = a' := by
  obtain ⟨k, -, v, hv, hz⟩ := h
  obtain ⟨l, -, w, hw, hz'⟩ := h'
  rcases lt_trichotomy k l with hkl | rfl | hlk
  · exact (Nat.succ_ne_zero _ (hw.symm.trans (hz _ hkl))).elim
  · exact label.injective (Nat.pair_eq_pair.mp (Nat.succ.inj (hv.symm.trans hw))).1
  · exact (Nat.succ_ne_zero _ (hv.symm.trans (hz' _ hlk))).elim

private theorem large (f : ℕ → Row) (hf : Function.Injective f) (n : ℕ) :
    ∃ v, n ≤ label (f v) := by
  by_contra! h
  exact (infinite_range_of_injective (label.injective.comp hf))
    ((finite_Iio n).subset (by rintro _ ⟨v, rfl⟩; exact h v))

private theorem first (n : ℕ) : ∃ a : Row, n ≤ label a ∧ ∀ i > 0, a.val i = 0 := by
  obtain ⟨v, hv⟩ := large (appendDigit 0 0) (by
    intro v w h
    simpa [appendDigit] using congrArg (fun z : Row ↦ z.val 0) h) n
  exact ⟨_, hv, fun i hi ↦ by simp [appendDigit, hi.ne']⟩

private theorem next_row (a x : Row) {k : ℕ} (hk : k ≤ label a) (n : ℕ) :
    ∃ b : Row, n ≤ label b ∧ Follows a b ∧ ∀ i < k, b.val i = x.val i := by
  let f (v : ℕ) := appendDigit x.val k (Nat.pair (label a) v + 1)
  have hf : Function.Injective f := by
    intro v w h
    have he := congrArg (fun z : Row ↦ z.val k) h
    simpa [f, appendDigit, Nat.pair_eq_pair] using he
  obtain ⟨v, hv⟩ := large f hf n
  refine ⟨f v, hv, ⟨k, hk, v, by simp [f, appendDigit], fun i hi ↦ ?_⟩, fun i hi ↦ ?_⟩
  · simp [f, appendDigit, hi.not_gt, hi.ne']
  · simp [f, appendDigit, hi]

private def Admissible (x : ℕ → Row) : Prop :=
  (∀ i > 0, (x 0).val i = 0) ∧ ∀ n, Follows (x n) (x (n + 1))

private theorem unique {x y : ℕ → Row} (hx : Admissible x) (hy : Admissible y)
    (h : x =ᶠ[cofinite] y) : x = y := by
  funext n
  rw [Nat.cofinite_eq_atTop] at h
  obtain ⟨m, hm, hmn⟩ := (h.and (eventually_ge_atTop n)).exists
  clear h
  induction m, hmn using Nat.le_induction with
  | base => exact hm
  | succ m _ ih => exact ih (previous (hx.2 m) (hm.symm ▸ hy.2 m))

private theorem fill (x : ℕ → Row) (k : ℕ → ℕ) :
    ∃ y, Admissible y ∧ ∀ n, ∀ i < k (n + 1), (y (n + 1)).val i = (x (n + 1)).val i := by
  obtain ⟨a, ha, hz⟩ := first (k 1)
  let S (n : ℕ) := {b : Row // k (n + 1) ≤ label b}
  have go (n : ℕ) (b : S n) : ∃ d : S (n + 1), Follows b.val d.val ∧
      ∀ i < k (n + 1), d.val.val i = (x (n + 1)).val i := by
    obtain ⟨d, hd, h, h'⟩ := next_row b.val (x (n + 1)) b.property (k (n + 2))
    exact ⟨⟨d, hd⟩, h, h'⟩
  choose step hstep hmatch using go
  let f : ∀ n, S n := Nat.rec (motive := S) ⟨a, ha⟩ step
  exact ⟨fun n ↦ (f n).val, ⟨hz, fun n ↦ hstep n (f n)⟩, fun n ↦ hmatch n (f n)⟩

/-- In a single box about any matrix there is at most that matrix from the section. -/
private theorem isolate (x : ℕ → Row) :
    ∃ k : ℕ → ℕ, ∀ y, Admissible y →
      (∀ n, ∀ i < k n, (y n).val i = (x n).val i) → y = x := by
  choose b hb using fun n ↦ (x n).property
  let k (n : ℕ) := max (b n) (label (x (n - 1)) + 1)
  refine ⟨k, fun y hy h ↦ ?_⟩
  funext n
  have suff (j : ℕ) (hz : ∀ i ≥ k j, (y j).val i = 0) : y j = x j := by
    refine Subtype.ext (funext fun i ↦ ?_)
    rcases lt_or_ge i (k j) with hi | hi
    · exact h j i hi
    · exact (hz _ hi).trans (hb j i ((le_max_left _ _).trans hi)).symm
  induction n with
  | zero =>
    exact suff 0 (fun i hi ↦ hy.1 i ((Nat.succ_pos _).trans_le ((le_max_right _ _).trans hi)))
  | succ n ih =>
    obtain ⟨m, hm, -, -, hz⟩ := hy.2 n
    apply suff
    intro i hi
    apply hz
    rw [ih] at hm
    exact (Nat.lt_succ_of_le hm).trans_le ((le_max_right _ _).trans hi)

/-- Use a synonym for sequences with the box topology. -/
private def Box := ℕ → ℚ

private instance : TopologicalSpace Box := boxTopology (fun _ : ℕ ↦ ℚ)

private def codes (e : ℚ ≃ₜ Row) (x : Box) : ℕ → Row := e ∘ x

private theorem near (e : ℚ ≃ₜ Row) {U : Set Box} (ho : IsOpen U) (x : Box) (hx : x ∈ U) :
    ∃ k : ℕ → ℕ, ∀ y : Box, (∀ n, ∀ i < k n, (e (y n)).val i = (e (x n)).val i) → y ∈ U := by
  change GenerateOpen _ U at ho
  induction ho with
  | basic s hs =>
    obtain ⟨V, hv, rfl⟩ := hs
    choose k hk using fun n ↦ cylinders ((hv n).preimage e.symm.continuous)
      (show e (x n) ∈ e.symm ⁻¹' V n by simpa using (show x n ∈ V n from hx n))
    refine ⟨k, fun y hy n ↦ ?_⟩
    simpa using hk n (e (y n)) (hy n)
  | univ => exact ⟨0, fun _ _ ↦ mem_univ _⟩
  | inter s t _ _ hs ht =>
    obtain ⟨k, hk⟩ := hs hx.1
    obtain ⟨l, hl⟩ := ht hx.2
    exact ⟨fun n ↦ max (k n) (l n), fun y hy ↦ ⟨hk y fun n i hi ↦
      hy n i (hi.trans_le (le_max_left _ _)), hl y fun n i hi ↦
      hy n i (hi.trans_le (le_max_right _ _))⟩⟩
  | sUnion s _ ih =>
    obtain ⟨V, hv, h⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := ih V hv h
    exact ⟨k, fun y hy ↦ mem_sUnion.mpr ⟨V, hv, hk y hy⟩⟩

private def sectionOf (e : ℚ ≃ₜ Row) := {x : Box | Admissible (codes e x)}

private theorem closed_section (e : ℚ ≃ₜ Row) : IsClosed (sectionOf e) := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨k, hk⟩ := isolate (codes e x)
  let W (n : ℕ) := (fun q : ℚ ↦ (e q).val) ⁻¹' PiNat.cylinder (e (x n)).val (k n)
  have hw (n : ℕ) : IsOpen (W n) :=
    (PiNat.isOpen_cylinder (fun _ ↦ ℕ) _ _).preimage (continuous_subtypeVal.comp e.continuous)
  have hd : IsOpen {y : Box | ∀ n, y n ∈ W n} := GenerateOpen.basic _ ⟨W, hw, rfl⟩
  obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ hd (fun n ↦ PiNat.self_mem_cylinder _ _)
  have he : codes e y = codes e x :=
    hk _ ha (fun n ↦ PiNat.mem_cylinder_iff.mp (hy n))
  change Admissible (codes e x)
  exact he ▸ (show Admissible (codes e y) from ha)

private def tailEq : Setoid Box where
  r x y := x =ᶠ[cofinite] y
  iseqv := ⟨fun _ ↦ .rfl, fun h ↦ h.symm, fun h h' ↦ h.trans h'⟩

private abbrev q : Box → Quotient tailEq := Quotient.mk tailEq

private theorem fiber {x y : Box} : q x = q y ↔ {i | x i ≠ y i}.Finite :=
  Quotient.eq.trans eventually_cofinite

private theorem dense (e : ℚ ≃ₜ Row) : Dense (q '' sectionOf e) := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨z, hz⟩
  obtain ⟨x, rfl⟩ := Quotient.mk_surjective z
  have ho : IsOpen (q ⁻¹' U) := hu.preimage (continuous_quotient_mk' (s := tailEq))
  obtain ⟨k, hk⟩ := near e ho x hz
  obtain ⟨y, hy, hm⟩ := fill (codes e x) k
  let w : Box := fun n ↦ e.symm (y n)
  have hw (n : ℕ) : e (w n) = y n := e.apply_symm_apply _
  let v : Box := Function.update w 0 (x 0)
  have hv : q v ∈ U := hk v fun n i hi ↦ by
    cases n with
    | zero => rw [show v 0 = x 0 from Function.update_self _ _ _]
    | succ n =>
      rw [show v (n + 1) = w (n + 1) from Function.update_of_ne n.succ_ne_zero _ _, hw]
      exact hm n i hi
  have same : q w = q v := fiber.mpr ((finite_singleton 0).subset (by
    intro n hn
    by_contra h
    exact hn (Function.update_of_ne (show n ≠ 0 from h) (x 0) w).symm))
  have hcode : codes e w = y := funext hw
  refine ⟨q w, same.symm ▸ hv, w, ?_, rfl⟩
  change Admissible (codes e w)
  exact hcode.symm ▸ hy

/-- TBE-OP-4262, Lawrence's closed-section problem for the rationals. -/
public theorem proved : PearlP29BoxRationalsClosedSectionDenseInNabla := by
  obtain ⟨u⟩ := rows_homeomorphic
  let e := u.symm
  refine ⟨Quotient tailEq, inferInstance, q, sectionOf e,
    isQuotientMap_quotient_mk' (X := Box), fun _ _ ↦ fiber, closed_section e, dense e, ?_⟩
  intro x hx y hy h
  have he : codes e x =ᶠ[cofinite] codes e y := by
    filter_upwards [show x =ᶠ[cofinite] y from Quotient.exact h] with n hn
    exact congrArg e hn
  have hxy := unique (x := codes e x) (y := codes e y) hx hy he
  exact funext fun n ↦ e.injective (congrFun hxy n)

end TopologyByExample.OpenProblems.Resolved.RationalSection
