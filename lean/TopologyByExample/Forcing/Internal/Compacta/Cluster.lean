/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Shrink
public import TopologyByExample.Forcing.Internal.Compacta.Tail
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Cluster points of decreasing families of subsequences

Suppose a family of infinite subsets of the natural numbers is directed downwards
modulo finitely many exceptions. In a compact space the corresponding subsequences
have a common cluster point. The family belongs to the model, so the open cover
used by the proof belongs to the model too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ f A B ℱ y U : ZFSet.{u}}

/-- Every neighbourhood of `y` contains terms at arbitrarily late selected indices. -/
def ClusterAlong (τ f A y : ZFSet.{u}) : Prop :=
  ∀ U ∈ τ, y ∈ U → ∀ k ∈ ZFSet.omega, ∃ n ∈ A, k ∈ n ∧ apply f n ∈ U

/-- Clustering on an almost subset implies clustering on the larger set. -/
theorem ClusterAlong.mono (h : ClusterAlong τ f A y) (ha : A ⊆ ZFSet.omega)
    (hs : AlmostSubset A B) : ClusterAlong τ f B y := by
  intro U hU hy k hk
  obtain ⟨l, hl, hs⟩ := hs
  obtain ⟨m, hm, hmkl⟩ := omega_max hk hl
  obtain ⟨n, hn, hmn, he⟩ := h U hU hy m hm
  obtain ⟨hkn, hln⟩ := hmkl n (ha hn) hmn
  exact ⟨n, hs n hn hln, hkn, he⟩

/-- If the selected terms lie in a set, every cluster point of them adheres to that set. -/
theorem ClusterAlong.adherent (h : ClusterAlong τ f A y) (hs : ∀ n ∈ A, apply f n ∈ U) :
    Adherent τ U y := by
  intro W hW hyW
  obtain ⟨n, hn, -, hw⟩ := h W hW hyW _ ZFSet.omega_zero
  exact ⟨_, hs n hn, hw⟩

/-- A finite collection of sets, each avoided along some member of a directed family,
is avoided simultaneously along one member. -/
private theorem avoid_finite (hne : ∃ A, A ∈ ℱ) (hi : ∀ A ∈ ℱ, IsInfiniteSubOmega A)
    (hd : ∀ A ∈ ℱ, ∀ B ∈ ℱ, ∃ C ∈ ℱ, AlmostSubset C A ∧ AlmostSubset C B)
    {S : Set ZFSet.{u}} (hS : S.Finite)
    (ha : ∀ U ∈ S, ∃ A ∈ ℱ, OnTail A fun n ↦ apply f n ∉ U) :
    ∃ A ∈ ℱ, OnTail A fun n ↦ ∀ U ∈ S, apply f n ∉ U := by
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    obtain ⟨A, hA⟩ := hne
    exact ⟨A, hA, _, ZFSet.omega_zero, fun _ _ _ _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert U S _ _ ih =>
    obtain ⟨A, hA, he⟩ := ha U (Set.mem_insert _ _)
    obtain ⟨B, hB, he'⟩ := ih fun V hV ↦ ha V (Set.mem_insert_of_mem _ hV)
    obtain ⟨C, hC, hca, hcb⟩ := hd A hA B hB
    have hs := (hi C hC).1
    obtain ⟨k, hk, ht⟩ := (he.of_almostSubset hca hs).and (he'.of_almostSubset hcb hs) hs
    refine ⟨C, hC, k, hk, fun n hn hkn V hV ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hV with rfl | hV
    · exact (ht n hn hkn).1
    · exact (ht n hn hkn).2 V hV

/-- A nonempty, internally coded, downward directed family modulo finite sets has
a common cluster point along every internal sequence in a compact space. -/
theorem Compact.common_cluster (hc : Compact M X τ) (hX : X ∈ M) (hτ : τ ∈ M)
    (hf : f ∈ funsIn M ZFSet.omega X) (hℱ : ℱ ∈ M) (hne : ∃ A, A ∈ ℱ)
    (hi : ∀ A ∈ ℱ, IsInfiniteSubOmega A)
    (hd : ∀ A ∈ ℱ, ∀ B ∈ ℱ, ∃ C ∈ ℱ, AlmostSubset C A ∧ AlmostSubset C B) :
    ∃ y ∈ X, ∀ A ∈ ℱ, ClusterAlong τ f A y := by
  by_contra hn
  let 𝒰 := ZFSet.sep (fun U ↦ ∃ A ∈ ℱ, OnTail A fun n ↦ apply f n ∉ U) τ
  have h𝒰 : 𝒰 ∈ powersetIn M τ :=
    (mem_powersetIn hτ).mpr ⟨by unfold 𝒰 OnTail; in_model, ZFSet.sep_subset⟩
  have hcov : Covers X 𝒰 := by
    intro y hy
    by_contra h
    apply hn
    refine ⟨y, hy, fun A hA U hU hyU k hk ↦ ?_⟩
    by_contra! h'
    exact h ⟨U, ZFSet.mem_sep.mpr ⟨hU, A, hA, k, hk, h'⟩, hyU⟩
  obtain ⟨F, hF, hf'⟩ := hc _ h𝒰 hcov
  have h𝒰M := trans (powersetIn_mem hτ) h𝒰
  obtain ⟨A, hA, he⟩ := avoid_finite (f := f) hne hi hd
    (finite_of_mem_finSubsetsIn h𝒰M hF) fun _ hU ↦
      (ZFSet.mem_sep.mp (subset_of_mem_finSubsetsIn h𝒰M hF hU)).2
  obtain ⟨n, hn, ha⟩ := he.exists (hi A hA)
  obtain ⟨U, hU, hnU⟩ := hf' _ (apply_mem_codomain ((mem_funsIn omega_mem hX).mp hf).2
    ((hi A hA).1 hn))
  exact ha U hU hnU

/-- Every infinite subsequence in a compact space has a cluster point. -/
theorem Compact.cluster (hc : Compact M X τ) (hX : X ∈ M) (hτ : τ ∈ M)
    (hf : f ∈ funsIn M ZFSet.omega X) (hA : A ∈ M) (hi : IsInfiniteSubOmega A) :
    ∃ y ∈ X, ClusterAlong τ f A y := by
  have ha : A ∈ ({A} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨y, hy, h⟩ := hc.common_cluster hX hτ hf (singleton_mem hA) ⟨A, ha⟩
    (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hi) (by
      intro B hb C hc
      obtain rfl := ZFSet.mem_singleton.mp hb
      obtain rfl := ZFSet.mem_singleton.mp hc
      exact ⟨_, ha, AlmostSubset.of_subset (fun _ h ↦ h),
        AlmostSubset.of_subset (fun _ h ↦ h)⟩)
  exact ⟨y, hy, h A ha⟩

/-- A point adhering to the range but outside it is a cluster point of a sequence. -/
theorem cluster_of_adherent {x : ZFSet.{u}} (ht : IsTopology M X τ) (hh : Hausdorff X τ)
    (hf : ZFSet.IsFunc ZFSet.omega X f) (hx : x ∈ X) (hn : x ∉ ran f)
    (hd : Adherent τ (ran f) x) : ClusterAlong τ f ZFSet.omega x := by
  intro U hU hxU k hk
  have he : ∀ i ∈ insert k k, ∃ V ∈ τ, x ∈ V ∧ ∀ z ∈ V, z ≠ apply f i := by
    intro i hi
    have hi' := isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hk) hi
    have hne : x ≠ apply f i := fun h ↦ hn (h.symm ▸ apply_mem_ran_of_isFunc hf hi')
    obtain ⟨V, hV, hxV, W, -, hiW, hw⟩ := hh x hx _ (apply_mem_codomain hf hi') hne
    exact ⟨V, hV, hxV, fun z hz h ↦ hw z hz (h.symm ▸ hiW)⟩
  obtain ⟨V, hV, hxV, hv⟩ := ht.finite_refine hx (finite_of_mem_omega (ZFSet.omega_succ hk))
    (P := fun i z ↦ z ≠ apply f i) he
  obtain ⟨y, hy, hy'⟩ := hd _ (ht.inter hU hV) (ZFSet.mem_inter.mpr ⟨hxU, hxV⟩)
  rw [mem_ran_iff (isFunction_of_isFunc hf), dom_eq_of_isFunc hf] at hy
  obtain ⟨n, hn, rfl⟩ := hy
  obtain ⟨hu, hv'⟩ := ZFSet.mem_inter.mp hy'
  refine ⟨n, hn, ?_, hu⟩
  have hne : n ∉ insert k k := fun h ↦ hv _ hv' n h rfl
  rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hn) with h | h | h
  · exact h
  · exact (hne (ZFSet.mem_insert_iff.mpr (.inl h.symm))).elim
  · exact (hne (ZFSet.mem_insert_of_mem _ h)).elim
end TopologyByExample.Forcing.Internal
