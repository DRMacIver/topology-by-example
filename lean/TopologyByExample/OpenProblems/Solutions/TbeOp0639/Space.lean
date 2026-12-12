/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BoundingScale
public import TopologyByExample.Theorems.WellOrder
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Solutions.CpLindelof

/-!
# A space constructed from a bounding scale

The construction uses initial segments as in the Franklin–Rajagopalan space. Here the
initial segments on a countable grid are the regions below the graphs of a bounding
scale, and each column has its own limit point. Every open set containing a tail of the
ordinal part has all but finitely many column limits in its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Order
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

/-- The initial ordinal of the bounding number. -/
abbrev Index := BoundingIndex

/-- The scale used for the construction. -/
def height := exists_bounding_scale.choose

theorem height_mono (a : Index) : StrictMono (height a) :=
  exists_bounding_scale.choose_spec.1 a

theorem height_lt {a b : Index} (h : a < b) : ∀ᶠ n in atTop, height a n < height b n :=
  exists_bounding_scale.choose_spec.2.1 a b h

theorem height_unbounded : CardinalCharacteristics.IsUnbounded (range height) :=
  exists_bounding_scale.choose_spec.2.2

scoped instance : Infinite Index :=
  infinite_iff.mpr (by rw [cardinal_boundingIndex]; exact aleph0_lt_boundingNumber.le)

/-- The least level of the bounding scale. -/
scoped instance : OrderBot Index where
  bot := wellFounded_lt.min Set.univ univ_nonempty
  bot_le _ := not_lt.mp (wellFounded_lt.not_lt_min Set.univ (mem_univ _))

scoped instance : NoMaxOrder Index where
  exists_gt i := by
    by_contra! h
    apply height_unbounded
    refine ⟨height i, ?_⟩
    rintro _ ⟨a, rfl⟩
    rcases (h a).eq_or_lt with rfl | ha
    · exact Eventually.of_forall fun _ => le_rfl
    exact (height_lt ha).mono fun _ hn => hn.le

/-- Give the levels of the scale their order topology. -/
scoped instance : TopologicalSpace Index := Preorder.topology Index

scoped instance : OrderTopology Index := ⟨rfl⟩

scoped instance : CompactSpace (WithTop Index) := by
  let : ConditionallyCompleteLinearOrderBot Index :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot _
  exact compactSpace_of_completeLinearOrder

/-- A family indexed by fewer than the bounding number of elements is bounded. -/
theorem bound {D : Type} (h : #D < CardinalCharacteristics.boundingNumber) (f : D → Index) :
    ∃ a, ∀ d, f d < a := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt h : #(range fun d => height (f d)) < _)
  by_contra! hc
  apply height_unbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨a, rfl⟩
  obtain ⟨d, hd⟩ := hc (succ a)
  filter_upwards [height_lt (succ_le_iff.mp hd), hg _ (mem_range_self d)] with n hn hn'
  exact hn.le.trans hn'

/-- Every sequence of indices has a supremum in the index set. -/
theorem sequence_sup (f : ℕ → Index) : ∃ a, IsLUB (range f) a := by
  obtain ⟨a, ha⟩ := bound (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) f
  refine exists_isLUB_and_exists_isGLB_of_wellFoundedLT.1 _ (range_nonempty f) ⟨a, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (ha n).le

/-- A grid with a limit point for each column and one point for each level of the scale. -/
inductive X
  | cell (n m : ℕ)
  | tip (n : ℕ)
  | level (a : Index)

open X

/-- The clopen tests are the single cells, the columns, and the initial segments.
A level test includes the parts of all columns up to its graph. -/
def test : X → X → ℝ
  | cell n m, cell j k => if n = j ∧ m = k then 1 else 0
  | cell n _, tip j => if n = j then 1 else 0
  | cell n m, level a => if m ≤ height a n then 1 else 0
  | tip n, tip j => if n = j then 1 else 0
  | level b, level a => if b ≤ a then 1 else 0
  | _, _ => 0

instance : TopologicalSpace X := TopologicalSpace.induced test inferInstance

theorem test_injective : Function.Injective test := by
  have hcell (n m : ℕ) (y : X) (h : test (cell n m) = test y) : cell n m = y := by
    have he := congrFun h (cell n m)
    cases y with
    | cell j k => simpa [test, eq_comm] using he
    | _ => simp [test] at he
  intro x y h
  cases x with
  | cell n m => exact hcell n m y h
  | tip n =>
    cases y with
    | cell j k => exact (hcell j k _ h.symm).symm
    | _ => simpa [test, eq_comm] using congrFun h (tip n)
  | level a =>
    cases y with
    | cell j k => exact (hcell j k _ h.symm).symm
    | tip n => simpa [test] using congrFun h (tip n)
    | level b =>
      apply congrArg level
      exact le_antisymm (by simpa [test] using congrFun h (level b))
        (by simpa [test] using congrFun h (level a))

instance : T35Space X := (show IsEmbedding test from ⟨⟨rfl⟩, test_injective⟩).t35Space

theorem test_continuous (x : X) : Continuous (fun y => test y x) :=
  (continuous_apply x).comp (continuous_induced_dom (f := test))

theorem open_initial (a : Index) : IsOpen (Iic a) := by
  rw [show Iic a = Iio (succ a) from by ext; simp]
  exact isOpen_Iio

theorem level_continuous : Continuous level := by
  apply continuous_induced_rng.mpr
  apply continuous_pi
  rintro (_ | _ | a)
  · exact continuous_const
  · exact continuous_const
  exact IsClopen.continuous_indicator (s := Iic a) ⟨isClosed_Iic, open_initial a⟩
    (continuous_const (y := (1 : ℝ)))

/-- The levels cannot be covered by countably many of the initial segments. -/
theorem not_lindelof : ¬LindelofSpace X := by
  intro hl
  let U (x : X) := {y | 0 < test y x}
  have ho (x : X) : IsOpen (U x) := isOpen_lt continuous_const (test_continuous x)
  have hu : Set.univ ⊆ ⋃ x, U x := by
    intro x _
    exact mem_iUnion.mpr ⟨x, by cases x <;> simp [U, test]⟩
  obtain ⟨s, hs, hc⟩ := isLindelof_iff_countable_subcover.mp hl.isLindelof_univ U ho hu
  let : Countable s := hs.to_subtype
  let p : X → Index
    | level a => a
    | _ => ⊥
  obtain ⟨b, hb⟩ := bound (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) (fun x : s => p x)
  obtain ⟨x, hx, he⟩ := mem_iUnion₂.mp (hc (mem_univ (level b)))
  have h := hb ⟨x, hx⟩
  cases x with
  | level a => simp [U, test, (show a < b from h).not_ge] at he
  | _ => simp [U, test] at he

theorem not_countablyTight : ¬CountablyTightSpace (CpSpace X) :=
  fun h => not_lindelof (lindelofSpace_of_countablyTight_cp h)

theorem tendsto_tip (n : ℕ) : Tendsto (cell n) atTop (𝓝 (tip n)) := by
  apply (show IsInducing test from ⟨rfl⟩).tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  apply EventuallyEq.tendsto
  cases x with
  | cell j k =>
    filter_upwards [eventually_gt_atTop k] with m hm
    simp [test, hm.ne']
  | tip j => exact Eventually.of_forall fun m => rfl
  | level a =>
    filter_upwards [eventually_gt_atTop (height a n)] with m hm
    simp [test, hm.not_ge]

/-- Convergence to a level is read off by comparison with every graph. -/
theorem tendsto_level (a : Index) (n m : ℕ → ℕ) (hn : Tendsto n atTop atTop)
    (hm : ∀ b, ∀ᶠ k in atTop, m k ≤ height b (n k) ↔ a ≤ b) :
    Tendsto (fun k => cell (n k) (m k)) atTop (𝓝 (level a)) := by
  apply (show IsInducing test from ⟨rfl⟩).tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  apply EventuallyEq.tendsto
  cases x with
  | cell j l =>
    filter_upwards [hn.eventually (eventually_gt_atTop j)] with k hk
    simp [test, hk.ne']
  | tip j =>
    filter_upwards [hn.eventually (eventually_gt_atTop j)] with k hk
    simp [test, hk.ne']
  | level b =>
    filter_upwards [hm b] with k hk
    simp [test, hk]

/-- The graph of a scale member converges to its level. -/
theorem tendsto_graph (a : Index) :
    Tendsto (fun n => cell n (height a n)) atTop (𝓝 (level a)) := by
  apply tendsto_level a id (height a) tendsto_id
  intro b
  rcases lt_trichotomy a b with h | rfl | h
  · filter_upwards [height_lt h] with n hn using iff_of_true hn.le h.le
  · exact Eventually.of_forall fun _ => iff_of_true le_rfl le_rfl
  filter_upwards [height_lt h] with n hn using iff_of_false hn.not_ge h.not_ge

/-- An open neighbourhood of an ordinal tail has almost all column limits in its closure. -/
theorem tips_in_closure {U : Set X} (ho : IsOpen U) (h : ∀ᶠ a in atTop, level a ∈ U) :
    ∀ᶠ n in atTop, tip n ∈ closure U := by
  obtain ⟨a, ha⟩ := eventually_atTop.1 h
  by_contra hbad
  choose n hn htip using frequently_atTop.mp (not_eventually.mp hbad)
  have hn' : Tendsto n atTop atTop := tendsto_atTop_mono hn tendsto_id
  have hex (k : ℕ) : ∃ m, height a (n k) < m ∧ cell (n k) m ∉ U := by
    obtain ⟨m, hm, hm'⟩ := ((eventually_gt_atTop (height a (n k))).and
      ((tendsto_tip (n k)).eventually
        (isClosed_closure.isOpen_compl.mem_nhds (htip k)))).exists
    exact ⟨m, hm, fun hin => hm' (subset_closure hin)⟩
  choose m hm hU using hex
  let S := {b | ∃ᶠ k in atTop, m k ≤ height b (n k)}
  have hS : S.Nonempty := by
    by_contra hnone
    apply height_unbounded
    refine ⟨m, ?_⟩
    rintro _ ⟨b, rfl⟩
    have hnS : b ∉ S := fun hb => hnone ⟨b, hb⟩
    filter_upwards [not_frequently.mp hnS] with k hk
    exact ((height_mono b).monotone (hn k)).trans (lt_of_not_ge hk).le
  let b := wellFounded_lt.min S hS
  obtain ⟨p, hp, hhit⟩ := frequently_iff_seq_forall.mp
    (show b ∈ S from wellFounded_lt.min_mem S hS)
  have hnp := hn'.comp hp
  have hab : a ≤ b := by
    by_contra! hba
    obtain ⟨k, hk⟩ := (hnp.eventually (height_lt hba)).exists
    exact (hm (p k)).not_ge ((hhit k).trans hk.le)
  have ht : Tendsto (fun k => cell (n (p k)) (m (p k))) atTop (𝓝 (level b)) := by
    apply tendsto_level b (n ∘ p) (m ∘ p) hnp
    intro c
    rcases lt_trichotomy b c with hbc | rfl | hcb
    · filter_upwards [hnp.eventually (height_lt hbc)] with k hk
      exact iff_of_true ((hhit k).trans hk.le) hbc.le
    · exact Eventually.of_forall fun k => iff_of_true (hhit k) le_rfl
    have hnc : c ∉ S := fun hc => wellFounded_lt.not_lt_min S hc hcb
    filter_upwards [hp.eventually (not_frequently.mp hnc)] with k hk
    exact iff_of_false hk hcb.not_ge
  obtain ⟨k, hk⟩ := (ht.eventually (ho.mem_nhds (ha b hab))).exists
  exact hU (p k) hk

/-- Two disjoint closed sets cannot both contain cofinally many levels. -/
theorem tail_dichotomy {f : Index → ℝ} (hf : Continuous f) {r s : ℝ} (hrs : r < s) :
    (∀ᶠ i in atTop, f i < s) ∨ (∀ᶠ i in atTop, r < f i) := by
  by_contra! hc
  choose lo hlo hlo' using frequently_atTop.mp hc.2
  choose hi hhi hhi' using frequently_atTop.mp hc.1
  let a : ℕ → Index := fun n => Nat.rec (lo ⊥) (fun _ x => lo (hi x)) n
  have ha (n : ℕ) : a n ≤ hi (a n) := hhi _
  have hb (n : ℕ) : hi (a n) ≤ a (n+1) := hlo _
  have hm := monotone_nat_of_le_succ fun n => (ha n).trans (hb n)
  obtain ⟨b, hsup⟩ := sequence_sup a
  have ht := tendsto_atTop_isLUB hm hsup
  have ht' := tendsto_atTop_isLUB (f := fun n => hi (a n))
    (monotone_nat_of_le_succ fun n => (hb n).trans (ha (n+1))) (a := b) (by
      constructor
      · rintro _ ⟨n, rfl⟩
        exact (hb n).trans (hsup.1 (mem_range_self (n+1)))
      · intro y hy
        apply hsup.2
        rintro _ ⟨n, rfl⟩
        exact (ha n).trans (hy (mem_range_self n)))
  have hlow : f b ≤ r := isClosed_Iic.mem_of_tendsto (hf.continuousAt.tendsto.comp ht)
    (Eventually.of_forall fun n => by cases n <;> exact hlo' _)
  have hhigh : s ≤ f b := isClosed_Ici.mem_of_tendsto (hf.continuousAt.tendsto.comp ht')
    (Eventually.of_forall fun _ => hhi' _)
  exact hrs.not_ge (hhigh.trans hlow)

end TopologyByExample.OpenProblems.Solutions.TbeOp0639
