/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaRothbergerBasic
import TopologyByExample.Spaces.AlphaRothbergerStage
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Spaces.TraceFanRecursion

/-!
# Building the generators in order type ω₁

Install the rows in an initial countable segment and then consider every
array of subsets of the grid. The test attached to a rejected array
continues to be orthogonal to all later generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.Alpha.Rothberger

open TraceFan

/-- Every array can be scheduled after an arbitrary countable initial segment. -/
theorem schedule (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ C : I → Family, ∀ b : I, ∀ s, ∃ a ≥ b, C a = s := by
  obtain ⟨f, hf⟩ := TraceFan.schedule h
  refine ⟨fun i ↦ (f i).2, fun b s ↦ ?_⟩
  have hu : ¬(univ : Set (ℕ → ℕ)).Countable := by
    rw [not_countable_univ_iff, ← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_arrow,
      Cardinal.lift_id, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]
    exact Cardinal.aleph0_lt_continuum
  have hc := (show (Iio b).Countable from to_countable _).image (fun i ↦ (f i).1)
  obtain ⟨g, _, hg⟩ := not_subset.mp fun h' ↦ hu (hc.mono h')
  obtain ⟨a, ha⟩ := hf (g, s)
  exact ⟨a, le_of_not_gt fun lt ↦ hg ⟨a, lt, congrArg Prod.fst ha⟩, congrArg Prod.snd ha⟩

variable (p : Matrix.Plan) (G C : I → Family) (b : I) (r : I → ℕ)

private def prior (a : I) (old : ∀ i : I, i < a → Stage) (i : I) : Stage :=
  if h : i < a then old i h else ⟨∅, ∅⟩

private def stages : I → Stage :=
  wellFounded_lt.fix fun a old ↦
    if a < b then ⟨Matrix.row (r a), ∅⟩ else
      (choose_stage p G (C a) a (fun i ↦ (prior a old i).pos)
        (fun i ↦ (prior a old i).neg)).choose

private theorem seed (a : I) (ha : a < b) :
    stages p G C b r a = ⟨Matrix.row (r a), ∅⟩ := by
  rw [stages, WellFounded.fix_eq, ite_eq_left ha]

private theorem valid (a : I) (ha : b ≤ a) :
    Works p G (C a) a (fun i ↦ (stages p G C b r i).pos)
      (fun i ↦ (stages p G C b r i).neg) (stages p G C b r a) := by
  let d := stages p G C b r
  let q := prior a (fun i _ ↦ d i)
  have eq (i) (hi : i < a) : q i = d i := dite_eq_left hi
  have h : Works p G (C a) a (fun i ↦ (q i).pos) (fun i ↦ (q i).neg) (d a) := by
    have ht : d a = (choose_stage p G (C a) a (fun i ↦ (q i).pos)
        (fun i ↦ (q i).neg)).choose := by
      unfold d
      rw [stages, WellFounded.fix_eq, ite_eq_right ha.not_gt]
      rfl
    rw [ht]
    exact (choose_stage p G (C a) a _ _).choose_spec
  have hp (u : Finset I) (hu : u ∈ past a) :
      pieces (fun i ↦ (q i).pos) u = pieces (fun i ↦ (d i).pos) u :=
    iUnion₂_congr fun i hi ↦ congrArg Stage.pos (eq i (hu i hi))
  have he (S : Set Y) :
      Earlier (fun i ↦ (q i).pos) a S ↔ Earlier (fun i ↦ (d i).pos) a S := by
    constructor <;> rintro ⟨u, hu, hf⟩ <;> refine ⟨u, hu, ?_⟩
    · rwa [← hp _ hu]
    rwa [hp _ hu]
  refine ⟨h.small, h.orth, fun i hi ↦ ?_, fun hn ↦ h.reject ?_, fun ht hs ho ↦ ?_,
    fun j hj ht hw u hu ↦ ?_⟩
  · have h' := h.cross i hi
    rw [eq _ hi] at h'
    exact h'
  · exact fun ht ↦ hn fun n ↦ (he _).mp (ht n)
  · apply h.accept (fun n ↦ (he _).mpr (ht n)) hs
    intro n i hi
    rw [eq _ hi]
    exact ho n i hi
  · have hs (n) (i) (hi : i < a) : (G j n ∩ (q i).pos).Finite := by
      rw [eq _ hi]
      exact ht n i hi
    have hr (w : Whole p.yes) : Ready (fun i ↦ (q i).pos) a (G j) := by
      intro v hv
      rw [hp _ hv]
      exact hw w v hv
    have h' := h.preserve j hj hs hr u hu
    rw [hp _ hu] at h'
    exact h'

private theorem bound {A : I → Set Y} (h : ∀ i, p.small (A i))
    (B : Set Y) (hb : TraceFan.Small A B) : p.small B := by
  obtain ⟨s, hs⟩ := hb
  have fin {T : Set Y} (ht : T.Finite) : p.small T := by
    induction T, ht using Set.Finite.induction_on with
    | empty => exact Matrix.empty p
    | @insert y T _ _ ih =>
      rw [← singleton_union]
      exact p.union (p.mono (singleton_subset_iff.mpr rfl) (p.rows y.1)) ih
  have bi {t : Set I} (ht : t.Finite) : p.small (⋃ i ∈ t, A i) := by
    induction t, ht using Set.Finite.induction_on with
    | empty => rw [biUnion_empty]; exact Matrix.empty p
    | insert _ _ ih => rw [biUnion_insert]; exact p.union (h _) ih
  refine p.mono ?_ (p.union (bi s.finite_toSet) (fin hs))
  intro y hy
  exact (em (y ∈ pieces A s)).elim Or.inl fun h' ↦ Or.inr ⟨hy, h'⟩

private theorem generators (hc : ∀ s, ∃ a ≥ b, C a = s) (hr : ∀ n, ∃ i < b, r i = n) :
    System p G (fun i ↦ (stages p G C b r i).pos) := by
  let d := stages p G C b r
  let A (i) := (d i).pos
  let B (i) := (d i).neg
  have good (a) (ha : b ≤ a) : Works p G (C a) a A B (d a) := valid p G C b r a ha
  have ho (a) : Orth A (B a) := by
    intro i
    rcases lt_or_ge a b with ha | ha
    · have he : B a = ∅ := congrArg Stage.neg (seed p G C b r a ha)
      rw [he]
      exact finite_empty.inter_of_left _
    rcases lt_trichotomy i a with hi | rfl | hi
    · exact ((good a ha).cross i hi).1
    · exact (good i ha).orth
    rw [inter_comm]
    exact ((good i (ha.trans hi.le)).cross a hi).2
  have gen (i) : TraceFan.Small A (A i) := by
    refine ⟨{i}, finite_empty.subset fun y hy ↦ ?_⟩
    exact (hy.2 (mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, hy.1⟩)).elim
  have hm (i) : p.small (A i) := by
    rcases lt_or_ge i b with hi | hi
    · have he : A i = Matrix.row (r i) := congrArg Stage.pos (seed p G C b r i hi)
      rw [he]
      exact p.rows _
    exact (good i hi).small
  have hf {T} (ht : TraceFan.Small A T) (i) : (T ∩ B i).Finite := by
    obtain ⟨u, hu⟩ := ht
    obtain ⟨z, hz⟩ := OrdinalCombinatorics.exists_bound_of_countable u.finite_toSet.countable
    exact Earlier.finite_inter (a := z) (A := A) ⟨u, fun _ hj ↦ hz hj, hu⟩
      fun j _ ↦ ho i j
  refine ⟨?_, bound p hm, ?_, ?_, b, ?_⟩
  · intro n
    obtain ⟨i, hi, rfl⟩ := hr n
    have he : A i = Matrix.row (r i) := congrArg Stage.pos (seed p G C b r i hi)
    rw [← he]
    exact gen i
  · intro s hs ht
    obtain ⟨a, ha, rfl⟩ := hc s
    have he : ∀ n, Earlier A a (C a n) := by
      by_contra hn
      obtain ⟨n, hsub, hi⟩ := (good a ha).reject hn
      exact hi ((hf (ht n) a).subset (subset_inter hsub Subset.rfl))
    obtain ⟨hsub, hi, hcap⟩ := (good a ha).accept he hs (fun n i _ ↦ hf (ht n) i)
    exact ⟨_, hsub, hi, gen a, hcap⟩
  · intro T ht
    obtain ⟨a, ha, he⟩ := hc (fun _ ↦ T)
    have hn : ¬∀ n, Earlier A a (C a n) := by
      intro h
      obtain ⟨u, _, hu⟩ := h 0
      rw [he] at hu
      exact ht ⟨u, hu⟩
    obtain ⟨n, hsub, hi⟩ := (good a ha).reject hn
    rw [he] at hsub
    exact ⟨_, hsub, hi, ho a⟩
  · intro i hi j hj hG
    exact (good i hi).preserve j hj fun n l _ ↦ hG n l

/-- Under CH one can preserve the prescribed list of choices while carrying out
all the matrix amalgamations. -/
theorem exists_system (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ A, System p G A := by
  have : Infinite I := Cardinal.aleph0_le_mk_iff.mp (by
    simpa only [RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_le_aleph 1)
  let e := Infinite.natEmbedding I
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range e)
  obtain ⟨C, hc⟩ := schedule h
  exact ⟨_, generators p G C b (Function.invFun e) (hc b) fun n ↦
    ⟨e n, hb (mem_range_self n), Function.leftInverse_invFun e.injective n⟩⟩

end TopologyByExample.Alpha.Rothberger
