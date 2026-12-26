/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Tactic

/-!
# Families of paths and the second homotopy group

Let `Q` be a map from the product of a space `L` and the unit interval which is constant on the two
ends of the product. A path in `L` over whose end points `Q` is constant gives an element of the
second homotopy group of the range of `Q`. The composition of paths corresponds to the product, and
the group is commutative. So a family of paths which satisfies relations that force it to be
trivial in each commutative group gives trivial elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.PathSquares

variable {L M : Type} [TopologicalSpace L] [TopologicalSpace M] {x₀ : M} {Q : L × I → M}

/-- The square over a path. -/
def square (hQ : Continuous Q) (h0 : ∀ l, Q (l, 0) = x₀) (h1 : ∀ l, Q (l, 1) = x₀) {a b : L}
    (p : Path a b) (ha : ∀ t, Q (a, t) = x₀) (hb : ∀ t, Q (b, t) = x₀) : GenLoop (Fin 2) M x₀ :=
  ⟨⟨fun z ↦ Q (p (z 0), z 1), by fun_prop⟩, by
    rintro z ⟨i, hi⟩
    change Q (p (z 0), z 1) = x₀
    fin_cases i
    · rcases hi with hi | hi
      · rw [show z 0 = 0 from hi, p.source, ha]
      · rw [show z 0 = 1 from hi, p.target, hb]
    · rcases hi with hi | hi
      · rw [show z 1 = 0 from hi, h0]
      · rw [show z 1 = 1 from hi, h1]⟩

variable (hQ : Continuous Q) (h0 : ∀ l, Q (l, 0) = x₀) (h1 : ∀ l, Q (l, 1) = x₀)

/-- The element of the homotopy group defined by a path. -/
def cl {a b : L} (p : Path a b) (ha : ∀ t, Q (a, t) = x₀) (hb : ∀ t, Q (b, t) = x₀) :
    HomotopyGroup (Fin 2) M x₀ :=
  Quotient.mk _ (square hQ h0 h1 p ha hb)

theorem cl_eq_of_homotopic {a b : L} {p p' : Path a b} (h : p.Homotopic p')
    (ha : ∀ t, Q (a, t) = x₀) (hb : ∀ t, Q (b, t) = x₀) :
    cl hQ h0 h1 p ha hb = cl hQ h0 h1 p' ha hb := by
  obtain ⟨H⟩ := h
  refine Quotient.sound ⟨⟨⟨⟨fun z ↦ Q (H (z.1, z.2 0), z.2 1), by fun_prop⟩, fun z ↦ ?_,
    fun z ↦ ?_⟩, fun t z hz ↦ ?_⟩⟩
  · change Q (H (0, z 0), z 1) = Q (p (z 0), z 1)
    rw [H.apply_zero]
    rfl
  · change Q (H (1, z 0), z 1) = Q (p' (z 0), z 1)
    rw [H.apply_one]
    rfl
  · have h2 : (square hQ h0 h1 p ha hb) z = x₀ := (square hQ h0 h1 p ha hb).property z hz
    change Q (H (t, z 0), z 1) = (square hQ h0 h1 p ha hb) z
    rw [h2]
    obtain ⟨i, hi⟩ := hz
    fin_cases i
    · rcases hi with hi | hi
      · rw [show z 0 = 0 from hi, H.source, ha]
      · rw [show z 0 = 1 from hi, H.target, hb]
    · rcases hi with hi | hi
      · rw [show z 1 = 0 from hi, h0]
      · rw [show z 1 = 1 from hi, h1]

theorem cl_trans {a b c : L} (p : Path a b) (p' : Path b c) (ha : ∀ t, Q (a, t) = x₀)
    (hb : ∀ t, Q (b, t) = x₀) (hc : ∀ t, Q (c, t) = x₀) :
    cl hQ h0 h1 (p.trans p') ha hc = cl hQ h0 h1 p ha hb * cl hQ h0 h1 p' hb hc := by
  rw [mul_comm]
  refine Eq.trans ?_ (HomotopyGroup.mul_spec (i := (0 : Fin 2))).symm
  refine congrArg (Quotient.mk _) (GenLoop.ext _ _ fun z ↦ ?_)
  change Q (p.trans p' (z 0), z 1) = ite _ _ _
  rw [Path.trans_apply]
  split_ifs with h
  · change _ = Q (p _, _)
    refine congrArg Q (Prod.ext (congrArg p (Subtype.ext ?_)) ?_)
    · change (2 * (z 0 : ℝ)) = _
      rw [Function.update_self, coe_projIcc]
      have := (z 0).property.1
      rw [min_eq_right (by linarith), max_eq_right (by linarith)]
    · change z 1 = _
      rw [Function.update_of_ne one_ne_zero]
  · change _ = Q (p' _, _)
    have h' := not_le.1 h
    refine congrArg Q (Prod.ext (congrArg p' (Subtype.ext ?_)) ?_)
    · change (2 * (z 0 : ℝ) - 1) = _
      rw [Function.update_self, coe_projIcc]
      have := (z 0).property.2
      rw [min_eq_right (by linarith), max_eq_right (by linarith)]
    · change z 1 = _
      rw [Function.update_of_ne one_ne_zero]

theorem cl_eq_one {a b : L} (p : Path a b) (ha : ∀ t, Q (a, t) = x₀) (hb : ∀ t, Q (b, t) = x₀)
    (h : ∀ s t, Q (p s, t) = x₀) : cl hQ h0 h1 p ha hb = 1 := by
  refine Eq.trans ?_ (HomotopyGroup.one_def (N := Fin 2)).symm
  exact congrArg (Quotient.mk _) (GenLoop.ext _ _ fun z ↦ h _ _)

include hQ h0 h1 in
/-- Paths which satisfy relations that force them to be trivial in each commutative group bound. -/
public theorem exists_nullhomotopy {m : ℕ} {R : Fin m → Fin m → Fin m → Prop} {o : Fin m}
    {v : Fin m → L} (hv : ∀ i t, Q (v i, t) = x₀) (γ : ∀ i j, Path (v i) (v j))
    (hR : ∀ i j k, R i j k → ((γ i j).trans (γ j k)).Homotopic (γ i k))
    (ho : ∀ j s t, Q (γ o j s, t) = x₀) {i j : Fin m}
    (halg : ∀ (Γ : Type) [CommGroup Γ] (g : Fin m → Fin m → Γ),
      (∀ i j k, R i j k → g i j * g j k = g i k) → (∀ j, g o j = 1) → g i j = 1) :
    ∃ H : I × I × I → M, Continuous H ∧ (∀ s t, H (s, t, 0) = Q (γ i j s, t)) ∧
      (∀ s t, H (s, t, 1) = x₀) ∧ (∀ t r, H (0, t, r) = x₀ ∧ H (1, t, r) = x₀) ∧
      ∀ s r, H (s, 0, r) = x₀ ∧ H (s, 1, r) = x₀ := by
  have h := halg (HomotopyGroup (Fin 2) M x₀)
    (fun i j ↦ cl hQ h0 h1 (γ i j) (hv i) (hv j)) (fun i j k hijk ↦ by
      rw [← cl_trans hQ h0 h1]
      exact cl_eq_of_homotopic hQ h0 h1 (hR i j k hijk) _ _)
    fun j ↦ cl_eq_one hQ h0 h1 _ _ _ (ho j)
  obtain ⟨H⟩ := Quotient.exact (h.trans (HomotopyGroup.one_def (N := Fin 2)))
  have hb : ∀ r (z : Fin 2 → I), z ∈ Cube.boundary (Fin 2) → H (r, z) = x₀ := fun r z hz ↦
    (H.eq_fst r hz).trans ((square hQ h0 h1 (γ i j) (hv i) (hv j)).property z hz)
  refine ⟨fun p ↦ H (p.2.2, ![p.1, p.2.1]), H.continuous.comp (continuous_snd.snd.prodMk
    (continuous_pi fun i ↦ ?_)), fun s t ↦ ?_, fun s t ↦ ?_, fun t r ↦ ⟨?_, ?_⟩,
    fun s r ↦ ⟨?_, ?_⟩⟩
  · fin_cases i
    exacts [continuous_fst, continuous_snd.fst]
  · exact H.apply_zero _
  · exact H.apply_one _
  · exact hb _ _ ⟨0, Or.inl rfl⟩
  · exact hb _ _ ⟨0, Or.inr rfl⟩
  · exact hb _ _ ⟨1, Or.inl rfl⟩
  · exact hb _ _ ⟨1, Or.inr rfl⟩

end TopologyByExample.OpenProblems.Resolved.PathSquares
