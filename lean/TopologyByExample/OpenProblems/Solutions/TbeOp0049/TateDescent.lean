/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateHomotopy
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Gluing

/-!
# Descent on the filtration of a cochain on one square

The tensor product homotopy compares an ordinary cochain with its projection to
representatives. For the transposition differential, the two extra terms that
remain after the comparison have strictly smaller total degree. Iteration gives
a bounded splitting on the entire square.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

/-- Ordinary coboundary on the tensor product. -/
def ordinary (C : Complex I) (K : I → I → F) (i j : I) :=
  C.d (fun x ↦ K x j) i + C.d (K i) j

private theorem ordinary_ht (K : I → I → F) {i j : I} (hi : i ∈ s) :
    ordinary C (H.ht K) i j =
      C.d (H.u (fun x ↦ K x j)) i +
      H.u (fun x ↦ C.d (K x) j) i +
      H.p (fun x ↦ C.d (H.u (K x)) j) i := by
  unfold ordinary ht
  rw [C.d_add, C.d_add, H.d_p _ hi, add_zero, H.u_d_comm K,
    H.p_d_comm (fun x y ↦ H.u (K x) y), add_assoc]

private theorem ht_ordinary (K : I → I → F) {i j : I} (hi : i ∈ s) :
    H.ht (ordinary C K) i j =
      H.u (C.d (fun x ↦ K x j)) i +
      H.u (fun x ↦ C.d (K x) j) i +
      H.p (fun x ↦ H.u (C.d (K x)) j) i := by
  have he (x : I) : H.u (fun y ↦ C.d (fun z ↦ K z y) x) j =
      C.d (fun z ↦ H.u (K z) j) x := H.u_d_comm (fun y z ↦ K z y) j x
  unfold ht ordinary
  simp only [u_add, p_add, he]
  rw [H.p_d _ hi, zero_add]

/-- The ordinary tensor homotopy identity. -/
theorem ordinary_homotopy (K : I → I → F) {i j : I} (hi : i ∈ s) :
    ordinary C (H.ht K) i j + H.ht (ordinary C K) i j =
      K i j + H.pp K i j := by
  have he : H.pp K i j =
      H.p (fun x ↦ K x j) i + H.p (fun x ↦ C.d (H.u (K x)) j) i +
        H.p (fun x ↦ H.u (C.d (K x)) j) i := by
    change H.p (fun x ↦ K x j + C.d (H.u (K x)) j + H.u (C.d (K x)) j) i = _
    rw [H.p_add (fun x ↦ K x j + C.d (H.u (K x)) j), H.p_add]
  rw [H.ordinary_ht K hi, H.ht_ordinary K hi, he]
  have hp : H.p (fun x ↦ K x j) i = K i j + C.d (H.u (fun x ↦ K x j)) i +
      H.u (C.d (fun x ↦ K x j)) i := rfl
  rw [hp]
  grind

/-- In the leading degree the extra transposition terms involving the homotopy
vanish. -/
theorem leading (hs : C.Closed s) (Φ : I → I → F)
    (hΦ : ∀ x ∈ s, ∀ y ∈ s, C.delta Φ x y = 0)
    {i j : I} (hi : i ∈ s) (hj : j ∈ s)
    (hb : ∀ x ∈ s, ∀ y ∈ s, C.deg i + C.deg j < C.deg x + C.deg y → Φ x y = 0) :
    C.delta (H.ht Φ) i j = Φ i j + H.pp Φ i j := by
  have h₁ : H.ht Φ i j = 0 := H.ht_zero hs hi
    (fun x hx y hy h ↦ hb x hx y hy (by omega)) hj
  have h₂ : H.ht Φ j i = 0 := H.ht_zero hs hj
    (fun x hx y hy h ↦ hb x hx y hy (by omega)) hi
  have h₃ : H.ht (ordinary C Φ) i j = 0 := by
    apply H.ht_zero hs hi _ hj
    intro x hx y hy h
    have he : ordinary C Φ x y + Φ x y + Φ y x = 0 := hΦ x hx y hy
    rwa [hb x hx y hy (by omega), hb y hy x hx (by omega), add_zero, add_zero] at he
  have he := H.ordinary_homotopy (j := j) Φ hi
  rw [h₃, add_zero] at he
  rw [delta, h₁, h₂, add_zero, add_zero]
  exact he

variable {q : ℕ} {f : I → F} {Φ K : I → I → F}

private theorem residual_closed (hs : C.Closed s) (Γ : I → I → F)
    (hΦ : ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0)
    (hf : ∀ i ∈ s, C.d f i = 0)
    (he : ∀ i ∈ s, ∀ j ∈ s, Γ i j = Φ i j + f i * f j + C.delta K i j) :
    ∀ i ∈ s, ∀ j ∈ s, C.delta Γ i j = 0 := by
  intro i hi j hj
  rw [C.delta_congr hs he hi hj,
    C.delta_add (fun x y ↦ Φ x y + f x * f y) (C.delta K),
    C.delta_add Φ (fun x y ↦ f x * f y), C.delta_delta, C.delta_mul,
    hΦ i hi j hj, hf i hi, hf j hj, mul_comm (f j) (f i)]
  simp [CharTwo.add_self_eq_zero]

private theorem combine {Γ : I → I → F}
    (hb : ∀ i, q < 2 * C.deg i → f i = 0)
    (hk : ∀ i j, q < C.deg i + C.deg j → K i j = 0)
    (hf : ∀ i ∈ s, C.d f i = 0)
    (he : ∀ i ∈ s, ∀ j ∈ s, Γ i j = Φ i j + f i * f j + C.delta K i j)
    {g L} (h : C.Fits {s} q Γ g L) :
    ∃ a M, C.Fits {s} q Φ a M := by
  let M := fun i j ↦ (K i j + L i j) + f i * g j
  refine ⟨fun i ↦ f i + g i, M, ?_, ?_, ?_, ?_⟩
  · intro i hi
    rw [hb i hi, h.f_bound i hi, zero_add]
  · intro i j hij
    unfold M
    rw [hk i j hij, h.k_bound i j hij]
    by_cases hi : q < 2 * C.deg i
    · simp [hb i hi]
    simp [h.f_bound j (by omega)]
  · intro t ht i hi
    obtain rfl := Finset.mem_singleton.mp ht
    rw [C.d_add, hf i hi, h.cycle _ ht i hi, zero_add]
  · intro t ht i hi j hj
    obtain rfl := Finset.mem_singleton.mp ht
    have h₁ := he i hi j hj
    have h₂ := h.eq _ ht i hi j hj
    unfold M
    rw [C.delta_add (fun x y ↦ K x y + L x y) (fun x y ↦ f x * g y),
      C.delta_add, C.delta_mul, hf i hi, h.cycle _ ht j hj]
    grind

open scoped Classical in
private theorem lower_step (hs : C.Closed s) {n : ℕ}
    (hΦ : ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0)
    (hd : ∀ i j, n + 1 ≤ C.deg i + C.deg j → Φ i j = 0)
    (hb : ∀ i j, q < C.deg i + C.deg j → Φ i j = 0)
    (hf : ∀ i ∈ s, C.d f i = 0)
    (hk : ∀ i j, q < C.deg i + C.deg j → K i j = 0)
    (he : ∀ i ∈ s, ∀ j ∈ s, H.pp Φ i j = f i * f j + C.delta K i j) :
    ∃ Γ M, (∀ i j, n ≤ C.deg i + C.deg j → Γ i j = 0) ∧
      (∀ i j, q < C.deg i + C.deg j → Γ i j = 0) ∧
      (∀ i ∈ s, ∀ j ∈ s, C.delta Γ i j = 0) ∧
      (∀ i j, q < C.deg i + C.deg j → M i j = 0) ∧
      (∀ i ∈ s, ∀ j ∈ s, Γ i j = Φ i j + f i * f j + C.delta M i j) := by
  let T := fun i j ↦ if i ∈ s ∧ j ∈ s then H.ht Φ i j else 0
  let M := fun i j ↦ K i j + T i j
  let Γ := fun i j ↦ if i ∈ s ∧ j ∈ s then Φ i j + f i * f j + C.delta M i j else 0
  have hΓ (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      Γ i j = Φ i j + f i * f j + C.delta M i j := ite_eq_left ⟨hi, hj⟩
  have hzero (i j : I) (h : ∀ x y, C.deg i + C.deg j < C.deg x + C.deg y → Φ x y = 0) :
      Γ i j = 0 := by
    by_cases hmem : i ∈ s ∧ j ∈ s
    · obtain ⟨hi, hj⟩ := hmem
      have hh : C.delta T i j = C.delta (H.ht Φ) i j :=
        C.delta_congr hs (fun _ hx _ hy ↦ ite_eq_left ⟨hx, hy⟩) hi hj
      rw [hΓ i hi j hj, show M = (fun x y ↦ K x y + T x y) from rfl, C.delta_add K T, hh,
        H.leading hs Φ hΦ hi hj (fun x _ y _ ↦ h x y), he i hi j hj]
      grind
    exact ite_eq_right hmem
  refine ⟨Γ, M, fun i j hij ↦ hzero i j (fun x y hxy ↦ hd x y (by omega)),
    fun i j hij ↦ hzero i j (fun x y hxy ↦ hb x y (by omega)),
    residual_closed hs Γ hΦ hf hΓ, ?_, hΓ⟩
  intro i j hij
  unfold M T
  rw [hk i j hij, zero_add]
  split
  · rename_i h
    exact H.ht_zero hs h.1 (fun x _ y _ hxy ↦ hb x y (by omega)) h.2
  rfl

/-- A bounded splitting after projection gives a bounded splitting on the patch. -/
theorem splits_of_pp (hs : C.Closed s)
    (hpp : ∀ (Φ : I → I → F) (q : ℕ), (∀ i j, q < C.deg i + C.deg j → Φ i j = 0) →
      (∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0) →
      ∃ (f : I → F) (K : I → I → F),
        (∀ i, q < 2 * C.deg i → f i = 0) ∧
        (∀ i j, q < C.deg i + C.deg j → K i j = 0) ∧
        (∀ i ∈ s, C.d f i = 0) ∧
        (∀ i ∈ s, ∀ j ∈ s, H.pp Φ i j = f i * f j + C.delta K i j)) :
    C.Splits {s} 0 := by
  intro Φ q hb hΦ
  have main (n : ℕ) (Ψ : I → I → F) (hd : ∀ i j, n ≤ C.deg i + C.deg j → Ψ i j = 0)
      (hb' : ∀ i j, q < C.deg i + C.deg j → Ψ i j = 0)
      (hΨ : ∀ i ∈ s, ∀ j ∈ s, C.delta Ψ i j = 0) :
      ∃ f K, C.Fits {s} q Ψ f K := by
    induction n generalizing Ψ with
    | zero =>
      have hz : ∀ i, C.d 0 i = 0 := fun _ ↦ C.d_zero fun _ _ ↦ rfl
      refine ⟨0, 0, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ i _ ↦ hz i, ?_⟩
      intro _ _ i _ j _
      have hz' : C.d (fun _ ↦ 0) i = 0 := hz i
      simp [hd i j (Nat.zero_le _), delta, hz', hz]
    | succ n ih =>
      obtain ⟨f, K, hfb, hkb, hf, he⟩ := hpp Ψ q hb' hΨ
      obtain ⟨Γ, M, hΓ, hΓb, hΓz, hM, he'⟩ := H.lower_step hs hΨ hd hb' hf hkb he
      obtain ⟨g, L, hg⟩ := ih Γ hΓ hΓb hΓz
      exact combine hfb hM hf he' hg
  obtain ⟨f, K, h⟩ := main (q + 1) Φ hb hb (hΦ _ (Finset.mem_singleton_self _))
  exact ⟨f, K, h.f_bound, h.k_bound, h.cycle, h.eq⟩

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
