/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessFiniteFamilies
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith

/-!
# Compact sets with controlled cardinalities away from a basepoint

Fix a point of a metric space. Charge a finite set of points outside
the closed ball of radius ε the amount ε times its cardinality. Bounding
every such charge on a compact set is a closed condition in the Vietoris
topology. Adjoining one point costs at most its distance from the basepoint.

The resulting hyperspaces over a totally path disconnected space are
again totally path disconnected if all the sets contain the basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WeightedSets

variable {X : Type*} [MetricSpace X] {p : X} {S : Set X} {t u : ℝ}

/-- The number of members at distance greater than ε from p, multiplied
by ε, is bounded by the positive part of t. -/
def Fits (p : X) (S : Set X) (t : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ A : Set X, A.Finite → A ⊆ S → (∀ z ∈ A, ε < dist z p) →
    A.ncard * ε ≤ max t 0

theorem Fits.mono (h : Fits p S t) (htu : t ≤ u) : Fits p S u :=
  fun ε he A hf hs hd ↦ (h ε he A hf hs hd).trans (max_le_max htu le_rfl)

theorem fits_singleton (p : X) (t : ℝ) : Fits p {p} t := by
  intro ε he A _ hs hd
  have h : A = ∅ := eq_empty_iff_forall_notMem.mpr fun z hz ↦ by
    have h' := hd z hz
    rw [show z = p from hs hz, dist_self] at h'
    exact he.not_gt h'
  rw [h, ncard_empty, Nat.cast_zero, zero_mul]
  exact le_max_right _ _

theorem Fits.eq_singleton (h : Fits p S t) (hp : p ∈ S) (ht : t ≤ 0) : S = {p} := by
  refine Subset.antisymm (fun x hx ↦ ?_) (singleton_subset_iff.mpr hp)
  by_contra hn
  have hd := dist_pos.mpr (show x ≠ p from hn)
  have hb := h _ (half_pos hd) {x} (finite_singleton x) (singleton_subset_iff.mpr hx)
    (by rintro _ rfl; exact half_lt_self hd)
  rw [ncard_singleton, Nat.cast_one, one_mul, max_eq_right ht] at hb
  exact (half_pos hd).not_ge hb

/-- Insertion of a point increases the required bound by at most its distance from p. -/
theorem Fits.insert (h : Fits p S t) (ht : 0 ≤ t) (x : X) :
    Fits p (insert x S) (t + dist x p) := by
  intro ε he A hf hs hd
  rw [max_eq_left (add_nonneg ht dist_nonneg)]
  by_cases hx : x ∈ A
  · have hsub : A \ {x} ⊆ S := fun z hz ↦ (hs hz.1).resolve_left hz.2
    have hb := h ε he _ hf.sdiff hsub (fun z hz ↦ hd z hz.1)
    rw [max_eq_left ht] at hb
    rw [← ncard_sdiff_singleton_add_one hx hf, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
    exact add_le_add hb (hd x hx).le
  have hsub : A ⊆ S := fun z hz ↦ (hs hz).resolve_left fun he ↦ hx (he ▸ hz)
  have hb := h ε he _ hf hsub hd
  rw [max_eq_left ht] at hb
  exact hb.trans (le_add_of_nonneg_right dist_nonneg)

/-- The finite-subset inequalities are closed in height and compact set together. -/
theorem isClosed_fits (p : X) :
    IsClosed {a : ℝ × Compacts X | Fits p (a.2 : Set X) a.1} := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
  change ¬ Fits p (a.2 : Set X) a.1 at ha
  unfold Fits at ha
  push Not at ha
  obtain ⟨ε, he, A, hf, hs, hd, hlt⟩ := ha
  have : Finite A := hf.to_subtype
  obtain ⟨U, hu, hU⟩ := hf.t2_separation
  let V (x : A) := U x.val ∩ {z | ε < dist z p}
  have hv (x : A) : IsOpen (V x) :=
    (hu x.val).2.inter (isOpen_lt continuous_const (continuous_id.dist continuous_const))
  let W := ⋂ x : A, {K : Compacts X | ((K : Set X) ∩ V x).Nonempty}
  have hw : IsOpen W := isOpen_iInter_of_finite fun x ↦
    Compacts.isOpen_inter_nonempty_of_isOpen (hv x)
  have ha : a.2 ∈ W :=
    mem_iInter.mpr fun x ↦ ⟨x.val, hs x.property, (hu x.val).1, hd _ x.property⟩
  have ho : IsOpen {b : ℝ × Compacts X | max b.1 0 < A.ncard * ε} :=
    isOpen_lt (continuous_fst.max continuous_const) continuous_const
  filter_upwards [ho.mem_nhds hlt, (hw.preimage continuous_snd).mem_nhds ha] with b hb h
  intro hfit
  change Fits p (b.2 : Set X) b.1 at hfit
  change b.2 ∈ W at h
  choose g hg using fun x : A ↦ mem_iInter.mp h x
  have hi : Injective g := by
    intro x y hxy
    refine Subtype.ext (by_contra fun hn ↦ ?_)
    exact disjoint_left.mp (hU x.property y.property hn) (hg x).2.1 (hxy.symm ▸ (hg y).2.1)
  have hle := hfit ε he (range g) (finite_range g)
    (range_subset_iff.mpr fun x ↦ (hg x).1) (by rintro _ ⟨x, rfl⟩; exact (hg x).2.2)
  rw [ncard_range_of_injective hi, Nat.card_coe_set_eq] at hle
  exact hle.not_gt hb

/-- Outside each fixed closed ball the cardinality is uniformly bounded. -/
theorem Fits.bounded (h : Fits p S t) {ε : ℝ} (he : 0 < ε) {n : ℕ}
    (hn : max t 0 < n * ε) :
    (S ∩ {x | ε < dist x p}).Finite ∧ (S ∩ {x | ε < dist x p}).ncard ≤ n := by
  let A := S ∩ {x | ε < dist x p}
  have hlt (B : Set X) (hf : B.Finite) (hs : B ⊆ A) : B.ncard < n := by
    have hb := h ε he B hf (hs.trans inter_subset_left) (fun _ hx ↦ (hs hx).2)
    exact Nat.cast_lt.mp (lt_of_mul_lt_mul_right (hb.trans_lt hn) he.le)
  have hf : A.Finite := by
    by_contra hinf
    obtain ⟨B, hs, hb, he⟩ := Set.Infinite.exists_subset_ncard_eq hinf n
    exact (hlt B hb hs).ne he
  exact ⟨hf, (hlt A hf Subset.rfl).le⟩

/-- Over a totally path disconnected space, each bounded continuous
family containing the basepoint is constant on a connected locally
path connected parameter space. -/
theorem constant [TotallyPathDisconnectedSpace X] {T : Type*} [TopologicalSpace T]
    [LocallyPathConnectedSpace T] [PreconnectedSpace T] {F : T → Compacts X}
    (hf : Continuous F) (hp : ∀ a, p ∈ F a) (hb : ∀ a, Fits p (F a : Set X) t)
    (a b : T) : F a = F b := by
  ext x
  by_cases hx : x = p
  · rw [hx]
    exact iff_of_true (hp a) (hp b)
  have hd := dist_pos.mpr hx
  let ε := dist x p / 2
  have he : 0 < ε := half_pos hd
  let V := {z | ε < dist z p}
  have hv : IsOpen V := isOpen_lt continuous_const (continuous_id.dist continuous_const)
  let G (s) := (F s : Set X) ∩ V
  obtain ⟨n, hn⟩ := exists_nat_gt (max t 0 / ε)
  have h (s) := (hb s).bounded he ((div_lt_iff₀ he).mp hn)
  have ho (U : Set X) (hu : IsOpen U) : IsOpen {s | (G s ∩ U).Nonempty} := by
    simp only [G, inter_assoc]
    exact (Compacts.isOpen_inter_nonempty_of_isOpen (hv.inter hu)).preimage hf
  have hc (y) : IsClosed {s | y ∈ G s} := by
    by_cases hy : y ∈ V
    · simpa [G, hy, singleton_subset_iff] using (Compacts.isClosed_supersets {y}).preimage hf
    simp [G, hy]
  have hg : G a = G b := TotallyPathDisconnectedSpace.finite_family_constant
    (fun s ↦ (h s).1) ⟨n, forall_mem_range.mpr fun s ↦ (h s).2⟩ ho hc a b
  have hxv : x ∈ V := half_lt_self hd
  simpa [G, hxv] using Set.ext_iff.mp hg x

end TopologyByExample.WeightedSets
