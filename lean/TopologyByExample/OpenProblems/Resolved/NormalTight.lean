/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Topology.TietzeExtension
import TopologyByExample.OpenProblems.Resolved.FreeTight

/-!
# Normal spaces with a countably tight free topological group

Let `X` be a normal `T₁` space such that the free topological group on `X` has countable tightness.
Then every closed discrete set of non-isolated points of `X` is countable.

Suppose that `x α` are distinct points of such a set, for the countable ordinals `α`. Let `x α` be
in the closure of the points `a α i`, where `i` is a natural number. For countable ordinals `α < β`
and `i ≤ e α β`, where `e · β` is an injection of the predecessors of `β` into the natural numbers,
consider the words `a α i * (x α)⁻¹ * (a β i * (x β)⁻¹) ^ 2`. The identity is in the closure of the
set of these words, but not in the closure of a countable subset: a discrete family of functions
`f α` with `f α (x α) = 1` that vanish at finitely many of the points `a α i` extends to an
equicontinuous family of homomorphisms.

So if `X` has no isolated points and is a countable union of closed discrete subspaces, then `X` is
countable. This proves TBE-OP-3933, Open Problem 7.6.13 of *Topological Groups and Related
Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Resolved.FreeTight

namespace TopologyByExample.OpenProblems.Resolved.NormalTight

variable {X : Type} [TopologicalSpace X] [NormalSpace X] [T1Space X]

/-- A discrete family of functions that separates countably many points of a closed discrete set
from given finite sets. -/
private theorem exists_functions {S : Set X} (hS : IsClosed S) (hSd : IsDiscrete S)
    {x : OmegaOne → X} (hx : Injective x) (hxS : ∀ α, x α ∈ S) {D : Set OmegaOne} (hD : D.Countable)
    (A : OmegaOne → Set X) (hA : ∀ α, (A α).Finite) (hxA : ∀ α, x α ∉ A α) :
    ∃ f : D → X → ℝ, (∀ α y, f α y ∈ Icc (0 : ℝ) 1) ∧ (∀ α, f α (x α) = 1) ∧
      (∀ α : D, ∀ y ∈ A α, f α y = 0) ∧ (∀ α β y, f α y ≠ 0 → f β y ≠ 0 → α = β) ∧
      ∀ y, ∀ ε > 0, ∀ᶠ z in 𝓝 y, ∀ α, |f α z - f α y| ≤ ε := by
  obtain ⟨n, hn⟩ := countable_iff_exists_injOn.1 hD
  have := hSd.to_subtype
  let ψ : C(S, ℝ) := ⟨extend (fun α ↦ (⟨x α, hxS α⟩ : S)) (fun α ↦ (n α : ℝ)) 0,
    continuous_of_discreteTopology⟩
  obtain ⟨φ, hφ⟩ := ψ.exists_restrict_eq hS
  have hφx (α) : φ (x α) = n α := by
    have h1 : φ (x α) = ψ ⟨x α, hxS α⟩ := DFunLike.congr_fun hφ ⟨x α, hxS α⟩
    have h2 : Injective fun α ↦ (⟨x α, hxS α⟩ : S) := fun α β h ↦ hx (congrArg Subtype.val h)
    exact h1.trans (h2.extend_apply (fun α ↦ (n α : ℝ)) 0 α)
  have h (α : D) : ∃ f : C(X, ℝ), EqOn f 0 ({y | 1 / 3 ≤ |φ y - n α|} ∪ A α) ∧
      EqOn f 1 {x α} ∧ ∀ y, f y ∈ Icc (0 : ℝ) 1 := by
    refine exists_continuous_zero_one_of_isClosed
      ((isClosed_le continuous_const (by fun_prop)).union (hA α).isClosed) isClosed_singleton
      (disjoint_singleton_right.2 ?_)
    rintro (h | h)
    · have h' : (1 : ℝ) / 3 ≤ |φ (x α) - n α| := h
      rw [hφx, sub_self, abs_zero] at h'
      norm_num at h'
    · exact hxA α h
  choose f hf0 hf1 hf using h
  have hclose (α : D) (y) (h : f α y ≠ 0) : |φ y - n α| < 1 / 3 := by
    by_contra h'
    exact h (hf0 α (.inl (not_lt.1 h')))
  have huniq (α β : D) (y) (hα : |φ y - n α| < 1 / 2) (hβ : |φ y - n β| < 1 / 2) : α = β := by
    refine Subtype.ext (hn α.property β.property ?_)
    rw [abs_lt] at hα hβ
    have h1 : (n α : ℝ) < n β + 1 := by linarith
    have h2 : (n β : ℝ) < n α + 1 := by linarith
    norm_cast at h1 h2
    omega
  refine ⟨fun α ↦ f α, fun α y ↦ hf α y, fun α ↦ hf1 α rfl, fun α y hy ↦ hf0 α (.inr hy),
    fun α β y hα hβ ↦ huniq α β y ((hclose α y hα).trans (by norm_num))
      ((hclose β y hβ).trans (by norm_num)), fun y ε hε ↦ ?_⟩
  have h1 : ∀ᶠ z in 𝓝 y, |φ z - φ y| < 1 / 6 := by
    have : Continuous fun z ↦ |φ z - φ y| := by fun_prop
    exact this.continuousAt.eventually_lt continuousAt_const (by simp)
  have h2 : ∀ᶠ z in 𝓝 y, ∀ α : D, |φ y - n α| < 1 / 2 → |f α z - f α y| ≤ ε := by
    by_cases h : ∃ α : D, |φ y - n α| < 1 / 2
    · obtain ⟨α, hα⟩ := h
      have : Continuous fun z ↦ |f α z - f α y| := by fun_prop
      filter_upwards [this.continuousAt.eventually_lt continuousAt_const
        (show |f α y - f α y| < ε by simpa using hε)] with z hz β hβ
      exact huniq α β y hα hβ ▸ hz.le
    · push Not at h
      exact .of_forall fun z α hα ↦ absurd hα (not_lt.2 (h α))
  filter_upwards [h1, h2] with z hz1 hz2 α
  by_cases hα : |φ y - n α| < 1 / 2
  · exact hz2 α hα
  · have h3 : f α y = 0 := by
      by_contra h
      exact hα ((hclose α y h).trans (by norm_num))
    have h4 : f α z = 0 := by
      by_contra h
      refine hα ?_
      have := hclose α z h
      rw [abs_lt] at this hz1 ⊢
      constructor <;> linarith [this.1, this.2, hz1.1, hz1.2]
    rw [h3, h4, sub_self, abs_zero]
    exact hε.le

private theorem countable_of_isClosed {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CountablyTightSpace G] {ι : X → G} (hι : IsEmbedding ι)
    (hext : Extends ι) (hX : ∀ x : X, ¬ IsOpen ({x} : Set X)) {S : Set X} (hS : IsClosed S)
    (hSd : IsDiscrete S) : S.Countable := by
  by_contra hSc
  obtain ⟨x, hx, hxS⟩ : ∃ x : OmegaOne → X, Injective x ∧ ∀ α, x α ∈ S := by
    have h1 : Cardinal.mk OmegaOne ≤ Cardinal.mk S := by
      have h2 : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
        change Cardinal.mk (Ordinal.omega 1).ToType = _
        rw [Cardinal.mk_toType, Ordinal.card_omega]
      rw [h2, ← Cardinal.succ_aleph0]
      exact Order.succ_le_of_lt
        (not_le.1 fun h ↦ hSc (Cardinal.le_aleph0_iff_set_countable.1 h))
    obtain ⟨j⟩ := h1
    exact ⟨fun α ↦ (j α).val, Subtype.val_injective.comp j.injective, fun α ↦ (j α).property⟩
  have hA (α) : ∃ a : ℕ → X, (∀ i, a i ≠ x α) ∧ ∀ W ∈ 𝓝 (x α), ∃ i, a i ∈ W := by
    have h1 : x α ∈ closure {x α}ᶜ := by
      by_contra h
      refine hX (x α) ?_
      rw [closure_compl, mem_compl_iff, not_not, ← singleton_subset_iff] at h
      exact subset_interior_iff_isOpen.1 h
    have h2 : ι (x α) ∈ closure (ι '' {x α}ᶜ) := image_closure_subset_closure_image hι.continuous
      ⟨_, h1, rfl⟩
    obtain ⟨C, hCs, hCc, hC⟩ := CountablyTightSpace.out _ _ h2
    have hne : C.Nonempty := closure_nonempty_iff.1 ⟨_, hC⟩
    obtain ⟨c, rfl⟩ := hCc.exists_eq_range hne
    choose a ha hac using fun i ↦ hCs ⟨i, rfl⟩
    refine ⟨a, ha, fun W hW ↦ ?_⟩
    obtain ⟨V, hV, hVW⟩ := mem_nhds_induced ι _ W |>.1 (hι.eq_induced ▸ hW)
    obtain ⟨_, hv, i, rfl⟩ := mem_closure_iff_nhds.1 hC V hV
    exact ⟨i, hVW (by rw [mem_preimage, hac]; exact hv)⟩
  choose a hax ha using hA
  let d (α : OmegaOne) (i : ℕ) : G := ι (a α i) * (ι (x α))⁻¹
  have hd (α) (W) (hW : W ∈ 𝓝 (1 : G)) : ∃ i, d α i ∈ W := by
    have h1 : Continuous fun y ↦ ι y * (ι (x α))⁻¹ := hι.continuous.mul continuous_const
    exact ha α _ (h1.continuousAt.preimage_mem_nhds (by simpa using hW))
  obtain ⟨e, he⟩ := exists_injections
  let E : Set G := {w | ∃ α β i, α < β ∧ i ≤ e α β ∧ w = d α i * d β i ^ 2}
  obtain ⟨C, hCE, hCc, hC⟩ := CountablyTightSpace.out E 1 (mem_closure_iff_nhds.2 fun V hV ↦ by
    obtain ⟨α, β, i, h1, h2, h3⟩ := exists_close he d hd hV
    exact ⟨_, h3, α, β, i, h1, h2, rfl⟩)
  have hCE' : ∀ w ∈ C, ∃ α β i, α < β ∧ i ≤ e α β ∧ w = d α i * d β i ^ 2 := fun w hw ↦ hCE hw
  choose! A B I hAB hI hw using hCE'
  have hDc := (hCc.image A).union (hCc.image B)
  obtain ⟨g, hg⟩ := exists_dominating e hDc
  obtain ⟨f, hf, hf1, hf0, hfu, hfc⟩ := exists_functions hS hSd hx hxS hDc
    (fun α ↦ a α '' Iio (g α)) (fun α ↦ (finite_Iio _).image _)
    (by rintro α ⟨i, -, h⟩; exact hax α i h)
  have hfx {α β : (A '' C ∪ B '' C : Set OmegaOne)} (h : α ≠ β) : f α (x β) = 0 := by
    by_contra h'
    exact h (hfu α β _ h' (by rw [hf1]; exact one_ne_zero))
  obtain ⟨F, hF, hF'⟩ := hext.exists_family f 1 (fun α y ↦ abs_le.2
    ⟨by linarith [(hf α y).1], (hf α y).2⟩) hfc
  obtain ⟨w, hwF, hwC⟩ := mem_closure_iff_nhds.1 hC _ (hF' 1 (1 / 2) (by norm_num))
  have hwF' (α) : |(F α w).toAdd| < 1 / 2 := by
    have := hwF α
    rwa [map_one, toAdd_one, sub_zero] at this
  let α : (A '' C ∪ B '' C : Set OmegaOne) := ⟨A w, .inl ⟨w, hwC, rfl⟩⟩
  let β : (A '' C ∪ B '' C : Set OmegaOne) := ⟨B w, .inr ⟨w, hwC, rfl⟩⟩
  have hαβ : α ≠ β := fun h ↦ (hAB w hwC).ne (congrArg Subtype.val h)
  have hval (γ) : (F γ w).toAdd = f γ (a α (I w)) - f γ (x α) +
      2 * (f γ (a β (I w)) - f γ (x β)) := by
    conv_lhs => rw [hw w hwC]
    simp only [d, map_mul, map_pow, map_inv, toAdd_mul, toAdd_pow, toAdd_inv, hF]
    simp only [α, β, nsmul_eq_mul, Nat.cast_ofNat]
    ring
  have h1 := hwF' α
  have h2 := hwF' β
  rw [hval, hf1, hfx hαβ, abs_lt] at h1
  rw [hval, hf1, hfx hαβ.symm, abs_lt] at h2
  have h3 := (hf β (a α (I w))).2
  have h4 : f β (a β (I w)) ≠ 0 := fun h ↦ by linarith [h2.1]
  have h5 : f α (a β (I w)) = 0 := by
    by_contra h
    exact hαβ (hfu _ _ _ h h4)
  rcases hg _ α.property _ β.property (Subtype.coe_injective.ne hαβ) with h | h
  · have h6 : f α (a α (I w)) = 0 := hf0 α _ ⟨I w, (hI w hwC).trans_lt h, rfl⟩
    linarith [h1.1]
  · exact h4 (hf0 β _ ⟨I w, (hI w hwC).trans_lt h, rfl⟩)

/-- TBE-OP-3933: a normal `T₁` space without isolated points that is a countable union of closed
discrete subspaces and has a countably tight free topological group is cosmic. -/
public theorem op3933 : NormalSigmaClosedDiscreteCrowdedCountablyTightFreeGroupCosmic := by
  intro X G _ _ _ ι _ _ ⟨D, hD, hD'⟩ hX ⟨h1, _, h2, h3⟩ _
  have hc : Countable X := countable_univ_iff.1 (hD ▸ countable_iUnion fun n ↦
    countable_of_isClosed h2 (fun H _ _ h h' f hf ↦ (h3 H h h' f hf).exists) hX (hD' n).1 (hD' n).2)
  refine ⟨inferInstance, inferInstance, range fun x : X ↦ {x}, countable_range _, fun U _ x hx ↦
    ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.2 hx⟩⟩

end TopologyByExample.OpenProblems.Resolved.NormalTight
