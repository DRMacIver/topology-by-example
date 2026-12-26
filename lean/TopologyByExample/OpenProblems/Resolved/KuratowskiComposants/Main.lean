/-
Copyright (c) 2026 Conrad Conrad. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Conrad Conrad
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.KuratowskiComposants.Limit
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Analysis.Convex.Segment


/-!
# A Borel union of composants which is neither meager nor comeager

Main result: `disproved`, a refutation of TBE-OP-0512 (Kuratowski; Solecki, Question 4.9).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Conrad Conrad.
-/

@[expose] public section


open Set Function Topology TopologicalSpace

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.KuratowskiComposants

variable {f : ℕ → ℝ → ℝ}

lemma uIcc_param {a b s : ℝ} (hs : s ∈ uIcc a b) :
    ∃ θ ∈ Icc (0 : ℝ) 1, s = a + θ * (b - a) := by
  rw [← segment_eq_uIcc, segment_eq_image'] at hs
  obtain ⟨θ, hθ, rfl⟩ := hs
  exact ⟨θ, hθ, rfl⟩

lemma param_mem_uIcc {a b θ : ℝ} (hθ : θ ∈ Icc (0 : ℝ) 1) : a + θ * (b - a) ∈ uIcc a b := by
  rw [← segment_eq_uIcc, segment_eq_image']
  exact ⟨θ, hθ, rfl⟩

/-- A closed condition on pairs: all the segments between the coordinates project,
at level `k`, into the complement of `U`. -/
def Kset (f : ℕ → ℝ → ℝ) (k : ℕ) (U : Set ℝ) : Set (Thread f × Thread f) :=
  {p | ∀ n, k ≤ n → ∀ θ ∈ Icc (0 : ℝ) 1, pr f k n (p.1.val n + θ * (p.2.val n - p.1.val n)) ∉ U}

lemma Kset_closed (hT : Tower f) (k : ℕ) {U : Set ℝ} (hU : IsOpen U) :
    IsClosed (Kset f k U) := by
  have : Kset f k U = ⋂ n, ⋂ (_ : k ≤ n), ⋂ θ, ⋂ (_ : θ ∈ Icc (0 : ℝ) 1),
      (fun p : Thread f × Thread f =>
        pr f k n (p.1.val n + θ * (p.2.val n - p.1.val n))) ⁻¹' Uᶜ := by
    ext p
    simp only [Kset, mem_iInter, mem_preimage, mem_compl_iff]
    rfl
  rw [this]
  refine isClosed_iInter fun n => isClosed_iInter fun _ => isClosed_iInter fun θ =>
    isClosed_iInter fun _ => hU.isClosed_compl.preimage ?_
  have h1 : Continuous fun p : Thread f × Thread f => p.1.val n :=
    (continuous_coord n).comp continuous_fst
  have h2 : Continuous fun p : Thread f × Thread f => p.2.val n :=
    (continuous_coord n).comp continuous_snd
  exact (pr_cont hT k n).comp (h1.add (continuous_const.mul (h2.sub h1)))

lemma Tower.mem' (hT : Tower f) (i : ℕ) (h1 : 1 ≤ i) (s : ℝ) : f i s ∈ I01 := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' h1
  exact hT.mem i s

/-- Points in a common proper subcontinuum satisfy one of countably many closed conditions. -/
lemma sameComposant_imp (hT : Tower f) {ξ η : Thread f} (h : SameComposant ξ η) :
    ∃ (k : ℕ) (r : ℚ) (M : ℕ), (∃ z ∈ I01, z ∈ Metric.ball (r : ℝ) (1 / ((M : ℝ) + 1))) ∧
      (ξ, η) ∈ Kset f k (Metric.ball (r : ℝ) (1 / ((M : ℝ) + 1))) := by
  obtain ⟨C, hCcl, hCconn, hCne, hξ, hη⟩ := h
  obtain ⟨θ0, hθ0⟩ : ∃ θ0, θ0 ∉ C := by
    by_contra h
    exact hCne (eq_univ_of_forall fun x => by_contra fun hx => h ⟨x, hx⟩)
  obtain ⟨k, -, ε, hε, hcyl⟩ := exists_cylinder hT hCcl.isOpen_compl (show θ0 ∈ Cᶜ from hθ0) 0
  obtain ⟨M, hM⟩ := exists_nat_one_div_lt (half_pos hε)
  have hMpos : (0 : ℝ) < 1 / ((M : ℝ) + 1) := by positivity
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_self (θ0.val k) hMpos)
  refine ⟨k, r, M, ⟨θ0.val k, (θ0.property k).1, ?_⟩, ?_⟩
  · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith
  · intro n hn θ hθ hball
    have himg : IsPreconnected ((fun ζ : Thread f => ζ.val n) '' C) :=
      hCconn.isPreconnected.image _ (continuous_coord n).continuousOn
    have hsC : ξ.val n + θ * (η.val n - ξ.val n) ∈ (fun ζ : Thread f => ζ.val n) '' C :=
      himg.ordConnected.uIcc_subset ⟨ξ, hξ, rfl⟩ ⟨η, hη, rfl⟩ (param_mem_uIcc hθ)
    obtain ⟨ζ, hζ, hζs⟩ := hsC
    have hζs' : ζ.val n = ξ.val n + θ * (η.val n - ξ.val n) := hζs
    rw [← hζs', thread_pr ζ.property hn, Metric.mem_ball, Real.dist_eq, abs_lt] at hball
    refine hcyl ζ ?_ hζ
    rw [abs_lt]
    constructor <;> linarith [hball.1, hball.2]

/-- Conversely each of the closed conditions produces a common proper subcontinuum. -/
lemma sameComposant_of (hT : Tower f) {k : ℕ} {U : Set ℝ} (hU : IsOpen U)
    (hz : ∃ z ∈ I01, z ∈ U) {ξ η : Thread f} (h : (ξ, η) ∈ Kset f k U) :
    SameComposant ξ η := by
  have hcont : ∀ m n, Continuous (pr f m n) := pr_cont hT
  have hprI : ∀ m n s, s ∈ I01 → pr f m n s ∈ I01 := fun m n s hs =>
    pr_mem (fun i h1 _ => hT.mem' i h1) m hs
  set A : ℕ → ℕ → Set ℝ := fun m n => pr f m n '' uIcc (ξ.val n) (η.val n) with hA
  set D : ℕ → Set ℝ := fun m => closure (⋃ d, A m (m + d)) with hD
  have huI : ∀ n, uIcc (ξ.val n) (η.val n) ⊆ I01 := fun n =>
    uIcc_subset_Icc (ξ.property n).1 (η.property n).1
  have hAI : ∀ m n, A m n ⊆ I01 := by
    rintro m n _ ⟨s, hs, rfl⟩
    exact hprI m n s (huI n hs)
  have hDI : ∀ m, D m ⊆ I01 := fun m =>
    closure_minimal (iUnion_subset fun d => hAI m (m + d)) isClosed_Icc
  have hDcl : ∀ m, IsClosed (D m) := fun m => isClosed_closure
  have hξA : ∀ m d, ξ.val m ∈ A m (m + d) := fun m d =>
    ⟨ξ.val (m + d), left_mem_uIcc, thread_pr ξ.property (Nat.le_add_right m d)⟩
  have hηA : ∀ m d, η.val m ∈ A m (m + d) := fun m d =>
    ⟨η.val (m + d), right_mem_uIcc, thread_pr η.property (Nat.le_add_right m d)⟩
  have hDpc : ∀ m, IsPreconnected (D m) := by
    intro m
    refine IsPreconnected.closure (isPreconnected_iUnion ⟨ξ.val m, mem_iInter.mpr (hξA m)⟩ ?_)
    intro d
    exact isPreconnected_uIcc.image _ (hcont m (m + d)).continuousOn
  have hsubD : ∀ m d, A m (m + d) ⊆ D m := fun m d =>
    (subset_iUnion (fun d => A m (m + d)) d).trans subset_closure
  -- the bonding maps send `D (m+1)` onto `D m`
  have hstep : ∀ m d s, s ∈ uIcc (ξ.val (m + 1 + d)) (η.val (m + 1 + d)) →
      pr f m (m + 1 + d) s = f (m + 1) (pr f (m + 1) (m + 1 + d) s) := fun m d s _ =>
    pr_step_left (Nat.le_add_right (m + 1) d) s
  have hmaps : ∀ m, MapsTo (f (m + 1)) (D (m + 1)) (D m) := by
    intro m s hs
    have h1 : f (m + 1) s ∈ closure (f (m + 1) '' ⋃ d, A (m + 1) (m + 1 + d)) :=
      image_closure_subset_closure_image (hT.cont m) ⟨s, hs, rfl⟩
    refine closure_mono ?_ h1
    rintro _ ⟨_, ht, rfl⟩
    obtain ⟨d, x, hx, rfl⟩ := mem_iUnion.mp ht
    rw [← hstep m d x hx]
    refine mem_iUnion.mpr ⟨d + 1, ?_⟩
    have : m + (d + 1) = m + 1 + d := by omega
    rw [this]
    exact ⟨x, hx, rfl⟩
  have hsurj : ∀ m, SurjOn (f (m + 1)) (D (m + 1)) (D m) := by
    intro m
    have hcl : IsClosed (f (m + 1) '' D (m + 1)) :=
      ((isCompact_Icc.of_isClosed_subset (hDcl (m + 1)) (hDI (m + 1))).image
        (hT.cont m)).isClosed
    refine closure_minimal (iUnion_subset fun d => ?_) hcl
    rintro _ ⟨s, hs, rfl⟩
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · -- `s` lies between `ξ m` and `η m`
      have hs : s ∈ uIcc (ξ.val m) (η.val m) := hs
      change pr f m m s ∈ _
      rw [pr_self]
      have hivt : uIcc (f (m + 1) (ξ.val (m + 1))) (f (m + 1) (η.val (m + 1))) ⊆
          f (m + 1) '' uIcc (ξ.val (m + 1)) (η.val (m + 1)) :=
        intermediate_value_uIcc (hT.cont m).continuousOn
      rw [(ξ.property m).2, (η.property m).2] at hivt
      obtain ⟨x, hx, hxs⟩ := hivt hs
      refine ⟨x, hsubD (m + 1) 0 ⟨x, hx, ?_⟩, hxs⟩
      change pr f (m + 1) (m + 1) x = x
      rw [pr_self]
      rfl
    · obtain ⟨d, rfl⟩ : ∃ d', d = d' + 1 := Nat.exists_eq_succ_of_ne_zero hd.ne'
      have : m + (d + 1) = m + 1 + d := by omega
      rw [this] at hs ⊢
      exact ⟨pr f (m + 1) (m + 1 + d) s, hsubD (m + 1) d ⟨s, hs, rfl⟩, (hstep m d s hs).symm⟩
  have hξC : ξ ∈ Lim f D := fun m => hsubD m 0 (hξA m 0)
  have hηC : η ∈ Lim f D := fun m => hsubD m 0 (hηA m 0)
  refine ⟨Lim f D, lim_isClosed hDcl,
    ⟨⟨ξ, hξC⟩, lim_isPreconnected hT D hDI hDcl hDpc hmaps hsurj⟩, ?_, hξC, hηC⟩
  obtain ⟨z, hzI, hzU⟩ := hz
  obtain ⟨θ0, hθ0⟩ := exists_point hT k hzI
  intro huniv
  have hθD : θ0.val k ∈ D k := (huniv ▸ mem_univ θ0 : θ0 ∈ Lim f D) k
  have hDU : D k ⊆ Uᶜ := by
    refine closure_minimal (iUnion_subset fun d => ?_) hU.isClosed_compl
    rintro _ ⟨s, hs, rfl⟩
    obtain ⟨θ, hθ, rfl⟩ := uIcc_param hs
    exact h (k + d) (Nat.le_add_right k d) θ hθ
  exact hDU hθD (hθ0 ▸ hzU)

lemma measurableSet_sameComposant (hT : Tower f) [MeasurableSpace (Thread f)]
    [BorelSpace (Thread f)] :
    MeasurableSet {p : Thread f × Thread f | SameComposant p.1 p.2} := by
  have : {p : Thread f × Thread f | SameComposant p.1 p.2} =
      ⋃ (t : ℕ × ℚ × ℕ), ⋃ (_ : ∃ z ∈ I01, z ∈ Metric.ball (t.2.1 : ℝ) (1 / ((t.2.2 : ℝ) + 1))),
        Kset f t.1 (Metric.ball (t.2.1 : ℝ) (1 / ((t.2.2 : ℝ) + 1))) := by
    ext p
    simp only [mem_iUnion, exists_prop]
    constructor
    · intro h
      obtain ⟨k, r, M, hz, hK⟩ := sameComposant_imp hT h
      exact ⟨(k, r, M), hz, hK⟩
    · rintro ⟨t, hz, hK⟩
      exact sameComposant_of hT Metric.isOpen_ball hz hK
  rw [this]
  exact MeasurableSet.iUnion fun t => MeasurableSet.iUnion fun _ =>
    (Kset_closed hT _ Metric.isOpen_ball).measurableSet

theorem exists_saturated (hT : Tower f) :
    ∃ S : Set (Thread f), @MeasurableSet _ (borel (Thread f)) S ∧
      (∀ x ∈ S, ∀ y, SameComposant x y → y ∈ S) ∧ ¬ IsMeagre S ∧ ¬ IsMeagre Sᶜ := by
  have := thread_compact hT
  have := thread_connected hT
  have := thread_nontrivial hT
  have : PolishSpace (Thread f) := (thread_closed hT).polishSpace
  let : MeasurableSpace (Thread f) := borel (Thread f)
  have : BorelSpace (Thread f) := ⟨rfl⟩
  have hsymm : ∀ x y : Thread f, SameComposant x y → SameComposant y x :=
    fun x y ⟨C, h1, h2, h3, h4, h5⟩ => ⟨C, h1, h2, h3, h5, h4⟩
  have htrans : ∀ x y z : Thread f, SameComposant x y → SameComposant y z →
      SameComposant x z := by
    rintro x y z ⟨C1, h1, h2, h3, h4, h5⟩ ⟨C2, g1, g2, g3, g4, g5⟩
    refine ⟨C1 ∪ C2, h1.union g1, h2.union ⟨y, h5, g4⟩ g2, ?_, Or.inl h4, Or.inr g5⟩
    intro hu
    rcases indecomposable hT C1 C2 h1 g1 g2.isPreconnected hu with h | h
    exacts [h3 h, g3 h]
  have hrefl : ∀ x : Thread f, SameComposant x x := by
    intro x
    refine ⟨{x}, isClosed_singleton, isConnected_singleton, ?_, rfl, rfl⟩
    intro h
    obtain ⟨y, hy⟩ := exists_ne x
    exact hy (h ▸ mem_univ y : y ∈ ({x} : Set (Thread f)))
  have hP1 : ∀ x y : Thread f, SameComposant x y → x ∈ Pset f → y ∈ Pset f → x = y := by
    rintro x y ⟨C, h1, h2, h3, h4, h5⟩ hx hy
    by_contra hne
    exact h3 (eq_univ_of_two hT h1 h2.isPreconnected h4 h5 hx hy hne)
  have hnm : ∀ W : Set (Thread f), IsOpen W → W.Nonempty → ¬ IsMeagre (Pset f ∩ W) := by
    intro W hW hne hm
    have hres : Pset f ∈ residual (Thread f) :=
      residual_of_dense_Gδ (Pset_isGδ f) (Pset_dense hT)
    have h2 : Wᶜ ∈ residual (Thread f) :=
      Filter.mem_of_superset (Filter.inter_mem hres hm) (fun x hx hxW => hx.2 ⟨hx.1, hxW⟩)
    exact not_isMeagre_of_isOpen hW hne h2
  obtain ⟨a, b, hab⟩ := exists_pair_ne (Thread f)
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
  set R : Set (Thread f × Thread f) :=
    {p | SameComposant p.1 p.2} ∩ Prod.snd ⁻¹' (Pset f ∩ U) with hR
  have hRm : MeasurableSet R := (measurableSet_sameComposant hT).inter
    (measurable_snd ((Pset_isGδ f).measurableSet.inter hU.measurableSet))
  have hinj : InjOn Prod.fst R := by
    rintro p ⟨hp1, hp2⟩ q ⟨hq1, hq2⟩ hpq
    have hpq' : p.1 = q.1 := hpq
    have hq1' : SameComposant p.1 q.2 := hpq' ▸ hq1
    exact Prod.ext hpq (hP1 _ _ (htrans _ _ _ (hsymm _ _ hp1) hq1') hp2.1 hq2.1)
  have hSm : MeasurableSet (Prod.fst '' R) :=
    hRm.image_of_continuousOn_injOn continuous_fst.continuousOn hinj
  refine ⟨Prod.fst '' R, hSm, ?_, ?_, ?_⟩
  · rintro x ⟨p, ⟨hp1, hp2⟩, rfl⟩ y hxy
    exact ⟨(y, p.2), ⟨htrans _ _ _ (hsymm _ _ hxy) hp1, hp2⟩, rfl⟩
  · have hsub : Pset f ∩ U ⊆ Prod.fst '' R := fun x hx => ⟨(x, x), ⟨hrefl x, hx⟩, rfl⟩
    exact fun hm => hnm U hU ⟨a, haU⟩ (hm.mono hsub)
  · have hsub : Pset f ∩ V ⊆ (Prod.fst '' R)ᶜ := by
      rintro x ⟨hxP, hxV⟩ ⟨p, ⟨hp1, hp2⟩, rfl⟩
      have hEq : p.1 = p.2 := hP1 _ _ hp1 hxP hp2.1
      exact Set.disjoint_left.mp hUV hp2.2 (hEq ▸ hxV)
    exact fun hm => hnm V hV ⟨b, hbV⟩ (hm.mono hsub)

/-- A set which is measurable for the Borel `σ`-algebra is Borel in the catalogue's sense. -/
lemma isBorelSet_of_measurableSet {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : @MeasurableSet X (borel X) S) : IsBorelSet S := by
  intro 𝒮 hopen hcompl hunion
  have h' : MeasurableSpace.GenerateMeasurable {s : Set X | IsOpen s} S := h
  clear h
  induction h' with
  | basic u hu => exact hopen u hu
  | empty => exact hopen ∅ isOpen_empty
  | compl t _ ih => exact hcompl t ih
  | iUnion g _ ih => exact hunion g ih

/-- **TBE-OP-0512.** There is a metrizable indecomposable continuum with a Borel union of
composants which is neither meagre nor comeagre. -/
theorem disproved : ¬ KuratowskiIndecomposableContinuumBorelComposantUnionBaire := by
  intro h
  obtain ⟨f, hT⟩ := tower_exists
  obtain ⟨S, hSm, hsat, h1, h2⟩ := exists_saturated hT
  have hcont : IsContinuum (Thread f) :=
    ⟨thread_nontrivial hT, thread_compact hT, thread_connected hT, inferInstance⟩
  have hmet : IsMetricContinuum (Thread f) := ⟨hcont, inferInstance⟩
  have hind : IsIndecomposableContinuum (Thread f) := by
    refine ⟨hcont, ?_⟩
    rintro ⟨-, A, B, hA, -, hAn, hB, hBc, hBn, hAB⟩
    have := hcont.2.2.2
    rcases indecomposable hT A B hA.isClosed hB.isClosed hBc.isPreconnected hAB with h' | h'
    exacts [hAn h', hBn h']
  rcases h (Thread f) S hmet hind (isBorelSet_of_measurableSet hSm) hsat with h' | h'
  exacts [h1 h', h2 h']

end TopologyByExample.OpenProblems.Resolved.KuratowskiComposants

