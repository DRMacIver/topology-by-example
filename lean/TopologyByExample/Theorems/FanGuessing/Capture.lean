/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Run
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.Topology.Compactness.Compact

/-!
# Fan guessing implies the capturing principle

Apply the fan guessing principle to the run which is determined by the guesses. A sequence `y` of
points of the space of the run is coded by a binary sequence `f`. For each `k` there is a fan whose
traces belong to the first `δ` points, such that every limit point of these points has at least
`k ^ k` levels in the fan. This follows from the compactness of the space of binary sequences. That
a given fan has this property is a countable union of closed conditions on `f`. So the guesses give
fans at some `δ` which have this property for infinitely many `k`. The run keeps these fans, hence
`δ` captures the first `δ` points of `y`.

The guesses for a point `x` show that the restriction of `x` belongs to the base of some stage, and
then `x` is not determined by its restriction to this stage.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (AgreeBelow countable_Iio exists_gt' exists_forall_lt)

variable {X : Set Point} {L : ℕ → Finset OmegaOne} {F : Fan} {k : ℕ} {p q : Point}
  {δ : OmegaOne} {y : OmegaOne → Point}

/-- The number of levels depends only on the trace of the point. -/
private theorem levels_congr (hL : Monotone L) (h : Agree (L F.1) p q) :
    levels X L L F k p = levels X L L F k q := by
  have key {p q : Point} (h : Agree (L F.1) p q) : levels X L L F k p ⊆ levels X L L F k q := by
    rintro n ⟨hk, hn, r, hr⟩
    exact ⟨hk, hn, r, hr.mem, hr.fan, hr.agree.trans (h.mono (hL hn.le)), fun h' ↦
      hr.not_agree (h'.trans (h.symm.mono (hL hn))), fun s _ _ x hx ↦ by simp at hx⟩
  exact (key h).antisymm (key h.symm)

/-! ### Compactness -/

/-- The fan given by finitely many members of the sequence. -/
private def fanFrom (L : ℕ → Finset OmegaOne) (y : OmegaOne → Point) (J : Finset OmegaOne)
    (N : ℕ) : Fan :=
  (N, J.image fun ξ ↦ trace (L N) (y ξ))

/-- The levels at which finitely many members of the sequence leave the point. -/
private def leaving (L : ℕ → Finset OmegaOne) (y : OmegaOne → Point) (J : Finset OmegaOne)
    (N k : ℕ) (p : Point) : Set ℕ :=
  {n | k ≤ n ∧ n < N ∧ ∃ ξ ∈ J, Agree (L n) (y ξ) p ∧ ¬ Agree (L (n + 1)) (y ξ) p}

private theorem leaving_subset {J J' : Finset OmegaOne} {N N' : ℕ} (hy : ∀ ξ ∈ J', y ξ ∈ X)
    (hJ : J ⊆ J') (hN : N ≤ N') :
    leaving L y J N k p ⊆ levels X L L (fanFrom L y J' N') k p := by
  rintro n ⟨hk, hn, ξ, hξ, h₁, h₂⟩
  exact ⟨hk, hn.trans_le hN, y ξ, hy ξ (hJ hξ), Finset.mem_image_of_mem _ (hJ hξ), h₁, h₂,
    fun s _ _ x hx ↦ by simp at hx⟩

/-- A limit point of the sequence has many levels for finitely many members of the sequence. -/
private theorem exists_leaving (hL : IsLevel δ L) (hp : LimitBelow (y '' Iio δ) p δ) (m : ℕ) :
    ∃ J : Finset OmegaOne, (∀ ξ ∈ J, ξ < δ) ∧ ∃ N, m ≤ (leaving L y J N k p).ncard := by
  classical
  let A : Set ℕ := {n | k ≤ n ∧ ∃ ξ < δ, Agree (L n) (y ξ) p ∧ ¬ Agree (L (n + 1)) (y ξ) p}
  have hA : A.Infinite := by
    refine infinite_of_forall_exists_gt fun n ↦ ?_
    obtain ⟨_, ⟨ξ, hξ, rfl⟩, h, hne⟩ := hp (L (max k (n + 1))) (hL.lt _)
    have hex : ∃ i, ¬ Agree (L i) (y ξ) p := by
      by_contra! h'
      exact hne fun x hx ↦ let ⟨i, hi⟩ := hL.exhaust x hx; h' i x hi
    have hlt : max k (n + 1) < Nat.find hex := by
      by_contra! hle
      exact Nat.find_spec hex (Agree.mono h (hL.mono hle))
    refine ⟨Nat.find hex - 1, ⟨by omega, ξ, hξ, ?_, ?_⟩, by omega⟩
    · exact not_not.mp (Nat.find_min hex (by omega))
    · rw [Nat.sub_add_cancel (by omega)]
      exact Nat.find_spec hex
  obtain ⟨B, hBA, hB⟩ := hA.exists_subset_card_eq m
  have h (n : ℕ) : ∃ ξ, n ∈ B → ξ < δ ∧ Agree (L n) (y ξ) p ∧ ¬ Agree (L (n + 1)) (y ξ) p := by
    by_cases hn : n ∈ B
    · obtain ⟨-, ξ, h⟩ := hBA hn
      exact ⟨ξ, fun _ ↦ h⟩
    · exact ⟨δ, fun h ↦ (hn h).elim⟩
  choose f hf using h
  obtain ⟨N, hN⟩ := B.bddAbove
  refine ⟨B.image f, fun ξ hξ ↦ ?_, N + 1, ?_⟩
  · obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hξ
    exact (hf n hn).1
  · rw [← hB, ← Set.ncard_coe_finset]
    exact Set.ncard_le_ncard (fun n hn ↦ ⟨(hBA hn).1, Nat.lt_succ_of_le (hN hn), f n,
      Finset.mem_image_of_mem f hn, (hf n hn).2⟩) ((finite_Iio (N + 1)).subset fun n hn ↦ hn.2.1)

/-- **There are fans which have many levels at all points of a sequence, up to finitely many
points.** -/
private theorem exists_fan (hL : IsLevel δ L) (hδ : (Iio δ).Nonempty) (hy : ∀ ξ < δ, y ξ ∈ X)
    (k m : ℕ) : ∃ (F : Fan) (I : Finset OmegaOne), (∀ s ∈ F.2, ∀ x ∈ s, x < δ) ∧ (∀ x ∈ I, x < δ) ∧
      (∀ s ∈ F.2, ∃ ξ ∈ I, trace (L F.1) (y ξ) = s) ∧
      ∀ ξ < δ, (levels X L L F k (y ξ)).ncard < m → ∃ η ∈ I, AgreeBelow (y ξ) (y η) δ := by
  classical
  obtain ⟨e, he⟩ := (countable_Iio δ).exists_eq_range hδ
  let J (i : ℕ) : Finset OmegaOne := (Finset.range (i + 1)).image e
  have hJδ (i : ℕ) : ∀ x ∈ J i, x < δ := fun x hx ↦ by
    obtain ⟨n, -, rfl⟩ := Finset.mem_image.mp hx
    exact (he ▸ mem_range_self n : e n ∈ Iio δ)
  have hJm : Monotone J := fun i j hij ↦
    Finset.image_subset_image (Finset.range_mono (Nat.succ_le_succ hij))
  have hJ {ξ : OmegaOne} (hξ : ξ < δ) : ∃ i, ξ ∈ J i := by
    obtain ⟨i, rfl⟩ : ξ ∈ range e := he ▸ hξ
    exact ⟨i, Finset.mem_image_of_mem e (Finset.self_mem_range_succ i)⟩
  suffices h : ∃ i, ∀ ξ < δ, (levels X L L (fanFrom L y (J i) i) k (y ξ)).ncard < m →
      ∃ η ∈ J i, AgreeBelow (y ξ) (y η) δ by
    obtain ⟨i, h⟩ := h
    refine ⟨fanFrom L y (J i) i, J i, fun s hs x hx ↦ ?_, hJδ i, fun s hs ↦
      Finset.mem_image.mp hs, h⟩
    obtain ⟨ξ, -, rfl⟩ := Finset.mem_image.mp hs
    exact hL.lt _ x (trace_subset hx)
  by_contra! hcon
  choose s hs hsm hsJ using hcon
  obtain ⟨p, hp⟩ := exists_clusterPt_of_compactSpace (Filter.map (fun i ↦ y (s i)) atTop)
  have hfr (t : Finset OmegaOne) : ∃ᶠ i in atTop, Agree t (y (s i)) p := by
    refine Filter.frequently_map.mp (hp.frequently (p := fun q ↦ Agree t q p) ?_)
    exact (isOpen_of_finite fun q hq ↦ ⟨t, fun r hr ↦ hr.trans hq⟩).mem_nhds (.refl t p)
  have hlim : LimitBelow (y '' Iio δ) p δ := by
    intro t _
    obtain ⟨i, hi⟩ := (hfr t).exists
    by_cases ha : AgreeBelow (y (s i)) p δ
    · obtain ⟨j, hj⟩ := hJ (hs i)
      obtain ⟨n, hn, hnt⟩ := (hfr t).forall_exists_of_atTop j
      exact ⟨_, ⟨s n, hs n, rfl⟩, hnt, fun h ↦ hsJ n _ (hJm hn hj) (h.trans ha.symm)⟩
    · exact ⟨_, ⟨s i, hs i, rfl⟩, hi, ha⟩
  obtain ⟨I, hI, N, hN⟩ := exists_leaving (k := k) hL hlim m
  have hIJ : ∃ i, I ⊆ J i := by
    clear hN
    induction I using Finset.induction_on with
    | empty => exact ⟨0, Finset.empty_subset _⟩
    | @insert x I _ ih =>
      obtain ⟨i, hi⟩ := ih fun ξ hξ ↦ hI ξ (Finset.mem_insert_of_mem hξ)
      obtain ⟨j, hj⟩ := hJ (hI x (Finset.mem_insert_self _ _))
      exact ⟨max i j, Finset.insert_subset (hJm (le_max_right _ _) hj)
        (hi.trans (hJm (le_max_left _ _)))⟩
  obtain ⟨j, hj⟩ := hIJ
  obtain ⟨i, hi, hip⟩ := (hfr (L N)).forall_exists_of_atTop (max j N)
  refine absurd (hN.trans (Set.ncard_le_ncard ?_ finite_levels)) (not_le.mpr (hsm i))
  refine Subset.trans ?_ (leaving_subset (J := I) (N := N) (fun ξ hξ ↦ hy ξ (hJδ i ξ hξ))
    (hj.trans (hJm ((le_max_left _ _).trans hi))) ((le_max_right _ _).trans hi))
  rintro n ⟨hk, hn, ξ, hξ, h₁, h₂⟩
  exact ⟨hk, hn, ξ, hξ, h₁.trans (hip.symm.mono (hL.mono hn.le)),
    fun h ↦ h₂ (h.trans (hip.mono (hL.mono hn)))⟩

/-! ### The task -/

private theorem exists_pairing : ∃ e : OmegaOne × OmegaOne → OmegaOne, Function.Injective e := by
  have h : Cardinal.mk (OmegaOne × OmegaOne) = Cardinal.mk OmegaOne := by
    rw [Cardinal.mk_prod, Cardinal.lift_id]
    refine Cardinal.mul_eq_self ?_
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph0_le_aleph _
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨e, e.injective⟩

private def pairing : OmegaOne × OmegaOne → OmegaOne := exists_pairing.choose

private theorem pairing_injective : Function.Injective pairing := exists_pairing.choose_spec

/-- The sequence coded by the restriction of a point to `δ`. -/
private def coded (δ : OmegaOne) (f : Point) (ξ : OmegaOne) : Point :=
  open Classical in fun β ↦ if pairing (ξ, β) < δ then f (pairing (ξ, β)) else false

private theorem coded_congr {f g : Point} (h : AgreeBelow f g δ) : coded δ f = coded δ g := by
  funext ξ β
  simp only [coded]
  split
  · exact h _ ‹_›
  · rfl

private theorem continuous_coded (δ ξ β : OmegaOne) :
    Continuous fun f : Point ↦ coded δ f ξ β := by
  simp only [coded]
  split
  · exact continuous_apply _
  · exact continuous_const

/-- The fan given by a pair of natural numbers. -/
private def fanAt (δ : OmegaOne) (r : ℕ × ℕ) : Fan := (r.1, (decode δ r.2).1)

/-- The fan given by `r` has at least `k ^ k` levels at all limit points of the coded
sequence. -/
private def fanEvent (X : Set Point) (L : ℕ → Finset OmegaOne) (δ : OmegaOne) (k : ℕ)
    (r : ℕ × ℕ) : Set Point :=
  {f | (∀ s ∈ (fanAt δ r).2, ∃ ξ ∈ (decode δ r.2).2, trace (L (fanAt δ r).1) (coded δ f ξ) = s) ∧
    ∀ ξ < δ, (levels X L L (fanAt δ r) k (coded δ f ξ)).ncard < k ^ k →
      ∃ η ∈ (decode δ r.2).2, AgreeBelow (coded δ f ξ) (coded δ f η) δ}

private theorem isClopen_trace (δ ξ : OmegaOne) (t : Finset OmegaOne)
    (A : Set (Finset OmegaOne)) : IsClopen {f : Point | trace t (coded δ f ξ) ∈ A} := by
  have h (A : Set (Finset OmegaOne)) : IsOpen {f : Point | trace t (coded δ f ξ) ∈ A} := by
    refine isOpen_iff_mem_nhds.mpr fun f hf ↦ ?_
    have hn : ∀ᶠ g in 𝓝 f, ∀ β ∈ t, coded δ g ξ β = coded δ f ξ β :=
      (eventually_all_finset t).mpr fun β _ ↦
        (continuous_coded δ ξ β).continuousAt.eventually
          ((isOpen_discrete {coded δ f ξ β}).mem_nhds rfl)
    filter_upwards [hn] with g hg
    rw [mem_ofPred_eq, trace_eq_iff.mpr hg]
    exact hf
  exact ⟨isOpen_compl_iff.mp (h Aᶜ), h A⟩

private theorem isClosed_fanEvent (hL : Monotone L) (r : ℕ × ℕ) :
    IsClosed (fanEvent X L δ k r) := by
  refine IsClosed.and ?_ ?_
  · simp only [ofPred_forall]
    refine isClosed_biInter fun s _ ↦ ?_
    have h : {f : Point | ∃ ξ ∈ (decode δ r.2).2, trace (L (fanAt δ r).1) (coded δ f ξ) = s} =
        ⋃ ξ ∈ (decode δ r.2).2, {f | trace (L (fanAt δ r).1) (coded δ f ξ) ∈ ({s} : Set _)} := by
      ext f
      simp
    rw [h]
    exact isClosed_biUnion_finset fun ξ _ ↦ (isClopen_trace δ ξ _ _).1
  · simp only [ofPred_forall]
    refine isClosed_iInter fun ξ ↦ isClosed_iInter fun _ ↦ ?_
    simp only [imp_iff_not_or, ofPred_or]
    refine IsClosed.union ?_ ?_
    · have h : {f : Point | ¬ (levels X L L (fanAt δ r) k (coded δ f ξ)).ncard < k ^ k} =
          {f | trace (L (fanAt δ r).1) (coded δ f ξ) ∈
            {s | ¬ (levels X L L (fanAt δ r) k (ofTrace s)).ncard < k ^ k}} := by
        ext f
        rw [mem_ofPred_eq, mem_ofPred_eq, mem_ofPred_eq, levels_congr hL (agree_ofTrace _ _)]
      rw [h]
      exact (isClopen_trace δ ξ _ _).1
    · have h : {f : Point | ∃ η ∈ (decode δ r.2).2, AgreeBelow (coded δ f ξ) (coded δ f η) δ} =
          ⋃ η ∈ (decode δ r.2).2, ⋂ β, ⋂ _ : β < δ, {f | coded δ f ξ β = coded δ f η β} := by
        ext f
        simp [AgreeBelow]
      rw [h]
      exact isClosed_biUnion_finset fun η _ ↦ isClosed_iInter fun β ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_coded δ ξ β) (continuous_coded δ η β)

private theorem fanEvent_congr {r : ℕ × ℕ} {p q : Point} (h : AgreeBelow p q δ)
    (hp : p ∈ fanEvent X L δ k r) : q ∈ fanEvent X L δ k r := by
  change _ ∧ _ at hp
  rw [coded_congr h] at hp
  exact hp

/-- The task for the run which is determined by the guesses. -/
private def task : Task where
  enum δ T := listing δ (levelOf T δ)
  bad δ T k r := {z | ∀ f, part (reading (listing δ (levelOf T δ)) δ f) z.1 = z.2 →
    f ∉ fanEvent (points (runOf T) δ) (levelOf T δ) δ k r}
  congr δ T T' h := by
    obtain ⟨h₁, h₂⟩ := runOf_data_congr h
    exact ⟨by rw [h₂], by rw [h₁, h₂]⟩

/-- The forbidden initial parts describe the closed set of points. -/
private theorem admits_iff {T : OmegaOne → Guess} {r : ℕ × ℕ} {f : Point} :
    Admits (task.bad δ T k r) (reading (task.enum δ T) δ f) ↔
      f ∈ fanEvent (points (runOf T) δ) (levelOf T δ) δ k r := by
  classical
  have hL := isLevel_levelOf T δ
  constructor
  · intro h
    refine (isClosed_fanEvent hL.mono r).closure_subset (mem_closure_iff.mpr fun O hO hfO ↦ ?_)
    obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.mp hO f hfO
    obtain ⟨n, hn⟩ := hL.exists_subset (t := I.filter (· < δ))
      fun x hx ↦ (Finset.mem_filter.mp hx).2
    have hn' := h n
    simp only [task, mem_ofPred_eq, not_forall, not_not] at hn'
    obtain ⟨g, hg, hgE⟩ := hn'
    -- a member of the closed set which agrees with `f` on the finite set
    let q : Point := fun x ↦ if x < δ then g x else f x
    refine ⟨q, hI fun x hx ↦ ?_, fanEvent_congr (fun x hx ↦ (ite_eq_left hx).symm) hgE⟩
    by_cases hxδ : x < δ
    · have : q x = f x := (ite_eq_left hxδ).trans (agree_of_part_eq hL (card_levelOf_le T δ) hg x
        (hn (Finset.mem_filter.mpr ⟨hx, hxδ⟩)))
      exact this ▸ (hu x hx).2
    · have : q x = f x := ite_eq_right hxδ
      exact this ▸ (hu x hx).2
  · exact fun hf n hn ↦ hn f rfl hf

/-! ### The space -/

/-- Many levels in arbitrarily late fans, with each trace realised in `Y`, suffice to
capture `Y`. A later stage keeps enough levels to reach any prescribed neighbourhood. -/
theorem captures_of_levels {R : Run} (hS : ∀ a, IsStep R a) {Y : Set Point} (hy : Y ⊆ space R)
    (h : ∀ p ∈ space R, LimitBelow Y p δ → ∃ᶠ k in atTop,
      (∀ s ∈ ((R δ).fan k).2, ∃ z ∈ Y, trace ((R δ).level ((R δ).fan k).1) z = s) ∧
      k ^ k ≤ (levels (points R δ) (R δ).level (R δ).level ((R δ).fan k) k p).ncard) :
    Captures (space R) δ Y := by
  have hLδ := (hS δ).continues.isLevel
  intro p hp hlim t
  obtain ⟨b, hb⟩ := exists_forall_lt ((t.finite_toSet.countable).insert δ)
  have hδb : δ < b := hb δ (mem_insert _ _)
  have hLb := (hS b).continues.isLevel
  obtain ⟨n₀, hn₀⟩ := hLb.exists_subset fun x hx ↦ hb x (mem_insert_of_mem _ hx)
  obtain ⟨n₁, hn₁⟩ := eventually_atTop.mp ((hS b).continues.coheres δ hδb)
  obtain ⟨k, ⟨hk, hpl⟩, hkeep, hk₀, hk₁, hk1⟩ := ((h p hp hlim).and_eventually
    (((hS b).continues.keeps δ hδb 1).and ((eventually_ge_atTop n₀).and
      ((eventually_ge_atTop n₁).and (eventually_ge_atTop 1))))).exists
  have hpb := hkeep p (space_subset_points hp) hpl
  obtain ⟨n, hkn, hnN, q, hq⟩ := (Set.ncard_pos finite_levels).mp
    ((Nat.pow_pos hk1).trans_le hpb)
  obtain ⟨z, hz, hze⟩ := hk _ hq.fan
  have hyq := trace_eq_iff.mp hze
  refine ⟨z, hz, fun x hx ↦ ?_, fun h ↦ hq.not_agree ?_⟩
  · have hxb {i : ℕ} (hi : n₀ ≤ i) : x ∈ (R b).level i := hLb.mono hi (hn₀ hx)
    by_cases hxδ : x < δ
    · have hxn := (hn₁ n (hk₁.trans hkn) x).mpr ⟨hxb (hk₀.trans hkn), hxδ⟩
      exact (hyq x (hLδ.mono hnN.le hxn)).trans (hq.agree x hxn)
    · exact hq.above z (space_subset_points (hy hz)) hyq x (Finset.mem_sdiff.mpr
        ⟨hxb ((hk₀.trans hkn).trans hnN.le), fun h ↦ hxδ (hLδ.lt _ x h)⟩)
  · exact (hyq.symm.mono (hLδ.mono hnN)).trans fun x _ ↦ congrFun h x

private theorem captures_of_event {T : OmegaOne → Guess} (hy : ∀ ξ, y ξ ∈ space (runOf T))
    {f : Point} (hf : ∀ ξ < δ, ∀ β < δ, coded δ f ξ β = y ξ β)
    (h : ∃ᶠ k in atTop, f ∈ fanEvent (points (runOf T) δ) (levelOf T δ) δ k ((T δ).1 k)) :
    Captures (space (runOf T)) δ (y '' Iio δ) := by
  classical
  set R := runOf T
  have hS := isStep_runOf T
  have hLδ := (hS δ).continues.isLevel
  have hyf {ξ : OmegaOne} (hξ : ξ < δ) : AgreeBelow (coded δ f ξ) (y ξ) δ := hf ξ hξ
  apply captures_of_levels hS
  · rintro _ ⟨ξ, -, rfl⟩
    exact hy ξ
  intro p _ hlim
  refine h.mono fun k hk ↦ ?_
  rw [← level_runOf] at hk
  have hfan : (R δ).fan k = fanAt δ ((T δ).1 k) := fan_runOf T δ k
  obtain ⟨hkI, hkl⟩ := hk
  rw [← hfan] at hkI hkl
  set I := (decode δ ((T δ).1 k).2).2
  have hIδ : ∀ x ∈ I, x < δ := decode_lt δ _
  -- the point `p` has many levels
  have hpl : k ^ k ≤ (levels (points R δ) (R δ).level (R δ).level ((R δ).fan k) k p).ncard := by
    by_contra! hlt
    have hc (η : OmegaOne) : ∃ c, ¬ AgreeBelow (y η) p δ → c < δ ∧ y η c ≠ p c := by
      by_cases h : AgreeBelow (y η) p δ
      · exact ⟨δ, fun h' ↦ (h' h).elim⟩
      · simp only [AgreeBelow, not_forall] at h
        obtain ⟨c, hc, hne⟩ := h
        exact ⟨c, fun _ ↦ ⟨hc, hne⟩⟩
    choose c hc using hc
    obtain ⟨_, ⟨ξ, hξ, rfl⟩, h₁, h₂⟩ := hlim ((R δ).level ((R δ).fan k).1 ∪
      (I.filter fun η ↦ ¬ AgreeBelow (y η) p δ).image c) fun x hx ↦ by
        rcases Finset.mem_union.mp hx with hx | hx
        · exact hLδ.lt _ x hx
        · obtain ⟨η, hη, rfl⟩ := Finset.mem_image.mp hx
          exact (hc η (Finset.mem_filter.mp hη).2).1
    have h₁' : Agree ((R δ).level ((R δ).fan k).1) (coded δ f ξ) p :=
      (agree_of_agreeBelow (hyf hξ) (hLδ.lt _)).trans fun x hx ↦
        h₁ x (Finset.mem_union_left _ hx)
    obtain ⟨η, hη, hξη⟩ := hkl ξ hξ (by rwa [levels_congr hLδ.mono h₁'])
    have hyy : AgreeBelow (y ξ) (y η) δ :=
      (hyf hξ).symm.trans (hξη.trans (hyf (hIδ η hη)))
    have hηp : ¬ AgreeBelow (y η) p δ := fun h ↦ h₂ (hyy.trans h)
    obtain ⟨hcδ, hne⟩ := hc η hηp
    refine hne ((hyy _ hcδ).symm.trans (h₁ _ (Finset.mem_union_right _ ?_)))
    exact Finset.mem_image_of_mem c (Finset.mem_filter.mpr ⟨hη, hηp⟩)
  refine ⟨fun s hs ↦ ?_, hpl⟩
  obtain ⟨ξ, hξI, hξ⟩ := hkI s hs
  have hξδ := hIδ ξ hξI
  exact ⟨y ξ, ⟨ξ, hξδ, rfl⟩, (trace_eq_iff.mpr
    (agree_of_agreeBelow (hyf hξδ).symm (hLδ.lt _))).trans hξ⟩

/-- **The fan guessing principle implies the capturing principle.** -/
theorem FanGuessing.capturingPrinciple (h : FanGuessing) : CapturingPrinciple := by
  classical
  obtain ⟨T, hT⟩ := h task
  have hS := isStep_runOf T
  have hG (a : OmegaOne) : (runOf T a).IsGood a := (hS a).isGood
  obtain ⟨b₀, -⟩ := exists_forall_lt (countable_empty (α := OmegaOne))
  refine ⟨space (runOf T), isClosed_space hG, ?_, fun y hy g ↦ ?_, fun x hx d ↦ ?_⟩
  · obtain ⟨c, -, hc⟩ : ∃ c : OmegaOne, True ∧ ∀ a, ¬ a < c := by
      have hw := wellFounded_lt (α := OmegaOne)
      exact ⟨hw.min univ ⟨b₀, mem_univ _⟩, trivial, fun a ↦ hw.not_lt_min univ (mem_univ a)⟩
    obtain ⟨p, hp, -⟩ := exists_mem_space (b := c) (q := fun _ ↦ false) hG
      fun a ha ↦ (hc a ha).elim
    exact ⟨p, hp⟩
  · -- a point which codes the sequence
    let f : Point := fun z ↦ decide (∃ ξ β, pairing (ξ, β) = z ∧ y ξ β = true)
    have hf (ξ β : OmegaOne) : f (pairing (ξ, β)) = y ξ β := by
      refine Bool.eq_iff_iff.mpr (decide_eq_true_iff.trans ⟨?_, fun h ↦ ⟨ξ, β, rfl, h⟩⟩)
      rintro ⟨ξ', β', h, h'⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (pairing_injective h)
      exact h'
    have hs (ξ : OmegaOne) : ∃ s, ∀ a ≤ ξ, ∀ b ≤ ξ, pairing (a, b) < s := by
      obtain ⟨c, hc⟩ := exists_gt' ξ
      obtain ⟨s, hs⟩ := exists_forall_lt (((countable_Iio c).prod (countable_Iio c)).image pairing)
      exact ⟨s, fun a ha b hb ↦ hs _ ⟨(a, b), ⟨ha.trans_lt hc, hb.trans_lt hc⟩, rfl⟩⟩
    choose s hs using hs
    obtain ⟨δ, hδ, hcl, hcor⟩ := hT f (y b₀) fun ξ ↦ max (g ξ) (s ξ)
    have hcode : ∀ ξ < δ, ∀ β < δ, coded δ f ξ β = y ξ β := fun ξ hξ β hβ ↦ by
      have hlt : pairing (ξ, β) < δ := (hs (max ξ β) ξ (le_max_left _ _) β (le_max_right _ _)).trans
        ((le_max_right _ _).trans_lt (hcl _ (max_lt hξ hβ)))
      simp only [coded, ite_eq_left hlt, hf]
    refine ⟨δ, hδ, fun ξ hξ ↦ (le_max_left _ _).trans_lt (hcl ξ hξ),
      captures_of_event hy hcode ((hcor.event fun k ↦ ?_).mono fun k ↦ admits_iff.mp)⟩
    have hyc (ξ : OmegaOne) (hξ : ξ < δ) : coded δ f ξ ∈ points (runOf T) δ :=
      mem_points_congr (fun a _ ↦ hG a) (AgreeBelow.symm (hcode ξ hξ))
        (space_subset_points (hy ξ))
    obtain ⟨⟨N, E⟩, I, h₁, h₂, h₃, h₄⟩ :=
      exists_fan (isLevel_levelOf T δ) hδ hyc k (k ^ k)
    obtain ⟨r, hr⟩ := exists_decode_eq h₁ h₂
    refine ⟨(N, r), admits_iff.mpr ⟨?_, ?_⟩⟩
    · rw [fanAt, hr]
      exact h₃
    · rw [fanAt, hr]
      exact h₄
  · obtain ⟨δ, ⟨ξ, hξ⟩, hcl, hcor⟩ := hT x x fun _ ↦ d
    obtain ⟨p, hp, hpx, hne⟩ := exists_split (a := δ) hG hx (by
      rw [base_runOf T hcor.narrow]
      exact hcor.part_mem)
    exact ⟨p, hp, hpx.mono (hcl ξ hξ).le, hne⟩

end TopologyByExample.Capturing
