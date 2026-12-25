/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CompactHereditaryCardinals
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle001
import TopologyByExample.OpenProblems.Resolved.NormalDense
import TopologyByExample.OpenProblems.Resolved.PlaneMatching
import TopologyByExample.OpenProblems.Resolved.SpreadPowers

/-!
# Perfect normality of squares of function spaces under the Continuum Hypothesis

A perfectly normal space which satisfies the countable chain condition and has a base of at most
continuum many sets contains no uncountable discrete subspace, if `2 ^ ℵ₁` is greater than the
continuum: otherwise it contains an uncountable closed discrete set, every subset of which is cut
out by the closure of an open set, and there are at most continuum many such closures. Under the
Continuum Hypothesis this applies to `C_p(X)` for `X` of size at most continuum. So the space `X`
for which `C_p(X)` is hereditarily Lindelöf and `C_p(X) × C_p(X)` contains an uncountable
discrete subspace shows that perfect normality of `C_p(X)` does not pass to the square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpSquarePerfectCH

open TkachukCpOpenProblems NormalDense

section General

variable {Z P : Type} [TopologicalSpace Z] {O : P → Set Z}

private theorem countable_of_isDiscrete [T1Space Z] [PerfectlyNormalSpace Z]
    (hccc : ∀ S : Set (Set Z), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hO : ∀ p, IsOpen (O p)) (hb : ∀ U, IsOpen U → ∀ z ∈ U, ∃ p, z ∈ O p ∧ O p ⊆ U)
    (hP : #P ≤ 𝔠) (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) {D : Set Z} (hD : IsDiscrete D) :
    D.Countable := by
  choose! V hV hVD using isDiscrete_iff_forall_mem_exists_isOpen.1 hD
  have hG : IsOpen (⋃ d ∈ D, V d) := isOpen_biUnion fun d hd ↦ hV d hd
  obtain ⟨T, hT, hTc, he⟩ := PerfectlyNormalSpace.closed_gdelta hG.isClosed_compl
  by_contra hn
  obtain ⟨t, ht, hE⟩ : ∃ t ∈ T, ¬ (D ∩ tᶜ).Countable := by
    by_contra! h
    refine hn ((hTc.biUnion h).mono fun d hd ↦ ?_)
    have h1 : d ∉ ⋂₀ T := by
      rw [← he]
      exact fun h ↦ h (mem_iUnion₂.2 ⟨d, hd, ((hVD d hd).ge rfl).1⟩)
    simp only [mem_sInter, not_forall] at h1
    obtain ⟨t, ht, hdt⟩ := h1
    exact mem_iUnion₂.2 ⟨t, ht, hd, hdt⟩
  set E := D ∩ tᶜ
  have hcl (A : Set Z) (hA : A ⊆ E) : IsClosed A := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    have hxt : x ∈ tᶜ := closure_minimal (hA.trans inter_subset_right)
      (hT t ht).isClosed_compl hx
    have hxG : x ∈ ⋃ d ∈ D, V d := by
      by_contra h
      have : x ∈ ⋂₀ T := by
        rw [← he]
        exact h
      exact hxt (this t ht)
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 hxG
    have h1 : V d ∩ A ⊆ {d} := fun y hy ↦ (hVD d hd).le ⟨hy.1, (hA hy.2).1⟩
    have h2 : x ∈ closure (V d ∩ A) := (hV d hd).inter_closure ⟨hxd, hx⟩
    have h3 : x = d := by simpa only [closure_singleton, mem_singleton_iff] using closure_mono h1 h2
    obtain ⟨y, hy⟩ := closure_nonempty_iff.1 ⟨x, h2⟩
    rw [h3, ← show y = d from h1 hy]
    exact hy.2
  have hcode (A : Set E) : ∃ s : ℕ → Option P,
      ∀ e : E, e ∈ A ↔ e.val ∈ closure (⋃ n, (s n).elim ∅ O) := by
    have hd : Disjoint ((↑) '' A : Set Z) ((↑) '' Aᶜ : Set Z) :=
      (disjoint_image_iff Subtype.val_injective).2 disjoint_compl_right
    obtain ⟨U, W, hU, hW, hAU, hAW, hUW⟩ := normal_separation
      (hcl ((↑) '' A) (Subtype.coe_image_subset _ _))
      (hcl ((↑) '' Aᶜ) (Subtype.coe_image_subset _ _)) hd
    obtain ⟨s, hs⟩ := closure_code hccc hO hb hU
    refine ⟨s, fun e ↦ ?_⟩
    rw [hs]
    refine ⟨fun h ↦ subset_closure (hAU ⟨e, h, rfl⟩), fun h ↦ ?_⟩
    by_contra hn
    exact (hUW.closure_left hW).ne_of_mem h (hAW ⟨e, hn, rfl⟩) rfl
  choose s hs using hcode
  have hinj : Function.Injective s := fun A B h ↦ by
    ext e
    rw [hs, hs, h]
  have h1 : #(Set E) ≤ 𝔠 := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_pi, prod_const, lift_id, lift_id, mk_nat, mk_option]
    refine (power_le_power_right (add_le_of_le aleph0_le_continuum hP
      (one_le_aleph0.trans aleph0_le_continuum))).trans_eq continuum_power_aleph0
  have h2 : ℵ₁ ≤ #E := by
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (not_le.1 fun h ↦ hE (mk_le_aleph0_iff.1 h |>.to_set))
  rw [mk_set] at h1
  exact ((cantor (ℵ₁ : Cardinal.{0})).trans_le
    ((power_le_power_left two_ne_zero h2).trans h1)).ne hCH.symm

end General

section FunctionSpaces

variable {X : Type} [TopologicalSpace X]

private theorem t35Space_cp : T35Space (CpSpace X) :=
  inferInstanceAs (T35Space {f : X → ℝ // Continuous f})

private abbrev Code (X : Type) := Σ F : Finset X, F → countableBasis ℝ

private def cyl (p : Code X) : Set (CpSpace X) := {f | ∀ x : p.1, f.val x.val ∈ (p.2 x).val}

private theorem isOpen_cyl (p : Code X) : IsOpen (cyl p) := by
  have : cyl p = ⋂ x : p.1, (fun f : CpSpace X ↦ f.val x.val) ⁻¹' (p.2 x).val := by
    ext f
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage]
  rw [this]
  exact isOpen_iInter_of_finite fun x ↦
    (isOpen_of_mem_countableBasis (p.2 x).property).preimage
      (Solutions.TbeOp3534.continuous_eval x.val)

private theorem exists_cyl {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X} (hf : f ∈ U) :
    ∃ p, f ∈ cyl p ∧ cyl p ⊆ U := by
  obtain ⟨F, w, hw, hs⟩ := Solutions.TbeOp3534.exists_finset_of_isOpen hU hf
  choose B hB hfB hBw using fun x : F ↦
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open (hw _ x.property).2 (hw _ x.property).1
  exact ⟨⟨F, fun x ↦ ⟨B x, hB x⟩⟩, hfB, fun g hg ↦ hs g fun x hx ↦ hBw ⟨x, hx⟩ (hg ⟨x, hx⟩)⟩

omit [TopologicalSpace X] in
private theorem mk_code (hX : #X ≤ 𝔠) : #(Code X) ≤ 𝔠 := by
  have h1 : #(Finset X) ≤ 𝔠 := by
    cases finite_or_infinite X
    · exact mk_le_aleph0.trans aleph0_le_continuum
    · rwa [mk_finset_of_infinite]
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans (mul_le_of_le aleph0_le_continuum h1
    (ciSup_le' fun F ↦ mk_le_aleph0.trans aleph0_le_continuum))

private theorem ccc_square [T35Space X] (S : Set (Set (CpSpace X × CpSpace X)))
    (hS : ∀ U ∈ S, IsOpen U ∧ U.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  have h1 : IsDenseInducing (Subtype.val : CpSpace X → X → ℝ) := by
    refine ⟨⟨rfl⟩, ?_⟩
    refine (PointwiseFunctionSpace.denseRange_toFun (X := X) (Y := ℝ)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  refine ccc_of_isDenseInducing (h1.prodMap h1) ?_ S hS hd
  refine ccc_of_continuous_denseRange (X := X → ℝ × ℝ)
    (f := fun g ↦ (fun x ↦ (g x).1, fun x ↦ (g x).2)) (by fun_prop) ?_ ccc_pi_of_separable
  exact Function.Surjective.denseRange fun p ↦ ⟨fun x ↦ (p.1 x, p.2 x), rfl⟩

end FunctionSpaces

/-- **TBE-OP-0842**, negative answer under the Continuum Hypothesis. -/
theorem op0842 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ CpPerfectlyNormalSquarePerfectlyNormal := fun h ↦ by
  obtain ⟨c, hc⟩ := PlaneColoring.exists_matrixColor hCH
  have := PlaneSpace.hereditarilyLindelof hc
  have := t35Space_cp (X := PlaneSpace.carrier c)
  have := h (PlaneSpace.carrier c) inferInstance SpreadPowers.perfectlyNormalSpace
  obtain ⟨D, hD, hn⟩ := PlaneSpace.exists_discrete_square c
  have hX : #(PlaneSpace.carrier c) ≤ 𝔠 := by
    have h1 : Function.Surjective fun p : OmegaOne × (ℝ × ℝ) ↦ PlaneSpace.point c p.1 p.2 :=
      fun x ↦ by
        obtain ⟨i, t, h⟩ := PlaneSpace.point_exists c x
        exact ⟨(i, t), h⟩
    have h2 : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
    refine (mk_le_of_surjective h1).trans ?_
    simp only [mk_prod, lift_id, h2, mk_real, ← hCH, continuum_mul_self, le_refl]
  refine hn (countable_of_isDiscrete (P := Code _ × Code _)
    (O := fun p ↦ cyl p.1 ×ˢ cyl p.2) ccc_square
    (fun p ↦ (isOpen_cyl _).prod (isOpen_cyl _)) (fun U hU z hz ↦ ?_) ?_ hCH hD)
  · obtain ⟨A, B, hA, hB, h1, h2, h3⟩ := isOpen_prod_iff.1 hU z.1 z.2 hz
    obtain ⟨p, hp, hpA⟩ := exists_cyl hA h1
    obtain ⟨q, hq, hqB⟩ := exists_cyl hB h2
    exact ⟨(p, q), ⟨hp, hq⟩, (prod_mono hpA hqB).trans h3⟩
  · simp only [mk_prod, lift_id]
    exact mul_le_of_le aleph0_le_continuum (mk_code hX) (mk_code hX)

end TopologyByExample.OpenProblems.Resolved.CpSquarePerfectCH

end
