/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.PlankExtensor
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic

/-!
# Countably many extension problems on the fibres of a map

Let `f` be a map between compact Hausdorff spaces and let `M` be an absolute extensor for the fibres
of `f`. Consider partial maps to `M` which factor through a map from the domain of `f` to a compact
metrizable space. There are maps of the domain and of the range of `f` to a space of sequences
through which approximate extensions of all these partial maps to the fibres factor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MapFactor

open QagtPartQ1 NbhdExtensor

/-- The space of real sequences. -/
public abbrev Seq : Type := ℕ → ℝ

/-- Countably many sequences are coded by one sequence. -/
public theorem exists_code (ι : Type) [Countable ι] [Nonempty ι] :
    ∃ (κ : (ι → Seq) → Seq) (δ : Seq → ι → Seq), Continuous κ ∧ Continuous δ ∧
      ∀ w, δ (κ w) = w := by
  obtain ⟨s, hs⟩ := exists_surjective_nat ι
  choose r hr using hs
  refine ⟨fun w n ↦ w (s n.unpair.1) n.unpair.2, fun u i m ↦ u (Nat.pair (r i) m), ?_, ?_,
    fun w ↦ ?_⟩
  · fun_prop
  · fun_prop
  · funext i m
    simp [hr]

/-- Compact metrizable spaces embed in the space of sequences. -/
public theorem exists_embedding (M : Type) [TopologicalSpace M] [CompactSpace M]
    [MetrizableSpace M] : ∃ i : M → Seq, IsClosedEmbedding i := by
  obtain ⟨e, he⟩ := exists_embedding_l_infty M
  refine ⟨fun x n ↦ e x n, Continuous.isClosedEmbedding (continuous_pi fun n ↦
    (BoundedContinuousFunction.lipschitz_eval_const n).continuous.comp he.continuous) fun x y h ↦
      he.injective (BoundedContinuousFunction.ext fun n ↦ congrFun h n)⟩

variable {X Y M : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologicalSpace Y]
  [CompactSpace Y] [T2Space Y] [TopologicalSpace M] [CompactSpace M] [Nonempty M]

omit [CompactSpace M] in
/-- A neighbourhood retraction. -/
theorem exists_retraction (hM : NbhdExt M) {i : M → Seq} (hi : IsClosedEmbedding i) :
    ∃ (O : Set Seq) (ρ : Seq → M), IsOpen O ∧ (∀ m, i m ∈ O) ∧ ContinuousOn ρ O ∧
      ∀ m, ρ (i m) = m := by
  obtain ⟨O, ρ, hO, hiO, hρ, hρi⟩ := hM Seq (range i) (Function.invFun i) hi.isClosed_range (by
    rw [continuousOn_iff_continuous_domRestrict]
    refine hi.isEmbedding.continuous_iff.2 (continuous_subtypeVal.congr fun p ↦ ?_)
    exact (Function.invFun_eq p.property).symm)
  exact ⟨O, ρ, hO, fun m ↦ hiO ⟨m, rfl⟩, hρ, fun m ↦ (hρi ⟨m, rfl⟩).trans
    (Function.leftInverse_invFun hi.injective m)⟩

omit [CompactSpace Y] [CompactSpace M] [Nonempty M] in
/-- One extension problem near one fibre. -/
theorem exists_near_fibre {f : X → Y} (hf : Continuous f)
    (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M) {i : M → Seq} (hi : IsClosedEmbedding i) {O : Set Seq}
    (hO : IsOpen O) (hiO : ∀ m, i m ∈ O) {D : Set X} (hD : IsClosed D) {ψ : X → M}
    (hψ : ContinuousOn ψ D) (y : Y) :
    ∃ (N : Set Y) (e : X → Seq), IsOpen N ∧ y ∈ N ∧ Continuous e ∧ (∀ x, f x ∈ N → e x ∈ O) ∧
      ∀ x ∈ D, e x = i (ψ x) := by
  classical
  have hG : IsClosed (f ⁻¹' {y}) := isClosed_singleton.preimage hf
  obtain ⟨g, hg, hgψ⟩ := Attach.exists_extension_on (h y) hD hψ
  let ψ' : X → M := fun x ↦ if x ∈ D then ψ x else g x
  have h1 : EqOn ψ' ψ D := fun x hx ↦ ite_eq_left hx
  have h2 : EqOn ψ' g (f ⁻¹' {y}) := fun x hx ↦ by
    by_cases hxD : x ∈ D
    · exact (h1 hxD).trans (hgψ ⟨hxD, hx⟩).symm
    · exact ite_eq_right hxD
  have h3 : ContinuousOn (i ∘ ψ') (D ∪ f ⁻¹' {y}) := hi.continuous.comp_continuousOn
    ((hψ.congr h1).union_of_isClosed (hg.congr h2) hD hG)
  obtain ⟨e, he⟩ := ContinuousMap.exists_restrict_eq (hD.union hG)
    ⟨_, continuousOn_iff_continuous_domRestrict.1 h3⟩
  have he' : ∀ x ∈ D ∪ f ⁻¹' {y}, e x = i (ψ' x) := fun x hx ↦ DFunLike.congr_fun he ⟨x, hx⟩
  refine ⟨(f '' (e ⁻¹' O)ᶜ)ᶜ, e, (hf.isClosedMap _ (hO.preimage e.continuous).isClosed_compl
    ).isOpen_compl, ?_, e.continuous, fun x hx ↦ not_not.1 fun hxO ↦ hx ⟨x, hxO, rfl⟩,
    fun x hx ↦ (he' x (Or.inl hx)).trans (congrArg i (h1 hx))⟩
  rintro ⟨x, hx, hxy⟩
  exact hx (by
    change e x ∈ O
    rw [he' x (Or.inr hxy)]
    exact hiO _)

/-- One extension problem. -/
theorem exists_test [MetrizableSpace M] [Nonempty Y] (hM : NbhdExt M) {f : X → Y}
    (hf : Continuous f) (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M) {D : Set X} (hD : IsClosed D)
    {ψ : X → M} (hψ : ContinuousOn ψ D) :
    ∃ (p : X → Seq) (q : Y → Seq), Continuous p ∧ Continuous q ∧ ∀ y, ∃ g : Seq → M,
      ContinuousOn g (p '' {x | q (f x) = q y}) ∧
        ∀ x ∈ D, q (f x) = q y → g (p x) = ψ x := by
  classical
  obtain ⟨i, hi⟩ := exists_embedding M
  obtain ⟨O, ρ, hO, hiO, hρ, hρi⟩ := exists_retraction hM hi
  choose N e hN hyN he heO heD using exists_near_fibre hf h hi hO hiO hD hψ
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover N hN fun y _ ↦ mem_iUnion.2 ⟨y, hyN y⟩
  have hcov : univ ⊆ ⋃ j : t, N j := fun y hy ↦ by
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (ht hy)
    exact mem_iUnion.2 ⟨⟨x, hx⟩, hyx⟩
  have : Nonempty t := ⟨(mem_iUnion.1 (hcov (mem_univ (Classical.arbitrary Y)))).choose⟩
  obtain ⟨l, hl⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ (fun j : t ↦ N j)
    (fun j ↦ hN j) hcov
  obtain ⟨κ, δ, hκ, hδ, hκδ⟩ := exists_code t
  refine ⟨fun x ↦ κ fun j ↦ e j x, fun y ↦ κ fun j _ ↦ l j y,
    hκ.comp (continuous_pi fun j ↦ he j), hκ.comp (continuous_pi fun j ↦ continuous_pi fun _ ↦
      (l j).continuous), fun y ↦ ?_⟩
  obtain ⟨j, hj⟩ : ∃ j, l j y ≠ 0 := by
    by_contra! hcon
    have h1 := l.sum_eq_one (mem_univ y)
    simp [hcon] at h1
  have key : ∀ x, (κ fun j _ ↦ l j (f x)) = (κ fun j _ ↦ l j y) → e j x ∈ O := fun x hx ↦ by
    have h1 := congrFun (congrFun (congrArg δ hx) j) 0
    rw [hκδ, hκδ] at h1
    exact heO j x (hl j (subset_tsupport _ (by
      change l j (f x) ≠ 0
      rwa [show l j (f x) = l j y from h1])))
  refine ⟨fun u ↦ ρ (δ u j), ?_, fun x hxD hx ↦ ?_⟩
  · refine hρ.comp ((continuous_apply j).comp hδ).continuousOn ?_
    rintro _ ⟨x, hx, rfl⟩
    change δ (κ _) j ∈ O
    rw [hκδ]
    exact key x hx
  · change ρ (δ (κ _) j) = _
    rw [hκδ, heD j x hxD, hρi]

/-- All extension problems which factor through a compact metrizable space. -/
public theorem exists_step {M : Type} [MetricSpace M] [CompactSpace M] [Nonempty M] [Nonempty Y]
    (hM : NbhdExt M) {f : X → Y} (hf : Continuous f) (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M)
    {a : X → Seq} (ha : Continuous a) :
    ∃ (p : X → Seq) (q : Y → Seq), Continuous p ∧ Continuous q ∧
      ∀ (C : Set Seq) (φ : Seq → M), IsClosed C → ContinuousOn φ C → ∀ ε : ℝ, 0 < ε → ∀ y,
        ∃ g : Seq → M, ContinuousOn g (p '' {x | q (f x) = q y}) ∧
          ∀ x, a x ∈ C → q (f x) = q y → dist (g (p x)) (φ (a x)) < ε := by
  have := isCompact_iff_compactSpace.1 (isCompact_range ha)
  obtain ⟨D, V, ψ, hD, -, hDV, hψ, hfam⟩ := exists_countable_family hM (range a)
  have ha' : Continuous (rangeFactorization a) := ha.subtype_mk _
  choose p q hp hq hpq using fun n ↦ exists_test hM hf h ((hD n).preimage ha')
    (ψ := ψ n ∘ rangeFactorization a) (((hψ n).mono (hDV n)).comp ha'.continuousOn fun _ hx ↦ hx)
  obtain ⟨κ, δ, hκ, hδ, hκδ⟩ := exists_code ℕ
  refine ⟨fun x ↦ κ fun n ↦ p n x, fun y ↦ κ fun n ↦ q n y, hκ.comp (continuous_pi hp),
    hκ.comp (continuous_pi hq), fun C φ hC hφ ε hε y ↦ ?_⟩
  obtain ⟨n, hn, hnε⟩ := hfam (Subtype.val ⁻¹' C) (φ ∘ Subtype.val)
    (hC.preimage continuous_subtypeVal) (hφ.comp continuous_subtypeVal.continuousOn fun _ hx ↦ hx)
    ε hε
  obtain ⟨g, hg, hgψ⟩ := hpq n y
  have key : ∀ x, (κ fun n ↦ q n (f x)) = (κ fun n ↦ q n y) → q n (f x) = q n y := fun x hx ↦ by
    have h1 := congrFun (congrArg δ hx) n
    rwa [hκδ, hκδ] at h1
  refine ⟨fun u ↦ g (δ u n), ?_, fun x hxC hx ↦ ?_⟩
  · refine hg.comp ((continuous_apply n).comp hδ).continuousOn ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, key x hx, (congrFun (hκδ fun n ↦ p n x) n).symm⟩
  · have h1 : g (δ (κ fun n ↦ p n x) n) = ψ n (rangeFactorization a x) := by
      rw [hκδ]
      exact hgψ x (hn hxC) (key x hx)
    change dist (g (δ (κ fun n ↦ p n x) n)) _ < ε
    rw [h1, dist_comm]
    exact hnε (rangeFactorization a x) hxC

end TopologyByExample.OpenProblems.Resolved.MapFactor
