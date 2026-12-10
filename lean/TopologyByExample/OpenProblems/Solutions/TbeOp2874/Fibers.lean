/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Countable groups encoding individual ultrafilters

In a countable free abelian group, a neighborhood of zero can require that all the support
lie in a specified member of a free ultrafilter. The only free parameter giving a limit of
a sequence of different generators must map to this ultrafilter in the Rudin–Keisler order.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2874

/-- For every ultrafilter there is a free ultrafilter outside its Rudin–Keisler images. -/
theorem exists_outside (p : Ultrafilter ℕ) :
    ∃ q : BetaNatRemainder, ∀ f : ℕ → ℕ, p.map f ≠ q.val := by
  have hns : ¬ Function.Surjective (fun f : ℕ → ℕ ↦ p.map f) := by
    intro h
    have hc := mk_le_of_surjective h
    rw [mk_ultrafilter_of_infinite, mk_arrow, lift_id, mk_nat, two_power_aleph0,
      aleph0_power_aleph0] at hc
    exact (cantor 𝔠).not_ge hc
  obtain ⟨q, hq⟩ := Classical.not_forall.mp hns
  rcases q.le_cofinite_or_eq_pure with hfree | ⟨k, rfl⟩
  · exact ⟨⟨q, hfree⟩, fun f hf ↦ hq ⟨f, hf⟩⟩
  · exact (hq ⟨fun _ ↦ k, Ultrafilter.coe_injective Filter.map_const⟩).elim

/-- The countable free abelian group with topology determined by the ultrafilter. -/
def Fiber (_q : BetaNatRemainder) := ℕ →₀ ℤ

/-- The fiber has the pointwise abelian group law on finitely supported integer functions. -/
instance (q : BetaNatRemainder) : AddCommGroup (Fiber q) :=
  inferInstanceAs (AddCommGroup (ℕ →₀ ℤ))

/-- Each fiber is countable. -/
instance (q : BetaNatRemainder) : Countable (Fiber q) :=
  inferInstanceAs (Countable (ℕ →₀ ℤ))

/-- In this file, finitely supported integer sequences carry the discrete topology; it is used
only as the codomain of the restriction maps `views`. -/
local instance discreteFinsupp : TopologicalSpace (ℕ →₀ ℤ) := ⊥
/-- The local topology on finitely supported integer sequences is discrete. -/
local instance discreteTopologyFinsupp : DiscreteTopology (ℕ →₀ ℤ) := ⟨rfl⟩

/-- All restrictions to complements of members of the ultrafilter, observed discretely. -/
def views (q : BetaNatRemainder) : Fiber q →+ ({A : Set ℕ // A ∈ q.val} → (ℕ →₀ ℤ)) := by
  classical
  exact {
    toFun := fun x A ↦ (x : ℕ →₀ ℤ).filter (fun n ↦ n ∉ A.val)
    map_zero' := by funext A; exact Finsupp.filter_zero _
    map_add' := by intro x y; funext A; exact Finsupp.filter_add }

/-- The discrete coordinate restrictions induce the fiber topology. -/
instance (q : BetaNatRemainder) : TopologicalSpace (Fiber q) :=
  .induced (views q) inferInstance

/-- Addition and negation are continuous in the induced group topology. -/
instance (q : BetaNatRemainder) : IsTopologicalAddGroup (Fiber q) :=
  isTopologicalAddGroup_induced (views q)

/-- The coordinate restrictions separate elements of the fiber. -/
instance (q : BetaNatRemainder) : T2Space (Fiber q) := by
  classical
  have he : IsEmbedding (views q) := by
    refine ⟨⟨rfl⟩, ?_⟩
    intro x y hxy
    apply Finsupp.ext
    intro n
    let A : {s : Set ℕ // s ∈ q.val} :=
      ⟨{n}ᶜ, q.property ((finite_singleton n).compl_mem_cofinite)⟩
    have h := congrArg (fun f ↦ (f A : ℕ →₀ ℤ) n) hxy
    have hmem : n ∉ A.val := by simp [A]
    simpa [views, Finsupp.filter, hmem] using h
  exact he.t2Space

/-- The nth coordinate generator in the group associated to q. -/
def point (q : BetaNatRemainder) (n : ℕ) : Fiber q := Finsupp.single n 1

/-- The generators differ from the identity. -/
theorem point_ne_zero (q : BetaNatRemainder) (n : ℕ) : point q n ≠ 0 := by
  change Finsupp.single n (1 : ℤ) ≠ 0
  simp

open Classical in
private theorem view_point (q : BetaNatRemainder) (A : {s : Set ℕ // s ∈ q.val}) (n : ℕ) :
    views q (point q n) A = if n ∈ A.val then 0 else Finsupp.single n 1 := by
  classical
  ext k
  change (Finsupp.single n (1 : ℤ)).filter (fun i ↦ i ∉ A.val) k = _
  by_cases hk : n = k
  · subst k
    by_cases h : n ∈ A.val <;> simp [h]
  · by_cases h : n ∈ A.val <;> simp [hk, h]

/-- The generators tend to zero along their defining ultrafilter. -/
theorem tendsto_point (q : BetaNatRemainder) : Tendsto (point q) q.val (𝓝 0) := by
  classical
  have hi : IsInducing (views q) := ⟨rfl⟩
  apply hi.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro A
  apply tendsto_const_nhds.congr'
  filter_upwards [A.property] with n hn
  simp [Function.comp_apply, view_point, hn]

/-- If a sequence of generators has a p-limit and is not p-almost constant, its indices push
p forward to the ultrafilter defining the group. -/
theorem map_eq_of_tendsto {q : BetaNatRemainder} {p : Ultrafilter ℕ} {f : ℕ → ℕ}
    {x : Fiber q} (h : Tendsto (point q ∘ f) p (𝓝 x))
    (hn : ∀ k, ¬ ∀ᶠ j in p, f j = k) : p.map f = q.val := by
  classical
  apply Ultrafilter.eq_of_le
  intro A hA
  let B : {s : Set ℕ // s ∈ q.val} := ⟨A, hA⟩
  have hc := (continuous_apply B).comp (continuous_induced_dom (f := views q))
  have hev := (hc.continuousAt.tendsto.comp h).eventually_mem
    (IsOpen.mem_nhds (isOpen_discrete _) (mem_singleton (views q x B)))
  change ∀ᶠ j in p, f j ∈ A
  by_contra hh
  have hout : ∀ᶠ j in p, f j ∉ A := p.compl_mem_iff_notMem.mpr hh
  have hconst : ∀ᶠ j in p, Finsupp.single (f j) (1 : ℤ) = views q x B := by
    filter_upwards [hev, hout] with j hj ha
    change views q (point q (f j)) B = views q x B at hj
    simpa [view_point, B, ha] using hj
  obtain ⟨i, hi⟩ := hconst.exists
  apply hn (f i)
  filter_upwards [hconst] with j hj
  exact Finsupp.single_left_injective (one_ne_zero : (1 : ℤ) ≠ 0) (hj.trans hi.symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp2874
