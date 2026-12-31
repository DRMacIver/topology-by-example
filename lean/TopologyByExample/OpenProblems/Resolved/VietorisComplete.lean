/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.LeafBundle023
import all TopologyByExample.Theorems.PointGames

/-!
# Complete metrizability from a Vietoris selection

We prove the theorem of van Mill, Pelant and Pol by exhibiting a winning strategy
in the strong Choquet game. During a play we construct an increasing sequence of
finite sets. Each new point is the selector's value on the enlarged finite set.
The finite sets converge to the closure of their union, so the points converge too.
This identifies TBE-OP-3990 with TBE-OP-2533.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.VietorisComplete

variable {X : Type} [TopologicalSpace X]

/-- A monotone sequence of closed sets tends to the closure of its union. -/
private theorem exhaustion (F : ℕ → VietorisHyperspace X)
    (hm : Monotone fun n ↦ (F n).val) :
    ∃ K, Tendsto F atTop (𝓝 K) := by
  have hne : (⋃ n, (F n).val).Nonempty :=
    (F 0).property.2.mono (subset_iUnion _ 0)
  refine ⟨⟨_, isClosed_closure, hne.closure⟩, tendsto_nhds_generateFrom_iff.mpr ?_⟩
  rintro _ (⟨U, _, rfl⟩ | ⟨U, ho, rfl⟩) h
  · exact mem_of_superset univ_mem fun n _ ↦
      (subset_iUnion (fun n ↦ (F n).val) n).trans (subset_closure.trans h)
  · obtain ⟨x, hx, hU⟩ := h
    obtain ⟨y, hy, hmem⟩ := mem_closure_iff.mp hx U ho hU
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hmem
    exact mem_of_superset (Ici_mem_atTop m) fun _ hmn ↦ ⟨y, hm hmn hm', hy⟩

variable [T1Space X] {s : VietorisHyperspace X → X} {S : Set X → X}

private theorem insert_continuous (hs : Continuous s) (he : ∀ F, S F.val = s F)
    {A : Set X} (ha : A.Finite) : Continuous fun z ↦ S (insert z A) := by
  let f : X → VietorisHyperspace X := fun z ↦
    ⟨insert z A, (ha.insert z).isClosed, insert_nonempty z A⟩
  suffices h : Continuous f by
    exact (hs.comp h).congr fun z ↦ (he (f z)).symm
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ (⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩)
  · change IsOpen {z | insert z A ⊆ U}
    by_cases h : A ⊆ U
    · simpa [insert_subset_iff, h] using hu
    · simp [insert_subset_iff, h]
  · by_cases h : (A ∩ U).Nonempty
    · obtain ⟨a, ha, hau⟩ := h
      have he : f ⁻¹' {F | (F.val ∩ U).Nonempty} = univ :=
        eq_univ_of_forall fun z ↦ ⟨a, mem_insert_of_mem _ ha, hau⟩
      rw [he]
      exact isOpen_univ
    · have he : f ⁻¹' {F | (F.val ∩ U).Nonempty} = U := by
        ext z
        exact ⟨fun ⟨a, ha, hau⟩ ↦ (ha.resolve_right (fun ha' ↦ h ⟨a, ha', hau⟩)) ▸ hau,
          fun hz ↦ ⟨z, mem_insert z A, hz⟩⟩
      rw [he]
      exact hu

/-- If an opposing point in the current neighbourhood leaves the marked point as
winner, add that opponent. Otherwise add the marked point itself. -/
private theorem extend (hs : Continuous s) (he : ∀ F, S F.val = s F)
    (hsel : ∀ F, s F ∈ F.val) {A U : Set X} {x : X} (ha : A.Finite) (hu : U ∈ 𝓝 x)
    (hw : ∀ z ∈ U, S (insert z A) = z) :
    ∃ d ∈ U, ∀ᶠ z in 𝓝 x, S (insert z (insert d A)) = z := by
  have hxu := mem_of_mem_nhds hu
  have hm (d z : X) : S (insert z (insert d A)) ∈ insert z (insert d A) := by
    let F : VietorisHyperspace X :=
      ⟨_, ((ha.insert d).insert z).isClosed, insert_nonempty z _⟩
    change S F.val ∈ F.val
    rw [he]
    exact hsel F
  by_cases hx : x ∈ A
  · refine ⟨x, hxu, ?_⟩
    rw [insert_eq_of_mem hx]
    exact Filter.mem_of_superset hu fun z hz ↦ hw z hz
  by_cases hd : ∃ d ∈ U, x ≠ d ∧ S (insert x (insert d A)) = x
  · obtain ⟨d, hdu, hxd, hd⟩ := hd
    have h : ∀ᶠ z in 𝓝 x, S (insert z (insert d A)) ∉ insert d A :=
      (insert_continuous hs he (ha.insert d)).continuousAt.eventually
        ((ha.insert d).isClosed.isOpen_compl.eventually_mem
          (show S (insert x (insert d A)) ∉ insert d A by simpa [hd, hxd] using hx))
    exact ⟨d, hdu, h.mono fun z hz ↦ (hm d z).resolve_right hz⟩
  have h : ∀ᶠ z in 𝓝 x, S (insert z (insert x A)) ∉ A :=
    (insert_continuous hs he (ha.insert x)).continuousAt.eventually
      (ha.isClosed.isOpen_compl.eventually_mem
        (show S (insert x (insert x A)) ∉ A by simpa [hw x hxu] using hx))
  refine ⟨x, hxu, ?_⟩
  filter_upwards [hu, h] with z hzu hz
  rcases hm x z with heq | heq | hmem
  · exact heq
  · by_cases hzx : x = z
    · exact heq.trans hzx
    exact (hd ⟨z, hzu, hzx, by rw [insert_comm]; exact heq⟩).elim
  · exact (hz hmem).elim

variable [RegularSpace X]

/-- If every point in the current neighbourhood wins against the history, we can add
a point to the history and retain that property on a smaller closed neighbourhood. -/
private theorem reply (hs : Continuous s) (he : ∀ F, S F.val = s F)
    (hsel : ∀ F, s F ∈ F.val) (A : Set X) (p : X × Set X) :
    ∃ d : X, ∃ V : Set X, p.2 ∈ 𝓝 p.1 →
      d ∈ p.2 ∧ V ∈ 𝓝 p.1 ∧ V ⊆ p.2 ∧ IsClosed V ∧
      (A.Finite → (∀ z ∈ p.2, S (insert z A) = z) →
        ∀ z ∈ V, S (insert z (insert d A)) = z) := by
  by_cases hp : p.2 ∈ 𝓝 p.1
  · by_cases ha : A.Finite ∧ ∀ z ∈ p.2, S (insert z A) = z
    · obtain ⟨d, hd, h⟩ := extend hs he hsel ha.1 hp ha.2
      obtain ⟨V, hv, hvc, hvu⟩ := exists_mem_nhds_isClosed_subset (inter_mem hp h)
      exact ⟨d, V, fun _ ↦ ⟨hd, hv, hvu.trans inter_subset_left, hvc,
        fun _ _ _ hz ↦ (hvu hz).2⟩⟩
    · obtain ⟨C, hc, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset hp
      exact ⟨p.1, C, fun _ ↦ ⟨mem_of_mem_nhds hp, hc, hsub, hcl, fun h k ↦ (ha ⟨h, k⟩).elim⟩⟩
  · exact ⟨p.1, ∅, fun h ↦ (hp h).elim⟩

private def history (d : Set X → X × Set X → X) :
    (n : ℕ) → (Fin n → X × Set X) → Set X
  | 0, _ => ∅
  | n + 1, t =>
    let A := history d n (fun i ↦ t i.castSucc)
    insert (d A (t (Fin.last n))) A

private theorem strategy (hs : Continuous s) (he : ∀ F, S F.val = s F)
    (hsel : ∀ F, s F ∈ F.val) : StronglyChoquetSpace X := by
  constructor
  choose d V h using reply hs he hsel
  refine ⟨fun n t p ↦ V (history d n t) p,
    fun _ _ _ hp ↦ ⟨(h _ _ hp).2.1, (h _ _ hp).2.2.1⟩, ?_⟩
  intro p hp hr
  let A (n : ℕ) := history d n (past p n)
  let x (n : ℕ) := d (A n) (p n)
  have eq (n : ℕ) : A (n + 1) = insert (x n) (A n) := by
    simp [A, history, x, past]
    rfl
  have legal (n : ℕ) := h (A n) (p n) (hp n)
  have win (n : ℕ) : (A n).Finite ∧ ∀ z ∈ (p n).2, S (insert z (A n)) = z := by
    induction n with
    | zero =>
      refine ⟨finite_empty, fun z _ ↦ ?_⟩
      let F : VietorisHyperspace X := ⟨{z}, isClosed_singleton, singleton_nonempty _⟩
      rw [show A 0 = ∅ from rfl, insert_empty_eq]
      change S F.val = z
      rw [he]
      exact hsel F
    | succ n ih =>
      rw [eq]
      exact ⟨ih.1.insert _, fun z hz ↦ (legal n).2.2.2.2 ih.1 ih.2 z (hr n hz)⟩
  have hmem (n : ℕ) : x n ∈ A (n + 1) := eq n ▸ mem_insert _ _
  let F (n : ℕ) : VietorisHyperspace X :=
    ⟨A (n + 1), (win _).1.isClosed, ⟨_, hmem n⟩⟩
  have hm : Monotone A := monotone_nat_of_le_succ fun n ↦ by rw [eq]; exact subset_insert _ _
  obtain ⟨K, hk⟩ := exhaustion F (fun _ _ h ↦ hm (Nat.succ_le_succ h))
  have ht : Tendsto x atTop (𝓝 (s K)) := by
    have heq : x = s ∘ F := by
      funext n
      rw [Function.comp_apply, ← he]
      change x n = S (A (n + 1))
      rw [eq]
      exact ((win n).2 _ (legal n).1).symm
    rw [heq]
    exact (hs.tendsto K).comp hk
  have hn : Antitone fun n ↦ (p n).2 :=
    antitone_nat_of_succ_le fun n ↦ (hr n).trans (legal n).2.2.1
  refine ⟨s K, fun n ↦ (legal n).2.2.1 ((legal n).2.2.2.1.mem_of_tendsto ht ?_)⟩
  exact (eventually_ge_atTop (n + 1)).mono fun m hm ↦ hr n (hn hm (legal m).1)

/-- The theorem of van Mill, Pelant and Pol. -/
private theorem complete {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y]
    (s : VietorisHyperspace Y → Y) (hs : Continuous s) (hsel : ∀ F, s F ∈ F.val) :
    IsCompletelyMetrizableSpace Y := by
  classical
  rcases isEmpty_or_nonempty Y with h | h
  · infer_instance
  obtain ⟨y⟩ := h
  let S (A : Set Y) := if ha : IsClosed A ∧ A.Nonempty then s ⟨A, ha⟩ else y
  have he (F : VietorisHyperspace Y) : S F.val = s F := by
    unfold S
    rw [dite_eq_left F.property]
    rfl
  have : StronglyChoquetSpace Y := strategy hs he hsel
  exact StronglyChoquetSpace.completeMetric

/-- TBE-OP-3990 and TBE-OP-2533 are equivalent. -/
public theorem op3990_iff_op2533 :
    ContinuaAndDimension.ZeroDimCompleteMetricNonStrongZeroDimVietorisSelection ↔
      RecentProgress2.GutevNoguraZeroDimMetrizableVietorisSelectorNonStrongZeroDim := by
  constructor
  · rintro ⟨Y, t, hc, hi, hd, s, hs, hsel⟩
    exact ⟨Y, t, s, inferInstance, hi, hs, hsel, hd⟩
  · rintro ⟨Y, t, s, hm, hi, hs, hsel, hd⟩
    exact ⟨Y, t, complete s hs hsel, hi, hd, s, hs, hsel⟩

end TopologyByExample.OpenProblems.Resolved.VietorisComplete
