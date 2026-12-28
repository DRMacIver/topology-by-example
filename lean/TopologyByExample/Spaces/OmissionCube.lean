/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArrayCubeTests
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Data.Nat.Pairing

/-!
# Boolean arrays with omitted labels

At level n label each column by n+1 of its bits, using disjoint sets
of bits for different levels. Within each block the exceptions must
omit one label. A single column can realise any sequence of labels.
The resulting compactum is separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.OmissionCube

open ArrayCube

/-- Labels available on the nth level. -/
abbrev Label (n : ℕ) := Fin (n + 1) → Bool

/-- Read off the bits assigned to level n. -/
@[expose] def label (n : ℕ) (a : Bits) : Label n := fun j ↦ a (Nat.pair n j)

/-- A permitted exception set omits at least one label. -/
@[expose] def Allows (n : ℕ) (A : Set Bits) : Prop :=
  ∃ t : Label n, ∀ a ∈ A, label n a ≠ t

theorem eventually_allows {F : Set Bits} (hf : F.Finite) :
    ∀ᶠ n in atTop, Allows n F := by
  classical
  let := hf.fintype
  filter_upwards [eventually_ge_atTop (Fintype.card F)] with n hn
  have hc : Fintype.card F < Fintype.card (Label n) := by
    rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
    exact (hn.trans (Nat.le_succ n)).trans_lt Nat.lt_two_pow_self
  by_contra h
  unfold Allows at h
  push Not at h
  have hs : Function.Surjective (fun a : F ↦ label n a.val) := by
    intro t
    obtain ⟨a, ha, he⟩ := h t
    exact ⟨⟨a, ha⟩, he⟩
  exact hc.not_ge (Fintype.card_le_of_surjective _ hs)

theorem closed_block (n : ℕ) (b : Bits) :
    IsClosed {x : Grid | Allows n (exceptions n x b)} := by
  let K (t : Label n) := ⋂ a : Bits, ⋂ (_ : label n a = t), {x : Grid | x (b, a) = b n}
  have he : {x : Grid | Allows n (exceptions n x b)} = ⋃ t, K t := by
    ext x
    constructor
    · rintro ⟨t, ht⟩
      exact mem_iUnion.mpr ⟨t, mem_iInter₂.mpr fun a ha ↦
        by_contra fun h ↦ ht a h ha⟩
    · intro h
      obtain ⟨t, ht⟩ := mem_iUnion.mp h
      exact ⟨t, fun a ha h ↦ ha (mem_iInter₂.mp ht a h)⟩
  rw [he]
  exact isClosed_iUnion_of_finite fun t ↦ isClosed_iInter fun a ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_apply _) continuous_const

/-- A column can realise an arbitrary sequence of labels. -/
theorem realise (t : ∀ n, Label n) : ∃ a : Bits, ∀ n, label n a = t n := by
  let w : ℕ × ℕ → Bool := fun i ↦ if h : i.2 < i.1 + 1 then
    t i.1 ⟨i.2, h⟩ else false
  refine ⟨fun i ↦ w i.unpair, fun n ↦ ?_⟩
  funext j
  simp only [label, Nat.unpair_pair]
  exact dite_eq_left j.isLt

/-- The omitted label may be chosen independently in each block. -/
@[expose] def rules : Rules where
  allows := Allows
  singleton n a := by
    refine ⟨fun j ↦ !(label n a j), ?_⟩
    rintro b (rfl : b = a) h
    have he := congrFun h 0
    cases e : label n b 0 <;> simp [e] at he
  mono h hs := ⟨h.choose, fun a ha ↦ h.choose_spec a (hs ha)⟩
  closed := closed_block
  eventual := eventually_allows
  misses A h := by
    choose t ht using h
    obtain ⟨a, ha⟩ := realise t
    exact ⟨a, fun n hn ↦ ht n a hn (ha n)⟩

/-- The Boolean cube with omitted labels. -/
abbrev Space := ArrayCube.Space rules

theorem sequentiallyPseudocompact : SequentiallyPseudocompactSpace Space :=
  ArrayCube.sequentiallyPseudocompact rules

theorem not_selectivelySequentiallyPseudocompact :
    ¬ SelectivelySequentiallyPseudocompactSpace Space :=
  ArrayCube.not_selectivelySequentiallyPseudocompact rules

theorem containsCantor : ContainsCantorSet Space := ArrayCube.containsCantor rules

theorem not_almostP : ¬ AlmostPSpace Space := ArrayCube.not_almostP rules

theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := ArrayCube.not_hasIsolatedPoint rules

theorem not_countablePiCharacter : ¬ CountablePiCharacter Space :=
  ArrayCube.not_countablePiCharacter rules

theorem not_countablyManyClopenSets : ¬ CountablyManyClopenSets Space :=
  ArrayCube.not_countablyManyClopenSets rules

theorem not_countablyTight : ¬ CountablyTightSpace Space := ArrayCube.not_countablyTight rules

private def overwrite (n : ℕ) (u : Grid × (Bits → Label n)) : Grid :=
  fun p ↦ if label n p.2 = u.2 p.1 then p.1 n else u.1 p

private theorem valid_overwrite (n : ℕ) (u : Grid × (Bits → Label n)) :
    Valid rules n (overwrite n u) :=
  fun b ↦ ⟨u.2 b, fun a ha he ↦ ha (by simp [overwrite, he])⟩

private def slice (n : ℕ) (u : Grid × (Bits → Label n)) : Space :=
  point n (overwrite n u) (valid_overwrite n u)

private theorem continuous_slice (n : ℕ) : Continuous (slice n) := by
  have hm : Continuous (overwrite n) := by
    refine continuous_pi fun p ↦ ?_
    let f (q : Bool × Label n) := if label n p.2 = q.2 then p.1 n else q.1
    have hv : Continuous (fun u : Grid × (Bits → Label n) ↦ (u.1 p, u.2 p.1)) :=
      ((continuous_apply p).comp continuous_fst).prodMk ((continuous_apply p.1).comp continuous_snd)
    have hf : Continuous f := continuous_of_discreteTopology
    exact hf.comp hv
  exact (continuous_const.prodMk hm).subtype_mk _

private theorem cover :
    (univ : Set Space) = range (topPoint rules) ∪ ⋃ n, range (slice n) := by
  refine eq_univ_of_forall (s := range (topPoint rules) ∪ ⋃ n, range (slice n)) ?_ |>.symm
  intro x
  cases e : x.val.1 with
  | infty => exact Or.inl ⟨x.val.2, Subtype.ext (Prod.ext e.symm rfl)⟩
  | coe n =>
    have hx : ∀ b, Allows n (exceptions n x.val.2 b) := x.property n e
    choose t ht using hx
    refine Or.inr <| mem_iUnion.mpr ⟨n, (x.val.2, t), Subtype.ext (Prod.ext e.symm ?_)⟩
    change overwrite n (x.val.2, t) = x.val.2
    funext p
    change (if label n p.2 = t p.1 then p.1 n else x.val.2 p) = x.val.2 p
    split
    next he => exact Eq.symm (by_contra fun h ↦ ht p.1 p.2 h he)
    next => rfl

private theorem separable_grid : SeparableSpace Grid := by
  let e (p : Bits × Bits) : Bits := fun n ↦
    if n.unpair.1 = 0 then p.1 n.unpair.2 else p.2 n.unpair.2
  apply OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e
  intro p q he
  exact Prod.ext (funext fun n ↦ by simpa [e] using congrFun he (Nat.pair 0 n))
    (funext fun n ↦ by simpa [e] using congrFun he (Nat.pair 1 n))

/-- Each level is a continuous image of a separable product. -/
theorem separable : SeparableSpace Space := by
  have := separable_grid
  have ht : Continuous (topPoint rules) := (continuous_const.prodMk continuous_id).subtype_mk _
  rw [← isSeparable_univ_iff, cover]
  refine (isSeparable_range ht).union (IsSeparable.iUnion fun n ↦ ?_)
  have : SeparableSpace (Bits → Label n) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id Function.injective_id
  exact isSeparable_range (continuous_slice n)

end TopologyByExample.OmissionCube
