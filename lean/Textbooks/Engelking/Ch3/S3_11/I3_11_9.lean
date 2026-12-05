import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.9. Let `A` be a subspace of `X`. If every continuous `g : A → ℝ` with `g ≥ 1` on `A`
is continuously extendable over `X`, then every continuous `f : A → ℝ` is continuously extendable over `X`. -/
theorem isContinuouslyExtendable_of_forall_ge_one {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : ∀ g : A → ℝ, Continuous g → (∀ x : A, 1 ≤ g x) → IsContinuouslyExtendable A g) :
    ∀ f : A → ℝ, Continuous f → IsContinuouslyExtendable A f := by
  intro f hf
  -- Shift `f` into the two positive functions `g₁ = 1 + f⁺` and `g₂ = 1 - f⁻`, each at least 1.
  have hg₁ : Continuous (fun x : A => 1 + max (f x) 0) :=
    continuous_const.add (hf.max continuous_const)
  have hg₂ : Continuous (fun x : A => 1 - min (f x) 0) :=
    continuous_const.sub (hf.min continuous_const)
  have hge₁ : ∀ x : A, 1 ≤ 1 + max (f x) 0 := fun x => by
    have := le_max_right (f x) 0
    linarith
  have hge₂ : ∀ x : A, 1 ≤ 1 - min (f x) 0 := fun x => by
    have := min_le_right (f x) 0
    linarith
  obtain ⟨G₁, hG₁, hG₁e⟩ := h _ hg₁ hge₁
  obtain ⟨G₂, hG₂, hG₂e⟩ := h _ hg₂ hge₂
  refine ⟨fun x => G₁ x - G₂ x, hG₁.sub hG₂, ?_⟩
  funext x
  have e₁ := congrFun hG₁e x
  have e₂ := congrFun hG₂e x
  simp only [Set.domRestrict_apply] at e₁ e₂ ⊢
  have hsum := min_add_max (f x) 0
  rw [e₁, e₂]
  linarith

end Engelking
