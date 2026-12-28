/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Data.Set.Finite.Range
import Mathlib.Tactic.Choose

/-!
# Disjoint layers from locally finite layers

Starting at a chosen basic neighbourhood we use successively smaller
neighbourhoods meeting only finitely many sets of the previous layer.
Compare the order patterns of the finite families that can be reached
by following such intersections backwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

namespace DisjointRefinement

variable {ι κ α : Type*}

/-- When each entry and its counterpart occur on one another's finite
lists of candidates, comparison of order patterns forces stabilisation. -/
private theorem stabilise (e : ι → κ → α) (i : ι) (R : ℕ → ι → Prop)
    (comp : ∀ k l, ∀ᶠ n in atTop, ∀ j, R n j →
      (WellOrderingRel (e i k) (e i l) ↔ WellOrderingRel (e j k) (e j l)))
    (cross : ∀ k, ∃ S : Finset κ, ∀ᶠ n in atTop, ∀ j, R n j →
      (∃ l ∈ S, e i l = e j k) ∧ (∃ l ∈ S, e j l = e i k))
    (k : κ) : ∀ᶠ n in atTop, ∀ j, R n j → e j k = e i k := by
  suffices h : ∀ u, ∀ k, e i k = u → ∀ᶠ n in atTop, ∀ j, R n j → e j k = u from h _ k rfl
  intro u
  induction u using (show WellFounded (WellOrderingRel : α → α → Prop) from
    WellOrderingRel.isWellOrder.wf).induction with
  | h u ih =>
    rintro k rfl
    obtain ⟨S, hS⟩ := cross k
    have hsmall : ∀ᶠ n in atTop, ∀ l ∈ S, WellOrderingRel (e i l) (e i k) →
        ∀ j, R n j → e j l = e i l := by
      refine (eventually_all_finset S).mpr fun l _ ↦ ?_
      by_cases h : WellOrderingRel (e i l) (e i k)
      · exact (ih _ h l rfl).mono fun n hn _ ↦ hn
      exact Eventually.of_forall fun _ hl ↦ (h hl).elim
    filter_upwards [hS, hsmall, (eventually_all_finset S).mpr fun l _ ↦ comp l k]
      with n hn hs hc j hj
    obtain ⟨⟨a, ha, ea⟩, ⟨b, hb, eb⟩⟩ := hn j hj
    rcases trichotomous_of WellOrderingRel (e j k) (e i k) with hlt | he | hgt
    · have h : WellOrderingRel (e i a) (e i k) := ea.symm ▸ hlt
      have h' := (hc a ha j hj).mp h
      rw [hs a ha h j hj, ea] at h'
      exact (irrefl _ h').elim
    · exact he
    · have h := (hc b hb j hj).mpr (show WellOrderingRel (e j b) (e j k) by rwa [eb])
      rw [hs b hb h j hj] at eb
      rw [eb] at h
      exact (irrefl _ h).elim

variable {X : Type*}

private def hits (D : Set (Set X)) (V : Set X) : Set (Set X) :=
  {U ∈ D | (U ∩ V).Nonempty}

open Classical in
private def step (D : Set (Set X)) (V : Set X) : Set (Set X) :=
  if (hits D V).Finite then hits D V else ∅

private theorem finite_step (D : Set (Set X)) (V : Set X) : (step D V).Finite := by
  unfold step
  split
  · assumption
  · exact finite_empty

private def trace (B : ℕ → Set (Set X)) : List ℕ → Set X → Set (Set X)
  | [], V => {V}
  | a :: L, V => ⋃ U ∈ step (B a) V, trace B L U

private theorem finite_trace (B : ℕ → Set (Set X)) (L : List ℕ) (V : Set X) :
    (trace B L V).Finite := by
  induction L generalizing V with
  | nil => exact finite_singleton _
  | cons a L ih => exact (finite_step _ _).biUnion fun U _ ↦ ih U

private def history (a : ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => a n :: history a n

private theorem history_eq {a b : ℕ → ℕ} {n : ℕ} (h : ∀ i < n, a i = b i) :
    history a n = history b n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [history, history, h n (Nat.lt_succ_self _), ih fun i hi ↦ h i (Nat.lt_succ_of_lt hi)]

private theorem cross_trace {B : ℕ → Set (Set X)} {a b : ℕ → ℕ} {V W : ℕ → Set X}
    {m n : ℕ} (hm : m < n) (h : ∀ i < n, a i = b i)
    (hv : Antitone V) (hw : Antitone W) (hn : (V n ∩ W n).Nonempty)
    (hV : V m ∈ B (a m)) (hW : (hits (B (b m)) (W (m + 1))).Finite) :
    trace B (history a m) (V m) ⊆ trace B (history b (m + 1)) (W (m + 1)) := by
  rw [history, trace, history_eq (a := a) (b := b) (n := m) fun i hi ↦ h i (hi.trans hm)]
  apply subset_biUnion_of_mem (x := V m)
  rw [step, ite_eq_left hW]
  exact ⟨h m hm ▸ hV, hn.mono (inter_subset_inter (hv hm.le) (hw hm))⟩

private theorem enumerate {F : Set α} (hf : F.Finite) (hne : F.Nonempty) :
    ∃ (e : ℕ → α) (S : Finset ℕ), range e = F ∧ e '' (S : Set ℕ) = F := by
  obtain ⟨e, he⟩ := hf.countable.exists_eq_range hne
  obtain ⟨s, -, hs, h⟩ := hf.exists_subset_finite_image_eq
    (show F ⊆ e '' univ by rw [image_univ, he])
  exact ⟨e, hs.toFinset, he.symm, by rwa [Set.Finite.coe_toFinset]⟩

private abbrev Key := ℕ × ℕ

/-- A finite record through depth n, encoding the labels, finite index
sets and order comparisons by a single natural number. -/
private theorem encode_patterns (a : ι → ℕ → ℕ) (S : ι → ℕ → Finset ℕ)
    (e : ι → Key → α) :
    ∃ c : ι → ℕ → ℕ, ∀ i j n, c i n = c j n →
      (∀ m < n, a i m = a j m) ∧ (∀ m < n, S i m = S j m) ∧
        ∀ k l : Key, k.1 < n → k.2 < n → l.1 < n → l.2 < n →
          (WellOrderingRel (e i k) (e i l) ↔ WellOrderingRel (e j k) (e j l)) := by
  classical
  let T n := Fin n × Fin n
  let p (n : ℕ) (k : T n) : Key := (k.1, k.2)
  let code (i : ι) (n : ℕ) :=
    ((fun m : Fin n ↦ (a i m, S i m)), fun k l : T n ↦
      decide (WellOrderingRel (e i (p n k)) (e i (p n l))))
  choose f hf using fun n : ℕ ↦ Countable.exists_injective_nat
    ((Fin n → ℕ × Finset ℕ) × (T n → T n → Bool))
  refine ⟨fun i n ↦ f n (code i n), fun i j n h ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := Prod.mk.inj (hf n h : code i n = code j n)
  refine ⟨fun m hm ↦ congr_arg Prod.fst (congr_fun h₁ ⟨m, hm⟩),
    fun m hm ↦ congr_arg Prod.snd (congr_fun h₁ ⟨m, hm⟩), ?_⟩
  rintro ⟨u, v⟩ ⟨x, y⟩ hu hv hx hy
  simpa [p] using (congr_fun (congr_fun h₂ (⟨u, hu⟩, ⟨v, hv⟩)) (⟨x, hx⟩, ⟨y, hy⟩))

private theorem separate {B : ℕ → Set (Set X)} (a : ι → ℕ → ℕ) (V : ι → ℕ → Set X)
    (hm : ∀ i, Antitone (V i)) (hne : ∀ i n, (V i n).Nonempty)
    (hb : ∀ i n, V i n ∈ B (a i n))
    (hf : ∀ i n, (hits (B (a i n)) (V i (n + 1))).Finite) :
    ∃ (d : ι → ℕ) (c : ι → ℕ), ∀ i j, c i = c j →
      (V i (d i) ∩ V j (d j)).Nonempty → V i 0 = V j 0 := by
  let F (i : ι) (m : ℕ) := trace B (history (a i) m) (V i m)
  have cross (i j : ι) {m n : ℕ} (h : m < n) (ha : ∀ k < n, a i k = a j k)
      (hv : (V i n ∩ V j n).Nonempty) : F i m ⊆ F j (m + 1) :=
    cross_trace h ha (hm i) (hm j) hv (hb i m) (hf j m)
  have ne (i : ι) (m : ℕ) : (F i m).Nonempty := by
    induction m with
    | zero => exact singleton_nonempty _
    | succ m ih =>
      exact ih.mono (cross i i (Nat.lt_succ_self m) (fun _ _ ↦ rfl)
        (by simpa using hne i (m + 1)))
  choose f S hff he using fun i m ↦ enumerate (show (F i m).Finite from finite_trace _ _ _) (ne i m)
  let e (i : ι) (k : Key) := f i k.1 k.2
  obtain ⟨c, hc⟩ := encode_patterns a S e
  let R (i : ι) (n : ℕ) (j : ι) := c i n = c j n ∧ (V i n ∩ V j n).Nonempty
  have comp (i : ι) (k l : Key) : ∀ᶠ n in atTop, ∀ j, R i n j →
      (WellOrderingRel (e i k) (e i l) ↔ WellOrderingRel (e j k) (e j l)) := by
    filter_upwards [eventually_gt_atTop k.1, eventually_gt_atTop k.2,
      eventually_gt_atTop l.1, eventually_gt_atTop l.2] with n h₁ h₂ h₃ h₄ j h
    exact (hc i j n h.1).2.2 k l h₁ h₂ h₃ h₄
  have bound (i : ι) (k : Key) :
      ∃ D : Finset Key, ∀ᶠ n in atTop, ∀ j, R i n j →
        (∃ l ∈ D, e i l = e j k) ∧ (∃ l ∈ D, e j l = e i k) := by
    classical
    let m := k.1
    refine ⟨(S i (m + 1)).image (Prod.mk (m + 1)), ?_⟩
    filter_upwards [eventually_gt_atTop (m + 1)] with n hn j hj
    obtain ⟨ha, hs, -⟩ := hc i j n hj.1
    have mem (t : ι) : e t k ∈ F t m := hff t m ▸ mem_range_self k.2
    have h₁ := cross j i (Nat.lt_of_succ_lt hn) (fun t ht ↦ (ha t ht).symm)
      (by rw [inter_comm]; exact hj.2) (mem j)
    have h₂ := cross i j (Nat.lt_of_succ_lt hn) ha hj.2 (mem i)
    rw [← he] at h₁ h₂
    obtain ⟨b, hb', eq₁⟩ := h₁
    obtain ⟨d, hd, eq₂⟩ := h₂
    rw [← hs _ hn] at hd
    exact ⟨⟨_, Finset.mem_image_of_mem _ hb', eq₁⟩, ⟨_, Finset.mem_image_of_mem _ hd, eq₂⟩⟩
  choose d hd using fun i ↦ (stabilise e i (R i) (comp i) (bound i) (0, 0)).exists
  have hzero (i : ι) : e i (0, 0) = V i 0 :=
    (show e i (0, 0) ∈ F i 0 by rw [← hff]; exact mem_range_self _)
  refine ⟨d, fun i ↦ Nat.pair (d i) (c i (d i)), ?_⟩
  intro i j h hij
  obtain ⟨hd', hc'⟩ := Nat.pair_eq_pair.mp h
  rw [← hd'] at hc' hij
  exact (hzero i).symm.trans ((hd i j ⟨hc', hij⟩).symm.trans (hzero j))

end DisjointRefinement

open DisjointRefinement

/-- Every σ-locally finite base gives a σ-disjoint base, without a
separation assumption. -/
theorem SigmaLocallyFiniteBase.sigmaDisjoint {X : Type*} [TopologicalSpace X]
    [SigmaLocallyFiniteBase X] : HasSigmaDisjointBase X := by
  obtain ⟨B, hB, hF⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let I := {t : X × ℕ × Set X // t.1 ∈ t.2.2 ∧ t.2.2 ∈ B t.2.1}
  let x (i : I) := i.val.1
  let a (i : I) := i.val.2.1
  let U (i : I) := i.val.2.2
  have ho (i : I) : IsOpen (U i) := hB.isOpen (mem_iUnion.mpr ⟨a i, i.property.2⟩)
  have step' (i : I) : ∃ j : I, x j = x i ∧ U j ⊆ U i ∧ (hits (B (a i)) (U j)).Finite := by
    obtain ⟨W, hW, hw⟩ := (BasisMultiplicity.locallyFinite_iff.mpr (hF (a i))) (x i)
    obtain ⟨V, hV, hx, hsub⟩ := hB.mem_nhds_iff.mp
      (inter_mem ((ho i).mem_nhds (show x i ∈ U i from i.property.1)) (show W ∈ 𝓝 (x i) from hW))
    obtain ⟨m, hm⟩ := mem_iUnion.mp hV
    refine ⟨⟨(x i, m, V), hx, hm⟩, rfl, hsub.trans inter_subset_left, ?_⟩
    refine (show (hits (B (a i)) W).Finite from hw).subset ?_
    exact fun _ h ↦ ⟨h.1, h.2.mono (inter_subset_inter_right _ (hsub.trans inter_subset_right))⟩
  choose f hx hf hh using step'
  let A (i : I) (n : ℕ) := a (f^[n] i)
  let V (i : I) (n : ℕ) := U (f^[n] i)
  have vm (i : I) : Antitone (V i) := by
    apply antitone_nat_of_succ_le
    intro n
    unfold V
    rw [iterate_succ_apply']
    exact hf _
  have vx (i : I) (n : ℕ) : x i ∈ V i n := by
    have he : x (f^[n] i) = x i := by
      induction n with
      | zero => rfl
      | succ n ih => rw [iterate_succ_apply', hx, ih]
    exact he ▸ (show x (f^[n] i) ∈ V i n from (f^[n] i).property.1)
  have hv (i : I) (n : ℕ) : (hits (B (A i n)) (V i (n + 1))).Finite := by
    unfold V
    rw [iterate_succ_apply']
    exact hh _
  obtain ⟨d, c, hc⟩ := separate (B := B) A V vm (fun i n ↦ ⟨_, vx i n⟩)
    (fun i n ↦ (f^[n] i).property.2) hv
  let W (m : ℕ) (D : Set X) := ⋃ i ∈ {i : I | c i = m ∧ U i = D}, V i (d i)
  refine ⟨fun m ↦ range (W m), ?_, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · rintro m _ ⟨D, rfl⟩ _ ⟨E, rfl⟩ h
    apply disjoint_left.mpr
    intro y h₁ h₂
    obtain ⟨i, ⟨hi, rfl⟩, hy⟩ := mem_iUnion₂.mp h₁
    obtain ⟨j, ⟨hj, rfl⟩, hy'⟩ := mem_iUnion₂.mp h₂
    exact h (congr_arg (W m) (hc i j (hi.trans hj.symm) ⟨y, hy, hy'⟩))
  · intro D hD
    obtain ⟨m, E, rfl⟩ := mem_iUnion.mp hD
    exact isOpen_biUnion fun i _ ↦ ho _
  intro y O hy hO
  obtain ⟨D, hD, hD', hsub⟩ := hB.mem_nhds_iff.mp (hO.mem_nhds hy)
  obtain ⟨m, hm⟩ := mem_iUnion.mp hD
  let i : I := ⟨(y, m, D), hD', hm⟩
  refine ⟨W (c i) D, mem_iUnion.mpr ⟨c i, mem_range_self _⟩,
    mem_iUnion₂.mpr ⟨i, ⟨rfl, rfl⟩, vx i (d i)⟩, ?_⟩
  apply iUnion₂_subset
  intro j hj
  exact (show V j (d j) ⊆ U j from vm j (Nat.zero_le _)).trans (hj.2.symm ▸ hsub)

end TopologyByExample
