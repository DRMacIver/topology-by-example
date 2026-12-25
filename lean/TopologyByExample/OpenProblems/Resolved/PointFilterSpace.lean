/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import Mathlib.Tactic

/-!
# Spaces with one nonisolated point

Let `l` be a filter on a set `A` which contains all cofinite sets. We add a point at infinity,
whose neighbourhoods are given by the members of `l`, while the points of `A` are isolated. This
is a Tychonoff space. A real function `f` is continuous if and only if `f a` tends to the value at
infinity along `l`. Therefore a uniform homeomorphism of a power of the line which maps the
families tending to zero along one filter onto those tending to zero along another one gives a
uniform homeomorphism of the spaces of continuous functions with the topology of pointwise
convergence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.PointFilterSpace

/-- A set together with a point at infinity. -/
@[expose] def Pt {A : Type} (_ : Filter A) : Type := Option A

variable {A B : Type} {l : Filter A} {l' : Filter B}

/-- The point at infinity. -/
@[expose] def infty : Pt l := (none : Option A)

/-- The isolated points. -/
@[expose] def pt (a : A) : Pt l := some a

/-- Every point is the point at infinity or an isolated point. -/
theorem cases (x : Pt l) : x = infty ∨ ∃ a, x = pt a := by
  rcases x with _ | a
  · exact .inl rfl
  · exact .inr ⟨a, rfl⟩

theorem pt_injective : Function.Injective (pt : A → Pt l) := Option.some_injective A

theorem pt_ne_infty (a : A) : (pt a : Pt l) ≠ infty := Option.some_ne_none a

/-- The topology in which the neighbourhoods of infinity are given by the filter. -/
instance : TopologicalSpace (Pt l) where
  IsOpen U := infty ∈ U → pt ⁻¹' U ∈ l
  isOpen_univ _ := univ_mem
  isOpen_inter _ _ h h' hx := inter_mem (h hx.1) (h' hx.2)
  isOpen_sUnion _ h hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact mem_of_superset (h U hU hxU) fun _ ha ↦ ⟨U, hU, ha⟩

theorem isOpen_iff {U : Set (Pt l)} : IsOpen U ↔ (infty ∈ U → pt ⁻¹' U ∈ l) := Iff.rfl

theorem isOpen_of_notMem {U : Set (Pt l)} (h : infty ∉ U) : IsOpen U := fun h' ↦ (h h').elim

theorem isClosed_of_mem {C : Set (Pt l)} (h : infty ∈ C) : IsClosed C :=
  ⟨isOpen_of_notMem fun h' ↦ h' h⟩

/-- A set without the point at infinity is closed if its complement belongs to the filter. -/
theorem isClosed_iff_of_notMem {C : Set (Pt l)} (h : infty ∉ C) :
    IsClosed C ↔ (pt ⁻¹' C)ᶜ ∈ l := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact ⟨fun hC ↦ hC h, fun hC _ ↦ hC⟩

theorem continuous_iff {f : Pt l → ℝ} :
    Continuous f ↔ Tendsto (fun a ↦ f (pt a)) l (𝓝 (f infty)) := by
  refine ⟨fun hf ↦ fun U hU ↦ ?_, fun hf ↦ ⟨fun U hU h ↦ hf (hU.mem_nhds h)⟩⟩
  obtain ⟨V, hVU, hV, hfV⟩ := mem_nhds_iff.1 hU
  exact mem_of_superset (hV.preimage hf hfV) fun a ha ↦ hVU ha

theorem t35Space (hl : l ≤ cofinite) : T35Space (Pt l) := by
  classical
  have hclopen {x : Pt l} {U : Set (Pt l)} (hU : IsOpen U) (hx : x ∈ U) :
      ∃ W ⊆ U, x ∈ W ∧ IsClopen W := by
    rcases cases x with rfl | ⟨a, rfl⟩
    · exact ⟨U, Subset.rfl, hx, isClosed_of_mem hx, hU⟩
    · have h0 : (infty : Pt l) ∉ ({pt a} : Set (Pt l)) := fun h ↦ pt_ne_infty a h.symm
      refine ⟨{pt a}, singleton_subset_iff.2 hx, rfl, ?_, isOpen_of_notMem h0⟩
      refine (isClosed_iff_of_notMem h0).2 (hl ?_)
      rw [mem_cofinite, compl_compl]
      exact (finite_singleton (pt a)).preimage pt_injective.injOn
  have : T0Space (Pt l) := by
    refine ⟨fun x y hxy ↦ ?_⟩
    by_contra hne
    rcases cases x with rfl | ⟨a, rfl⟩
    · obtain ⟨b, rfl⟩ := (cases y).resolve_left (Ne.symm hne)
      exact hne ((hxy.mem_open_iff (isOpen_of_notMem (U := {pt b}) fun h ↦
        pt_ne_infty b h.symm)).2 rfl)
    · exact hne ((hxy.mem_open_iff (isOpen_of_notMem (U := {pt a}) fun h ↦
        pt_ne_infty a h.symm)).1 rfl).symm
  have : CompletelyRegularSpace (Pt l) := by
    refine ⟨fun x K hK hx ↦ ?_⟩
    obtain ⟨W, hWK, hxW, hW⟩ := hclopen hK.isOpen_compl hx
    refine ⟨fun y ↦ if y ∈ W then 0 else 1, ?_, ite_eq_left hxW, fun y hy ↦
      ite_eq_right fun h ↦ hWK h hy⟩
    exact continuous_const.if (fun y hy ↦ by
      rw [show {y | y ∈ W} = W from rfl, hW.frontier_eq] at hy
      exact hy.elim) continuous_const
  exact {}

/-! ### Function spaces -/

/-- Transport of functions by a map of families. -/
private def transfer (Φ : (A → ℝ) → B → ℝ) (f : Pt l → ℝ) : Pt l' → ℝ := fun y ↦
  match (y : Option B) with
  | none => f infty
  | some b => f infty + Φ (fun a ↦ f (pt a) - f infty) b

private theorem transfer_infty (Φ : (A → ℝ) → B → ℝ) (f : Pt l → ℝ) :
    transfer (l' := l') Φ f infty = f infty := rfl

private theorem transfer_pt (Φ : (A → ℝ) → B → ℝ) (f : Pt l → ℝ) (b : B) :
    transfer (l' := l') Φ f (pt b) = f infty + Φ (fun a ↦ f (pt a) - f infty) b := rfl

private theorem transfer_transfer {Φ : (A → ℝ) → B → ℝ} {Ψ : (B → ℝ) → A → ℝ}
    (h : Function.LeftInverse Ψ Φ) (f : Pt l → ℝ) :
    transfer (l' := l) Ψ (transfer (l' := l') Φ f) = f := by
  funext x
  rcases cases x with rfl | ⟨a, rfl⟩
  · rfl
  · have h1 : (fun b : B ↦ transfer (l' := l') Φ f (pt b) - transfer (l' := l') Φ f infty) =
        Φ fun a ↦ f (pt a) - f infty := funext fun b ↦ by
      rw [transfer_pt, transfer_infty, add_sub_cancel_left]
    rw [transfer_pt, h1, h, transfer_infty, add_sub_cancel]

private theorem uniformContinuous_transfer {Φ : (A → ℝ) → B → ℝ} (hΦ : UniformContinuous Φ) :
    UniformContinuous (transfer Φ : (Pt l → ℝ) → Pt l' → ℝ) := by
  have h0 (x : Pt l) : UniformContinuous fun f : Pt l → ℝ ↦ f x :=
    Pi.uniformContinuous_proj (fun _ : Pt l ↦ ℝ) x
  refine uniformContinuous_pi.2 fun y ↦ ?_
  rcases cases y with rfl | ⟨b, rfl⟩
  · exact h0 infty
  · refine (h0 infty).add ((Pi.uniformContinuous_proj (fun _ : B ↦ ℝ) b).comp (hΦ.comp ?_))
    exact uniformContinuous_pi.2 fun a ↦ (h0 (pt a)).sub (h0 infty)

private theorem continuous_transfer {Φ : (A → ℝ) → B → ℝ}
    (h : ∀ x, Tendsto x l (𝓝 0) → Tendsto (Φ x) l' (𝓝 0)) {f : Pt l → ℝ} (hf : Continuous f) :
    Continuous (transfer (l' := l') Φ f) := by
  refine continuous_iff.2 ?_
  have h1 : Tendsto (fun a ↦ f (pt a) - f infty) l (𝓝 0) := by
    have := (continuous_iff.1 hf).sub_const (f infty)
    rwa [sub_self] at this
  have h2 := (h _ h1).const_add (f infty)
  rwa [add_zero] at h2

/-- A uniform homeomorphism of powers of the line which respects null families induces a uniform
homeomorphism of the powers over the spaces which respects continuous functions. -/
theorem exists_equiv (Φ : (A → ℝ) ≃ (B → ℝ)) (hΦ : UniformContinuous Φ)
    (hΦ' : UniformContinuous Φ.symm)
    (h : ∀ x, Tendsto (Φ x) l' (𝓝 0) ↔ Tendsto x l (𝓝 0)) :
    ∃ Θ : (Pt l → ℝ) ≃ (Pt l' → ℝ), UniformContinuous Θ ∧ UniformContinuous Θ.symm ∧
      ∀ f, Continuous (Θ f) ↔ Continuous f := by
  have h' (x : B → ℝ) (hx : Tendsto x l' (𝓝 0)) : Tendsto (Φ.symm x) l (𝓝 0) := by
    rw [← h, Φ.apply_symm_apply]
    exact hx
  let Θ : (Pt l → ℝ) ≃ (Pt l' → ℝ) := ⟨transfer Φ, transfer Φ.symm,
    transfer_transfer Φ.symm_apply_apply, transfer_transfer Φ.apply_symm_apply⟩
  refine ⟨Θ, uniformContinuous_transfer hΦ, uniformContinuous_transfer hΦ', fun f ↦
    ⟨fun hf ↦ ?_, fun hf ↦ continuous_transfer (fun x ↦ (h x).2) hf⟩⟩
  rw [← Θ.symm_apply_apply f]
  exact continuous_transfer h' hf

/-- Uniform continuity on a power of the line in terms of finitely many coordinates. -/
theorem exists_finset_delta {S T : Type} {Θ : (S → ℝ) → T → ℝ} (hΘ : UniformContinuous Θ)
    (F : Finset T) {ε : ℝ} (hε : 0 < ε) : ∃ (K : Finset S) (δ : ℝ), 0 < δ ∧
      ∀ f g : S → ℝ, (∀ x ∈ K, |f x - g x| < δ) → ∀ y ∈ F, |Θ f y - Θ g y| < ε := by
  classical
  have h1 (y : T) : ∃ (K : Finset S) (δ : ℝ), 0 < δ ∧
      ∀ f g : S → ℝ, (∀ x ∈ K, |f x - g x| < δ) → |Θ f y - Θ g y| < ε := by
    have h2 := uniformContinuous_pi.1 hΘ y (Metric.dist_mem_uniformity hε)
    rw [mem_map, Pi.uniformity, mem_iInf] at h2
    obtain ⟨I, hI, V, hV, hVe⟩ := h2
    choose W hW hWV using fun i ↦ mem_comap.1 (hV i)
    choose δ hδ hδW using fun i ↦ Metric.mem_uniformity_dist.1 (hW i)
    have := hI.fintype
    obtain ⟨r, hr, hrδ⟩ : ∃ r > 0, ∀ i : I, r ≤ δ i := by
      rcases isEmpty_or_nonempty I with h | h
      · exact ⟨1, one_pos, fun i ↦ (h.false i).elim⟩
      · obtain ⟨i, hi⟩ := Finite.exists_min δ
        exact ⟨δ i, hδ i, hi⟩
    refine ⟨hI.toFinset, r, hr, fun f g hfg ↦ ?_⟩
    have h3 : (f, g) ∈ ⋂ i, V i := mem_iInter.2 fun i ↦ hWV i (hδW i
      ((hfg i (hI.mem_toFinset.2 i.property)).trans_le (hrδ i)))
    rw [← hVe] at h3
    exact h3
  choose K δ hδ h using h1
  obtain ⟨r, hr, hrδ⟩ : ∃ r > 0, ∀ y ∈ F, r ≤ δ y := by
    rcases F.eq_empty_or_nonempty with rfl | hF
    · exact ⟨1, one_pos, by simp⟩
    · obtain ⟨y, -, hy⟩ := F.exists_min_image δ hF
      exact ⟨δ y, hδ y, hy⟩
  exact ⟨F.biUnion K, r, hr, fun f g hfg y hy ↦ h y f g fun x hx ↦
    (hfg x (Finset.mem_biUnion.2 ⟨y, hy, hx⟩)).trans_le (hrδ y hy)⟩

/-- A uniform homeomorphism of powers of the line which respects continuity is a
`u`-equivalence. -/
theorem uEquivalent {S T : Type} [TopologicalSpace S] [TopologicalSpace T]
    (Θ : (S → ℝ) ≃ (T → ℝ)) (h : UniformContinuous Θ) (h' : UniformContinuous Θ.symm)
    (hc : ∀ f, Continuous (Θ f) ↔ Continuous f) : TkachukCpVol4.AreUEquivalent S T := by
  refine ⟨Θ.subtypeEquiv fun f ↦ (hc f).symm, fun F ε hε ↦ ?_, fun F ε hε ↦ ?_⟩
  · obtain ⟨K, δ, hδ, hK⟩ := exists_finset_delta h F hε
    exact ⟨K, δ, hδ, fun f g ↦ hK f.val g.val⟩
  · obtain ⟨K, δ, hδ, hK⟩ := exists_finset_delta h' F hε
    exact ⟨K, δ, hδ, fun f g ↦ hK f.val g.val⟩

end TopologyByExample.OpenProblems.Resolved.PointFilterSpace

end
