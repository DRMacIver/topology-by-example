/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexes.Bundle03
import all TopologyByExample.Theorems.CWComplexes.Bundle03
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
import all TopologyByExample.Theorems.General.Bundle19
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.PiBase.Bundle02

/-!
# `TopologyByExample.Theorems.PiBase.Bundle03`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.PiWellBased
section _Consolidated_001

/-!
# Countable neighbourhood traces in well-based spaces and P-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem small_trace {x : X}
    (h : ∀ {I : Type u} [Countable I] (U : I → Set X), (∀ i, U i ∈ 𝓝 x) → ⋂ i, U i ∈ 𝓝 x)
    {s : Set X} (hc : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  let A := s \ (𝓝 x).ker
  have := (hc.mono (show A ⊆ s from sdiff_subset)).to_subtype
  have he (y : A) : ∃ U ∈ 𝓝 x, y.val ∉ U := by
    simpa [Filter.mem_ker] using y.property.2
  choose U hu hy using he
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ s ∩ (𝓝 x).ker) := by
    refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
    · obtain ⟨W, hw, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
      exact ⟨(), trivial, fun _ ha ↦ hs ⟨Filter.mem_ker.mp ha.2 _ hw, ha.1⟩⟩
    · rintro ⟨_, _, hs⟩
      refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, h U hu, fun y ha ↦ hs ⟨ha.2, ?_⟩⟩
      by_contra hn
      exact hy ⟨y, ha.2, hn⟩ (mem_iInter.mp ha.1 _)
  exact hb.isCountablyGenerated

/-- A well-ordered base is countably generated or closed under countable intersections
after passing to the neighbourhood filter. -/
theorem RadialMore.WellBased.alphaOne [RadialMore.WellBased X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  by_cases h : (𝓝 x).IsCountablyGenerated
  · infer_instance
  exact small_trace (fun U hu ↦ RadialMore.inter (RadialMore.WellBased.out x) h hu) hc

/-- Countable intersections of open sets suffice for simultaneous diagonalisation. -/
theorem PSpace.alphaOne [PSpace X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  refine small_trace ?_ hc
  intro I _ U hu
  choose V hv ho hx using fun i ↦ mem_nhds_iff.mp (hu i)
  exact mem_of_superset ((PSpace.isOpen_iInter V ho).mem_nhds (mem_iInter.mpr hx)) (iInter_mono hv)

/-- In an R₀ space of countable π-character, a well-ordered local base can be thinned
to a countable one. -/
theorem RadialMore.WellBased.firstCountable [RadialMore.WellBased X]
    [CountablePiCharacter X] [R0Space X] : FirstCountableTopology X where
  nhds_generated_countable x := by
    by_contra hn
    obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out x
    have := hc.to_subtype
    have he (b : B) : ∃ U ∈ 𝓝 x, ¬ b.val ⊆ U := by
      by_contra! h
      obtain ⟨hopen, y, hy⟩ := ho _ b.property
      have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (by
        rw [R0Space.closure_singleton]
        exact Filter.mem_ker.mpr fun V hv ↦ h V hv hy)
      have hx := hxy.mem_open hopen hy
      have ha : (𝓝 x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ b.val) :=
        hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ⟨(), trivial, h U hu⟩,
          fun ⟨_, _, hs⟩ ↦ mem_of_superset (hopen.mem_nhds hx) hs⟩
      exact hn ha.isCountablyGenerated
    choose U hu hmiss using he
    obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp
      (RadialMore.inter (RadialMore.WellBased.out x) hn hu)
    obtain ⟨b, hB, hs⟩ := hb _ hvo hx
    exact hmiss ⟨b, hB⟩ (hs.trans (hv.trans (iInter_subset U _)))

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiWhitehead
section _Consolidated_002

/-!
# Contractions of weakly contractible CW complexes

The gluing step adapts the finite argument in CWWhiteheadContractible, written
by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric ContinuousMap
open scoped unitInterval

namespace TopologyByExample.WeakCW

variable {X : Type*} [TopologicalSpace X]
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

private noncomputable def directions (e : E ≃L[ℝ] F) :
    C(sphere (0 : E) 1, sphere (0 : F) 1) := by
  have hn (x : sphere (0 : E) 1) : e x ≠ 0 := by
    rw [map_ne_zero_iff _ e.injective]
    exact norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp x.property).trans_ne one_ne_zero)
  exact ⟨fun x ↦ ⟨‖e x‖⁻¹ • e x, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_norm,
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hn x))])⟩,
    (Continuous.smul ((e.continuous.comp continuous_subtypeVal).norm.inv₀
      (fun x ↦ norm_ne_zero_iff.mpr (hn x)))
        (e.continuous.comp continuous_subtypeVal)).subtype_mk _⟩

private theorem dir_inv (e : E ≃L[ℝ] F) (x : sphere (0 : E) 1) :
    directions e.symm (directions e x) = x := by
  have hn : e x ≠ 0 := by
    rw [map_ne_zero_iff _ e.injective]
    exact norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp x.property).trans_ne one_ne_zero)
  apply Subtype.ext
  change ‖e.symm (‖e x‖⁻¹ • e x)‖⁻¹ • e.symm (‖e x‖⁻¹ • e x) = x.val
  rw [map_smul, e.symm_apply_apply, norm_smul, Real.norm_eq_abs, abs_inv, abs_norm,
    mem_sphere_zero_iff_norm.mp x.property, mul_one, inv_inv,
    smul_inv_smul₀ (norm_ne_zero_iff.mpr hn)]

private theorem extend [FiniteDimensional ℝ E] {n : ℕ} (hn : Module.finrank ℝ E = n + 1)
    (h : LocalHomotopy.WeakContractible X) (f : C(sphere (0 : E) 1, X)) :
    ∃ g : C(closedBall (0 : E) 1, X), ∀ x : sphere (0 : E) 1,
      g ⟨x.val, sphere_subset_closedBall x.property⟩ = f x := by
  let e : E ≃L[ℝ] EuclideanSpace ℝ (Fin (n + 1)) :=
    ContinuousLinearEquiv.ofFinrankEq (by simpa using hn)
  obtain ⟨c, ⟨H⟩⟩ := h.2 n (f.comp (directions e.symm))
  let S := sphere (0 : E) 1
  let B := closedBall (0 : E) 1
  have norm (p : I × S) : ‖p.1.val • p.2.val‖ = p.1.val := by
    rw [norm_smul, mem_sphere_zero_iff_norm.mp p.2.property, mul_one, Real.norm_eq_abs,
      abs_of_nonneg p.1.property.1]
  let q : C(I × S, B) := ⟨fun p ↦ ⟨p.1.val • p.2.val,
    mem_closedBall_zero_iff.mpr ((norm p).le.trans p.1.property.2)⟩, by fun_prop⟩
  have hq : IsQuotientMap q := by
    apply q.continuous.isClosedMap.isQuotientMap q.continuous
    intro y
    by_cases hy : y.val = 0
    · let v : EuclideanSpace ℝ (Fin (n + 1)) := EuclideanSpace.single 0 1
      have hv : v ∈ sphere 0 1 := mem_sphere_zero_iff_norm.mpr (by simp [v])
      refine ⟨(0, directions e.symm ⟨v, hv⟩), Subtype.ext ?_⟩
      simp [q, hy]
    have hn' := norm_ne_zero_iff.mpr hy
    let z : S := ⟨‖y.val‖⁻¹ • y.val, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_norm, inv_mul_cancel₀ hn'])⟩
    exact ⟨(⟨‖y.val‖, norm_nonneg _, mem_closedBall_zero_iff.mp y.property⟩, z),
      Subtype.ext (smul_inv_smul₀ hn' _)⟩
  let g : C(I × S, X) := ⟨fun p ↦ H (unitInterval.symm p.1, directions e p.2), by fun_prop⟩
  have hg : Function.FactorsThrough g q := by
    rintro ⟨s, x⟩ ⟨t, y⟩ hxy
    have heq : s.val • x.val = t.val • y.val := congrArg Subtype.val hxy
    have hst : s = t := Subtype.ext ((norm (s, x)).symm.trans
      ((congrArg (‖·‖) heq).trans (norm (t, y))))
    subst t
    by_cases hs : s.val = 0
    · have hs' : s = 0 := Subtype.ext hs
      subst s
      simp [g]
    have heq' : x = y := Subtype.ext (smul_right_injective E hs heq)
    rw [heq']
  refine ⟨hq.lift g hg, fun x ↦ ?_⟩
  have eq := DFunLike.congr_fun (hq.lift_comp g hg) (1, x)
  have hx : q (1, x) = ⟨x.val, sphere_subset_closedBall x.property⟩ := by
    apply Subtype.ext
    simp [q]
  rw [comp_apply, hx] at eq
  simpa [g, dir_inv] using eq

private noncomputable def time (s : ℝ) : I :=
  ⟨min 1 (max 0 ((s + 1) / 2)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

private theorem cont_time : Continuous time := by unfold time; fun_prop

private def coord (t : I) := 2 * t.val - 1

private theorem time_coord (t : I) : time (coord t) = t := by
  apply Subtype.ext
  change min 1 (max 0 ((2 * t.val - 1 + 1) / 2)) = t.val
  rw [show (2 * t.val - 1 + 1) / 2 = t.val by ring, max_eq_right t.property.1,
    min_eq_right t.property.2]

private theorem fill (h : LocalHomotopy.WeakContractible X) (c : X)
    (n : ℕ) (f : (Fin n → ℝ) → X) (hf : ContinuousOn f (closedBall 0 1))
    (g : I × (Fin n → ℝ) → X) (hg : ContinuousOn g (univ ×ˢ sphere 0 1))
    (h0 : ∀ v ∈ sphere 0 1, g (0, v) = f v)
    (h1 : ∀ v ∈ sphere 0 1, g (1, v) = c) :
    ∃ G : I × (Fin n → ℝ) → X, ContinuousOn G (univ ×ˢ closedBall 0 1) ∧
      (∀ v ∈ closedBall 0 1, G (0, v) = f v) ∧
      (∀ v ∈ closedBall 0 1, G (1, v) = c) ∧
      ∀ t, ∀ v ∈ sphere 0 1, G (t, v) = g (t, v) := by
  classical
  let D := Fin n → ℝ
  let S := sphere (0 : ℝ × D) 1
  let B := closedBall (0 : ℝ × D) 1
  let b (p : ℝ × D) := if p.1 = -1 then f p.2 else if p.1 = 1 then c else g (time p.1, p.2)
  have side (p : ℝ × D) (hp : p.2 ∈ sphere 0 1) : b p = g (time p.1, p.2) := by
    unfold b
    split_ifs with h' h'
    · rw [h', show time (-1) = 0 by ext; norm_num [time], h0 _ hp]
    · rw [h', show time 1 = 1 by ext; norm_num [time], h1 _ hp]
    rfl
  have hb : ContinuousOn b S := by
    have hl : ContinuousOn b ({-1} ×ˢ closedBall (0 : D) 1) := by
      refine (hf.comp (s := ({-1} : Set ℝ) ×ˢ closedBall (0 : D) 1)
        continuousOn_snd fun _ h' ↦ h'.2).congr ?_
      intro p hp
      simp [b, show p.1 = -1 from hp.1]
    have hr : ContinuousOn b ({1} ×ˢ (univ : Set D)) := by
      refine (continuousOn_const (c := c)).congr ?_
      intro p hp
      norm_num [b, show p.1 = 1 from hp.1]
    have hs : ContinuousOn b (univ ×ˢ sphere (0 : D) 1) := by
      refine (hg.comp (s := (univ : Set ℝ) ×ˢ sphere (0 : D) 1)
        ((cont_time.comp continuous_fst).prodMk continuous_snd).continuousOn
        (fun _ hp ↦ ⟨trivial, hp.2⟩)).congr fun p hp ↦ side p hp.2
    refine ((hl.union_of_isClosed hr (isClosed_singleton.prod isClosed_closedBall)
      (isClosed_singleton.prod isClosed_univ)).union_of_isClosed hs
        ((isClosed_singleton.prod isClosed_closedBall).union
          (isClosed_singleton.prod isClosed_univ))
        (isClosed_univ.prod isClosed_sphere)).mono ?_
    intro p hp
    have he := mem_sphere_zero_iff_norm.mp hp
    rw [Prod.norm_def, Real.norm_eq_abs] at he
    rcases le_total |p.1| ‖p.2‖ with hl' | hr'
    · rw [max_eq_right hl'] at he
      exact Or.inr ⟨trivial, mem_sphere_zero_iff_norm.mpr he⟩
    rw [max_eq_left hr'] at he
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp he with h' | h'
    · exact Or.inl (Or.inr ⟨h', trivial⟩)
    exact Or.inl (Or.inl ⟨h', mem_closedBall_zero_iff.mpr (hr'.trans he.le)⟩)
  have hn : Module.finrank ℝ (ℝ × D) = n + 1 := by simp [D, Module.finrank_prod, Nat.add_comm]
  obtain ⟨G, hG⟩ := extend hn h ⟨_, continuousOn_iff_continuous_domRestrict.mp hb⟩
  let q (p : I × D) := (coord p.1, p.2)
  have hq (p : I × D) (hp : p.2 ∈ closedBall 0 1) : q p ∈ B := by
    rw [show B = closedBall (0 : ℝ × D) 1 from rfl, mem_closedBall_zero_iff, Prod.norm_def]
    refine max_le ?_ (mem_closedBall_zero_iff.mp hp)
    change ‖2 * p.1.val - 1‖ ≤ 1
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> linarith [p.1.property.1, p.1.property.2]
  let H (p : I × D) := if a : q p ∈ B then G ⟨q p, a⟩ else c
  have eq (p : I × D) (hp : q p ∈ S) : H p = b (q p) := by
    unfold H
    rw [dite_eq_left (sphere_subset_closedBall hp)]
    exact hG ⟨q p, hp⟩
  refine ⟨H, ?_, ?_, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    let Q : (univ ×ˢ closedBall (0 : D) 1 : Set (I × D)) → B :=
      fun p ↦ ⟨q p.val, hq _ p.property.2⟩
    have hQ : Continuous Q := by unfold Q q coord; fun_prop
    exact (G.continuous.comp hQ).congr fun p ↦ by
      change G (Q p) = H p.val
      unfold H
      rw [dite_eq_left (hq p.val p.property.2)]
  · intro v hv
    rw [eq _ (by
      apply mem_sphere_zero_iff_norm.mpr
      rw [Prod.norm_def]
      simpa [q, coord] using max_eq_left (mem_closedBall_zero_iff.mp hv))]
    simp [b, q, coord]
  · intro v hv
    rw [eq _ (by
      apply mem_sphere_zero_iff_norm.mpr
      rw [Prod.norm_def]
      norm_num [q, coord, max_eq_left (mem_closedBall_zero_iff.mp hv)])]
    norm_num [b, q, coord]
  intro t v hv
  have hs : q (t, v) ∈ S := by
    have hle := mem_closedBall_zero_iff.mp (hq (t, v) (sphere_subset_closedBall hv))
    apply mem_sphere_zero_iff_norm.mpr
    exact le_antisymm hle ((mem_sphere_zero_iff_norm.mp hv).ge.trans (norm_snd_le (q (t, v))))
  rw [eq _ hs, side _ hv]
  simp only [q, time_coord]

open TopologyByExample.CWComplexes

section Glue

variable [T2Space X] [cw : Topology.CWComplex (univ : Set X)]

private theorem glue (S : Set X) (H : I × X → X)
    (cells : ∀ n (i : cw.cell n), (S ∩ cwOpenCell n i).Nonempty →
      cwClosedCell n i ⊆ S ∧ ContinuousOn H (univ ×ˢ cwClosedCell n i)) :
    ContinuousOn H (univ ×ˢ S) := by
  classical
  have hc (x : X) (hx : x ∈ S) : Continuous (fun t ↦ H (t, x)) := by
    have hx' : x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i := by
      rw [show (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = univ from
        Topology.CWComplex.iUnion_openCell_eq_complex]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx'
    obtain ⟨_, h⟩ := cells n i ⟨x, hx, hi⟩
    exact h.comp_continuous (continuous_id.prodMk continuous_const)
      fun _ ↦ ⟨trivial,
        RelCWComplex.openCell_subset_closedCell (C := (univ : Set X)) (D := ∅) n i hi⟩
  let P (x : X) : C(I, X) := if h : x ∈ S then ⟨_, hc x h⟩ else ContinuousMap.const I x
  have he (x : X) (hx : x ∈ S) (t : I) : P x t = H (t, x) := by simp [P, hx]
  have hp : ContinuousOn P S := by
    rw [continuousOn_iff_isClosed]
    intro F hf
    refine ⟨S ∩ P ⁻¹' F, ?_, by ext; simp [and_comm]⟩
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n _ i ↦ ?_
    by_cases h : (S ∩ cwOpenCell n i).Nonempty
    · right
      obtain ⟨hs, hh⟩ := cells n i h
      let Q : C((cwClosedCell n i) × I, X) := ⟨fun p ↦ H (p.2, p.1.val),
        hh.comp_continuous (continuous_snd.prodMk (continuous_subtypeVal.comp continuous_fst))
          fun p ↦ ⟨trivial, p.1.property⟩⟩
      have hpc : ContinuousOn P (cwClosedCell n i) := by
        rw [continuousOn_iff_continuous_domRestrict]
        exact Q.curry.continuous.congr fun x ↦ ContinuousMap.ext fun t ↦
          (he _ (hs x.property) t).symm
      have eq : S ∩ P ⁻¹' F ∩ cwClosedCell n i = cwClosedCell n i ∩ P ⁻¹' F := by
        exact Set.ext fun x ↦ ⟨fun hx ↦ ⟨hx.2, hx.1.2⟩,
          fun hx ↦ ⟨⟨hs hx.1, hx.2⟩, hx.1⟩⟩
      rw [eq]
      exact hpc.preimage_isClosed_of_isClosed RelCWComplex.isClosed_closedCell hf
    · left
      have eq : S ∩ P ⁻¹' F ∩ cwOpenCell n i = ∅ :=
        eq_empty_of_forall_notMem fun x hx ↦ h ⟨x, hx.1.1, hx.2⟩
      rw [eq]
      exact isClosed_empty
  exact ((hp.comp continuousOn_snd (s := univ ×ˢ S) (fun _ h ↦ h.2)).eval
    continuousOn_fst).congr fun p h ↦ (he _ h.2 _).symm

private theorem on_skeleton (k : ℕ) (H : I × X → X)
    (cells : ∀ n ≤ k, ∀ i : cw.cell n, ContinuousOn H (univ ×ˢ cwClosedCell n i)) :
    ContinuousOn H (univ ×ˢ skeleton (X := X) k) := by
  refine glue _ _ fun n i h ↦ ?_
  obtain ⟨x, hx, hi⟩ := h
  obtain ⟨m, hm, hmx⟩ := mem_iUnion₂.mp hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hmx
  obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp (closedCell_subset_iUnion_openCell_le m j hj)
  obtain ⟨l, hl⟩ := mem_iUnion.mp hxr
  have hn : n ≤ k := by
    by_contra h'
    have hne : (⟨n, i⟩ : Σ n, cw.cell n) ≠ ⟨r, l⟩ :=
      fun eq ↦ h' ((congrArg Sigma.fst eq).le.trans (hr.trans hm))
    exact Set.disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne) hi hl
  exact ⟨fun _ h ↦ mem_iUnion₂.mpr ⟨n, hn, mem_iUnion.mpr ⟨i, h⟩⟩, cells n hn i⟩

end Glue

private def Good [cw : Topology.CWComplex (univ : Set X)] (c : X) (k : ℕ)
    (H : I × X → X) : Prop :=
  ContinuousOn H (univ ×ˢ skeleton (X := X) k) ∧
  (∀ x ∈ skeleton (X := X) k, H (0, x) = x) ∧
  (∀ x ∈ skeleton (X := X) k, H (1, x) = c)

-- The cellwise gluing argument is adapted from CWWhiteheadContractible.
private theorem advance [T2Space X] [hCW : Topology.CWComplex (univ : Set X)]
    (h : LocalHomotopy.WeakContractible X) (x₀ : X) (k : ℕ)
    (H : I × X → X) (hh : Good x₀ k H) :
    ∃ H', Good x₀ (k + 1) H' ∧ EqOn H' H (univ ×ˢ skeleton (X := X) k) := by
  obtain ⟨hH_cont, hH0, hH1⟩ := hh
  classical
  have hcell_ext : ∀ i : hCW.cell (k + 1),
      ∃ G : I × (Fin (k + 1) → ℝ) → X,
        ContinuousOn G (univ ×ˢ Metric.closedBall 0 1) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (0, v) = hCW.map (k + 1) i v) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (1, v) = x₀) ∧
        (∀ (t : I), ∀ v ∈ Metric.sphere 0 1, G (t, v) = H (t, hCW.map (k + 1) i v)) := fun i ↦ by
    refine fill h x₀ (k + 1)
      (hCW.map (k + 1) i) (hCW.continuousOn (k + 1) i)
      (fun p ↦ H (p.1, hCW.map (k + 1) i p.2)) ?_ ?_ ?_
    · refine hH_cont.comp
        (continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd
          (fun p hp ↦ Metric.sphere_subset_closedBall hp.2))) ?_
      rintro ⟨t, v⟩ ⟨_, hv⟩
      exact ⟨mem_univ t, cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩⟩
    · intro v hv
      exact hH0 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
    · intro v hv
      exact hH1 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
  choose G hG_cont hG0 hG1 hGS using hcell_ext
  let H' : I × X → X := fun p ↦
    if p.2 ∈ skeleton (X := X) k then H p
    else if h : ∃ i : hCW.cell (k + 1), p.2 ∈ cwOpenCell (k + 1) i then
      G h.choose (p.1, (hCW.map (k + 1) h.choose).symm p.2)
    else x₀
  have hdisj_sk : ∀ (i : hCW.cell (k + 1)) (x : X),
      x ∈ cwOpenCell (k + 1) i → x ∉ skeleton (X := X) k := by
    intro i x hxi hsk
    simp only [skeleton, mem_iUnion] at hsk
    obtain ⟨m, hm, j, hxj⟩ := hsk
    have hcov := closedCell_subset_iUnion_openCell_le m j hxj
    simp only [mem_iUnion] at hcov
    obtain ⟨r, hr, l, hxl⟩ := hcov
    have hne : (⟨k + 1, i⟩ : Σ n, hCW.cell n) ≠ ⟨r, l⟩ := by
      intro heq
      have : k + 1 = r := congrArg Sigma.fst heq
      omega
    exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne) hxi hxl
  have hH'_cell : ∀ (i : hCW.cell (k + 1)) (t : I) (v : Fin (k + 1) → ℝ),
      v ∈ Metric.closedBall 0 1 → H' (t, hCW.map (k + 1) i v) = G i (t, v) := by
    intro i t v hv
    by_cases hball : v ∈ Metric.ball (0 : Fin (k + 1) → ℝ) 1
    · have hopen : hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) i := ⟨v, hball, rfl⟩
      have hnot_sk : hCW.map (k + 1) i v ∉ skeleton (X := X) k := hdisj_sk i _ hopen
      have hex : ∃ j : hCW.cell (k + 1), hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) j := ⟨i, hopen⟩
      have huniq : hex.choose = i := by
        by_contra hne
        have hne' : (⟨k + 1, hex.choose⟩ : Σ n, hCW.cell n) ≠ ⟨k + 1, i⟩ := fun h ↦
          hne (eq_of_heq (Sigma.mk.inj h).2)
        exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne')
          hex.choose_spec hopen
      simp only [H', hnot_sk, ↓reduceIte, hex, ↓reduceDIte, huniq]
      have hv_src : v ∈ (hCW.map (k + 1) i).source := by rw [hCW.source_eq]; exact hball
      rw [(hCW.map (k + 1) i).left_inv hv_src]
    · have hsph : v ∈ Metric.sphere (0 : Fin (k + 1) → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      have hsk : hCW.map (k + 1) i v ∈ skeleton (X := X) k :=
        cellFrontier_subset_skeleton k i ⟨v, hsph, rfl⟩
      simp only [H', hsk, ↓reduceIte]
      exact (hGS i t v hsph).symm
  have hH'_cont_cell : ∀ i : hCW.cell (k + 1),
      ContinuousOn H' (univ ×ˢ cwClosedCell (k + 1) i) := by
    intro i
    let Φ : (I × (Fin (k + 1) → ℝ)) → I × X := fun p ↦ (p.1, hCW.map (k + 1) i p.2)
    have hΦ_cont : ContinuousOn Φ (univ ×ˢ Metric.closedBall 0 1) :=
      continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd fun _ hp ↦ hp.2)
    have hcomp_dom : IsCompact ((univ : Set I) ×ˢ Metric.closedBall (0 : Fin (k + 1) → ℝ) 1) :=
      isCompact_univ.prod (isCompact_closedBall 0 1)
    rw [continuousOn_iff_isClosed]
    intro F hF
    let S := Φ '' ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F)
    have hpre : (univ ×ˢ cwClosedCell (k + 1) i) ∩ H' ⁻¹' F = S := by
      ext ⟨t, x⟩
      constructor
      · rintro ⟨⟨_, ⟨v, hv, rfl⟩⟩, hxF⟩
        refine ⟨(t, v), ⟨⟨mem_univ t, hv⟩, ?_⟩, rfl⟩
        change G i (t, v) ∈ F
        rw [← hH'_cell i t v hv]
        exact hxF
      · rintro ⟨⟨t', v⟩, ⟨⟨_, hv⟩, hvF⟩, hteq⟩
        rcases Prod.mk.inj hteq with ⟨rfl, rfl⟩
        refine ⟨⟨mem_univ t', ⟨v, hv, rfl⟩⟩, ?_⟩
        change H' (t', hCW.map (k + 1) i v) ∈ F
        rw [hH'_cell i t' v hv]
        exact hvF
    refine ⟨S, ?_, ?_⟩
    · have hsub_comp : IsCompact ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F) :=
        hcomp_dom.of_isClosed_subset
          ((hG_cont i).preimage_isClosed_of_isClosed (isClosed_univ.prod isClosed_closedBall) hF)
          inter_subset_left
      exact (hsub_comp.image_of_continuousOn (hΦ_cont.mono inter_subset_left)).isClosed
    · rw [← hpre]
      ext p
      simp [and_comm]
  have hsk_eq : skeleton (X := X) (k + 1) =
      skeleton (X := X) k ∪ ⋃ i : hCW.cell (k + 1), cwClosedCell (k + 1) i := by
    ext x
    simp only [skeleton, mem_union, mem_iUnion]
    constructor
    · rintro ⟨m, hm, i, hxi⟩
      rcases Nat.lt_or_eq_of_le hm with hlt | rfl
      · exact Or.inl ⟨m, Nat.lt_succ_iff.mp hlt, i, hxi⟩
      · exact Or.inr ⟨i, hxi⟩
    · rintro (⟨m, hm, i, hxi⟩ | ⟨i, hxi⟩)
      · exact ⟨m, hm.trans (Nat.le_succ k), i, hxi⟩
      · exact ⟨k + 1, le_rfl, i, hxi⟩
  have heq : EqOn H' H (univ ×ˢ skeleton (X := X) k) := fun p hp ↦ by simp [H', hp.2]
  refine ⟨H', ⟨on_skeleton _ _ ?_, ?_, ?_⟩, heq⟩
  · intro n hn i
    rcases Nat.lt_or_eq_of_le hn with hl | rfl
    · exact (hH_cont.congr heq).mono (prod_mono_right fun _ hx ↦
        mem_iUnion₂.mpr ⟨n, Nat.le_of_lt_succ hl, mem_iUnion.mpr ⟨i, hx⟩⟩)
    exact hH'_cont_cell i
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH0 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (0, hCW.map (k + 1) i v) = hCW.map (k + 1) i v
      rw [hH'_cell i 0 v hv, hG0 i v hv]
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH1 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (1, hCW.map (k + 1) i v) = x₀
      rw [hH'_cell i 1 v hv, hG1 i v hv]

private theorem contract [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (h : LocalHomotopy.WeakContractible X) (c : X) : ContractibleSpace X := by
  classical
  have : SimplyConnectedSpace X :=
    (LocalHomotopy.unique_paths h).resolve_left fun hi ↦ hi.false c
  let γ (x : X) : Path x c := PathConnectedSpace.somePath x c
  have base : Good c 0 (fun p ↦ γ p.2 p.1) := by
    refine ⟨on_skeleton _ _ ?_, fun x _ ↦ (γ x).source, fun x _ ↦ (γ x).target⟩
    intro n hn i
    obtain rfl := Nat.eq_zero_of_le_zero hn
    refine ((γ (cw.map 0 i 0)).continuous.comp continuous_fst).continuousOn.congr ?_
    rintro ⟨t, y⟩ ⟨_, v, _, rfl⟩
    have hv : v = 0 := Subsingleton.elim _ _
    rw [hv]
    rfl
  choose f hf he using fun k (H : {H // Good c k H}) ↦ advance h c k H.val H.property
  let A : (k : ℕ) → {H // Good c k H} := Nat.rec ⟨_, base⟩ fun k H ↦ ⟨_, hf k H⟩
  have hm {j k : ℕ} (hjk : j ≤ k) : skeleton (X := X) j ⊆ skeleton (X := X) k := by
    intro x hx
    obtain ⟨n, hn, hi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨n, hn.trans hjk, hi⟩
  have eq {j k : ℕ} (hjk : j ≤ k) (p : I × X) (hp : p.2 ∈ skeleton (X := X) j) :
      (A k).val p = (A j).val p := by
    induction k, hjk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (he k (A k) (show p ∈ univ ×ˢ skeleton k from
        ⟨trivial, hm hk hp⟩)).trans ih
  have cover (x : X) : ∃ k, x ∈ skeleton (X := X) k := by
    have hx := mem_univ x
    rw [← cw.union'] at hx
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, mem_iUnion.mpr ⟨i, hi⟩⟩⟩
  choose d hd using cover
  let H (p : I × X) := (A (d p.2)).val p
  have hh : Continuous H := by
    rw [← continuousOn_univ, ← univ_prod_univ]
    refine glue _ _ fun n i _ ↦ ⟨subset_univ _, ?_⟩
    have hs : cwClosedCell n i ⊆ skeleton (X := X) n :=
      fun _ hx ↦ mem_iUnion₂.mpr ⟨n, le_rfl, mem_iUnion.mpr ⟨i, hx⟩⟩
    refine ((A n).property.1.mono (prod_mono_right hs)).congr ?_
    intro p hp
    rcases le_total n (d p.2) with hle | hle
    · exact eq hle p (hs hp.2)
    exact (eq hle p (hd p.2)).symm
  exact ⟨⟨{
    toFun := ContinuousMap.const X ()
    invFun := ContinuousMap.const Unit c
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ H (σ p.1, p.2),
        hh.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)⟩
      map_zero_left := fun x ↦ by
        simp only [unitInterval.symm_zero]
        exact (A (d x)).property.2.2 x (hd x)
      map_one_left := fun x ↦ by
        simp only [unitInterval.symm_one]
        exact (A (d x)).property.2.1 x (hd x) }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- A weakly contractible CW complex is contractible. -/
theorem contractible [hc : CWComplexSpace X] (h : LocalHomotopy.WeakContractible X) :
    ContractibleSpace X := by
  have := hc.t2
  obtain ⟨cw⟩ := hc.cw
  exact contract h h.1.some

end TopologyByExample.WeakCW

end

end _Consolidated_002
