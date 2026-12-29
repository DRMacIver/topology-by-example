/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
import Mathlib.Order.Filter.Cocardinal
import Mathlib.Tactic

/-!
# Three extension questions of Yamazaki, relative to a supercompact cardinal

Attach a convergent sequence to the end of each row of a plank. The rows tend to
a corner along a free countably complete ultrafilter. The filter in the other
direction admits intersections indexed by the full set of rows.

Deleting the corner preserves normal covers, extensions of countable locally finite
partitions and real-valued extension on products with paracompact M-spaces. But a
partition with one term supported on each attached sequence cannot stay locally
finite at the corner.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Filter Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.DeletedCorner

open Forcing Opit2Ch01To17

private structure Data where
  I : Type
  u : Ultrafilter I
  free : ∀ i, {i} ∉ u
  cc : CountableInterFilter (u : Filter I)
  size : ℵ₀ < #I
  J : Type
  v : Filter J
  proper : v.NeBot
  avoid : ∀ j, ∀ᶠ a in v, a ≠ j
  inter : ∀ p : J → I → Prop, (∀ i, ∀ᶠ j in v, p j i) → ∀ᶠ j in v, ∀ i, p j i

attribute [instance] Data.proper Data.cc

private theorem getData (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) : Nonempty Data := by
  obtain ⟨κ, hκ⟩ := h
  obtain ⟨I, hI⟩ := SupercompactMeasurable.exists_not_belowMeasurable hκ
  have hi : ℵ₀ < #I := lt_of_not_ge fun hh ↦ hI (by
    have : Countable I := mk_le_aleph0_iff.mp hh
    exact BelowMeasurable.of_countable)
  have hex : ∃ u : Ultrafilter I, CountableInterFilter (u : Filter I) ∧ ∀ i, {i} ∉ u := by
    by_contra! hn
    exact hI ⟨hn⟩
  obtain ⟨u, hu, hf⟩ := hex
  let J := (Order.succ #I).out
  let v := cocardinal J (isRegular_succ hi.le)
  have hv : v.NeBot := by
    refine ⟨fun he ↦ ?_⟩
    have ha : (∅ : Set J) ∈ v := he.symm ▸ (show (∅ : Set J) ∈ (⊥ : Filter J) by simp)
    have hb : #(↑((∅ : Set J)ᶜ)) < Order.succ #I := ha
    simp [J] at hb
  exact ⟨⟨I, u, hf, hu, hi, J, v, hv, eventually_cocardinal_ne,
    fun p ↦ (eventually_cardinal_forall (l := v) (p := p) (Order.lt_succ _)).mpr⟩⟩

private inductive Plank (d : Data)
  | corner
  | row (i : d.I)
  | col (j : d.J)
  | cell (i : d.I) (j : d.J)
  | mark (i : d.I) (n : ℕ)

open Plank

variable {d : Data}

private theorem Data.skip (d : Data) (i : d.I) : ∀ᶠ a in (d.u : Filter d.I), a ≠ i :=
  Ultrafilter.compl_mem_iff_notMem.mpr (d.free i)

private abbrev rows (d : Data) : Filter d.I := d.u

private def Opened (G : Set (Plank d)) : Prop :=
  (corner ∈ G → (∀ᶠ i in rows d, row i ∈ G) ∧ (∀ᶠ j in d.v, col j ∈ G)) ∧
  (∀ i, row i ∈ G → (∀ᶠ j in d.v, cell i j ∈ G) ∧ (∀ᶠ n in atTop, mark i n ∈ G)) ∧
  ∀ j, col j ∈ G → ∀ᶠ i in rows d, cell i j ∈ G

private instance : TopologicalSpace (Plank d) where
  IsOpen := Opened
  isOpen_univ := ⟨fun _ ↦ ⟨univ_mem, univ_mem⟩, fun _ _ ↦ ⟨univ_mem, univ_mem⟩,
    fun _ _ ↦ univ_mem⟩
  isOpen_inter _ _ hg hh :=
    ⟨fun h ↦ ⟨(hg.1 h.1).1.and (hh.1 h.2).1, (hg.1 h.1).2.and (hh.1 h.2).2⟩,
      fun i h ↦ ⟨(hg.2.1 i h.1).1.and (hh.2.1 i h.2).1,
        (hg.2.1 i h.1).2.and (hh.2.1 i h.2).2⟩,
      fun j h ↦ (hg.2.2 j h.1).and (hh.2.2 j h.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨V, hv, hx⟩
      exact ⟨((hS V hv).1 hx).1.mono fun _ h ↦ ⟨V, hv, h⟩,
        ((hS V hv).1 hx).2.mono fun _ h ↦ ⟨V, hv, h⟩⟩
    · rintro i ⟨V, hv, hx⟩
      exact ⟨((hS V hv).2.1 i hx).1.mono fun _ h ↦ ⟨V, hv, h⟩,
        ((hS V hv).2.1 i hx).2.mono fun _ h ↦ ⟨V, hv, h⟩⟩
    · rintro j ⟨V, hv, hx⟩
      exact ((hS V hv).2.2 j hx).mono fun _ h ↦ ⟨V, hv, h⟩

private theorem opened_iff {G : Set (Plank d)} : IsOpen G ↔ Opened G := Iff.rfl

private instance : T1Space (Plank d) := by
  constructor
  intro a
  apply isOpen_compl_iff.mp
  rw [opened_iff]
  refine ⟨fun _ ↦ ⟨?_, ?_⟩, fun i _ ↦ ⟨?_, ?_⟩, fun j _ ↦ ?_⟩ <;>
    cases a <;> try solve | apply Eventually.of_forall; intro _ h; cases h
  · exact (d.skip _).mono fun _ hn h ↦ hn (row.inj h)
  · exact (d.avoid _).mono fun _ hn h ↦ hn (col.inj h)
  · exact (d.avoid _).mono fun _ hn h ↦ hn (cell.inj h).2
  · rename_i _ n _
    exact (eventually_gt_atTop n).mono fun _ hn h ↦ hn.ne' (mark.inj h).2
  · exact (d.skip _).mono fun _ hn h ↦ hn (cell.inj h).1

private def onRow (i : d.I) : Set (Plank d) := {z | match z with
  | row a | cell a _ | mark a _ => a = i
  | _ => False}

private def onCol (j : d.J) : Set (Plank d) := {z | match z with
  | col b | cell _ b => b = j
  | _ => False}

private theorem row_clopen {G : Set (Plank d)} (ho : IsOpen G)
    (i : d.I) (hi : row i ∈ G) : IsClopen (onRow i ∩ G) := by
  rw [opened_iff] at ho
  refine ⟨isOpen_compl_iff.mp (opened_iff.mpr ?_), opened_iff.mpr ?_⟩
  · refine ⟨fun _ ↦ ⟨(d.skip i).mono fun _ hn h ↦ hn h.1,
      Eventually.of_forall fun _ h ↦ h.1⟩, fun a ha ↦ ?_,
      fun _ _ ↦ (d.skip i).mono fun _ hn h ↦ hn h.1⟩
    have hn : a ≠ i := fun e ↦ ha ⟨e, e.symm ▸ hi⟩
    exact ⟨Eventually.of_forall fun _ h ↦ hn h.1, Eventually.of_forall fun _ h ↦ hn h.1⟩
  · exact ⟨fun h ↦ False.elim h.1, fun a h ↦
      ⟨(ho.2.1 a h.2).1.mono fun _ hg ↦ ⟨h.1, hg⟩,
       (ho.2.1 a h.2).2.mono fun _ hg ↦ ⟨h.1, hg⟩⟩, fun _ h ↦ False.elim h.1⟩

private theorem col_clopen {G : Set (Plank d)} (ho : IsOpen G)
    (j : d.J) (hj : col j ∈ G) : IsClopen (onCol j ∩ G) := by
  rw [opened_iff] at ho
  refine ⟨isOpen_compl_iff.mp (opened_iff.mpr ?_), opened_iff.mpr ?_⟩
  · refine ⟨fun _ ↦ ⟨Eventually.of_forall fun _ h ↦ h.1,
      (d.avoid j).mono fun _ hn h ↦ hn h.1⟩,
      fun _ _ ↦ ⟨(d.avoid j).mono fun _ hn h ↦ hn h.1, Eventually.of_forall fun _ h ↦ h.1⟩,
      fun b hb ↦ ?_⟩
    have hn : b ≠ j := fun e ↦ hb ⟨e, e.symm ▸ hj⟩
    exact Eventually.of_forall fun _ h ↦ hn h.1
  · exact ⟨fun h ↦ False.elim h.1, fun _ h ↦ False.elim h.1, fun b h ↦
      (ho.2.2 b h.2).mono fun _ hg ↦ ⟨h.1, hg⟩⟩

private theorem corner_clopen {G : Set (Plank d)} (ho : IsOpen G) (hx : corner ∈ G) :
    ∃ B, IsClopen B ∧ corner ∈ B ∧ B ⊆ G := by
  rw [opened_iff] at ho
  let B : Set (Plank d) := {z | z ∈ G ∧ match z with
    | cell i j => row i ∈ G ∧ col j ∈ G
    | mark i _ => row i ∈ G
    | _ => True}
  refine ⟨B, ⟨isOpen_compl_iff.mp (opened_iff.mpr ?_), opened_iff.mpr ?_⟩,
    ⟨hx, trivial⟩, fun _ h ↦ h.1⟩
  · exact ⟨fun h ↦ (h ⟨hx, trivial⟩).elim, fun _ h ↦
      ⟨Eventually.of_forall fun _ hb ↦ h ⟨hb.2.1, trivial⟩,
       Eventually.of_forall fun _ hb ↦ h ⟨hb.2, trivial⟩⟩,
       fun _ h ↦ Eventually.of_forall fun _ hb ↦ h ⟨hb.2.2, trivial⟩⟩
  · exact ⟨fun _ ↦ ⟨(ho.1 hx).1.mono fun _ h ↦ ⟨h, trivial⟩,
      (ho.1 hx).2.mono fun _ h ↦ ⟨h, trivial⟩⟩, fun i h ↦
      ⟨((ho.2.1 i h.1).1.and (ho.1 hx).2).mono fun _ hb ↦ ⟨hb.1, h.1, hb.2⟩,
       (ho.2.1 i h.1).2.mono fun _ hb ↦ ⟨hb, h.1⟩⟩, fun j h ↦
      ((ho.2.2 j h.1).and (ho.1 hx).1).mono fun _ hb ↦ ⟨hb.1, hb.2, h.1⟩⟩

private instance : ZeroDimensionalSpace (Plank d) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ IsClopen.isOpen h) fun a G ha ho ↦ ?_
  cases a with
  | corner => exact corner_clopen ho ha
  | row i => exact ⟨_, row_clopen ho i ha, ⟨rfl, ha⟩, inter_subset_right⟩
  | col j => exact ⟨_, col_clopen ho j ha, ⟨rfl, ha⟩, inter_subset_right⟩
  | cell i j | mark i j =>
    refine ⟨_, ⟨isClosed_singleton, opened_iff.mpr ?_⟩, rfl, singleton_subset_iff.mpr ha⟩
    simp [Opened]

private instance : T35Space (Plank d) := T35Space.mk

private abbrev A (d : Data) : Set (Plank d) := {corner}ᶜ
private abbrev p (i : d.I) : A d := ⟨row i, by simp [A]⟩
private abbrev q (j : d.J) : A d := ⟨col j, by simp [A]⟩
private abbrev r (i : d.I) (j : d.J) : A d := ⟨cell i j, by simp [A]⟩
private abbrev s (i : d.I) (n : ℕ) : A d := ⟨mark i n, by simp [A]⟩

private theorem rows_corner (d : Data) : Tendsto row (rows d) (𝓝 corner) :=
  tendsto_nhds.mpr fun _ ho hx ↦ ((opened_iff.mp ho).1 hx).1

private theorem cells_row (i : d.I) : Tendsto (r i) d.v (𝓝 (p i)) :=
  tendsto_subtype_rng.mpr <| tendsto_nhds.mpr fun _ ho hx ↦ ((opened_iff.mp ho).2.1 i hx).1

private theorem marks_row (i : d.I) : Tendsto (s i) atTop (𝓝 (p i)) :=
  tendsto_subtype_rng.mpr <| tendsto_nhds.mpr fun _ ho hx ↦ ((opened_iff.mp ho).2.1 i hx).2

private theorem cells_col (j : d.J) : Tendsto (fun i ↦ r i j) (rows d) (𝓝 (q j)) :=
  tendsto_subtype_rng.mpr <| tendsto_nhds.mpr fun _ ho hx ↦ (opened_iff.mp ho).2.2 j hx

private theorem row_open (i : d.I) : IsOpen (onRow i) := by
  simpa using (row_clopen isOpen_univ i (mem_univ _)).2

private theorem col_open (j : d.J) : IsOpen (onCol j) := by
  simpa using (col_clopen isOpen_univ j (mem_univ _)).2

/-! ## Failure of extension of a locally finite partition -/

private def weight (E : d.I → Prop) : Plank d → ℝ := by
  classical
  exact fun z ↦ match z with
    | mark i n => if E i then 1 / ((n : ℝ) + 1) else 0
    | _ => 0

private theorem continuous_weight (E : d.I → Prop) : Continuous (weight E) := by
  classical
  rw [continuous_def]
  intro U hu
  rw [opened_iff]
  refine ⟨fun h ↦ ⟨Eventually.of_forall fun _ ↦ h, Eventually.of_forall fun _ ↦ h⟩,
    fun i h ↦ ⟨Eventually.of_forall fun _ ↦ h, ?_⟩, fun _ h ↦ Eventually.of_forall fun _ ↦ h⟩
  change 0 ∈ U at h
  change ∀ᶠ n in atTop, weight E (mark i n) ∈ U
  by_cases he : E i
  · simpa [weight, he] using
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (hu.mem_nhds h))
  · simp [weight, he, h]

private theorem continuous_weight_A (E : d.I → Prop) :
    Continuous (fun a : A d ↦ weight E a.val) :=
  (continuous_weight E).comp (continuous_subtypeVal (p := fun z ↦ z ∈ A d))

private def part : Option d.I → C(A d, ℝ)
  | none => ⟨fun a ↦ 1 - weight (fun _ ↦ True) a.val,
      continuous_const.sub (continuous_weight_A (fun _ ↦ True))⟩
  | some i => ⟨fun a ↦ weight (· = i) a.val, continuous_weight_A (· = i)⟩

private theorem row_only {a : A d} {i : d.I} (h : part (some i) a ≠ 0) :
    ∃ n, a = s i n := by
  classical
  rcases a with ⟨z, hz⟩
  cases z with
  | mark j n =>
    by_cases hji : j = i
    · subst j
      exact ⟨n, rfl⟩
    · exact (h (by simp [part, weight, hji])).elim
  | _ => exact (h rfl).elim

private theorem local_part (a : A d) :
    ∃ U ∈ 𝓝 a, ∃ F : Finset (Option d.I), ∀ k, ∀ b ∈ U, part k b ≠ 0 → k ∈ F := by
  classical
  have hr (i : d.I) (ha : a.val ∈ onRow i) :
      ∃ U ∈ 𝓝 a, ∃ F : Finset (Option d.I), ∀ k, ∀ b ∈ U, part k b ≠ 0 → k ∈ F := by
    refine ⟨_, ((row_open i).preimage continuous_subtypeVal).mem_nhds ha,
      {none, some i}, ?_⟩
    rintro (_ | k) b hb hk
    · simp
    obtain ⟨n, rfl⟩ := row_only hk
    change k = i at hb
    simp [hb]
  rcases a with ⟨z, hz⟩
  cases z with
  | corner => exact (hz rfl).elim
  | row i | cell i _ | mark i _ => exact hr i rfl
  | col j =>
    refine ⟨_, ((col_open j).preimage continuous_subtypeVal).mem_nhds rfl, {none}, ?_⟩
    rintro (_ | k) b hb hk
    · simp
    obtain ⟨n, rfl⟩ := row_only hk
    exact False.elim hb

private theorem partition (d : Data) :
    IsLocallyFinitePartitionOfUnity (part (d := d)) := by
  classical
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro (_ | k) ⟨z, hz⟩ <;> cases z <;>
      simp only [part, weight, ContinuousMap.coe_mk, ite_true, sub_zero, sub_nonneg, one_div] <;>
      try exact zero_le_one
    all_goals try exact le_rfl
    · exact inv_le_one_of_one_le₀ (by simp)
    · split <;> positivity
  · rintro ⟨z, hz⟩
    cases z with
    | mark i n =>
      refine ⟨{none, some i}, ?_, by simp [part, weight]⟩
      rintro (_ | k) hk
      · simp
      by_cases h : i = k
      · simp [h]
      · exact (hk (by simp [part, weight, h])).elim
    | _ =>
      refine ⟨{none}, ?_, by simp [part, weight]⟩
      rintro (_ | k) hk
      · simp
      · exact (hk rfl).elim
  · intro a
    obtain ⟨U, hu, F, hf⟩ := local_part a
    refine ⟨U, hu, F.finite_toSet.subset ?_⟩
    rintro k ⟨b, hb, hu'⟩
    exact hf k b hu' hb

private theorem not_locally (d : Data) :
    ¬ IsPGammaLocFinEmbedded (A d) #(Option d.I) := by
  intro he
  obtain ⟨g, hg, h⟩ := he (Option d.I) part le_rfl (partition d)
  obtain ⟨U, hu, hf⟩ := hg.2 corner
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  let F := {k | ({x | g k x ≠ 0} ∩ U).Nonempty}
  have hF : F.Finite := hf
  have hr : ∀ᶠ i in rows d, some i ∈ F := by
    filter_upwards [((opened_iff.mp ho).1 hx).1] with i hi
    obtain ⟨n, hn⟩ := ((opened_iff.mp ho).2.1 i hi).2.exists
    refine ⟨mark i n, ?_, hv hn⟩
    change g (some i) (s i n) ≠ 0
    rw [h]
    simp only [part, weight, s, ContinuousMap.coe_mk, ite_true]
    positivity
  have hn : ∀ᶠ i in rows d, ∀ j ∈ some ⁻¹' F, i ≠ j :=
    (eventually_countable_ball (hF.preimage (Option.some_injective _).injOn).countable).mpr
      fun j _ ↦ d.skip j
  obtain ⟨i, hi, hi'⟩ := (hr.and hn).exists
  exact hi' i hi rfl

/-! ## Traces near the deleted corner -/

private theorem swap {P : d.I → d.J → Prop}
    (h : ∀ᶠ i in rows d, ∀ᶠ j in d.v, P i j) :
    ∀ᶠ j in d.v, ∀ᶠ i in rows d, P i j := by
  have ht := d.inter (fun j i ↦ (∀ᶠ k in d.v, P i k) → P i j) (fun i ↦ by
    by_cases hi : ∀ᶠ j in d.v, P i j
    · exact hi.mono fun _ hj _ ↦ hj
    · exact Eventually.of_forall fun _ hu ↦ (hi hu).elim)
  exact ht.mono fun _ hj ↦ h.mono hj

private theorem near {G : Plank d → Prop} (hx : G corner)
    (hp : ∀ᶠ i in rows d, G (row i) ∧ (∀ᶠ j in d.v, G (cell i j)) ∧
        (∀ᶠ n in atTop, G (mark i n)))
    (hq : ∀ j, (∀ᶠ i in rows d, G (cell i j)) → G (col j)) :
    ∀ᶠ z in 𝓝 corner, G z := by
  let U : Set (Plank d) := {z | G z ∧ match z with
    | row i => (∀ᶠ j in d.v, G (cell i j)) ∧ (∀ᶠ n in atTop, G (mark i n))
    | col j => ∀ᶠ i in rows d, G (cell i j)
    | _ => True}
  have ho : IsOpen U := by
    apply opened_iff.mpr
    refine ⟨fun _ ↦ ⟨hp, ?_⟩, ?_, ?_⟩
    · exact (swap (hp.mono fun _ hi ↦ hi.2.1)).mono fun j hj ↦ ⟨hq j hj, hj⟩
    · exact fun _ hi ↦ ⟨hi.2.1.mono fun _ h ↦ ⟨h, trivial⟩, hi.2.2.mono fun _ h ↦ ⟨h, trivial⟩⟩
    · exact fun _ hj ↦ hj.2.mono fun _ h ↦ ⟨h, trivial⟩
  exact (ho.eventually_mem (show corner ∈ U from ⟨hx, trivial⟩)).mono fun _ h ↦ h.1

private theorem majority {α : Type} (f : d.I → α) (h : BelowMeasurable α) :
    ∃ y, ∀ᶠ i in rows d, f i = y :=
  BelowMeasurable.fiber d.u d.cc h f

private theorem corner_value {f : Plank d → ℝ} (hf : Continuous f) :
    ∀ᶠ i in rows d, f (row i) = f corner := by
  obtain ⟨y, hy⟩ := majority (fun i ↦ f (row i))
    (BelowMeasurable.two_continuum (mk_real.le.trans (cantor _).le))
  have hh : Tendsto (fun i ↦ f (row i)) (rows d) (𝓝 y) :=
    tendsto_const_nhds.congr' (hy.mono fun _ h ↦ h.symm)
  exact (tendsto_nhds_unique hh (hf.continuousAt.tendsto.comp (rows_corner d))) ▸ hy

private theorem col_value {f : A d → ℝ} (hf : Continuous f) (j : d.J)
    {y : ℝ} (h : ∀ᶠ i in rows d, f (r i j) = y) : f (q j) = y :=
  tendsto_nhds_unique (hf.continuousAt.tendsto.comp (cells_col j))
    (tendsto_const_nhds.congr' (h.mono fun _ he ↦ he.symm))

/-! ## Extension on products with perfect preimages of metrizable spaces -/

variable {P M : Type} [TopologicalSpace P] [TopologicalSpace M]
  [FirstCountableTopology M]

private theorem tubes {g : P → M} (hg : IsPerfectMap g)
    {F : Plank d × P → ℝ} (hf : Continuous fun z : A d × P ↦ F (z.1.val, z.2))
    (t : P) {ε : ℝ} (he : 0 < ε) :
    ∃ T ∈ 𝓝 t, ∀ᶠ i in rows d,
      (∀ᶠ j in d.v, ∀ w ∈ T, dist (F (cell i j, w)) (F (row i, w)) < ε) ∧
      (∀ᶠ n in atTop, ∀ w ∈ T, dist (F (mark i n, w)) (F (row i, w)) < ε) := by
  obtain ⟨B, hb⟩ := (𝓝 (g t)).exists_antitone_basis
  have H (i : d.I) : ∃ k : ℕ, ∃ U ∈ 𝓝 (p i),
      ∀ a ∈ U, ∀ w ∈ g ⁻¹' B k, dist (F (a.val, w)) (F (row i, w)) < ε := by
    let S := {z : A d × P | dist (F (z.1.val, z.2)) (F (row i, z.2)) < ε}
    have ho : IsOpen S :=
      isOpen_lt (hf.dist (hf.comp ((continuous_const (y := p i)).prodMk continuous_snd)))
        continuous_const
    have hs : {p i} ×ˢ (g ⁻¹' {g t}) ⊆ S := by
      rintro ⟨_, w⟩ ⟨rfl : _ = _, _⟩
      simpa [S, p] using he
    obtain ⟨U, V, hu, hv, hi, ht, hh⟩ :=
      generalized_tube_lemma isCompact_singleton (hg.2.2.2 (g t)) ho hs
    have hh' := hg.2.1.eventually_nhds_fiber (p := (· ∈ V)) (g t)
      (fun _ h ↦ hv.eventually_mem (ht h))
    obtain ⟨k, -, hk⟩ := hb.toHasBasis.mem_iff.mp hh'
    exact ⟨k, U, hu.mem_nhds (hi rfl), fun a ha w hw ↦ hh
      (show (a, w) ∈ U ×ˢ V from ⟨ha, hk hw w rfl⟩)⟩
  choose k U hu ht using H
  obtain ⟨m, hm⟩ := majority k BelowMeasurable.of_countable
  refine ⟨g ⁻¹' B m, hg.1.continuousAt.preimage_mem_nhds (hb.mem m), ?_⟩
  filter_upwards [hm] with i hi
  rw [← hi]
  exact ⟨((cells_row i).eventually (hu i)).mono fun j hj ↦ ht i (r i j) hj,
    ((marks_row i).eventually (hu i)).mono fun n hn ↦ ht i (s i n) hn⟩

private theorem continuous_corner {g : P → M} (hg : IsPerfectMap g)
    {F : Plank d × P → ℝ} (hf : Continuous fun z : A d × P ↦ F (z.1.val, z.2))
    (hlim : ∀ t, ∀ᶠ i in rows d, F (row i, t) = F (corner, t)) (t : P) :
    ContinuousAt F (corner, t) := by
  refine Metric.tendsto_nhds.mpr fun δ hd ↦ ?_
  let ε := δ / 8
  have he : 0 < ε := by unfold ε; positivity
  obtain ⟨T, ht, h⟩ := tubes hg hf t he
  obtain ⟨j, hj⟩ := (swap (h.mono fun _ h' ↦ h'.1)).exists
  let y := F (col j, t)
  obtain ⟨U, hu, V, hv, huv⟩ := mem_nhds_prod_iff.mp
    (hf.continuousAt (x := (q j, t)) (Metric.ball_mem_nhds _ he))
  let W := T ∩ V
  have hw : W ∈ 𝓝 t := inter_mem ht hv
  have hp : ∀ᶠ i in rows d, ∀ w ∈ W, dist (F (row i, w)) y ≤ 2 * ε := by
    filter_upwards [hj, (cells_col j).eventually hu] with i hi hi' w hw
    have ha := hi w hw.1
    have hb : dist (F (cell i j, w)) y < ε :=
      huv (show (r i j, w) ∈ U ×ˢ V from ⟨hi', hw.2⟩)
    have hh := dist_triangle_left (F (row i, w)) y (F (cell i j, w))
    linarith
  have hx (w) (hW : w ∈ W) : dist (F (corner, w)) y ≤ 2 * ε := by
    obtain ⟨i, hi, hh⟩ := (hp.and (hlim w)).exists
    rw [← hh]
    exact hi w hW
  have hn : ∀ᶠ z in 𝓝 (corner : Plank d), ∀ w ∈ W, dist (F (z, w)) y ≤ 3 * ε := by
    apply near
    · exact fun w hw' ↦ (hx w hw').trans (by linarith)
    · filter_upwards [hp, h] with i hi hi'
      have key (z : Plank d)
          (hz : ∀ w ∈ T, dist (F (z, w)) (F (row i, w)) < ε) (w) (hW : w ∈ W) :
          dist (F (z, w)) y ≤ 3 * ε := by
        have hh := dist_triangle (F (z, w)) (F (row i, w)) y
        linarith [hz w hW.1, hi w hW]
      exact ⟨fun w hW ↦ (hi w hW).trans (by linarith),
        hi'.1.mono fun k hk ↦ key (cell i k) hk,
        hi'.2.mono fun n hn ↦ key (mark i n) hn⟩
    · intro k hk w hW
      have hl : Tendsto (fun i ↦ F (cell i k, w)) (rows d) (𝓝 (F (col k, w))) :=
        hf.continuousAt.tendsto.comp ((cells_col k).prodMk_nhds tendsto_const_nhds)
      exact le_of_tendsto (hl.dist tendsto_const_nhds) (hk.mono fun _ hi ↦ hi w hW)
  refine mem_nhds_prod_iff.mpr ⟨_, hn, W, hw, ?_⟩
  rintro ⟨z, w⟩ ⟨hz, hw'⟩
  change dist (F (z, w)) (F (corner, t)) < δ
  have hh := dist_triangle_right (F (z, w)) (F (corner, t)) y
  linarith [hz w hw', hx t (mem_of_mem_nhds hw), show δ = 8 * ε by unfold ε; ring]

private theorem product {g : P → M} (hg : IsPerfectMap g) (d : Data) :
    IsCEmbedded (A d ×ˢ (univ : Set P)) := by
  classical
  intro f
  let L : A d × P → A d ×ˢ (univ : Set P) := fun z ↦ ⟨(z.1.val, z.2), z.1.prop, trivial⟩
  have hl : Continuous L := by unfold L; fun_prop
  choose y hy using fun t : P ↦ majority (fun i : d.I ↦ f (L (p i, t)))
    (BelowMeasurable.two_continuum (mk_real.le.trans (cantor _).le))
  let S := A d ×ˢ (univ : Set P)
  let F (z : Plank d × P) := if h : z ∈ S then f ⟨z, h⟩ else y z.2
  have hv (a : S) : F a = f a := dite_eq_left a.prop
  have hc : ContinuousOn F S := continuousOn_iff_continuous_domRestrict.mpr
    (show Continuous (S.domRestrict F) from (show S.domRestrict F = f from funext hv).symm ▸
      f.continuous)
  refine ⟨⟨F, continuous_iff_continuousAt.mpr ?_⟩, hv⟩
  rintro ⟨z, t⟩
  by_cases hz : z = corner
  · subst z
    apply continuous_corner hg
    · exact (f.continuous.comp hl).congr fun w ↦ (hv (L w)).symm
    · intro w
      filter_upwards [hy w] with i hi
      refine (hv (L (p i, w))).trans (hi.trans ?_)
      simp [F, S, A]
  · exact hc.continuousAt
      ((isClosed_singleton.isOpen_compl.prod isOpen_univ).mem_nhds ⟨hz, trivial⟩)

private theorem perfect_id : IsPerfectMap (id : P → P) :=
  ⟨continuous_id, fun S hs ↦ by simpa, Function.surjective_id, fun _ ↦ isCompact_singleton⟩

private theorem scalar (d : Data) : IsCEmbedded (A d) := by
  intro f
  let L : (A d ×ˢ (univ : Set Unit)) → A d := fun z ↦ ⟨z.val.1, z.prop.1⟩
  have hc : Continuous L := by unfold L; fun_prop
  obtain ⟨F, hF⟩ := product (perfect_id (P := Unit)) d (f.comp ⟨L, hc⟩)
  exact ⟨⟨fun z ↦ F (z, ()), F.continuous.comp (continuous_id.prodMk continuous_const)⟩,
    fun a ↦ hF ⟨(a, ()), a.prop, trivial⟩⟩

private theorem lift_local {ι : Type} {W : ι → Set (Plank d)} {V : ι → Set (A d)}
    (h : LocallyFinite V) (hs : ∀ k, Subtype.val ⁻¹' W k ⊆ V k)
    (hx : ∃ U ∈ 𝓝 (corner : Plank d), {i | (W i ∩ U).Nonempty}.Finite) :
    LocallyFinite W := by
  intro z
  by_cases hz : z = corner
  · exact hz.symm ▸ hx
  obtain ⟨U, hu, hf⟩ := h ⟨z, hz⟩
  obtain ⟨O, ho, vo, hO⟩ := mem_nhds_iff.mp hu
  have ha : IsOpen (A d) := isClosed_singleton.isOpen_compl
  refine ⟨Subtype.val '' O, (ha.isOpenMap_subtypeVal _ vo).mem_nhds ⟨_, hO, rfl⟩,
    hf.subset ?_⟩
  rintro k ⟨_, hw, a, hh, rfl⟩
  exact ⟨a, hs k hw, ho hh⟩

/-! ## Extensions of normal covers -/

private theorem common {ι : Type} {V : ι → Set (A d)} (ho : ∀ k, IsOpen (V k))
    (hf : LocallyFinite V) (hc : ⋃ k, V k = Set.univ) :
    ∃ k, ∀ᶠ i in rows d, p i ∈ V k := by
  classical
  choose k hk using fun i ↦ mem_iUnion.mp (show p i ∈ ⋃ k, V k by rw [hc]; trivial)
  have he : ∀ᶠ i in rows d, ∀ᶠ j in d.v, r i j ∈ V (k i) :=
    Eventually.of_forall fun i ↦ (cells_row i).eventually ((ho _).eventually_mem (hk i))
  obtain ⟨j, hj⟩ := (swap he).exists
  obtain ⟨U, hu, hfin⟩ := hf (q j)
  let F := {k | (V k ∩ U).Nonempty}
  have ht : ∀ᶠ i in rows d, k i ∈ F := by
    filter_upwards [hj, (cells_col j).eventually hu] with i hi hi'
    exact ⟨_, hi, hi'⟩
  by_contra! hn
  have hn' : ∀ᶠ i in rows d, ∀ l ∈ F, p i ∉ V l := by
    refine (eventually_countable_ball hfin.countable).mpr fun l _ ↦ ?_
    exact hn l
  obtain ⟨i, hi, hi'⟩ := (ht.and hn').exists
  exact hi' (k i) hi (hk i)

private theorem normal (d : Data) : IsPEmbedded (A d) := by
  classical
  rintro κ 𝒰 ⟨-, -, ι, V, hf, hv, hc⟩ -
  choose f he using fun k ↦ (hv k).1
  choose g hg using fun k ↦ scalar d (f k)
  obtain ⟨k, hk⟩ := common
    (fun l ↦ by rw [he]; exact isOpen_ne_fun (f l).continuous continuous_const) hf hc
  have hn : g k corner ≠ 0 := by
    obtain ⟨i, hi, hi'⟩ := (hk.and (corner_value (g k).continuous)).exists
    rw [he] at hi
    rw [← hi', show row i = (p i).val from rfl, hg]
    exact hi
  obtain ⟨B, hb, hx, hs⟩ := corner_clopen (isOpen_ne_fun (g k).continuous continuous_const) hn
  let G (l : ι) := if l = k then ⇑(g l) else Bᶜ.indicator ⇑(g l)
  have gc (l) : Continuous (G l) := by
    unfold G
    split
    · exact (g l).continuous
    · exact hb.compl.continuous_indicator (g l).continuous
  let W (l : ι) := {z | G l z ≠ 0}
  have hw (l) : Subtype.val ⁻¹' W l ⊆ V l := by
    intro a ha
    rw [he]
    change f l a ≠ 0
    rw [← hg]
    change G l a.val ≠ 0 at ha
    unfold G at ha
    split at ha
    · exact ha
    · exact fun hh ↦ ha (indicator_apply_eq_zero.mpr fun _ ↦ hh)
  have hcov : ⋃ l, W l = Set.univ := by
    refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    by_cases hz : z ∈ B
    · exact ⟨k, by simpa [W, G] using (show g k z ≠ 0 from hs hz)⟩
    have ha : z ∈ A d := fun h ↦ hz ((show z = corner from h).symm ▸ hx)
    obtain ⟨l, hl⟩ := mem_iUnion.mp (show (⟨z, ha⟩ : A d) ∈ ⋃ l, V l by rw [hc]; trivial)
    rw [he] at hl
    have hn' : g l z ≠ 0 := (hg l ⟨z, ha⟩).symm ▸ (show f l ⟨z, ha⟩ ≠ 0 from hl)
    refine ⟨l, ?_⟩
    change G l z ≠ 0
    unfold G
    split
    · exact hn'
    · rwa [indicator_of_mem (show z ∈ Bᶜ from hz)]
  have hlf : LocallyFinite W := by
    refine lift_local hf hw ⟨B, hb.2.mem_nhds hx, (finite_singleton k).subset ?_⟩
    rintro l ⟨z, hz, hB⟩
    by_contra h
    have h' : l ≠ k := h
    exact hz (by simp [G, h', hB])
  refine ⟨range W, ⟨?_, ?_, ι, W, hlf, fun l ↦
    ⟨⟨⟨G l, gc l⟩, rfl⟩, W l, mem_range_self _, Subset.rfl⟩, hcov⟩, ?_⟩
  · rintro _ ⟨l, rfl⟩
    exact isOpen_ne_fun (gc l) continuous_const
  · rwa [sUnion_range]
  · rintro _ ⟨l, rfl⟩
    obtain ⟨U, hu, hsub⟩ := (hv l).2
    exact ⟨U, hu, (hw l).trans hsub⟩

/-! ## Countable locally finite partitions -/

private theorem countable_support {ι : Type} [Countable ι] (g : ι → C(Plank d, ℝ))
    (hf : LocallyFinite (fun k ↦ {a : A d | g k a.val ≠ 0})) :
    LocallyFinite (fun k ↦ {z | g k z ≠ 0}) := by
  classical
  refine lift_local hf (fun _ ↦ Subset.rfl) ?_
  choose U hu hfin using fun i ↦ hf (p i)
  obtain ⟨K, hk⟩ := majority (fun i ↦ (hfin i).toFinset) BelowMeasurable.of_countable
  let good (z : Plank d) := ∀ k, k ∉ K → g k z = 0
  have hold : ∀ᶠ i in rows d, ∀ a ∈ U i, good a.val := by
    filter_upwards [hk] with i hi a ha k h
    by_contra hn
    apply h
    rw [← hi, Finite.mem_toFinset]
    exact ⟨a, hn, ha⟩
  have hx : good corner := by
    intro k h
    obtain ⟨i, hi, hh⟩ := (hold.and (corner_value (g k).continuous)).exists
    rw [← hh]
    exact hi (p i) (mem_of_mem_nhds (hu i)) k h
  have hn : ∀ᶠ z in 𝓝 corner, good z := by
    refine near hx ?_ ?_
    · filter_upwards [hold] with i hi
      exact ⟨hi (p i) (mem_of_mem_nhds (hu i)),
        ((cells_row i).eventually (hu i)).mono fun j hj ↦ hi (r i j) hj,
        ((marks_row i).eventually (hu i)).mono fun n hn ↦ hi (s i n) hn⟩
    · intro j hj k h
      exact col_value ((g k).continuous.comp continuous_subtypeVal) j
        (hj.mono fun _ hi ↦ hi k h)
  refine ⟨_, hn, K.finite_toSet.subset ?_⟩
  rintro k ⟨z, hz, hh⟩
  by_contra h
  exact hz (hh k h)

private theorem countable (d : Data) : IsPGammaLocFinEmbedded (A d) ℵ₀ := by
  rintro ι f hi ⟨⟨h₁, h₂⟩, hf⟩
  have : Countable ι := mk_le_aleph0_iff.mp hi
  choose g hg using fun k ↦ scalar d (f k)
  have ha (z : Plank d) : ∃ a : A d, ∀ k, g k z = f k a := by
    by_cases hz : z = corner
    · subst z
      have he : ∀ᶠ i in rows d, ∀ k, g k (row i) = g k corner :=
        eventually_countable_forall.mpr fun k ↦ corner_value (g k).continuous
      obtain ⟨i, hi⟩ := he.exists
      exact ⟨p i, fun k ↦ (hi k).symm.trans (hg k (p i))⟩
    · exact ⟨⟨z, hz⟩, fun k ↦ hg k ⟨z, hz⟩⟩
  refine ⟨g, ⟨⟨?_, ?_⟩, countable_support g ?_⟩, hg⟩
  · intro k z
    obtain ⟨a, hh⟩ := ha z
    rw [hh]
    exact h₁ _ a
  · intro z
    obtain ⟨a, hh⟩ := ha z
    simpa only [hh] using h₂ a
  · simpa only [hg] using hf

private theorem card (d : Data) : ℵ₀ < #(Option d.I) :=
  d.size.trans_le (mk_le_of_injective (Option.some_injective _))

/-- TBE-OP-3076. Countable locally finite partitions and normal covers extend,
yet larger locally finite partitions need not extend. -/
public theorem not_op3076 (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) :
    ¬ YamazakiPGammaAndPOmegaLocallyFiniteImpliesPGammaLocallyFinite := by
  obtain ⟨d⟩ := getData h
  intro he
  exact not_locally d (he _ (card d) _ (A d) inferInstance (normal d _) (countable d))

/-- TBE-OP-3828. The example works for products with all metrizable spaces. -/
public theorem not_op3828 (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) :
    ¬ YamazakiPiMetricAndPEmbeddedImpliesPLocallyFinite := by
  obtain ⟨d⟩ := getData h
  intro he
  refine not_locally d (he _ (A d) inferInstance (normal d) ?_ _)
  intro M t hm f _
  exact product (perfect_id (P := M)) d f

/-- TBE-OP-3829. Even testing all paracompact M-spaces does not suffice. -/
public theorem not_op3829 (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) :
    ¬ YamazakiPiParacompactMEmbeddedImpliesPLocallyFinite := by
  obtain ⟨d⟩ := getData h
  intro he
  obtain ⟨i, -⟩ := (show ∀ᶠ _ in rows d, True from eventually_true _).exists
  refine not_locally d (he _ (A d) inferInstance ⟨row i, (p i).prop⟩ ?_ _)
  rintro P t ⟨-, M, t', g, hm, hg⟩ f -
  exact product hg d f

end TopologyByExample.OpenProblems.Resolved.DeletedCorner
