/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.GulkoCorson
import TopologyByExample.OpenProblems.Resolved.GulkoProducts
import TopologyByExample.OpenProblems.Resolved.SupportColouring
import TopologyByExample.OpenProblems.Resolved.CorsonSplits

/-!
# Compact spaces which split over the Gul'ko compact spaces

Let `X` be a compact Hausdorff space such that for every `A ⊆ X` there is a continuous map `f` of
`X` to a Gul'ko compact space with `f ⁻¹' (f '' A) = A`. We show that `X` is Gul'ko compact.

Since Gul'ko compact spaces are Corson compact, `X` splits over the Corson compact spaces, and hence
it is Corson compact. By `SupportColouring` there is a function `c` from `X` to the sets of natural
numbers such that each closed set on which `c` is constant has at most continuum many points. We
split the sets `{x | n ∈ c x}` by countably many maps to Gul'ko compact spaces. Then `c` is constant
on the sets of points which are not separated by these maps, so these closed sets have at most
continuum many points. Hence there is a second function `c'` of this kind which is injective on each
of them. Countably many further maps split the sets `{x | n ∈ c' x}`, and all these maps together
separate the points of `X`.

This is Problem 7 of the survey of V. V. Tkachuk in Questions and Answers in General Topology 35
(2017). The statement was known under `V = L` (D. Jardón and V. V. Tkachuk, *Splittability over some
classes of Corson compact spaces*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.GulkoSplits

variable {X : Type} [TopologicalSpace X]

/-- Countably many maps to Gul'ko compact spaces which determine the value of `c`. -/
private theorem exists_maps (h : ∀ A : Set X, ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
    IsGulkoCompact Y ∧ Continuous f ∧ f ⁻¹' (f '' A) = A) (c : X → Set ℕ) :
    ∃ (Y : ℕ → Type) (_ : ∀ n, TopologicalSpace (Y n)) (f : ∀ n, X → Y n),
      (∀ n, IsGulkoCompact (Y n)) ∧ (∀ n, Continuous (f n)) ∧
        ∀ x y, (∀ n, f n x = f n y) → c x = c y := by
  choose Y tY f hY hf hA using fun n : ℕ ↦ h {x | n ∈ c x}
  have key (x y) (hxy : ∀ n, f n x = f n y) (n) (hn : n ∈ c x) : n ∈ c y := by
    have h1 : y ∈ f n ⁻¹' (f n '' {x | n ∈ c x}) := ⟨x, hn, hxy n⟩
    rwa [hA n] at h1
  exact ⟨Y, tY, f, hY, hf, fun x y hxy ↦ Subset.antisymm (fun n ↦ key x y hxy n)
    fun n ↦ key y x (fun n ↦ (hxy n).symm) n⟩

/-- A compact Hausdorff space which splits over the class of Gul'ko compact spaces is Gul'ko
compact. The question of V. V. Tkachuk has a positive answer in ZFC. -/
public theorem op2650 : QagtPartQ2.TkachukCompactSplitsOverGulkoIsGulko := by
  classical
  intro X _ _ _ h
  have hcor : CorsonCompactSpace X := CorsonGluing.op2200 X inferInstance inferInstance fun A ↦ by
    obtain ⟨Y, tY, f, hY, hf, hA⟩ := h A
    exact ⟨Y, tY, f, hY.1, hY.2.1, GulkoCorson.corsonCompactSpace_of_isGulkoCompact hY, hf, hA⟩
  obtain ⟨-, -, Γ, e, he, hc⟩ := hcor.out
  obtain ⟨c, hcF⟩ := SupportColouring.exists_colouring_points he.continuous he.injective hc
  obtain ⟨Y, tY, f, hY, hf, hfc⟩ := exists_maps h c
  let q (x : X) (n : ℕ) : Y n := f n x
  have hF (v : (n : ℕ) → Y n) : #{x | q x = v} ≤ #(Set ℕ) := by
    rw [mk_set_nat]
    have : ∀ n, T2Space (Y n) := fun n ↦ (hY n).2.1
    refine hcF _ (isClosed_eq (continuous_pi hf) continuous_const) fun x hx y hy ↦ ?_
    exact hfc x y fun n ↦ congrFun (Eq.trans hx (Eq.symm hy)) n
  let j := fun v ↦ (Cardinal.le_def _ _ |>.1 (hF v)).some
  let c' (x : X) : Set ℕ := j (q x) ⟨x, rfl⟩
  have hc' (x y : X) (hq : q x = q y) (hxy : c' x = c' y) : x = y := by
    have h1 : ∀ v (hx : q x = v) (hy : q y = v), j v ⟨x, hx⟩ = j v ⟨y, hy⟩ → x = y :=
      fun v hx hy h ↦ congrArg Subtype.val ((j v).injective h)
    refine h1 (q x) rfl hq.symm (hxy.trans ?_)
    have h2 : ∀ v (hv : q y = v), j (q y) ⟨y, rfl⟩ = j v ⟨y, hv⟩ := by
      rintro _ rfl
      rfl
    exact h2 _ hq.symm
  obtain ⟨Y', tY', f', hY', hf', hfc'⟩ := exists_maps h c'
  -- put the two sequences of maps together
  have hall : ∀ s : ℕ ⊕ ℕ, ∃ (Z : Type) (_ : TopologicalSpace Z) (g : X → Z), IsGulkoCompact Z ∧
      Continuous g ∧ ∀ x y, g x = g y →
        Sum.elim (fun n ↦ f n x = f n y) (fun n ↦ f' n x = f' n y) s := by
    rintro (n | n)
    · exact ⟨Y n, _, f n, hY n, hf n, fun x y h ↦ h⟩
    · exact ⟨Y' n, _, f' n, hY' n, hf' n, fun x y h ↦ h⟩
  choose Z tZ g hZ hg hsep using hall
  let φ : ℕ ≃ ℕ ⊕ ℕ := Equiv.natSumNatEquivNat.symm
  refine GulkoProducts.isGulkoCompact_of_separating (fun n ↦ hZ (φ n)) (fun n ↦ g (φ n))
    (fun n ↦ hg (φ n)) fun x y hxy ↦ ?_
  have hxy' (s : ℕ ⊕ ℕ) : g s x = g s y := by
    obtain ⟨n, rfl⟩ := φ.surjective s
    exact hxy n
  exact hc' x y (funext fun n ↦ hsep (Sum.inl n) x y (hxy' _))
    (hfc' x y fun n ↦ hsep (Sum.inr n) x y (hxy' _))

end TopologyByExample.OpenProblems.Resolved.GulkoSplits
