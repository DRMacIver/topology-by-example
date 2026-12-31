/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Characters
public import TopologyByExample.OpenProblems.Resolved.Fibres.Projection
public import TopologyByExample.OpenProblems.Resolved.Fibres.Bounded

/-!
# A group topology obtained by extending characters on the kernel

The quotient supplies countable compactness. Extending characters on the
kernel forces every countable projection over each quotient point to be
onto and tests convergence on sequences eventually in that kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open TopologicalSpace MixedGroups

/-- A Hausdorff pseudocompact group topology with no nontrivial convergent sequence. -/
def Admissible (G : Type) [AddCommGroup G] :=
  ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
    @PseudocompactSpace G t ∧ Stops G

variable {G Q J : Type} [AddCommGroup G] [AddCommGroup Q] {H : AddSubgroup G}
    [TopologicalSpace Q] {π : G →+ Q}

theorem vanish (hπ : ∀ g, π g = 0 ↔ g ∈ H) (hQ : Stops Q)
    (ψ : J → G →+ UnitAddCircle)
    (ht : ∀ x : ℕ → H, (∀ j, Tendsto (fun n ↦ ψ j (x n).val) atTop (𝓝 0)) →
      ∀ᶠ n in atTop, x n = 0)
    {x : ℕ → G} (hx : Tendsto (π ∘ x) atTop (𝓝 0))
    (hy : ∀ j, Tendsto (ψ j ∘ x) atTop (𝓝 0)) : ∀ᶠ n in atTop, x n = 0 := by
  classical
  let y (n : ℕ) : H := if h : x n ∈ H then ⟨_, h⟩ else 0
  have he : ∀ᶠ n in atTop, (y n).val = x n := by
    filter_upwards [hQ _ hx] with n hn
    simp only [y, dite_eq_left ((hπ _).mp hn)]
  have hz : ∀ᶠ n in atTop, y n = 0 := by
    refine ht y fun j ↦ (hy j).congr' ?_
    filter_upwards [he] with n hn
    exact congrArg (ψ j) hn.symm
  exact (he.and hz).mono fun _ h ↦ h.1.symm.trans (congrArg Subtype.val h.2)

variable [IsTopologicalAddGroup Q] [T2Space Q] [CountablyCompactSpace Q]

theorem graph {κ : Cardinal.{0}} (hc : 𝔠 ≤ κ) (hk : κ ^ ℵ₀ ≤ κ)
    (hπ : ∀ g, π g = 0 ↔ g ∈ H) (hr : Surjective π) (hQ : Stops Q)
    (hs : Supply H κ 0) (hg : #H ≤ capacity κ) : Admissible G := by
  obtain ⟨χ, hχ, ht⟩ := characters hc hk hs hg
  choose ψ hψ using fun j ↦ (Module.Baer.of_divisible UnitAddCircle).extension_property_addMonoidHom
    H.subtype H.subtype_injective (χ j)
  have he (j) (x : H) : ψ j x.val = χ j x := DFunLike.congr_fun (hψ j) x
  have hn (x : ℕ → H) (h : ∀ j, Tendsto (fun n ↦ ψ j (x n).val) atTop (𝓝 0)) :
      ∀ᶠ n in atTop, x n = 0 :=
    ht x fun j ↦ (h j).congr fun n ↦ he j (x n)
  let e : G →+ (Q × (Column κ → UnitAddCircle)) := {
    toFun := fun x ↦ (π x, fun j ↦ ψ j x)
    map_zero' := Prod.ext (map_zero _) (funext fun _ ↦ map_zero _)
    map_add' := fun _ _ ↦ Prod.ext (map_add _ _ _) (funext fun _ ↦ map_add _ _ _) }
  have hz (x : ℕ → G) (hx : Tendsto (e ∘ x) atTop (𝓝 0)) : ∀ᶠ n in atTop, x n = 0 :=
    vanish hπ hQ ψ hn ((continuous_fst.tendsto _).comp hx) fun j ↦
      (((continuous_apply j).comp continuous_snd).tendsto _).comp hx
  have hi : Injective e := by
    intro x y hxy
    have h0 : e ∘ (fun _ : ℕ ↦ x - y) = fun _ ↦ 0 :=
      funext fun _ ↦ by simp [hxy]
    obtain ⟨n, hh⟩ := (hz (fun _ ↦ x - y) (by rw [h0]; exact tendsto_const_nhds)).exists
    exact sub_eq_zero.mp hh
  let t := induced e inferInstance
  have he' : IsEmbedding e := ⟨⟨rfl⟩, hi⟩
  refine ⟨t, isTopologicalAddGroup_induced e, he'.t2Space, projection he'.isInducing ?_, ?_⟩
  · intro q S hS v
    obtain ⟨x, rfl⟩ := hr q
    obtain ⟨y, hy⟩ := hχ S hS (fun j ↦ v j - ψ j x)
    refine ⟨y.val + x, ?_, fun j hj ↦ ?_⟩
    · change π (y.val + x) = π x
      rw [map_add, (hπ _).mpr y.property, zero_add]
    change ψ j (y.val + x) = v j
    rw [map_add, he, hy j hj, sub_add_cancel]
  intro x hx
  exact hz x (by simpa using he'.continuous.continuousAt.tendsto.comp hx)

end TopologyByExample.OpenProblems.Resolved.Fibres
