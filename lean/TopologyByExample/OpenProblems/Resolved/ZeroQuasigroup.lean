/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.QuasigroupFactor
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Order.WellFounded

/-!
# Compact zero-dimensional quasigroups

Every nonempty compact zero-dimensional Hausdorff topological quasigroup is homeomorphic to a
product of compact groups, each of them finite or a power of the group with two elements. So its
space is the space of a topological group. The factors are found by transfinite recursion along
a well-ordering of the clopen sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Quasigroup

theorem exists_topologicalGroup {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] (q : Quasi X) (a₀ : X) : ∃ _ : Group X, IsTopologicalGroup X := by
  classical
  obtain ⟨ι, U, hUcl, hUall⟩ : ∃ (ι : Type) (U : ι → Set X), (∀ i, IsClopen (U i)) ∧
      ∀ V, IsClopen V → ∃ i, U i = V :=
    ⟨{U : Set X // IsClopen U}, Subtype.val, fun i ↦ i.property, fun V hV ↦ ⟨⟨V, hV⟩, rfl⟩⟩
  obtain ⟨_, _⟩ : ∃ _ : LinearOrder ι, WellFoundedLT ι := exists_wellFoundedLT ι
  choose 𝒞 h𝒞 hU using fun i ↦ exists_good q (hUcl i)
  let T (α : ι) : X → X → Prop := Same (𝒞 α)
  let R (α : ι) : X → X → Prop := fun x y ↦ ∀ β ∈ Iio α, T β x y
  have hR (α : ι) : IsCong q (R α) := IsCong.iInter (fun β ↦ (h𝒞 β).isCong) (Iio α)
  have hRc (α : ι) : IsClosed {p : X × X | R α p.1 p.2} := by
    have h1 : {p : X × X | R α p.1 p.2} = ⋂ β ∈ Iio α, {p | T β p.1 p.2} := by
      ext
      simp [R]
    rw [h1]
    exact isClosed_biInter fun β _ ↦ isClosed_same (h𝒞 β).clopen
  choose G hG tG φ h1 h2 h3 hφ hφT hφs using fun α ↦ exists_factor (hR α) (hRc α) (h𝒞 α) a₀
  let Φ : X → ∀ α, G α := fun x α ↦ φ α x
  have hΦ : Continuous Φ := continuous_pi hφ
  have hinj : Injective Φ := by
    intro x y hxy
    have h4 (α : ι) : T α x y := by
      induction α using WellFoundedLT.induction with
      | ind α ih => exact (hφT α x y ih).1 (congrFun hxy α)
    by_contra hne
    obtain ⟨V, hVo, hx, hy⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set X) from hne) isOpen_compl_singleton
    obtain ⟨i, rfl⟩ := hUall V hVo
    exact hy ((h4 i (U i) (hU i)).1 hx) rfl
  have hsurj : Surjective Φ := by
    intro c
    let K (β : ι) : Set X := {x | ∀ γ ≤ β, φ γ x = c γ}
    have hKc (β : ι) : IsClosed (K β) := by
      have h4 : K β = ⋂ γ ∈ Iic β, {x | φ γ x = c γ} := by
        ext
        simp [K]
      rw [h4]
      exact isClosed_biInter fun γ _ ↦ isClosed_eq (hφ γ) continuous_const
    have hlim (s : Set ι) (hs : ∀ β ∈ s, (K β).Nonempty) : ∃ x, ∀ β ∈ s, x ∈ K β := by
      rcases s.eq_empty_or_nonempty with rfl | ⟨β, hβ⟩
      · exact ⟨a₀, by simp⟩
      have : Nonempty s := ⟨⟨β, hβ⟩⟩
      obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun β : s ↦ K β) (fun β γ ↦ by
          rcases le_total β γ with h | h
          · exact ⟨γ, fun x hx δ hδ ↦ hx δ (hδ.trans h), subset_rfl⟩
          · exact ⟨β, subset_rfl, fun x hx δ hδ ↦ hx δ (hδ.trans h)⟩)
        (fun β ↦ hs β β.property) (fun β ↦ (hKc β).isCompact) fun β ↦ hKc β
      exact ⟨x, fun β hβ ↦ mem_iInter.1 hx ⟨β, hβ⟩⟩
    have hK (β : ι) : (K β).Nonempty := by
      induction β using WellFoundedLT.induction with
      | ind β ih =>
        obtain ⟨x, hx⟩ := hlim (Iio β) ih
        obtain ⟨y, hxy, hy⟩ := hφs β x (c β)
        refine ⟨y, fun γ hγ ↦ ?_⟩
        rcases hγ.lt_or_eq with h | rfl
        · have h4 := (hφT γ x y fun δ hδ ↦ hxy δ (lt_trans hδ h)).2 (hxy γ h)
          rw [← h4]
          exact hx γ h γ le_rfl
        · exact hy
    obtain ⟨x, hx⟩ := hlim univ fun β _ ↦ hK β
    exact ⟨x, funext fun β ↦ hx β (mem_univ β) β le_rfl⟩
  let e : X ≃ₜ ∀ α, G α := hΦ.homeoOfEquivCompactToT2 (f := Equiv.ofBijective Φ ⟨hinj, hsurj⟩)
  let g : Group X := e.toEquiv.group
  refine ⟨g, ?_⟩
  have h4 := isTopologicalGroup_induced (e.toEquiv.mulEquiv)
  convert h4
  exact e.isInducing.eq_induced

/-- Every compact zero-dimensional Hausdorff topological quasigroup is homeomorphic to a
topological group. -/
public theorem op3949 :
    ¬ PearlTopologyProceedings1.PearlL05CompactZeroDimQuasigroupNotGroupable := by
  rintro ⟨X, tX, mul, ldiv, rdiv, ⟨a₀⟩, h1, h2, h3, hm, hl, hr, h4, h5, h6⟩
  exact h6 (exists_topologicalGroup ⟨mul, ldiv, rdiv, hm, hl, hr, fun a b ↦ (h4 a b).1,
    fun a b ↦ ((h4 (mul a b) b).2 a rfl).symm, fun a b ↦ (h5 a b).1,
    fun a b ↦ ((h5 (mul b a) b).2 a rfl).symm⟩ a₀)

end TopologyByExample.OpenProblems.Resolved.Quasigroup
