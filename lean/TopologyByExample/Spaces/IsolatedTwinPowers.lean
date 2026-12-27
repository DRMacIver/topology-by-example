/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinCollapse

/-!
# How many coordinates detect all pairs?

Each coordinate of a continuous map to a power of a second countable
Urysohn space can distinguish only countably many of the doubled codes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Topology TopologicalSpace TwinPatches Cardinal

variable (D : Data)

theorem power_bound (h : D.Selective) {I : Type} [Infinite I]
    {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z] [T25Space Z]
    {f : D.Space → I → Z} (hf : Continuous f) (hi : Function.Injective f) :
    #D.extra ≤ #I := by
  choose E he hp using fun i ↦ D.collapse h ((continuous_apply i).comp hf)
  have hs : D.extra ⊆ ⋃ i, E i := by
    intro a ha
    by_contra hn
    exact D.different ⟨a, ha⟩ (hi (funext fun i ↦ hp i ⟨a, ha⟩
      (fun h' ↦ hn (mem_iUnion.mpr ⟨i, h'⟩))))
  refine (mk_le_mk_of_subset hs).trans ((mk_iUnion_le E).trans ?_)
  exact mul_le_of_le (aleph0_le_mk I) le_rfl
    (ciSup_le fun i ↦ (he i).le_aleph0.trans (aleph0_le_mk I))

theorem decomposition (x : D.Space) :
    x = D.lower (D.code x) ∨ ∃ a, x = D.upper a := by
  by_cases he : x.val.val.2 = false
  · exact Or.inl (Subtype.ext (System.Space.ext (Prod.ext rfl he)))
  have ha : D.code x ∈ D.extra := x.property.resolve_left he
  exact Or.inr ⟨⟨_, ha⟩, Subtype.ext (System.Space.ext (Prod.ext rfl
    (Bool.eq_true_of_not_eq_false he)))⟩

/-- The code bits followed by the indicators of the extra singletons. -/
def test (x : D.Space) : ℕ ⊕ D.extra → Bool :=
  Sum.elim (D.code x) (fun a ↦ ({D.upper a} : Set D.Space).boolIndicator x)

theorem continuous_test : Continuous D.test := by
  apply continuous_pi
  rintro (n | a)
  · exact (continuous_apply n).comp D.continuous_code
  exact (continuous_boolIndicator_iff_isClopen _).mpr
    ⟨isClosed_singleton, D.isolated (D.upper a) a.property⟩

theorem test_unique (a : D.extra) {x : D.Space} (h : D.test x = D.test (D.upper a)) :
    x = D.upper a := by
  apply (mem_iff_boolIndicator ({D.upper a} : Set D.Space) x).mpr
  exact (congrFun h (.inr a)).trans ((mem_iff_boolIndicator _ _).mp (mem_singleton _))

theorem test_injective : Function.Injective D.test := by
  intro x y h
  have he : D.code x = D.code y := funext fun n ↦ congrFun h (.inl n)
  rcases D.decomposition x with hx | ⟨a, rfl⟩
  · rcases D.decomposition y with hy | ⟨b, rfl⟩
    · exact hx.trans ((congrArg D.lower he).trans hy.symm)
    exact D.test_unique b h
  exact (D.test_unique a h.symm).symm

/-- The sharp size of an infinite set of binary coordinates. -/
theorem binary_iff (h : D.Selective) (I : Type) [Infinite I] :
    (∃ f : D.Space → I → Bool, Continuous f ∧ Function.Injective f) ↔ #D.extra ≤ #I := by
  refine ⟨fun ⟨f, hf, hi⟩ ↦ D.power_bound h hf hi, fun ha ↦ ?_⟩
  have hs : #(ℕ ⊕ D.extra) ≤ #I := by
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact add_le_of_le (aleph0_le_mk I) (aleph0_le_mk I) ha
  let e : (ℕ ⊕ D.extra) ↪ I := hs.some
  let g := Function.invFun e
  have hg : Function.LeftInverse g e := Function.leftInverse_invFun e.injective
  refine ⟨fun x i ↦ D.test x (g i), continuous_pi fun i ↦
    (continuous_apply _).comp D.continuous_test, fun x y he ↦ D.test_injective ?_⟩
  exact funext fun j ↦ by simpa only [hg j] using congrFun he (e j)

end TopologyByExample.IsolatedTwins.Data
