/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTagBase
import Mathlib.Topology.UrysohnsLemma

/-!
# Local π-character supplies test pairs

At a point of large π-character, construct continuous functions indexed
by a well-order. Each is one near the point and zero on part of every
previous nonempty finite open test. Consequently every initial segment
of the order can be realized as the set of indices where a point
evaluates to one, with all other values zero. Taking consecutive cuts
yields a bidiscrete system.

This is the finite intersection argument behind the classical
Šapirovskiĭ bound on π-character in compact spaces. We use it locally
to obtain the test pairs themselves.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.CpTag

variable {X : Type} [TopologicalSpace X]

/-- Local π-base at x, made up of ambient open sets contained in U. -/
@[expose] public def Local (U : Set X) (x : X) (P : Set (Set X)) : Prop :=
  (∀ V ∈ P, IsOpen V ∧ V.Nonempty ∧ V ⊆ U) ∧
    ∀ W, IsOpen W → x ∈ W → W ⊆ U → ∃ V ∈ P, V ⊆ W

variable [CompactSpace X] [T2Space X]

private theorem shrink {U : Set X} {x : X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  obtain ⟨V, hv, hxv, hs⟩ :=
    normal_exists_closure_subset isClosed_singleton ho (singleton_subset_iff.mpr hx)
  exact ⟨V, hv, hxv (mem_singleton _), hs⟩

private def side (b : Bool) : ℝ := if b then 1 else 0

private def test (g : C(X, ℝ)) (b : Bool) : Set X := interior {y | g y = side b}

private def region {A : Type} (V : Set X) (g : A → C(X, ℝ)) (s : Finset (A × Bool)) :
    Set X := V ∩ ⋂ z ∈ s, test (g z.1) z.2

private theorem splitTests {I A : Type} [Infinite I] {U V : Set X} {x : X}
    (hv : IsOpen V) (hvU : V ⊆ U)
    (h : ∀ P, Local U x P → #I ≤ #P) (ha : #A < #I) (g : A → C(X, ℝ)) :
    ∃ f : C(X, ℝ), (∀ y ∉ U, f y = 0) ∧ x ∈ test f true ∧
      ∀ s, (region V g s).Nonempty → (region V g s ∩ test f false).Nonempty := by
  let P := {W ∈ range (region V g) | W.Nonempty}
  have hp : #P < #I := by
    refine (mk_le_mk_of_subset (show P ⊆ range (region V g) from fun _ hw ↦ hw.1)).trans_lt
      (mk_range_le.trans_lt ?_)
    rcases finite_or_infinite (A × Bool) with hF | hF
    · exact mk_lt_aleph0.trans_le (aleph0_le_mk I)
    · rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt (aleph0_le_mk I) ha (mk_lt_aleph0.trans_le (aleph0_le_mk I))
  have hP : ∀ W ∈ P, IsOpen W ∧ W.Nonempty ∧ W ⊆ U := by
    rintro _ ⟨⟨s, rfl⟩, hn⟩
    exact ⟨hv.inter (isOpen_biInter_finset fun _ _ ↦ isOpen_interior),
      hn, inter_subset_left.trans hvU⟩
  have hno : ¬ ∀ W, IsOpen W → x ∈ W → W ⊆ U → ∃ R ∈ P, R ⊆ W :=
    fun hh ↦ hp.not_ge (h P ⟨hP, hh⟩)
  push Not at hno
  obtain ⟨W, hw, hwx, hwu, hbad⟩ := hno
  obtain ⟨O, hO, hxO, hOW⟩ := shrink hw hwx
  obtain ⟨L, hL, hxL, hLO⟩ := shrink hO hxO
  obtain ⟨f, hz, hone, _⟩ := exists_continuous_zero_one_of_isClosed
    hO.isClosed_compl isClosed_closure (disjoint_compl_left.mono_right hLO)
  refine ⟨f, fun y hy ↦ hz (fun h ↦ hy (hwu (hOW (subset_closure h)))), ?_, ?_⟩
  · exact mem_interior_iff_mem_nhds.mpr
      (Filter.mem_of_superset (hL.mem_nhds hxL) fun y hy ↦ hone (subset_closure hy))
  · intro s hn
    obtain ⟨y, hys, hyw⟩ := not_subset.mp (hbad (region V g s) ⟨mem_range_self s, hn⟩)
    refine ⟨y, hys, mem_interior_iff_mem_nhds.mpr ?_⟩
    have hnc : y ∈ (closure O)ᶜ := fun hh ↦ hyw (hOW hh)
    exact Filter.mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hnc)
      fun z hz' ↦ hz (fun hzo ↦ hz' (subset_closure hzo))

private theorem tests {I : Type} [Infinite I] [LinearOrder I] [WellFoundedLT I]
    {U V : Set X} {x : X} (hv : IsOpen V) (hvU : V ⊆ U)
    (h : ∀ P, Local U x P → #I ≤ #P) (ha : ∀ i : I, #(Iio i) < #I) :
    ∃ f : I → C(X, ℝ), (∀ i, ∀ y ∉ U, f i y = 0) ∧ (∀ i, x ∈ test (f i) true) ∧
      ∀ (i : I) (s : Finset (Iio i × Bool)),
        (region V (fun j : Iio i ↦ f j.val) s).Nonempty →
        (region V (fun j : Iio i ↦ f j.val) s ∩ test (f i) false).Nonempty := by
  choose next hn ht hs using fun (i : I) (g : ∀ j < i, C(X, ℝ)) ↦
    splitTests hv hvU h (ha i) (fun j : Iio i ↦ g j.val j.property)
  let f : I → C(X, ℝ) := WellFoundedLT.fix next
  have he (i : I) : f i = next i (fun j _ ↦ f j) := by
    conv_lhs => unfold f; rw [WellFoundedLT.fix_eq]
  refine ⟨f, fun i ↦ ?_, fun i ↦ ?_, fun i s ↦ ?_⟩
  · rw [he i]
    exact hn i _
  · rw [he i]
    exact ht i _
  · rw [he i]
    exact hs i (fun j _ ↦ f j) s

omit [T2Space X] in
private theorem cuts {I : Type} [LinearOrder I] {V : Set X} {x : X} (hx : x ∈ V)
    (f : I → C(X, ℝ)) (ht : ∀ i, x ∈ test (f i) true)
    (hs : ∀ (i : I) (s : Finset (Iio i × Bool)),
      (region V (fun j : Iio i ↦ f j.val) s).Nonempty →
      (region V (fun j : Iio i ↦ f j.val) s ∩ test (f i) false).Nonempty)
    (b : I → Bool) (hb : Antitone b) :
    ∃ y ∈ closure V, ∀ i, f i y = side (b i) := by
  classical
  have fin (s : Finset I) : ∃ y ∈ V, ∀ i ∈ s, y ∈ test (f i) (b i) := by
    induction s using Finset.induction_on_max with
    | empty => exact ⟨x, hx, by simp⟩
    | insert i s hlt ih =>
      cases hi : b i with
      | true =>
        refine ⟨x, hx, fun j hj ↦ ?_⟩
        have hji : j ≤ i :=
          (Finset.mem_insert.mp hj).elim (fun e ↦ e.le) fun h ↦ (hlt j h).le
        have hj' : b j = true := by
          have hle := hb hji
          rw [hi] at hle
          exact le_antisymm (by simp) hle
        rw [hj']
        exact ht j
      | false =>
        let R : Finset (Iio i × Bool) :=
          s.attach.image fun j ↦ (⟨j.val, hlt _ j.property⟩, b j.val)
        have hr (y : X) :
            y ∈ region V (fun j : Iio i ↦ f j.val) R ↔
              y ∈ V ∧ ∀ j ∈ s, y ∈ test (f j) (b j) := by
          unfold region
          simp only [mem_inter_iff, mem_iInter]
          refine and_congr_right fun _ ↦ ⟨fun h j hj ↦ ?_, fun h ↦ ?_⟩
          · let z : s := ⟨j, hj⟩
            exact h (⟨j, hlt j hj⟩, b j)
              (Finset.mem_image.mpr ⟨z, Finset.mem_attach s z, rfl⟩)
          · intro p hp
            obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hp
            exact h z.val z.property
        obtain ⟨z, hz, hz'⟩ := ih
        obtain ⟨y, hy, hy'⟩ := hs i R ⟨z, (hr z).mpr ⟨hz, hz'⟩⟩
        obtain ⟨hyV, hyS⟩ := (hr y).mp hy
        refine ⟨y, hyV, fun j hj ↦ ?_⟩
        rcases Finset.mem_insert.mp hj with rfl | hj
        · rwa [hi]
        · exact hyS j hj
  let C (i : I) := {y | f i y = side (b i)}
  have hc (i : I) : IsClosed (C i) := isClosed_eq (f i).continuous continuous_const
  have hfin (s : Finset I) : (closure V ∩ ⋂ i ∈ s, C i).Nonempty := by
    obtain ⟨y, hy, hys⟩ := fin s
    exact ⟨y, subset_closure hy, mem_iInter₂.mpr fun i hi ↦ interior_subset (hys i hi)⟩
  obtain ⟨y, hy, hy'⟩ := isClosed_closure.isCompact.inter_iInter_nonempty C hc hfin
  exact ⟨y, hy, mem_iInter.mp hy'⟩

/-- Local π-character at least the given cardinal yields a bidiscrete system
supported inside U. -/
public theorem by_local {I : Type} [Infinite I] (U : Set X) (ho : IsOpen U)
    (x : X) (hx : x ∈ U) (h : ∀ P, Local U x P → #I ≤ #P) : Tags U I := by
  classical
  let J := (#I).ord.ToType
  have hj : #J = #I := mk_ord_toType _
  have : Infinite J := aleph0_le_mk_iff.mp ((aleph0_le_mk I).trans_eq hj.symm)
  obtain ⟨e⟩ := Cardinal.eq.mp hj.symm
  obtain ⟨V, hv, hxv, hvu⟩ := shrink ho hx
  have ha (j : J) : #(Iio j) < #J := mk_Iio_lt j (by rw [hj, Ordinal.type_toType])
  obtain ⟨f, hn, ht, hs⟩ := tests hv (subset_closure.trans hvu)
    (fun P hp ↦ hj.trans_le (h P hp)) ha
  refine ⟨fun i ↦ f (e i), fun i ↦ hn _, fun i ↦ ?_⟩
  have low : Antitone (fun j : J ↦ decide (j < e i)) := by
    intro a b hab
    by_cases he : b < e i
    · simp [he, hab.trans_lt he]
    · simp [he]
  have high : Antitone (fun j : J ↦ decide (j ≤ e i)) := by
    intro a b hab
    by_cases he : b ≤ e i
    · simp [he, hab.trans he]
    · simp [he]
  obtain ⟨a, ha, hA⟩ := cuts hxv f ht hs _ low
  obtain ⟨b, hb, hB⟩ := cuts hxv f ht hs _ high
  refine ⟨a, hvu ha, b, hvu hb, ?_, fun j hji ↦ ?_⟩
  · simp [hA, hB, side]
  · rw [hA, hB]
    simp [le_iff_lt_or_eq, hji]

end TopologyByExample.OpenProblems.Resolved.CpTag
