/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Cardinals.Inequalities

/-!
# Cardinal bounds for the forbidden triples

A local π-base at each point of a dense subset suffices to refine every nonempty open.
The Cantor cube illustrates why separability alone does not give a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.ForbiddenTriples

open Cardinals

universe u

variable (X : Type u) [TopologicalSpace X]

/-- The upper endpoint belongs to the interval when the strict bound fails. -/
theorem c1_1 (X : Type u) [TopologicalSpace X]
    (h : #X ≤ 2 ^ 𝔠) (h' : ¬ #X < 2 ^ 𝔠) (hne : ¬ #X = 2 ^ 𝔠) : False :=
  hne (le_antisymm h (le_of_not_gt h'))

/-- Equality implies the weak bound. -/
theorem c1_2 (X : Type u) [TopologicalSpace X] (h : #X = 2 ^ 𝔠) (h' : ¬ #X ≤ 2 ^ 𝔠) : False :=
  h' h.le

/-- Equality excludes a strict bound. -/
theorem c1_3 (X : Type u) [TopologicalSpace X] (h : #X = 2 ^ 𝔠) (h' : #X < 2 ^ 𝔠) : False :=
  h'.ne h

/-- Strict inequality implies the weak bound. -/
theorem c1_4 (X : Type u) [TopologicalSpace X] (h : #X < 2 ^ 𝔠) (h' : ¬ #X ≤ 2 ^ 𝔠) : False :=
  h' h.le

/-- A basis of size at most continuum bounds the density. -/
theorem c2_1 (h : WeightAtMostContinuum X) (h' : ¬ density X ≤ 𝔠) : False :=
  h' ((density_le_weight X).trans (weight_le_continuum_iff.mpr h))

/-- A dense countable set suffices for assembling local π-bases into a global one. -/
theorem c2_2 (h : CountablePiCharacter X) (hs : SeparableSpace X)
    (hn : ¬ CountablePiWeight X) : False := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  choose B hb hc' using h.out
  apply hn
  refine ⟨⋃ x ∈ D, B x, ⟨?_, ?_⟩, hc.biUnion (fun x _ ↦ hc' x)⟩
  · intro U hu
    obtain ⟨x, _, hU⟩ := mem_iUnion₂.mp hu
    exact (hb x).1 U hU
  · intro U hu hU
    obtain ⟨x, hx, hxD⟩ := hd.inter_open_nonempty U hu hU
    obtain ⟨V, hv, hsub⟩ := (hb x).2 U hu hx
    exact ⟨V, mem_iUnion₂.mpr ⟨x, hxD, hv⟩, hsub⟩

/-- Pospíšil's bound at countable character. -/
theorem c13_1 (h : T2Space X) (hf : FirstCountableTopology X)
    (hd : density X ≤ 𝔠) (hn : ¬ #X ≤ 𝔠) : False := by
  apply hn
  apply card_le_continuum_iff.mp
  refine (card_le_density_pow_character X).trans ?_
  rw [character_eq_aleph0_iff.mpr hf]
  exact (power_le_power_right hd).trans_eq continuum_power_aleph0

/-- Under failure of CH, size ℵ₁ is strictly smaller than the continuum. -/
theorem m3_1 (X : Type u) [TopologicalSpace X] (h : ¬ continuum.{0} = aleph 1) (hc : #X = aleph 1)
    (hn : ¬ #X < 𝔠) : False := by
  have hlt : aleph 1 < continuum.{0} := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)
  have hl : lift.{u, 0} (aleph 1) < lift.{u, 0} continuum := lift_lt.mpr hlt
  rw [lift_aleph, lift_continuum, Ordinal.lift_one] at hl
  exact hn (hc.trans_lt hl)

/-- The same carrier has size ℵ₁ when it has size continuum and CH holds. -/
theorem aleph_one_of_ch (X : Type u) [TopologicalSpace X]
    (h : continuum.{0} = aleph 1) (hc : #X = 𝔠) :
    #X = aleph 1 := by
  have hl := congrArg (lift.{u, 0}) h
  rw [lift_aleph, lift_continuum, Ordinal.lift_one] at hl
  exact hc.trans hl

/-- Membership in a countable network encodes a point in a T₀ space. -/
theorem c10_1 (h : CountableNetwork X) (ht : T0Space X) (hn : ¬ #X ≤ 𝔠) : False := by
  obtain ⟨N, hc, hN⟩ := h.out
  let f : X → Set N := fun x ↦ {A | x ∈ A.val}
  have aux {x y : X} (he : f x = f y) (U : Set X) (hu : IsOpen U) (hx : x ∈ U) : y ∈ U := by
    obtain ⟨A, hA, ha, hs⟩ := hN x U hu hx
    have hmem : (⟨A, hA⟩ : N) ∈ f x := ha
    rw [he] at hmem
    exact hs hmem
  have hi : Function.Injective f := by
    intro x y he
    exact Inseparable.eq (inseparable_iff_forall_isOpen.mpr
      fun U hu ↦ ⟨aux he U hu, aux he.symm U hu⟩)
  apply hn
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left (by norm_num) (mk_le_aleph0_iff.mpr hc.to_subtype)

/-- Separating disjoint network closures gives a countable family separating points. -/
theorem c7_1 (hr : RegularSpace X) (ht : T0Space X) (hn : CountableNetwork X)
    (hno : ¬ SeparableCompression X) : False := by
  have : HereditarilyLindelofSpace X := CountableNetwork.hereditarilyLindelof
  have : T3Space X := ⟨⟩
  obtain ⟨N, hc, hN⟩ := hn.out
  let J := {p : N × N // Disjoint (closure p.1.val) (closure p.2.val)}
  have : Countable N := hc.to_subtype
  choose f hf hg _ using fun j : J ↦
    exists_continuous_zero_one_of_isClosed isClosed_closure isClosed_closure j.property
  let F : X → J → ℝ := fun x j ↦ f j x
  have hF : Continuous F := continuous_pi (fun j ↦ (f j).continuous)
  have hi : Function.Injective F := by
    intro x y he
    by_contra hxy
    obtain ⟨U, hx, hu, V, hy, hv, hd⟩ := exists_open_nhds_disjoint_closure hxy
    obtain ⟨A, ha, hxa, has⟩ := hN x U hu hx
    obtain ⟨B, hb, hyb, hbs⟩ := hN y V hv hy
    let j : J := ⟨(⟨A, ha⟩, ⟨B, hb⟩), hd.mono (closure_mono has) (closure_mono hbs)⟩
    have hx' : f j x = 0 := hf j (subset_closure hxa)
    have hy' : f j y = 1 := hg j (subset_closure hyb)
    exact zero_ne_one (hx'.symm.trans ((congrFun he j).trans hy'))
  have : SubmetrizableSpace X := by
    refine ⟨_, continuous_iff_le_induced.mp hF, ?_⟩
    let := induced F inferInstance
    have he : IsEmbedding F := ⟨⟨rfl⟩, hi⟩
    exact he.metrizableSpace
  exact hno SeparableCompression.of_lindelof

/-- Each nonempty open cylinder can fix only finitely many coordinates.
A countable local π-base cannot refine all one-coordinate neighbourhoods. -/
theorem cube_pi : ¬ CountablePiCharacter CantorCubeOmegaOne.Space := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out (fun _ ↦ false)
  have aux (U : B) : ∃ s : Set OmegaOne, s.Finite ∧
      ∀ i ∉ s, ∃ x ∈ U.val, x i = true := by
    obtain ⟨hu, x, hx⟩ := hb.1 _ U.property
    have hm := hu.mem_nhds hx
    rw [nhds_pi, Filter.mem_pi] at hm
    obtain ⟨s, hs, t, ht, hsub⟩ := hm
    refine ⟨s, hs, fun i hi ↦ ⟨Function.update x i true, hsub ?_, by simp⟩⟩
    intro j hj
    rw [Function.update_of_ne (show j ≠ i from fun e ↦ hi (e ▸ hj))]
    exact mem_of_mem_nhds (ht j)
  choose s hs hh using aux
  have : Countable B := hc.to_subtype
  apply (not_countable_univ (α := OmegaOne))
  refine (countable_iUnion (fun U ↦ (hs U).countable)).mono ?_
  intro i _
  have ho : IsOpen {x : CantorCubeOmegaOne.Space | x i = false} :=
    (isOpen_discrete ({false} : Set Bool)).preimage
      (show Continuous (fun x : CantorCubeOmegaOne.Space ↦ x i) from continuous_apply i)
  obtain ⟨U, hu, hsub⟩ := hb.2 _ ho rfl
  apply mem_iUnion.mpr
  refine ⟨⟨U, hu⟩, ?_⟩
  by_contra hi
  obtain ⟨x, hx, he⟩ := hh ⟨U, hu⟩ i hi
  exact Bool.false_ne_true ((show x i = false from hsub hx).symm.trans he)

end TopologyByExample.ForbiddenTriples
