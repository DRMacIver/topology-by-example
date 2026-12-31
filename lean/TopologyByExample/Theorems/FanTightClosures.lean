/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanTightGraphs
public import TopologyByExample.Theorems.ClosedRetracts
import all TopologyByExample.Theorems.PseudoradialFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Closed sequences and decreasing families

For a sequence tending to a point, adding the limit makes the range
closed in a weak Hausdorff space or in a pseudoradial space with unique
sequential limits. Countable fan tightness then controls closures of
decreasing families tending to a single point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.FanTightness

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Ranges of convergent sequences with their respective limits are closed. -/
def ClosedSequences (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ {u : ℕ → Z} {x : Z}, Tendsto u atTop (𝓝 x) → IsClosed (insert x (range u))

theorem ClosedSequences.of_weak [WeakHausdorffSpace X] : ClosedSequences X := by
  intro u x ht
  let g (z : OnePoint ℕ) := OnePoint.elim z x u
  have hg : Continuous g := (OnePoint.continuous_iff_from_nat _).mpr ht
  have he : insert x (range u) = range g := by
    ext y
    constructor
    · rintro (rfl | ⟨n, rfl⟩)
      · exact ⟨OnePoint.infty, rfl⟩
      exact ⟨↑n, rfl⟩
    rintro ⟨(_ | n), rfl⟩
    · exact .inl rfl
    exact .inr ⟨n, rfl⟩
  exact he.symm ▸ WeakHausdorffSpace.isClosed_range hg

theorem ClosedSequences.of_pseudo [RadialMore.Pseudo X] [UniqueSequentialLimitsSpace X] :
    ClosedSequences X := fun h ↦ closed_convergent h

theorem ClosedSequences.embedding (h : ClosedSequences Y) {f : X → Y} (hf : IsEmbedding f) :
    ClosedSequences X := by
  intro s x ht
  have hc := (h ((hf.continuous.tendsto x).comp ht)).preimage hf.continuous
  rwa [Set.range_comp, ← image_insert_eq, preimage_image_eq _ hf.injective] at hc

theorem ClosedSequences.t1 (h : ClosedSequences X) : T1Space X := by
  constructor
  intro x
  simpa using h (tendsto_const_nhds (x := x) (f := (atTop : Filter ℕ)))

/-- A cluster point of a convergent sequence must equal its limit. -/
theorem ClosedSequences.eq_cluster (h : ClosedSequences X)
    {s : ℕ → X} {x y : X} (ht : Tendsto s atTop (𝓝 x))
    (hc : MapClusterPt y atTop s) : y = x := by
  have := h.t1
  by_contra hne
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht
    (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne)))
  let g (n : ℕ) := s (n + N)
  have hg : Tendsto g atTop (𝓝 x) := ht.comp (tendsto_add_atTop_nat N)
  have hm : y ∈ insert x (range g) := by
    apply (h hg).mem_of_mapClusterPt hc
    filter_upwards [eventually_ge_atTop N] with n hn
    exact .inr ⟨n - N, congrArg s (Nat.sub_add_cancel hn)⟩
  rcases hm with e | ⟨n, rfl⟩
  · exact hne e
  exact hn _ (Nat.le_add_left N n) rfl

/-- Fan tightness makes the intersection of the closures a singleton at most. -/
theorem ClosedSequences.mem_closures [hf : FanTightness .fin X] (h : ClosedSequences X)
    {s : ℕ → Set X} {x y : X} (ht : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, s n ⊆ U)
    (hc : ∀ n, y ∈ closure (s n)) : y = x := by
  have := h.t1
  by_contra hne
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht _
    (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne)))
  obtain ⟨B, hb, hfin, hcl⟩ := hf.out y (fun n ↦ s (n + N)) fun _ ↦ hc _
  obtain ⟨u, r, hu, hr, hcu⟩ := enumerate hfin hcl (by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    rw [closure_singleton]
    exact fun he ↦ hn _ (Nat.le_add_left N i) (hb i hi) (Eq.symm he))
  apply hne
  apply h.eq_cluster _ hcu
  intro U hU
  have he : Tendsto (fun n ↦ r n + N) atTop atTop := (tendsto_add_atTop_nat N).comp hr
  exact (he.eventually (ht U hU)).mono fun n hs ↦ hs (hb _ (hu n))

end TopologyByExample.FanTightness
