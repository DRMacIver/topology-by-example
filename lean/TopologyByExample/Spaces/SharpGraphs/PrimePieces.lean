/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.QuadraticGraphs
public import Mathlib.Data.Nat.PrimeFin
import TopologyByExample.Spaces.SharpGraphs.NoCut
import TopologyByExample.Spaces.SharpGraphs.SharpCompactOpen
import all TopologyByExample.Spaces.SharpGraphs.SharpCompactOpen
public import TopologyByExample.Theorems.HomeomorphismPieces.Heights

/-!
# Uniquely homogeneous graphs of prime exponent

For every prime number `p` we consider the uniquely homogeneous graph over the field with `p`
elements without reflected coordinates. Its homeomorphism group has exponent `p`, so the spaces for
different primes are not homeomorphic. They have no cut points. If the rows are infinite, then the
space carries a continuous positive function with infimum zero that is compatible with all
homeomorphisms, and two families of homeomorphisms that preserve this function converge to the
identity while their compositions do not.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.SharpGraphs

open PointAtZero

instance (p : Nat.Primes) : Fact (p : ℕ).Prime := ⟨p.property⟩

/-- The uniquely homogeneous graph over the field with `p` elements without reflected
coordinates. -/
abbrev PrimeGraph (p : Nat.Primes) (L : Type) [TopologicalSpace L] [DiscreteTopology L]
    [Countable L] : Type :=
  QuadraticGraph (Triv (ZMod p)) Unit L Empty

namespace PrimeGraph

variable (p : Nat.Primes) (L : Type) [TopologicalSpace L] [DiscreteTopology L]
    [Countable L] [Nonempty L]

instance connectedSpace : ConnectedSpace (PrimeGraph p L) where
  toNonempty := inferInstance

omit [Countable L] [Nonempty L] in
private theorem hc : Compatible (rowQuadratic (Triv (ZMod p)) Unit L) (· ≠ (none : Option Empty))
    none := compatible_row fun h ↦ h rfl

private theorem ha : Anchored (quadraticSkeleton (Triv (ZMod p)) Unit L Empty) (· ≠ none) :=
  anchored_row _ fun _ h ↦ h

private theorem hr (k : Option Empty) : ¬k ≠ none := not_not.mpr (Subsingleton.elim k none)

omit [Nonempty L] in
private theorem sign_one (x : Sharp (quadraticSkeleton (Triv (ZMod p)) Unit L Empty) (· ≠ none))
    (k : Option Empty) : sign x k = 1 := sign_of_not_refl (hr k)

/-- The homeomorphism group has exponent `p`. -/
theorem exponent (f : PrimeGraph p L ≃ₜ PrimeGraph p L) :
    (f : PrimeGraph p L → PrimeGraph p L)^[p] = id := by
  let S := quadraticSkeleton (Triv (ZMod p)) Unit L Empty
  let f' : Sharp S (· ≠ none) ≃ₜ Sharp S (· ≠ none) := f
  have hF : ((p : ℕ) : Triv (ZMod p)) = 0 := ZMod.natCast_self p
  refine funext fun (x : Sharp S (· ≠ none)) ↦ sharp_ext fun k ↦ ?_
  have h1 (n : ℕ) : vis k (f'^[n] x).val = vis k x.val + (n : Triv (ZMod p)) •
      vis k (f' origin).val := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [iterate_succ_apply', eq_move (hc p L) (ha p L) f', move_apply, vis_act,
        sign_one, one_smul, ← eq_move (hc p L) (ha p L) f', ih, Nat.cast_succ,
        add_smul, one_smul, add_assoc]
  exact (h1 p).trans (by rw [hF, zero_smul, add_zero]; rfl)

/-- A homeomorphism different from the identity has no fixed points and order `p`. -/
theorem not_isPeriodicPt {f : PrimeGraph p L ≃ₜ PrimeGraph p L} {x : PrimeGraph p L}
    (h : f x ≠ x) {n : ℕ} (hn : ¬(p : ℕ) ∣ n) : ¬IsPeriodicPt f n x := by
  intro h1
  have h2 : IsPeriodicPt f p x := congrFun (exponent p L f) x
  have h3 := h1.gcd h2
  rw [Nat.Coprime.symm ((p.property.coprime_iff_not_dvd).2 hn)] at h3
  exact h h3

/-- The exponent is determined by the space. -/
theorem eq_of_homeomorph {p q : Nat.Primes} (e : PrimeGraph p L ≃ₜ PrimeGraph q L) : p = q := by
  by_contra hpq
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (PrimeGraph p L)
  obtain ⟨f, hf, -⟩ := (QuadraticGraph.uniquelyHomogeneous (Triv (ZMod p)) Unit L Empty).out x y
  refine not_isPeriodicPt p L (f := f) (x := x) (hf ▸ hxy.symm) (n := q) (fun h ↦ hpq
    (Subtype.ext ((Nat.prime_dvd_prime_iff_eq p.property q.property).1 h))) ?_
  have h3 := congrFun (exponent q L ((e.symm.trans f).trans e)) (e x)
  have h4 (n : ℕ) : (((e.symm.trans f).trans e : PrimeGraph q L ≃ₜ PrimeGraph q L) :
      PrimeGraph q L → PrimeGraph q L)^[n] (e x) = e (f^[n] x) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [iterate_succ_apply', iterate_succ_apply', ih]
      simp only [Homeomorph.trans_apply, e.symm_apply_apply]
  rw [h4] at h3
  exact e.injective h3

omit [Nonempty L] in
/-- There are no cut points: if two closed sets cover the space and have at most one point in
common, then one of them has at most that point. -/
theorem noCut (P Q : Set (PrimeGraph p L)) (a : PrimeGraph p L) (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : P ∪ Q = univ) (h : P ∩ Q ⊆ {a}) : P ⊆ {a} ∨ Q ⊆ {a} :=
  SharpGraphs.noCut (S := quadraticSkeleton (Triv (ZMod p)) Unit L Empty) (hc p L) hP hQ hPQ h

/-! ### Infinite rows -/

/-- The first row of the first family. -/
noncomputable def row (x : PrimeGraph p ℕ) : Grid (Triv (ZMod p)) ℕ :=
  (vis none (x : Sharp (quadraticSkeleton (Triv (ZMod p)) Unit ℕ Empty) (· ≠ none)).val).2.2.1 0

/-- The first row depends continuously on the point. -/
theorem continuous_row : Continuous (row p) := by
  have h1 : Continuous fun x : Sharp (quadraticSkeleton (Triv (ZMod p)) Unit ℕ Empty) (· ≠ none) ↦
      vis none x.val := (continuous_vis none).comp continuous_subtypeVal
  exact (continuous_apply (A := fun _ : ℕ ↦ Grid (Triv (ZMod p)) ℕ) 0).comp
    (continuous_fst.comp (continuous_snd.comp (continuous_snd.comp h1)))

private theorem row_homeo (f : PrimeGraph p ℕ ≃ₜ PrimeGraph p ℕ) (x : PrimeGraph p ℕ) :
    row p (f x) = row p x +
      row p (f (origin : Sharp (quadraticSkeleton (Triv (ZMod p)) Unit ℕ Empty) (· ≠ none))) := by
  let S := quadraticSkeleton (Triv (ZMod p)) Unit ℕ Empty
  let f' : Sharp S (· ≠ none) ≃ₜ Sharp S (· ≠ none) := f
  have h1 (x : Sharp S (· ≠ none)) :
      vis none (f' x).val = vis none x.val + vis none (f' origin).val := by
    conv_lhs => rw [eq_move (hc p ℕ) (ha p ℕ) f', move_apply, vis_act, sign_one, one_smul]
  exact congrArg (fun v : Visible (Triv (ZMod p)) (Pairs (Triv (ZMod p)) Unit ℕ) ↦ v.2.2.1 0) (h1 x)

/-- A continuous positive function with infimum zero that is compatible with all
homeomorphisms. It is the sum of the closeness of the first row of a point to the first rows of the
members of a dense sequence, with weights `1, 1/2, 1/4, …`. -/
noncomputable def height : Height (PrimeGraph p ℕ) :=
  seriesHeight (continuous_row p) (denseRange_denseSeq (PrimeGraph p ℕ))

/-- The height is given by a series. -/
theorem height_apply (x : PrimeGraph p ℕ) : (height p).toFun x =
    ∑' n, (1 / 2 : ℝ) ^ n *
      max 0 (1 - dist (row p x) (row p (denseSeq (PrimeGraph p ℕ) n))) := rfl

private theorem height_spec : (∀ ε > 0, ∃ x, (height p).toFun x < ε) ∧
    (∀ f : PrimeGraph p ℕ ≃ₜ PrimeGraph p ℕ, ∀ ε > 0, ∃ δ > 0, ∀ x, (height p).toFun x < δ →
      (height p).toFun (f x) < ε) ∧
    ∀ x y, row p x = row p y → (height p).toFun x = (height p).toFun y := by
  let S := quadraticSkeleton (Triv (ZMod p)) Unit ℕ Empty
  refine seriesHeight_spec (continuous_row p) (denseRange_denseSeq _) ⟨fun m ↦
    (seedPoint S _ ⟨(0, m), 0⟩ : Sharp S (· ≠ none)), fun (y : Sharp S (· ≠ none)) ↦ ?_⟩
      fun f x y ↦ by rw [row_homeo p f x, row_homeo p f y, dist_add_right]
  have h2 : {m : ℕ | row p y m ≠ 0}.Finite :=
    ((mem_finPairs.mp (y.val.1 none).2.property).1.image Prod.snd).subset fun m hm ↦
      ⟨(0, m), hm, rfl⟩
  have h3 := h2.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at h3
  filter_upwards [h3] with m hm
  have hm' : row p y m = 0 := not_not.1 hm
  have h4 : row p (seedPoint S (· ≠ none) ⟨(0, m), 0⟩) m = Base.upTo 1 := by
    change ((seedPoint S (· ≠ none) ⟨(0, m), 0⟩).val.1 none).2.val.2.1 0 m = _
    rw [seedPoint_snd_fst]
    exact Rows.unit_self (0, m) _
  refine le_trans ?_ (BoundedContinuousFunction.dist_coe_le_dist m)
  rw [h4, hm', dist_zero_right, norm_unit_one]

/-- The height depends only on the first row. -/
theorem height_eq {x y : PrimeGraph p ℕ} (h : row p x = row p y) :
    (height p).toFun x = (height p).toFun y := (height_spec p).2.2 x y h

/-- The infimum of the height is zero. -/
theorem exists_height_lt (ε : ℝ) (hε : ε > 0) : ∃ x, (height p).toFun x < ε :=
  (height_spec p).1 ε hε

/-- Homeomorphisms map points of small height to points of small height. -/
theorem height_homeo (f : PrimeGraph p ℕ ≃ₜ PrimeGraph p ℕ) (ε : ℝ) (hε : ε > 0) :
    ∃ δ > 0, ∀ x, (height p).toFun x < δ → (height p).toFun (f x) < ε :=
  (height_spec p).2.1 f ε hε

/-- Two families of homeomorphisms that preserve the height converge to the identity in the
compact-open topology, but their compositions do not converge to the identity at some point. -/
theorem exists_discontinuous : ∃ (ι : Type) (l : Filter ι)
    (s t : ι → PrimeGraph p ℕ ≃ₜ PrimeGraph p ℕ) (o : PrimeGraph p ℕ),
    (∀ᶠ i in l, ∀ x, (height p).toFun (s i x) = (height p).toFun x) ∧
    (∀ᶠ i in l, ∀ x, (height p).toFun (t i x) = (height p).toFun x) ∧
    Tendsto (fun i ↦ (s i).toContinuousMap) l (𝓝 (ContinuousMap.id (PrimeGraph p ℕ))) ∧
    Tendsto (fun i ↦ (t i).toContinuousMap) l (𝓝 (ContinuousMap.id (PrimeGraph p ℕ))) ∧
    ¬Tendsto (fun i ↦ s i (t i o)) l (𝓝 o) := by
  let S := quadraticSkeleton (Triv (ZMod p)) Unit ℕ Empty
  let X := Sharp S (· ≠ none)
  let q := rowQuadratic (Triv (ZMod p)) Unit ℕ
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let l : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop
  let u (j : Fin 3) (i : ℕ × ℕ) : X := seedPoint S _ ⟨i, j⟩
  have hl : Tendsto (fun i : ℕ × ℕ ↦ i.1) l atTop := tendsto_fst.mono_left curry_le_prod
  have hsnd : Continuous fun a : finPairs (Triv (ZMod p)) Unit ℕ ↦ a.val.2 :=
    continuous_snd.comp continuous_subtypeVal
  have hne : l.NeBot := ⟨fun h ↦ by
    have h1 : ∀ᶠ _ in l, False := by
      rw [h]
      exact eventually_bot
    rw [eventually_curry_iff] at h1
    exact h1.exists.elim fun _ h2 ↦ h2.exists.elim fun _ h3 ↦ h3⟩
  have hu (j : Fin 3) : Tendsto (u j) l (𝓝 origin) := tendsto_seedPoint_row S hl j
  have hh (j : Fin 3) : ∀ᶠ i in l, ∀ x, (height p).toFun (move (hc p ℕ) (u j i) x) =
      (height p).toFun x := by
    filter_upwards [hl.eventually (eventually_gt_atTop 0)] with i hi x
    refine height_eq p ((row_homeo p _ x).trans ?_)
    have h1 : row p (move (hc p ℕ) (u j i) origin) = 0 := by
      rw [move_apply, act_origin]
      change ((seedPoint S (· ≠ none) ⟨i, j⟩).val.1 none).2.val.2.1 0 = 0
      rw [seedPoint_snd_fst]
      ext1 m
      exact Rows.unit_of_ne (p := i) (q := (0, m)) (fun h ↦ hi.ne (congrArg Prod.fst h)) _
    exact (congrArg (row p x + ·) h1).trans (add_zero _)
  refine ⟨ℕ × ℕ, l, fun i ↦ move (hc p ℕ) (u 0 i), fun i ↦ move (hc p ℕ) (u 1 i), (origin : X),
    hh 0, hh 1, ?_, ?_, fun h2 ↦ ?_⟩
  · refine (continuous_induced_dom.tendsto (Homeomorph.refl X)).comp
      (tendsto_move (hc p ℕ) (fun _ ↦ seedPoint_mem _) (hu 0) fun C hC ε hε ↦ ?_)
    rw [eventually_curry_iff]
    refine .of_forall fun n ↦ ?_
    filter_upwards [row_small (continuous_snd.comp hsnd)
      (fun a ↦ (mem_finPairs.mp a.property).2) hC hε n] with m hm c hcC
    rw [seedPoint_snd_fst, norm_polar_seed_zero]
    exact hm c hcC
  · refine (continuous_induced_dom.tendsto (Homeomorph.refl X)).comp
      (tendsto_move (hc p ℕ) (fun _ ↦ seedPoint_mem _) (hu 1) fun C hC ε hε ↦ ?_)
    rw [eventually_curry_iff]
    refine .of_forall fun n ↦ ?_
    filter_upwards [row_small (continuous_fst.comp hsnd)
      (fun a ↦ (mem_finPairs.mp a.property).1) hC hε n] with m hm c hcC
    rw [seedPoint_snd_fst, norm_polar_seed_one]
    exact hm c hcC
  · have z {r : ℕ × ℕ → X} (hr : Tendsto r l (𝓝 origin)) :
        Tendsto (fun i ↦ (r i).val.2) l (𝓝 0) := by
      have := ((continuous_snd.comp continuous_subtypeVal).tendsto _).comp hr
      rw [show (Prod.snd ∘ Subtype.val) (origin : X) = 0 by
        rw [Function.comp_apply, origin_val]; rfl] at this
      exact this
    have h4 : Tendsto (fun i ↦ (u 1 i).val.2 + q.polar ((u 0 i).val.1 none).2
        ((u 1 i).val.1 none).2 + (u 0 i).val.2) l (𝓝 0) := by
      refine (z h2).congr fun i ↦ ?_
      change (act (u 0 i) (act (u 1 i) origin)).val.2 = _
      rw [act_origin, act_snd (hc p ℕ), sign_one, one_smul]
    have h5 := (h4.sub (z (hu 1))).sub (z (hu 0))
    rw [sub_zero, sub_zero] at h5
    have h6 : Tendsto (fun i ↦ q.polar ((u 0 i).val.1 none).2 ((u 1 i).val.1 none).2) l (𝓝 0) :=
      h5.congr fun i ↦ by abel
    have h7 := h6.norm
    rw [norm_zero] at h7
    have hst (i : ℕ × ℕ) : 1 ≤ ‖q.polar ((u 0 i).val.1 none).2 ((u 1 i).val.1 none).2‖ := by
      simp only [u]
      rw [seedPoint_snd_fst, seedPoint_snd_fst, norm_polar_seed_zero]
      change 1 ≤ ‖Rows.unit i (Base.upTo 1) i.1 i.2‖
      rw [Rows.unit_self, norm_unit_one]
    exact absurd (ge_of_tendsto h7 (Eventually.of_forall hst)) (by norm_num)

end PrimeGraph

end TopologyByExample.SharpGraphs
