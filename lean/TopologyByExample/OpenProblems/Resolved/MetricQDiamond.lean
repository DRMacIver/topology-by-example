/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.DiscreteCovers
import TopologyByExample.Theorems.WeaklySigmaDiscreteNormal
import TopologyByExample.Theorems.ZeroDimAndScatteredChar
import TopologyByExample.OpenProblems.Resolved.Basic

/-!
# Metric Q-spaces under diamond

Under diamond for stationary systems, every metrizable space whose subsets are
all Gδ is a countable union of closed discrete subspaces. At regular cardinals
a prediction argument produces a club of closed initial segments. At singular
cardinals use a family of small sets closed under taking centres of nearby
balls, so that even arbitrary unions of these sets are closed.

## References

* G. M. Reed, *On normality and countable paracompactness*, Fund. Math. 110 (1980), 145–152
  (the result under `V = L`, as reported in E. Pearl's *Problems from Topology Proceedings*).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Metric Topology Cardinal TopologicalSpace Function
open TopologyByExample.OrdinalCombinatorics

namespace TopologyByExample.OpenProblems.Resolved.MetricQDiamond

variable {X : Type} [MetricSpace X]

private noncomputable def rad (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem rad_pos (n : ℕ) : 0 < rad n := by unfold rad; positivity

private theorem rad_anti {m n : ℕ} (h : m ≤ n) : rad n ≤ rad m :=
  one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ h)

private def Colored (D : Set X) : Prop :=
  ∃ c : X → ℕ, ∀ x ∈ D, ∀ y ∈ D, c x = c y → x ≠ y → rad (c x) ≤ dist x y

private theorem discrete_of_colored (h : Colored (univ : Set X)) :
    SigmaClosedDiscreteSpace X := by
  obtain ⟨c, hc⟩ := h
  let D (n : ℕ) := {x | c x = n}
  have hs (n : ℕ) (x : X) : (ball x (rad n / 2) ∩ D n).Subsingleton := by
    rintro y ⟨hy, hcy⟩ z ⟨hz, hcz⟩
    by_contra hne
    have h := hc y trivial z trivial ((show c y = n from hcy).trans
      (show c z = n from hcz).symm) hne
    rw [show c y = n from hcy] at h
    exact h.not_gt ((dist_triangle_right _ _ x).trans_lt
      (by simpa using add_lt_add (mem_ball.mp hy) (mem_ball.mp hz)))
  refine ⟨D, eq_univ_of_forall fun x => mem_iUnion.mpr ⟨c x, rfl⟩, fun n => ⟨?_, ?_⟩⟩
  · apply isClosed_of_closure_subset
    intro x hx
    have h := isOpen_ball.inter_closure (show x ∈ ball x (rad n / 2) ∩ closure (D n)
      from ⟨mem_ball_self (half_pos (rad_pos n)), hx⟩)
    rw [(hs n x).isClosed.closure_eq] at h
    exact h.2
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx =>
      ⟨ball x (rad n / 2), isOpen_ball, ?_⟩
    exact (subsingleton_iff_singleton (show x ∈ ball x (rad n / 2) ∩ D n from
      ⟨mem_ball_self (half_pos (rad_pos n)), hx⟩)).mp (hs n x)

/-- Closed initial unions let us combine the colourings of well-ordered layers. -/
private theorem layers {I : Type} [LinearOrder I] [WellFoundedLT I] (D : I → Set X)
    (hcov : ∀ x, ∃ i, x ∈ D i) (hD : ∀ i, Colored (D i))
    (hcl : ∀ i, IsClosed (⋃ j < i, D j)) : Colored (univ : Set X) := by
  classical
  choose c hc using hD
  let s (x : X) := {i | x ∈ D i}
  let r (x : X) := wellFounded_lt.min (s x) (hcov x)
  have hr (x : X) : x ∈ D (r x) := wellFounded_lt.min_mem (s x) (hcov x)
  have hw (x : X) : x ∉ ⋃ j < r x, D j := by
    intro h
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp h
    exact hj.not_ge (WellFoundedLT.min_le (show j ∈ s x from hx))
  have step (x : X) : ∃ k : ℕ, ∀ y : X, r y < r x → rad k ≤ dist x y := by
    obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp (hcl (r x)).isOpen_compl x (hw x)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨k, fun y hy => le_of_not_gt fun hlt => ?_⟩
    exact h (mem_ball.mpr ((dist_comm y x).trans_lt (hlt.trans hk)))
      (mem_iUnion₂.mpr ⟨_, hy, hr y⟩)
  choose k hk using step
  let f (x : X) := Nat.pair (c (r x) x) (k x)
  have he (x y : X) (h : f x = f y) (hne : x ≠ y) (hy : r y ≤ r x) :
      rad (f x) ≤ dist x y := by
    rcases hy.eq_or_lt with heq | hlt
    · refine (rad_anti (Nat.left_le_pair _ _)).trans (hc (r x) x (hr x) y ?_ ?_ hne)
      · rw [← heq]
        exact hr y
      · have hh := (Nat.pair_eq_pair.mp h).1
        rwa [heq] at hh
    exact (rad_anti (Nat.right_le_pair _ _)).trans (hk x y hlt)
  refine ⟨f, fun x _ y _ h hne => ?_⟩
  rcases le_total (r y) (r x) with hle | hle
  · exact he x y h hne hle
  rw [h, dist_comm]
  exact he y x h.symm hne.symm hle

/-- At a singular cardinal, close singletons under taking centres of balls in the
earlier colourings. There are few choices per step and no bound on the number of
hulls needed to form a closed union. -/
private theorem singular {J : Type} (hκ : ℵ₀ < #X)
    (hJ : #J < #X) (D : J → Set X) (hcov : ∀ x, ∃ j, x ∈ D j)
    (ih : ∀ A : Set X, #A < #X → Colored A) (hD : ∀ j, #(D j) < #X) :
    Colored (univ : Set X) := by
  classical
  choose c hc using fun j => ih (D j) (hD j)
  let R (y : X) (u : J × ℕ) (x : X) :=
    x ∈ D u.1 ∧ c u.1 x = u.2 ∧ dist y x < rad u.2 / 2
  have uniq (y : X) (u : J × ℕ) : {x | R y u x}.Subsingleton := by
    rintro x ⟨hx, hcx, hxy⟩ z ⟨hz, hcz, hzy⟩
    by_contra hne
    have h := hc u.1 x hx z hz (hcx.trans hcz.symm) hne
    rw [hcx] at h
    exact h.not_gt ((dist_triangle_left _ _ y).trans_lt (by simpa using add_lt_add hxy hzy))
  let next (y : X) (u : J × ℕ) := if h : ∃ x, R y u x then h.choose else y
  let H (x : X) := range (List.foldl next x)
  have hH (x : X) : #(H x) < #X := by
    refine mk_range_le.trans_lt ?_
    refine (mk_list_le_max _).trans_lt ?_
    simp only [mk_prod, mk_nat, lift_uzero]
    exact max_lt hκ (mul_lt_of_lt hκ.le hJ hκ)
  have hclose (s : Set X) : IsClosed (⋃ x ∈ s, H x) := by
    refine isOpen_compl_iff.mp (Metric.isOpen_iff.mpr fun x hx => ?_)
    obtain ⟨j, hj⟩ := hcov x
    refine ⟨rad (c j x) / 2, half_pos (rad_pos _), ?_⟩
    intro y hy hys
    obtain ⟨z, hz, l, rfl⟩ := mem_iUnion₂.mp hys
    have h : ∃ w, R (l.foldl next z) (j, c j x) w := ⟨x, hj, rfl, mem_ball.mp hy⟩
    apply hx
    refine mem_iUnion₂.mpr ⟨_, hz, l ++ [(j, c j x)], ?_⟩
    rw [List.foldl_append, List.foldl_cons, List.foldl_nil]
    unfold next
    rw [dite_eq_left h]
    exact uniq _ _ h.choose_spec ⟨hj, rfl, mem_ball.mp hy⟩
  let := linearOrderOfSTO (WellOrderingRel (α := X))
  have : WellFoundedLT X := WellOrderingRel.isWellOrder.wf
  refine layers H (fun x => ⟨x, [], rfl⟩) (fun x => ih _ (hH x)) ?_
  exact fun i => hclose (Iio i)

section Regular

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

/-- In a stationary sequence approximated by earlier elements of a fixed enumeration,
some term accumulates earlier terms of the same colour. -/
private theorem accumulation [IsRegularCardinalOrder I] [NoMaxOrder I]
    (hcof : Order.cof I ≠ ℵ₀) {S : Set I} (hs : IsStationary S)
    (e x : I → X) (c : I → ℕ) (hx : ∀ i ∈ S, x i ∈ closure (e '' Iio i)) :
    ∃ i ∈ S, x i ∈ closure (x '' {j | j < i ∧ j ∈ S ∧ c j = c i}) := by
  classical
  by_contra! h
  have step (i : I) : ∃ n : ℕ, i ∈ S → ∀ j < i, j ∈ S → c j = c i →
      rad n ≤ dist (x j) (x i) := by
    by_cases hi : i ∈ S
    · obtain ⟨ε, hε, hn⟩ := Metric.isOpen_iff.mp isClosed_closure.isOpen_compl _ (h i hi)
      obtain ⟨n, hne⟩ := exists_nat_one_div_lt hε
      refine ⟨n, fun _ j hji hj he => le_of_not_gt fun h' => ?_⟩
      exact hn (mem_ball.mpr (h'.trans hne))
        (subset_closure (mem_image_of_mem x ⟨hji, hj, he⟩))
    exact ⟨0, fun h => (hi h).elim⟩
  choose n hn using step
  let T (u : ℕ × ℕ) := {i ∈ S | (n i, c i) = u}
  have hall : IsStationary (⋃ u, T u) :=
    hs.mono fun i hi => mem_iUnion.mpr ⟨(n i, c i), hi, rfl⟩
  obtain ⟨u, hu⟩ := (isStationary_iUnion_iff_of_countable hcof).mp hall
  have near (i : I) : ∃ j, i ∈ T u → j < i ∧ dist (x i) (e j) < rad u.1 / 2 := by
    by_cases hi : i ∈ T u
    · obtain ⟨_, ⟨j, hj, rfl⟩, hd⟩ := Metric.mem_closure_iff.mp (hx i hi.1) _
        (half_pos (rad_pos u.1))
      exact ⟨j, fun _ => ⟨hj, hd⟩⟩
    exact ⟨i, fun h => (hi h).elim⟩
  choose f hf using near
  obtain ⟨a, ha⟩ := exists_isStationary_preimage_singleton (f := f)
    hcof hu (fun i hi => (hf i hi).1)
  obtain ⟨i, hi⟩ := ha.nonempty
  obtain ⟨j, hj, hij⟩ := ha (isClub_Ioi i)
  have same := Prod.mk.inj (hi.1.2.trans hj.1.2.symm)
  have hsep := hn j hj.1.1 i hij hi.1.1 same.2
  have di := (hf i hi.1).2
  have dj := (hf j hj.1).2
  rw [show f i = a from hi.2] at di
  rw [show f j = a from hj.2] at dj
  rw [show n j = u.1 from congrArg Prod.fst hj.1.2] at hsep
  exact hsep.not_gt ((dist_triangle_right _ _ (e a)).trans_lt (by simpa using add_lt_add di dj))

/-- Label the points declared blue by their closed cover. Correct guesses must occur
at blue points, which by construction cannot accumulate earlier blue points with
one label. -/
private theorem no_stationary {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hr : κ.IsRegular)
    (hd : DiamondForStationarySystemsAt κ) (hQ : ∀ A : Set X, IsGδ A)
    (e : κ.ord.ToType ≃ X) :
    ¬ IsStationary {i | ¬ IsClosed (e '' Iio i)} := by
  classical
  let J := κ.ord.ToType
  have hJ : #J = κ := by simp [J]
  have : Infinite J := Cardinal.aleph0_le_mk_iff.mp (hJ.symm ▸ hκ.le)
  have : NoMaxOrder J := CompactHausdorff.noMaxOrder_ord_toType_wf hκ.le
  have : IsRegularCardinalOrder J :=
    ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, hr.cof_ord]⟩
  have hcof : Order.cof J ≠ ℵ₀ := by rw [Ordinal.cof_toType, hr.cof_ord]; exact hκ.ne'
  intro hs
  have step (i : J) : ∃ y : X,
      ¬ IsClosed (e '' Iio i) → y ∈ closure (e '' Iio i) ∧ y ∉ e '' Iio i := by
    by_cases h : IsClosed (e '' Iio i)
    · exact ⟨e i, fun h' => (h' h).elim⟩
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (mt isClosed_of_closure_subset h)
    exact ⟨y, fun _ => ⟨hy, hy'⟩⟩
  choose x hx using step
  let D := {i : J | ∀ j < i, e.symm (x j) < i}
  have hd' : IsClub D := IsClub.diag (f := fun i => Ioi (e.symm (x i))) hcof
    (fun i => isClub_Ioi _)
  let S := {i | ¬ IsClosed (e '' Iio i)} ∩ D
  have hS : IsStationary S := by
    intro T ht
    obtain ⟨i, hi, hiD, hiT⟩ := hs (hd'.inter hcof ht)
    exact ⟨i, ⟨hi, hiD⟩, hiT⟩
  have hne (i j : J) (hj : j ∈ S) (hij : i < j) : x i ≠ x j := by
    intro he
    exact (hx j hj.1).2 ⟨_, hj.2 i hij, (e.apply_symm_apply (x i)).trans he⟩
  have hinj : InjOn x S := by
    intro i hi j hj he
    exact le_antisymm (le_of_not_gt fun h => hne j i hi h he.symm)
      (le_of_not_gt fun h => hne i j hj h he)
  obtain ⟨g, hg⟩ := hd (fun _ => S) ⟨fun _ => hS, fun _ _ _ _ => Iff.rfl⟩
  let l : ℕ ↪ J := Infinite.natEmbedding J
  let P (i : J) (n : ℕ) := {j ∈ S | ∃ h : j < i, g i ⟨j, h⟩ = l (n + 1)}
  let blue (i : J) := ∀ n, x i ∉ closure (x '' P i n)
  let B := x '' {i ∈ S | blue i}
  obtain ⟨U, hu, hU⟩ := (hQ Bᶜ).eq_iInter_nat
  have hb (i : J) : ∃ n : ℕ, x i ∈ B → x i ∉ U n := by
    by_cases hi : x i ∈ B
    · have h : ¬ ∀ n, x i ∈ U n := fun h => (hU.symm.subset (mem_iInter.mpr h)) hi
      obtain ⟨n, hn⟩ := not_forall.mp h
      exact ⟨n, fun _ => hn⟩
    exact ⟨0, fun h => (hi h).elim⟩
  choose c hc using hb
  let f (i : J) := if x i ∈ B then l (c i + 1) else l 0
  let T := {i ∈ S | ∀ j : Iio i, f j.val = g i j}
  have hT : IsStationary T := hg f
  have hblue (i : J) (hi : i ∈ T) : blue i := by
    intro n hn
    have hsub : x '' P i n ⊆ (U n)ᶜ := by
      rintro _ ⟨j, ⟨_, hij, he⟩, rfl⟩
      have he' : f j = l (n + 1) := (hi.2 ⟨j, hij⟩).trans he
      unfold f at he'
      split at he'
      · rename_i hj
        rw [← Nat.succ.inj (l.injective he')]
        exact hc j hj
      · exact (Nat.succ_ne_zero _ (l.injective he').symm).elim
    have hxi : x i ∈ B := by
      by_contra h
      exact closure_minimal hsub (hu n).isClosed_compl hn (mem_iInter.mp (hU.subset h) n)
    obtain ⟨j, hj, he⟩ := hxi
    exact hj.2 n (hinj hj.1 hi.1 he ▸ hn)
  obtain ⟨i, hi, hacc⟩ := accumulation hcof hT e x c (fun i hi => (hx i hi.1.1).1)
  apply hblue i hi (c i)
  refine closure_mono (image_mono ?_) hacc
  rintro j ⟨hji, hj, he⟩
  refine ⟨hj.1, hji, ?_⟩
  have hbj : x j ∈ B := ⟨j, ⟨hj.1, hblue j hj⟩, rfl⟩
  exact (hi.2 ⟨j, hji⟩).symm.trans (by simp only [f, ite_eq_left hbj, he])

private theorem club_layers (e : I → X) {C : Set I} (hc : IsClub C)
    (hclosed : ∀ i ∈ C, IsClosed (e '' Iio i)) (a : C) :
    IsClosed (⋃ b : C, ⋃ (_ : b < a), e '' Iio b.val) := by
  let T := C ∩ Iio a.val
  have hb : (upperBounds T).Nonempty := ⟨a.val, fun _ h => le_of_lt h.2⟩
  let b := wellFounded_lt.min (upperBounds T) hb
  have hl : IsLUB T b :=
    ⟨wellFounded_lt.min_mem _ hb, fun _ h => WellFoundedLT.min_le h⟩
  have he : (⋃ i : C, ⋃ (_ : i < a), e '' Iio i.val) = e '' Iio b := by
    ext x
    constructor
    · intro h
      obtain ⟨i, hi, j, hj, rfl⟩ := mem_iUnion₂.mp h
      exact ⟨j, lt_of_lt_of_le hj (hl.1 (show i.val ∈ T from ⟨i.property, hi⟩)), rfl⟩
    rintro ⟨j, hj, rfl⟩
    obtain ⟨i, hi, hji, -⟩ := hl.exists_between hj
    exact mem_iUnion₂.mpr ⟨⟨i, hi.1⟩, hi.2, j, hji, rfl⟩
  rw [he]
  rcases T.eq_empty_or_nonempty with h | h
  · have he' : Iio b = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr fun i hi => ?_
      obtain ⟨j, hj, -⟩ := hl.exists_between hi
      exact h.subset hj
    rw [he', image_empty]
    exact isClosed_empty
  exact hclosed b (hc.isLUB_mem inter_subset_left h hl)

end Regular

private theorem colorable (hd : DiamondForStationarySystems) (κ : Cardinal.{0}) :
    ∀ (Y : Type) [MetricSpace Y], #Y = κ → (∀ A : Set Y, IsGδ A) →
      Colored (univ : Set Y) := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro Y _ heq hQ
    subst κ
    rcases le_or_gt #Y ℵ₀ with hY | hY
    · obtain ⟨e⟩ := (Cardinal.le_def Y ℕ).mp (hY.trans_eq Cardinal.mk_nat.symm)
      exact ⟨e, fun _ _ _ _ he hn => (hn (e.injective he)).elim⟩
    have hsmall (A : Set Y) (ha : #A < #Y) : Colored A := by
      classical
      have hQA (B : Set A) : IsGδ B := by
        have h := (hQ (Subtype.val '' B)).preimage
          (continuous_subtypeVal (p := (· ∈ A)))
        rwa [preimage_image_eq _ Subtype.val_injective] at h
      obtain ⟨c, hc⟩ := ih _ ha A rfl hQA
      refine ⟨fun y => if h : y ∈ A then c ⟨y, h⟩ else 0, fun x hx y hy h hne => ?_⟩
      simp only [dite_eq_left hx, dite_eq_left hy] at h ⊢
      exact hc ⟨x, hx⟩ trivial ⟨y, hy⟩ trivial h (fun h => hne (congrArg Subtype.val h))
    let J := (#Y).ord.ToType
    have : NoMaxOrder J := CompactHausdorff.noMaxOrder_ord_toType_wf hY.le
    obtain ⟨e⟩ := Cardinal.eq.mp (show #J = #Y by simp [J])
    have hlt (a : J) : #(e '' Iio a) < #Y := by
      refine mk_image_le.trans_lt ?_
      simpa only [J, Cardinal.mk_ord_toType] using Cardinal.mk_Iio_lt a (by simp [J])
    have hcov {C : Set J} (h : IsCofinal C) (x : Y) : ∃ i : C, x ∈ e '' Iio i.val := by
      obtain ⟨b, hb⟩ := exists_gt (e.symm x)
      obtain ⟨a, ha, hba⟩ := h b
      exact ⟨⟨a, ha⟩, _, hb.trans_le hba, e.apply_symm_apply x⟩
    rcases le_or_gt (#Y) (#Y).ord.cof with h | h
    · have hr : (#Y).IsRegular := ⟨hY.le, h⟩
      obtain ⟨C, hc, hdis⟩ := not_isStationary_iff.mp
        (no_stationary hY hr (hd _ hY hr) hQ e)
      have hcl (i : J) (hi : i ∈ C) : IsClosed (e '' Iio i) :=
        of_not_not fun h => disjoint_left.mp hdis h hi
      exact layers _ (hcov hc.isCofinal) (fun i => hsmall _ (hlt i.val)) (club_layers e hc hcl)
    obtain ⟨C, hc, he⟩ := Order.exists_cof_eq J
    have hC : #C < #Y := he.trans_lt (by simpa only [J, Ordinal.cof_toType] using h)
    exact singular hY hC _ (hcov hc) hsmall (fun i => hlt i.val)

/-- Diamond for stationary systems makes every metrizable Q-space σ-closed-discrete. -/
public theorem sigma_closed (hd : DiamondForStationarySystems)
    {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y] (hQ : ∀ A : Set Y, IsGδ A) :
    SigmaClosedDiscreteSpace Y := by
  let _ := metrizableSpaceMetric Y
  exact discrete_of_colored (colorable hd _ Y rfl hQ)

/-- TBE-OP-0716 under diamond for stationary systems. -/
public theorem op0716 (hd : DiamondForStationarySystems) :
    PearlTopologyProceedings1.PearlR01MetricEverySubsetFsigmaDimZero := by
  intro Y _ hm hQ
  have := sigma_closed hd hQ
  have : WeaklySigmaDiscreteSpace Y := SigmaClosedDiscreteSpace.weaklySigmaDiscrete
  have : UltranormalSpace Y := WeaklySigmaDiscreteSpace.ultranormal
  exact DimBasic.coveringDimLe_iff.mpr Characterisations.coveringDimLe_zero_of_ultranormal

end TopologyByExample.OpenProblems.Resolved.MetricQDiamond
