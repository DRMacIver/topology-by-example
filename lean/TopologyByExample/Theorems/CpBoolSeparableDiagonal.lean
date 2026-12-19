/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness
import Mathlib.Topology.Piecewise

/-!
# Convergent diagonals in sequential pointwise function spaces

A decreasing sequence of clopens with nonopen intersection lets us change
each row of a converging array so that its limit leaves the function space.
Sequentiality then forces convergence across rows. Each point is affected
in only finitely many rows, so the original array has a converging diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]

private theorem modify_row [Nontrivial Y]
    {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n)) (hm : Antitone U)
    {p : X} (hp : p ∈ ⋂ n, U n) (hn : p ∉ interior (⋂ n, U n))
    (n : ℕ) {u : ℕ → PointwiseFunctionSpace X Y} {g : PointwiseFunctionSpace X Y}
    (hg : Tendsto u atTop (𝓝 g)) :
    ∃ (v : ℕ → PointwiseFunctionSpace X Y) (z : X → Y),
      Tendsto (toFun ∘ v) atTop (𝓝 z) ∧ z ∉ range toFun ∧
      ∀ x ∉ U n \ (⋂ i, U i), z x = g.toFun x ∧ ∀ m, (v m).toFun x = (u m).toFun x := by
  classical
  obtain ⟨b, hb⟩ := exists_ne (g.toFun p)
  let D (m : ℕ) := U n \ U m
  let E := U n \ (⋂ i, U i)
  let z (x : X) := if x ∈ E then b else g.toFun x
  let w (m : ℕ) (x : X) := if x ∈ D m then b else (u m).toFun x
  have hw (m : ℕ) : Continuous (w m) := by
    have hd : IsClopen (D m) := (hu n).inter (hu m).compl
    exact continuous_if (fun x hx ↦ by simp [hd.frontier_eq] at hx)
      continuousOn_const (u m).toContinuousMap.continuous.continuousOn
  let v (m : ℕ) : PointwiseFunctionSpace X Y := ⟨⟨w m, hw m⟩⟩
  have hoff (x : X) (hx : x ∉ E) :
      z x = g.toFun x ∧ ∀ m, (v m).toFun x = (u m).toFun x :=
    ⟨ite_eq_right hx, fun m ↦ ite_eq_right fun h ↦
      hx ⟨h.1, fun hi ↦ h.2 (mem_iInter.mp hi m)⟩⟩
  refine ⟨v, z, tendsto_pi_nhds.mpr ?_, ?_, hoff⟩
  · intro x
    by_cases hx : x ∈ E
    · have hx' : ¬∀ i, x ∈ U i := fun h ↦ hx.2 (mem_iInter.mpr h)
      obtain ⟨i, hi⟩ := not_forall.mp hx'
      rw [show z x = b from ite_eq_left hx]
      exact tendsto_const_nhds.congr' ((eventually_ge_atTop i).mono fun m h ↦
        (show (v m).toFun x = b from ite_eq_left ⟨hx.1, fun h' ↦ hi (hm h h')⟩).symm)
    · rw [(hoff x hx).1]
      exact (((continuous_eval x).tendsto g).comp hg).congr fun m ↦ ((hoff x hx).2 m).symm
  · rintro ⟨f, hf⟩
    have hcont : Continuous z := hf ▸ f.toContinuousMap.continuous
    have hpz : z p = g.toFun p := (hoff p (fun h ↦ h.2 hp)).1
    have ho : IsOpen (U n ∩ z ⁻¹' {b}ᶜ) :=
      (hu n).isOpen.inter (isOpen_compl_singleton.preimage hcont)
    apply hn
    refine mem_interior_iff_mem_nhds.mpr (mem_of_superset
      (ho.mem_nhds ⟨mem_iInter.mp hp n, fun h ↦ hb (hpz.symm.trans h).symm⟩) ?_)
    rintro x ⟨hx, hxb⟩
    exact by_contra fun h ↦ hxb (show z x = b from ite_eq_left ⟨hx, h⟩)

/-- A convergent array of pointwise functions admits a convergent diagonal
with row indices tending to infinity. The limit of the diagonal is unspecified. -/
theorem exists_convergent_diagonal [Nontrivial Y] [SequentialSpace (PointwiseFunctionSpace X Y)]
    {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n)) (hm : Antitone U)
    (hn : ¬IsOpen (⋂ n, U n))
    {u : ℕ → ℕ → PointwiseFunctionSpace X Y} {g : ℕ → PointwiseFunctionSpace X Y}
    {f : PointwiseFunctionSpace X Y} (hg : ∀ n, Tendsto (u n) atTop (𝓝 (g n)))
    (hf : Tendsto g atTop (𝓝 f)) :
    ∃ (a b : ℕ → ℕ) (h : PointwiseFunctionSpace X Y),
      Tendsto a atTop atTop ∧ Tendsto (fun k ↦ u (a k) (b k)) atTop (𝓝 h) := by
  have hnot : ¬ (⋂ n, U n) ⊆ interior (⋂ n, U n) :=
    fun h ↦ hn (interior_eq_iff_isOpen.mp (interior_subset.antisymm h))
  obtain ⟨p, hp, hi⟩ := not_subset.mp hnot
  choose v z hv hz hoff using fun n ↦ modify_row hu hm hp hi n (hg n)
  have htrim (n : ℕ) : ∀ᶠ m in atTop, (v n m).toFun ≠ f.toFun :=
    (hv n).eventually (isOpen_compl_singleton.mem_nhds
      (show z n ∉ ({f.toFun} : Set (X → Y)) from fun h ↦ hz n ⟨f, Eq.symm h⟩))
  choose r hr using fun n ↦ eventually_atTop.mp (htrim n)
  let w (n m : ℕ) := v n (m + r n)
  have hw (n : ℕ) : Tendsto (toFun ∘ w n) atTop (𝓝 (z n)) :=
    (hv n).comp (tendsto_add_atTop_nat (r n))
  have hc (n : ℕ) : IsClosed (range (w n)) := by
    have he : range (w n) = toFun ⁻¹' insert (z n) (range (toFun ∘ w n)) := by
      ext y
      refine ⟨?_, ?_⟩
      · rintro ⟨m, rfl⟩
        exact .inr ⟨m, rfl⟩
      · rintro (he | ⟨m, he⟩)
        · exact (hz n ⟨y, he⟩).elim
        exact ⟨m, isEmbedding_toFun.injective he⟩
    rw [he]
    exact (hw n).isCompact_insert_range.isClosed.preimage isEmbedding_toFun.continuous
  have he (x : X) : ∀ᶠ n in atTop, x ∉ U n \ (⋂ i, U i) := by
    by_cases h : x ∈ ⋂ i, U i
    · exact Eventually.of_forall fun _ hx ↦ hx.2 h
    have hx : ¬∀ i, x ∈ U i := fun h' ↦ h (mem_iInter.mpr h')
    obtain ⟨i, hi⟩ := not_forall.mp hx
    exact (eventually_ge_atTop i).mono fun _ hn' hx' ↦ hi (hm hn' hx'.1)
  let B := ⋃ n, range (w n)
  have hfB : f ∈ closure B := by
    rw [isEmbedding_toFun.isInducing.closure_eq_preimage_closure_image, mem_preimage]
    have ht : Tendsto z atTop (𝓝 f.toFun) := tendsto_pi_nhds.mpr fun x ↦
      (((continuous_eval x).tendsto f).comp hf).congr' ((he x).mono fun n h ↦
        (hoff n x h).1.symm)
    refine isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ ?_)
    exact mem_closure_of_tendsto (hw n) (Eventually.of_forall fun m ↦
      mem_image_of_mem _ (mem_iUnion.mpr ⟨n, mem_range_self m⟩))
  have hnB : ¬IsSeqClosed B := by
    intro hs
    obtain ⟨n, m, eq⟩ := mem_iUnion.mp (hs.isClosed.closure_subset hfB)
    exact hr n (m + r n) (Nat.le_add_left _ _) (congrArg toFun eq)
  unfold IsSeqClosed at hnB
  push Not at hnB
  obtain ⟨t, h, hB, ht, hh⟩ := hnB
  choose a m heq using fun k ↦ mem_iUnion.mp (hB k)
  have ha : Tendsto a atTop atTop := by
    apply tendsto_atTop.mpr
    intro i
    have hcl : IsClosed (⋃ n ∈ Iio i, range (w n)) :=
      (finite_Iio i).isClosed_biUnion fun n _ ↦ hc n
    have hnot' : h ∉ ⋃ n ∈ Iio i, range (w n) := by
      intro h'
      obtain ⟨n, -, h''⟩ := mem_iUnion₂.mp h'
      exact hh (mem_iUnion.mpr ⟨n, h''⟩)
    exact (ht.eventually (hcl.isOpen_compl.mem_nhds hnot')).mono fun k hk ↦
      le_of_not_gt fun hk' ↦ hk (mem_iUnion₂.mpr ⟨a k, hk', m k, heq k⟩)
  refine ⟨a, fun k ↦ m k + r (a k), h, ha,
    isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  exact (((continuous_eval x).tendsto h).comp ht).congr' ((ha.eventually (he x)).mono
    fun k hk ↦ (congrArg (fun j : PointwiseFunctionSpace X Y ↦ j.toFun x) (heq k)).symm.trans
      ((hoff (a k) x hk).2 _))

end TopologyByExample.PointwiseFunctionSpace
