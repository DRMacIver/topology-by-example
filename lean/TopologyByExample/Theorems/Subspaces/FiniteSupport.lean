/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.SparseTwin059

/-!
# Normal subspaces of finite-support products

In a product of pointed metric spaces, the sets of points with fewer
than `k` active coordinates are closed. On a layer with exactly `k` active
coordinates, supports are locally constant. We shrink a countable cover
one layer at a time, using normality to carry the shrinking to the next
layer. This applies in particular to arbitrary normal subspaces of strong
Eberlein compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {Y Γ : Type*} {X : Γ → Type*} [TopologicalSpace Y] [∀ i, MetricSpace (X i)]
  {e : Y → ∀ i, X i} {b : ∀ i, X i}

namespace FiniteSupport

private def active (e : Y → ∀ i, X i) (b : ∀ i, X i) (y : Y) : Set Γ :=
  {i | e y i ≠ b i}

private theorem open_active (he : Continuous e) (i : Γ) :
    IsOpen {y | i ∈ active e b y} :=
  isOpen_ne_fun ((continuous_apply i).comp he) continuous_const

private theorem closed_level (he : Continuous e) (hf : ∀ y, (active e b y).Finite) (k : ℕ) :
    IsClosed {y | (active e b y).ncard ≤ k} := by
  apply isClosed_of_closure_subset
  intro y hy
  obtain ⟨z, hz, h⟩ := mem_closure_iff.mp hy _
    ((hf y).isOpen_biInter (fun i _ ↦ open_active (b := b) he i))
    (mem_iInter₂.mpr fun i hi ↦ hi)
  exact (ncard_le_ncard (s := active e b y) (t := active e b z)
    (fun i hi ↦ mem_iInter₂.mp hz i hi) (hf z)).trans h

-- On a closed part of a single layer, shrinking balls in the active
-- coordinates detects any point outside a decreasing sequence of closed sets.
private theorem on_layer (he : IsInducing e) (hf : ∀ y, (active e b y).Finite)
    {F : ℕ → Set Y} (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (hF : ⋂ n, F n = ∅)
    {S : Set Y} {k : ℕ} (hs : ∀ y ∈ S, (active e b y).ncard = k) :
    ∃ W : ℕ → Set Y, (∀ n, IsOpen (W n)) ∧ (∀ n, S ∩ F n ⊆ W n) ∧
      ∀ y ∈ S, ∃ n, y ∉ W n := by
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  let V (n : ℕ) (y : Y) := ⋂ i ∈ active e b y,
    {z | i ∈ active e b z} ∩ {z | e z i ∈ Metric.ball (e y i) (r n)}
  let W (n : ℕ) := ⋃ y ∈ S ∩ F n, V n y
  refine ⟨W, fun n ↦ isOpen_biUnion fun y _ ↦ (hf y).isOpen_biInter fun i _ ↦
    (open_active he.continuous i).inter
      (Metric.isOpen_ball.preimage ((continuous_apply i).comp he.continuous)), ?_, ?_⟩
  · intro n y hy
    exact mem_iUnion₂.mpr ⟨y, hy, mem_iInter₂.mpr fun i hi ↦
      ⟨hi, Metric.mem_ball_self (by unfold r; positivity)⟩⟩
  intro x hx
  by_contra! h
  choose y hy hv using fun n ↦ mem_iUnion₂.mp (h n)
  have eq (n) : active e b (y n) = active e b x :=
    eq_of_subset_of_ncard_le (fun i hi ↦ (mem_iInter₂.mp (hv n) i hi).1)
      (by rw [hs _ (hy n).1, hs _ hx]) (hf x)
  have ht : Tendsto y atTop (𝓝 x) := by
    refine he.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun i ↦ ?_)
    refine tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun _ ↦ dist_nonneg)
      (fun n ↦ ?_) tendsto_one_div_add_atTop_nhds_zero_nat)
    change dist (e (y n) i) (e x i) ≤ r n
    by_cases hi : i ∈ active e b (y n)
    · rw [dist_comm]
      exact (Metric.mem_ball.mp (mem_iInter₂.mp (hv n) i hi).2).le
    · have hi' : i ∉ active e b x := eq n ▸ hi
      rw [not_ne_iff.mp hi, not_ne_iff.mp hi', dist_self]
      unfold r
      positivity
  refine notMem_empty x (hF.subset (mem_iInter.mpr fun n ↦ ?_))
  exact (hc n).mem_of_tendsto ht ((eventually_ge_atTop n).mono fun m hm ↦ ha hm (hy m).2)

end FiniteSupport

open FiniteSupport

/-- A normal subspace of the finite-support product of any family of
pointed metric spaces is countably paracompact. -/
theorem countablyParacompact_of_finite_support [NormalSpace Y]
    (he : IsInducing e) (b : ∀ i, X i) (hf : ∀ y, {i | e y i ≠ b i}.Finite) :
    CountablyParacompactSpace Y := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc ha hF
  have step (k : ℕ) : ∃ G : ℕ → Set Y, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧
      ∀ x ∈ ⋂ n, closure (G n), k ≤ (active e b x).ncard := by
    induction k with
    | zero =>
      exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _, fun _ _ ↦ Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨G, ho, hsub, hmin⟩ := ih
      let S := (⋂ n, closure (G n)) ∩ {x | (active e b x).ncard ≤ k}
      have hsc : IsClosed S := (isClosed_iInter fun _ ↦ isClosed_closure).inter
        (closed_level (b := b) he.continuous hf k)
      obtain ⟨W, hw, hsw, hex⟩ := on_layer he (b := b) hf hc ha hF (S := S)
        (k := k) fun x hx ↦ le_antisymm hx.2 (hmin x hx.1)
      choose V hv hV ht using fun n ↦ normal_exists_closure_subset (hc n)
        (hsc.isOpen_compl.union (hw n)) (show F n ⊆ Sᶜ ∪ W n from
          fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦ hsw n ⟨not_not.mp h, hx⟩)
      refine ⟨fun n ↦ G n ∩ V n, fun n ↦ (ho n).inter (hv n), fun n ↦
        subset_inter (hsub n) (hV n), fun x hx ↦ Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ ?_)⟩
      have hs : x ∈ S :=
        ⟨mem_iInter.mpr fun n ↦ closure_mono inter_subset_left (mem_iInter.mp hx n), h⟩
      obtain ⟨n, hn⟩ := hex x hs
      exact hn ((ht n (closure_mono inter_subset_right (mem_iInter.mp hx n))).resolve_left
        (fun h ↦ h hs))
  choose G ho hsub hmin using step
  let V (n : ℕ) := ⋂ k ∈ Iic n, ⋂ m ∈ Iic n, G k m
  refine ⟨V, fun n ↦ (finite_Iic n).isOpen_biInter fun k _ ↦
    (finite_Iic n).isOpen_biInter fun m _ ↦ ho k m, fun n ↦
      subset_iInter₂ fun k _ ↦ subset_iInter₂ fun m hm ↦ (ha hm).trans (hsub k m),
    eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  apply Nat.not_succ_le_self (active e b x).ncard
  apply hmin _ x
  refine mem_iInter.mpr fun m ↦ ?_
  let k := (active e b x).ncard + 1
  have hv : V (max k m) ⊆ G k m :=
    (iInter₂_subset k (le_max_left k m)).trans (iInter₂_subset m (le_max_right k m))
  exact closure_mono hv (mem_iInter.mp hx _)

end TopologyByExample.Subspaces
