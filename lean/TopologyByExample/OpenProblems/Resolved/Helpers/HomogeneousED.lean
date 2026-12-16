/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.Consolidated.HomogeneousED

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.HomogeneousED`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HomogeneousED/Groups.lean
section _Consolidated_001

/-!
# Groups with continuous left translations are homogeneous

If every left translation `x ↦ g * x` of a group with a topology is continuous, then each left
translation is a homeomorphism (its inverse is the translation by `g⁻¹`), and the translation by
`y * x⁻¹` carries `x` to `y`; so the space is homogeneous. This applies to semitopological,
quasitopological and paratopological groups. Combined with `finite_of_isCompact_of_incomparable`
it gives the group form of Reznichenko's theorem once two Rudin–Keisler incomparable ultrafilters
are available.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

open TopologyByExample.OpenProblems

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A group whose left translations are continuous is homogeneous. -/
theorem homogeneous_of_continuous_mul_left (hl : ∀ g : G, Continuous fun x : G ↦ g * x)
    (x y : G) : ∃ h : G ≃ₜ G, h x = y :=
  ⟨{ toFun := fun z ↦ (y * x⁻¹) * z
     invFun := fun z ↦ (y * x⁻¹)⁻¹ * z
     left_inv := fun z ↦ by simp [mul_assoc]
     right_inv := fun z ↦ by simp [mul_assoc]
     continuous_toFun := hl _
     continuous_invFun := hl _ }, by simp⟩

/-- A paratopological group is homogeneous. -/
theorem IsParatopologicalGroup.homogeneous (hG : IsParatopologicalGroup G) (x y : G) :
    ∃ h : G ≃ₜ G, h x = y :=
  homogeneous_of_continuous_mul_left
    (fun _ ↦ hG.comp (continuous_const.prodMk continuous_id)) x y

/-- A quasitopological group is homogeneous. -/
theorem IsQuasitopologicalGroup.homogeneous (hG : IsQuasitopologicalGroup G) (x y : G) :
    ∃ h : G ≃ₜ G, h x = y :=
  homogeneous_of_continuous_mul_left hG.1.1 x y

end TopologyByExample.OpenProblems.Solutions.HomogeneousED

end
end _Consolidated_001

-- Source: HomogeneousED/Theorem.lean
section _Consolidated_002

/-!
# Compact subsets of homogeneous extremally disconnected spaces are finite

**Reznichenko's theorem** (E. Reznichenko, *Homogeneous subspaces of products of extremally
disconnected spaces*, Topology Appl. 284 (2020), arXiv:1807.01549, Corollary 4, read directly):
every compact subset of a homogeneous extremally disconnected space is finite. Reznichenko
assumes throughout that spaces are Tychonoff; we prove the theorem for regular Hausdorff spaces.
This is no real extension: in a regular extremally disconnected space the closure of a small open
neighbourhood is a clopen neighbourhood, so such a space has a base of clopen sets and is
Tychonoff. We deduce the group forms asked by Arhangel'skii and Tkachenko (*Topological Groups
and Related Structures*, 2008, Open Problems 4.5.2 and 4.5.3), which Reznichenko's introduction
states his corollary answers.

The proof combines Frolík's comparability lemma (`frolik_comparable`, in `Frolik.lean`), the
reduction in `Homogeneous.lean`, and the existence in ZFC of two Rudin–Keisler incomparable
ultrafilters on `ℕ` (`exists_rudinKeisler_incomparable`, in `RudinKeisler.lean`). Frolík
(*Homogeneity problems for extremally disconnected spaces*, Comment. Math. Univ. Carolin. 8 (1967),
Theorem 4, condition 3, read in a scan) already observed that two incomparable types suffice for
compacta; their existence in ZFC is Kunen's theorem (Trans. Amer. Math. Soc. 172 (1972), not read
here; our proof of it is our own reconstruction). Reznichenko uses instead Simon's theorem that
there are `2 ^ 𝔠` pairwise incomparable weak P-points (cited by him; not read here); only two
incomparable ultrafilters are needed here. Frolík's lemma is likewise proved by our own
reconstruction (see `Frolik.lean`).

## Main results

* `finite_of_isCompact`: in a homogeneous regular Hausdorff extremally disconnected space every
  compact subset is finite.
* `finite_of_isCompact_of_continuous_mul_left`: the same for a regular `T₁` extremally
  disconnected group in which every left translation is continuous (so for semitopological,
  quasitopological and paratopological groups).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

/-- **Reznichenko's theorem.** In a homogeneous regular Hausdorff extremally disconnected space
every compact subset is finite. -/
theorem finite_of_isCompact {X : Type*} [TopologicalSpace X] [T2Space X] [RegularSpace X]
    [ExtremallyDisconnected X] (hhom : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) {K : Set X}
    (hK : IsCompact K) : K.Finite :=
  let ⟨_, _, hpq, hqp⟩ := exists_rudinKeisler_incomparable
  finite_of_isCompact_of_incomparable hhom hpq hqp hK

/-- Every compact subset of a regular `T₁` extremally disconnected group with continuous left
translations is finite. -/
theorem finite_of_isCompact_of_continuous_mul_left {G : Type*} [Group G] [TopologicalSpace G]
    [RegularSpace G] [T1Space G] [ExtremallyDisconnected G]
    (hl : ∀ g : G, Continuous fun x : G ↦ g * x) {K : Set G} (hK : IsCompact K) : K.Finite :=
  finite_of_isCompact (homogeneous_of_continuous_mul_left hl) hK

end TopologyByExample.OpenProblems.Solutions.HomogeneousED

end
end _Consolidated_002
