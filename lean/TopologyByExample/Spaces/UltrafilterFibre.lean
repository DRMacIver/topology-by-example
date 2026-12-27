/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.Tactic.TypeStar

/-!
# Replacing an ultrafilter limit by a space

Adjoin a closed copy of a space to the discrete natural numbers. Each point of
the copy is a limit along the same ultrafilter. The construction generalizes
the circle example of Deklan Webster in his solution using a filter below a space.

The result is extremally disconnected. For a free ultrafilter and a Hausdorff
fibre it is sober, yet no map to a Hausdorff space can distinguish two points of
the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

universe u

/-- Replace the limit of the ultrafilter `p` on the discrete natural numbers by `X`. -/
inductive UltrafilterFibre (p : Ultrafilter ℕ) (X : Type u)
  /-- A point of the added fibre. -/
  | fibre (x : X)
  /-- An isolated point. -/
  | isolated (n : ℕ)

namespace UltrafilterFibre

variable {p : Ultrafilter ℕ} {X : Type u} [TopologicalSpace X]

instance : TopologicalSpace (UltrafilterFibre p X) where
  IsOpen U := IsOpen (fibre ⁻¹' U) ∧ ∀ x, fibre x ∈ U → isolated ⁻¹' U ∈ p
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ univ_mem⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, fun x hx ↦ inter_mem (hU.2 x hx.1) (hV.2 x hx.2)⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    rintro x ⟨U, hU, hx⟩
    exact mem_of_superset ((hS U hU).2 x hx) (preimage_mono (subset_sUnion_of_mem hU))

/-- An open set has open trace on the fibre and, if it meets the fibre,
ultrafilter-large trace on the natural numbers. -/
theorem isOpen_iff {U : Set (UltrafilterFibre p X)} :
    IsOpen U ↔ IsOpen (fibre ⁻¹' U) ∧ ∀ x, fibre x ∈ U → isolated ⁻¹' U ∈ p :=
  Iff.rfl

/-- The open set with specified traces on the two parts, when the first trace
is open and the second belongs to the ultrafilter. -/
def patch (V : Set X) (E : Set ℕ) : Set (UltrafilterFibre p X) :=
  {z | match z with
    | fibre x => x ∈ V
    | isolated n => n ∈ E}

/-- Any open part of the fibre may be combined with any large set of isolated points. -/
theorem isOpen_patch {V : Set X} {E : Set ℕ} (hV : IsOpen V) (hE : E ∈ p) :
    IsOpen (patch (p := p) V E) :=
  isOpen_iff.mpr ⟨hV, fun _ _ ↦ hE⟩

/-- The isolated points are open singletons. -/
theorem isOpen_isolated (n : ℕ) : IsOpen ({isolated n} : Set (UltrafilterFibre p X)) := by
  refine isOpen_iff.mpr ⟨?_, fun _ h ↦ by cases h⟩
  exact (show fibre ⁻¹' ({isolated n} : Set (UltrafilterFibre p X)) = ∅ from
    eq_empty_iff_forall_notMem.mpr fun _ h ↦ by cases h).symm ▸ isOpen_empty

/-- The fibre retains its topology and is closed in the extension. -/
theorem isClosedEmbedding_fibre : IsClosedEmbedding (fibre (p := p) (X := X)) := by
  refine .of_continuous_injective_isClosedMap
    (continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1) (fun _ _ ↦ fibre.inj) ?_
  intro S hS
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, preimage_image_eq _ (fun _ _ ↦ fibre.inj)]
  refine ⟨hS.isOpen_compl, fun x _ ↦ mem_of_superset univ_mem ?_⟩
  rintro n _ ⟨_, _, h⟩
  cases h

/-- The inclusion of the fibre as a continuous map. -/
def inclusion (p : Ultrafilter ℕ) : C(X, UltrafilterFibre p X) :=
  ⟨fibre, isClosedEmbedding_fibre.continuous⟩

/-- Every point of the fibre is a limit along the given ultrafilter. -/
theorem tendsto_isolated (x : X) :
    Tendsto isolated (p : Filter ℕ) (𝓝 (fibre (p := p) x)) :=
  tendsto_nhds.mpr fun _ h hx ↦ (isOpen_iff.mp h).2 x hx

/-- Continuous maps to Hausdorff spaces identify all points of the fibre. -/
theorem eq_on_fibre {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    (f : C(UltrafilterFibre p X, Y)) (x y : X) : f (fibre x) = f (fibre y) :=
  tendsto_nhds_unique ((f.continuous.tendsto _).comp (tendsto_isolated x))
    ((f.continuous.tendsto _).comp (tendsto_isolated y))

/-- A nontrivial Hausdorff fibre is not a retract. -/
theorem no_retraction [T2Space X] [Nontrivial X] :
    ¬ ∃ r : C(UltrafilterFibre p X, X), Function.LeftInverse r fibre := by
  rintro ⟨r, hr⟩
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy ((hr x).symm.trans ((eq_on_fibre r x y).trans (hr y)))

/-- For a large trace the closure contains the entire fibre. For a small trace an
open set contains no fibre points and its complement is open. -/
instance instExtremallyDisconnected : ExtremallyDisconnected (UltrafilterFibre p X) where
  open_closure U hU := by
    by_cases h : isolated ⁻¹' U ∈ p
    · have he : fibre ⁻¹' closure U = univ :=
        eq_univ_of_forall fun x ↦ mem_closure_of_tendsto (tendsto_isolated x) h
      rw [isOpen_iff, he]
      exact ⟨isOpen_univ, fun _ _ ↦ mem_of_superset h (preimage_mono subset_closure)⟩
    have he : fibre ⁻¹' U = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun x hx ↦ h ((isOpen_iff.mp hU).2 x hx)
    have hc : IsClosed U := by
      rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, he, compl_empty, preimage_compl]
      exact ⟨isOpen_univ, fun _ _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr h⟩
    rwa [hc.closure_eq]

/-- For a free ultrafilter, each isolated point is closed. -/
theorem isClosed_isolated (hp : (p : Filter ℕ) ≤ cofinite) (n : ℕ) :
    IsClosed ({isolated n} : Set (UltrafilterFibre p X)) := by
  have he : ({isolated n} : Set (UltrafilterFibre p X))ᶜ = patch univ {n}ᶜ := by
    ext z
    cases z <;> simp only [mem_compl_iff, mem_singleton_iff, isolated.injEq, reduceCtorEq,
      not_false_eq_true, patch, mem_ofPred_eq, mem_univ]
  rw [← isOpen_compl_iff, he]
  exact isOpen_patch isOpen_univ (hp (finite_singleton _).compl_mem_cofinite)

/-- A free ultrafilter preserves the T₁ axiom. -/
theorem t1Space [T1Space X] (hp : (p : Filter ℕ) ≤ cofinite) :
    T1Space (UltrafilterFibre p X) where
  t1 z := by
    cases z with
    | isolated n => exact isClosed_isolated hp n
    | fibre x =>
      rw [← image_singleton]
      exact isClosedEmbedding_fibre.isClosedMap _ isClosed_singleton

private theorem irreducible_subsingleton [T2Space X] (hp : (p : Filter ℕ) ≤ cofinite)
    {S : Set (UltrafilterFibre p X)} (h : IsPreirreducible S) : S.Subsingleton := by
  by_cases hn : ∃ n, isolated n ∈ S
  · obtain ⟨n, hn⟩ := hn
    refine subsingleton_of_subset_singleton (a := isolated n) fun z hz ↦ ?_
    by_contra hne
    obtain ⟨w, _, hw, hw'⟩ := h _ _ (isOpen_isolated n) (isClosed_isolated hp n).isOpen_compl
      ⟨_, hn, rfl⟩ ⟨z, hz, hne⟩
    exact hw' hw
  have hi : IsPreirreducible (fibre ⁻¹' S) := by
    rintro V W hV hW ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
    obtain ⟨z, hz, hv, hw⟩ := h _ _ (isOpen_patch hV univ_mem) (isOpen_patch hW univ_mem)
      ⟨fibre x, hx, hx'⟩ ⟨fibre y, hy, hy'⟩
    cases z with
    | isolated n => exact (hn ⟨n, hz⟩).elim
    | fibre a => exact ⟨a, hz, hv, hw⟩
  have hs : S ⊆ fibre '' (fibre ⁻¹' S) := by
    rintro (x | n) hx
    · exact ⟨x, hx, rfl⟩
    exact (hn ⟨n, hx⟩).elim
  exact (hi.subsingleton.image _).anti hs

/-- Replacing a free ultrafilter limit by a Hausdorff space gives a sober space. -/
theorem soberSpace [T2Space X] (hp : (p : Filter ℕ) ≤ cofinite) :
    SoberSpace (UltrafilterFibre p X) := by
  have : T1Space (UltrafilterFibre p X) := t1Space hp
  refine { toT0Space := inferInstance, toQuasiSober := ⟨?_⟩ }
  rintro S ⟨⟨x, hx⟩, hi⟩ _
  refine ⟨x, ?_⟩
  rw [IsGenericPoint, closure_singleton]
  exact ((irreducible_subsingleton hp hi).eq_singleton_of_mem hx).symm

private theorem not_tendsto (hp : (p : Filter ℕ) ≤ cofinite) (f : ℕ → ℕ) :
    ¬ Tendsto f atTop (p : Filter ℕ) := by
  intro h
  have ht : Tendsto f atTop atTop := h.mono_right (hp.trans_eq Nat.cofinite_eq_atTop)
  obtain ⟨φ, hφ, hf⟩ := strictMono_subseq_of_tendsto_atTop ht
  let g := f ∘ φ
  have hg : Tendsto g atTop (p : Filter ℕ) := h.comp hφ.tendsto_atTop
  rcases p.mem_or_compl_mem (range fun n ↦ g (2 * n)) with he | ho
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hg.eventually_mem he)
    obtain ⟨m, hm⟩ := hN (2 * N + 1) (by omega)
    have := hf.injective hm
    omega
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg.eventually_mem ho)
  exact hN (2 * N) (by omega) ⟨N, rfl⟩

/-- A sequence converging to a point of the fibre is eventually in the fibre.
Otherwise a subsequence of isolated points would tend to the free ultrafilter. -/
theorem eventually_fibre (hp : (p : Filter ℕ) ≤ cofinite)
    {z : ℕ → UltrafilterFibre p X} {x : X} (hz : Tendsto z atTop (𝓝 (fibre x))) :
    ∀ᶠ n in atTop, z n ∈ range fibre := by
  by_contra hn
  obtain ⟨φ, ht, hφ⟩ := subseq_forall_of_frequently (p := fun y ↦ y ∉ range fibre)
    hz (not_eventually.mp hn)
  have h (n) : z (φ n) ∈ range isolated := by
    have hm := hφ n
    cases he : z (φ n) with
    | fibre y => exact (hm ⟨y, he.symm⟩).elim
    | isolated k => exact ⟨k, rfl⟩
  choose f hf using h
  apply not_tendsto hp f
  intro E hE
  change f ⁻¹' E ∈ (atTop : Filter ℕ)
  have hs := tendsto_nhds.mp ht _ (isOpen_patch isOpen_univ hE) (mem_univ x)
  exact mem_of_superset hs fun n hn ↦ by
    change z (φ n) ∈ patch univ E at hn
    rw [← hf n] at hn
    exact hn

/-- The underlying bijection from the topological sum, with the natural numbers
lifted to the universe of the fibre. -/
def sumEquiv (p : Ultrafilter ℕ) (X : Type u) :
    (X ⊕ ULift.{u} ℕ) ≃ UltrafilterFibre p X where
  toFun := Sum.elim fibre (fun n ↦ isolated n.down)
  invFun
    | fibre x => Sum.inl x
    | isolated n => Sum.inr ⟨n⟩
  left_inv z := by cases z <;> rfl
  right_inv z := by cases z <;> rfl

/-- The ultrafilter topology is coarser than the sum topology. -/
theorem continuous_sumEquiv : Continuous (sumEquiv p X) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_sum_iff.mpr ⟨(isOpen_iff.mp hU).1, ?_⟩
  exact isOpen_discrete _

/-- Passing back to the sum topology preserves convergence of sequences
with their specified limits, with no assumptions on the fibre. -/
theorem seqContinuous_symm (hp : (p : Filter ℕ) ≤ cofinite) :
    SeqContinuous (sumEquiv p X).symm := by
  intro z a hz
  apply tendsto_nhds.mpr
  intro U hU ha
  cases a with
  | isolated n =>
    refine mem_of_superset (tendsto_nhds.mp hz _ (isOpen_isolated n) rfl) fun k hk ↦ ?_
    change (sumEquiv p X).symm (z k) ∈ U
    rwa [show z k = isolated n from hk]
  | fibre x =>
    have ho := isOpen_patch (p := p) (isOpen_sum_iff.mp hU).1 univ_mem
    have hv := tendsto_nhds.mp hz _ ho ha
    refine mem_of_superset (inter_mem hv (eventually_fibre hp hz)) ?_
    rintro k ⟨hk, y, hy⟩
    change (sumEquiv p X).symm (z k) ∈ U
    rw [← hy]
    change z k ∈ patch (Sum.inl ⁻¹' U) univ at hk
    rw [← hy] at hk
    exact hk

end UltrafilterFibre

end TopologyByExample
