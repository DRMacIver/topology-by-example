/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformCells
import all TopologyByExample.Theorems.AlphaProductsPlans

/-!
# Installing a family of supports with one common answer

Take the trace on its limiting branch of every coordinate that eventually
misses each old obstacle. These traces may overlap each other freely.
Their common answer and colour protect the entire diagonal from this
stage. At later stages we need only avoid each trace separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.Arity.Uniform

open TopologyByExample.Alpha.Matrix Crossed CardinalCharacteristics

variable {M : Set Record} {A : Set Datum} {q : Datum} {v : ℕ → D}

/-- The obstacles are the earlier supports and all the rows. -/
def obstacle (M : Set Record) (t : M ⊕ ℕ) : Set D :=
  t.elim (fun r ↦ r.val.support) row

/-- Each obstacle either contains the eventual values on the limiting
branch, or is eventually missed by them. -/
def Decided (M : Set Record) (q : Datum) (v : ℕ → D) : Prop :=
  ∀ t : M ⊕ ℕ, (∀ᶠ n in atTop, q.cells (v n) ∈ pack q.branch '' obstacle M t) ∨
    (∀ᶠ n in atTop, q.cells (v n) ∉ pack q.branch '' obstacle M t)

private abbrev Test (M : Set Record) (A : Set Datum) := (A × ((M ⊕ ℕ) ⊕ Cell × ℕ)) ⊕ ℕ

private theorem few (hm : #M < pseudoIntersectionNumber) (ha : #A < pseudoIntersectionNumber) :
    #(Test M A) < pseudoIntersectionNumber := by
  apply PowerMatrices.add_countable
  rw [mk_prod, lift_id, lift_id]
  exact mul_lt_of_lt PowerMatrices.countable_lt.le ha
    (PowerMatrices.add_countable (PowerMatrices.add_countable hm))

/-- Choose in strictly increasing rows, with all earlier requests
eventually met and all obstacles decided at every coordinate. -/
theorem choose_diagonal (hm : #M < pseudoIntersectionNumber)
    (ha : #A < pseudoIntersectionNumber) (hs : Possible M A) :
    ∃ v : ℕ → D, StrictMono (fun n ↦ (v n).1) ∧
      ∀ q ∈ A, Stable q v ∧ (∀ r ∈ M, ∀ᶠ n in atTop, Request q r (v n)) ∧
        Decided M q v := by
  obtain ⟨U, hu, hh⟩ := hs
  let hits (q : Datum) (t : M ⊕ ℕ) (d : D) := q.cells d ∈ pack q.branch '' obstacle M t
  let test : Test M A → D → Prop
    | .inr n, d => n ≤ d.1
    | .inl (q, .inr (c, i)), d => Near q.val.target (q.val.cells d) {c} ∧
        (i ∈ (q.val.cells d).2 ↔ i ∈ q.val.branch)
    | .inl (q, .inl t), d => (hits q.val t d ↔ ∀ᶠ x in (U : Filter D), hits q.val t x) ∧
        t.elim (fun r ↦ Request q.val r.val d) (fun _ ↦ True)
  have ht (t : Test M A) : ∀ᶠ d in (U : Filter D), test t d := by
    rcases t with ⟨⟨q, hq⟩, t | ⟨c, i⟩⟩ | n
    · refine (decides U (hits q t)).and ?_
      rcases t with r | _
      · exact (hh q hq).2.2 _ r.property
      exact Eventually.of_forall fun _ ↦ trivial
    · exact ((hh q hq).1 c).and ((hh q hq).2.1 i)
    exact hu n
  obtain ⟨u, htu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber (few hm ha) test fun T ↦
    ((Finset.eventually_all T).mpr fun t _ ↦ ht t).exists
  have hr : Tendsto (fun n ↦ (u n).1) atTop atTop :=
    tendsto_atTop.mpr fun k ↦ htu (.inr k)
  obtain ⟨φ, hφ, hv⟩ := strictMono_subseq_of_tendsto_atTop hr
  let v := u ∘ φ
  have htv (t) : ∀ᶠ n in atTop, test t (v n) := hφ.tendsto_atTop.eventually (htu t)
  refine ⟨v, hv, fun q hq ↦ ?_⟩
  let b : A := ⟨q, hq⟩
  refine ⟨⟨fun c ↦ (htv (.inl (b, .inr (c, 0)))).mono fun _ h ↦ h.1,
    fun i ↦ (htv (.inl (b, .inr (origin, i)))).mono fun _ h ↦ h.2⟩,
    fun r hr ↦ (htv (.inl (b, .inl (.inl ⟨r, hr⟩)))).mono fun _ h ↦ h.2, fun t ↦ ?_⟩
  by_cases hx : ∀ᶠ x in (U : Filter D), hits q t x
  · exact .inl ((htv (.inl (b, .inl t))).mono fun _ h ↦ h.1.mpr hx)
  exact .inr ((htv (.inl (b, .inl t))).mono fun _ h h' ↦ hx (h.1.mp h'))

/-! ## Protecting the selected traces -/

private noncomputable def trace (q : Datum) (v : ℕ → D) :=
  pack q.branch ⁻¹' range (q.cells ∘ v)

private def Fresh (M : Set Record) (q : Datum) (v : ℕ → D) :=
  ∀ t, ∀ᶠ n in atTop, q.cells (v n) ∉ pack q.branch '' obstacle M t

private theorem avoids (hf : Fresh M q v) (t : M ⊕ ℕ) :
    (obstacle M t ∩ trace q v).Finite := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hf t)
  refine ((finite_Iio N).image fun n ↦ (q.cells (v n)).1).subset ?_
  rintro d ⟨hd, n, he⟩
  exact ⟨n, lt_of_not_ge fun h ↦ hn n h ⟨d, hd, he.symm⟩, congrArg Prod.fst he⟩

private theorem later {P B : Set D} (hs : Stable q v) (hf : (P ∩ B).Finite)
    (hh : ∀ᶠ n in atTop, q.cells (v n) ∈ pack q.branch '' B → q.cells (v n) ∈ pack q.branch '' P) :
    ∀ᶠ n in atTop, Near q.target (q.cells (v n)) (pack q.branch '' B) := by
  refine ((finite_near hs.1 (hf.image (pack q.branch))).and hh).mono fun _ h ↦ ?_
  refine h.1.imp_right fun hx ↦ ⟨hx.1, fun hm ↦ hx.2 ?_⟩
  rw [image_inter (injective _)]
  exact ⟨h.2 hm, hm⟩

/-- A batch of fewer than continuum many records whose supports are
row-finite and meet every earlier support finitely. -/
structure Batch (M B : Set Record) : Prop where
  /-- Fewer than continuum many new records. -/
  small : #B < 𝔠
  /-- All new supports have the same answer. -/
  same : ∀ r ∈ B, ∀ s ∈ B, r.answer = s.answer
  /-- Each new support is row-finite. -/
  rows : ∀ r ∈ B, RowFinite r.support
  /-- Old and new supports meet finitely. -/
  ad : ∀ r ∈ M, ∀ s ∈ B, (r.support ∩ s.support).Finite

/-- A feasible task can be resolved so that the chosen diagonal still
works after all later stages of the recursion. -/
theorem choose_batch (hm : #M < pseudoIntersectionNumber)
    (ha : #A < pseudoIntersectionNumber) (hs : Possible M A) (t : Branch) (a : ℕ) :
    ∃ B, Batch M B ∧ Selects (extensions M B) A t a := by
  obtain ⟨v, hv, hl⟩ := choose_diagonal hm ha hs
  let make (q : Datum) : Record := ⟨trace q v, t, a⟩
  let B := make '' {q ∈ A | Fresh M q v}
  refine ⟨B, ⟨?_, ?_, ?_, ?_⟩, v, hv, fun q hq ↦ ⟨(hl q hq).1, ?_⟩⟩
  · exact mk_image_le.trans_lt ((mk_le_mk_of_subset (sep_subset _ _)).trans_lt
      (ha.trans_le pseudoIntersectionNumber_le_continuum))
  · rintro _ ⟨q, -, rfl⟩ _ ⟨q', -, rfl⟩
    rfl
  · rintro _ ⟨q, hq, rfl⟩ i
    exact avoids hq.2 (.inr i)
  · rintro r hr _ ⟨q, hq, rfl⟩
    exact avoids hq.2 (.inl ⟨r, hr⟩)
  rintro r ((hr | hr) | ⟨hrow, had⟩) hc
  · exact (hl q hq).2.1 r hr
  · obtain ⟨q', -, rfl⟩ := hr
    exact (hc.elim (fun h ↦ h rfl) (fun h ↦ h rfl)).elim
  have hy : ∀ᶠ n in atTop, Near q.target (q.cells (v n)) (pack q.branch '' r.support) := by
    by_cases hf : Fresh M q v
    · have hb : make q ∈ B := mem_image_of_mem make ⟨hq, hf⟩
      refine later (hl q hq).1 (had _ (.inr hb)) (Eventually.of_forall fun n ↦ ?_)
      rintro ⟨d, -, he⟩
      exact ⟨d, ⟨n, he.symm⟩, he⟩
    obtain ⟨t, ht⟩ := not_forall.mp hf
    have hf' : (obstacle M t ∩ r.support).Finite := by
      rcases t with s | i
      · exact had _ (.inl s.property)
      exact hrow i
    exact later (hl q hq).1 hf' (((hl q hq).2.2 t).resolve_right ht |>.mono fun _ h _ ↦ h)
  exact hy.mono fun _ h _ ↦ h

end TopologyByExample.Alpha.Arity.Uniform
