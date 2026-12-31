/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.KeepingOrder
public import TopologyByExample.Forcing.RandomSouslin.Cross

/-!
# The σ-bounded chain condition and tight approximation systems

In each piece with a finite bound on antichains, seek an approximating pair in a countable
elementary submodel. If its condition is incompatible with the given condition, keep only the
conditions incompatible with it. This lowers the bound, so the search succeeds in finitely many
steps. The result applies in particular to any forcing represented by a probability measure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel Approximation PPointLimit TreePoset Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {J O C L R : ZFSet.{u}}

/-- A piece of the poset has no antichain of size `n + 1`. -/
@[expose] def ForcingPoset.WidthLE (Q : ForcingPoset V) (A : ZFSet.{u}) (n : ℕ) : Prop :=
  ∀ f : Fin (n + 1) → ZFSet.{u}, (∀ i, f i ∈ A) →
    (∀ i j, i ≠ j → ¬ Q.Compat (f i) (f j)) → False

/-- The poset has an internal cover by countably many sets, each with a finite bound on the
sizes of its antichains. -/
@[expose] def HasSigmaBoundedCC (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) :
    Prop :=
  ∃ B ∈ V, ∀ p ∈ Q.P, ∃ i ∈ ZFSet.omega, ZFSet.pair i p ∈ B ∧
    ∃ n, Q.WidthLE (ZFSet.sep (fun q ↦ ZFSet.pair i q ∈ B) Q.P) n

/-- Discarding everything compatible with a member lowers the bound on antichains. -/
theorem ForcingPoset.WidthLE.reduce {A q : ZFSet.{u}} {n : ℕ}
    (h : Q.WidthLE A (n + 1)) (hq : q ∈ A) :
    Q.WidthLE (ZFSet.sep (fun p ↦ ¬ Q.Compat p q) A) n := by
  intro f hf hi
  refine h (Fin.cons q f) (Fin.cases hq fun i ↦ (ZFSet.mem_sep.mp (hf i)).1) ?_
  intro i j
  refine Fin.cases ?_ (fun i ↦ ?_) i <;> refine Fin.cases ?_ (fun j ↦ ?_) j
  · exact fun h ↦ (h rfl).elim
  · exact fun _ hc ↦ (ZFSet.mem_sep.mp (hf j)).2 hc.symm
  · exact fun _ ↦ (ZFSet.mem_sep.mp (hf i)).2
  · exact fun h ↦ hi i j fun e ↦ h (e ▸ rfl)

/-- A σ-bounded poset keeps every tight approximation system. -/
theorem HasSigmaBoundedCC.keepsSystem (hQ : HasSigmaBoundedCC V Q) (h : IsApprox V J O C L R)
    (ht : IsTight V J O L R) : KeepsSystem Q J O L R := by
  intro D hD
  obtain ⟨B, hB, hcov⟩ := hQ
  obtain ⟨θ, K, hK, hs⟩ := exists_model_list (V := V) [Q.P, Q.le, D, J, O, C, L, R, B]
    (by simp [Q.P_mem, Q.le_mem, hD, h.label_mem, h.obj_mem, h.list_mem, h.left_mem, h.right_mem,
      hB])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hs
  obtain ⟨hP, hle, hDK, hJ, hO, hC, hL, hR, hBK⟩ := hs
  refine ⟨_, hK.height_mem, fun p hp o ho t htJ hpo hoR ↦ ?_⟩
  obtain ⟨i, hi, hip, n, hn⟩ := hcov p hp
  have hiK := hK.countable_subset (hK.omega_mem hBK) isCountableIn_omega hi
  suffices ∀ (k : ℕ) A, A ∈ K → A ⊆ Q.P → p ∈ A → Q.WidthLE A k →
      ∃ q ∈ Q.P, ∃ o' ∈ O, ZFSet.pair q o' ∈ D ∧ Tr L o' (Model.height V K) t ∧ Q.Compat p q
      from this n _ (hK.section_mem hP hBK hiK) ZFSet.sep_subset (ZFSet.mem_sep.mpr ⟨hp, hip⟩) hn
  intro k
  induction k with
  | zero =>
    exact fun A _ _ hpA hA ↦ (hA (fun _ ↦ p) (fun _ ↦ hpA)
      (fun i j h ↦ (h (Fin.ext (by omega))).elim)).elim
  | succ k ih =>
    intro A hA hAP hpA hk
    let E := ZFSet.sep (fun o ↦ ∃ q ∈ A, ZFSet.pair q o ∈ D) O
    have hE : E ∈ K := hK.sep hO (.bex 1 (.pair_mem 0 1 3)) [A, D] (by simp [hA, hDK])
      fun _ _ ↦ Iff.rfl
    obtain ⟨o', ho', ho'K, ho'L⟩ := h.reflect hK hJ hO hC hL hR hE ZFSet.sep_subset
      (ht E (hK.trans hE) ZFSet.sep_subset) htJ ⟨o, ZFSet.mem_sep.mpr ⟨ho, p, hpA, hpo⟩, hoR⟩
    obtain ⟨ho'O, ho'D⟩ := ZFSet.mem_sep.mp ho'
    obtain ⟨q, hqK, hqA, hqo⟩ := hK.witness hA (P := fun q ↦ ZFSet.pair q o' ∈ D)
      (.pair_mem 0 1 2) [o', D] (by simp [ho'K, hDK]) (fun _ _ ↦ Iff.rfl) ho'D
    by_cases hc : Q.Compat p q
    · exact ⟨q, hAP hqA, o', ho'O, hqo, ho'L, hc⟩
    exact ih _ (hK.sep hA (pureDelta0_meets 1 2 0 3).not [Q.P, Q.le, q] (by simp [hP, hle, hqK])
      fun _ _ ↦ Iff.rfl) (fun _ h ↦ hAP (ZFSet.mem_sep.mp h).1)
        (ZFSet.mem_sep.mpr ⟨hpA, hc⟩) (hk.reduce hqA)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A measure representation yields a σ-bounded cover by lower bounds on measure. -/
theorem MeasureRep.hasSigmaBoundedCC (m : MeasureRep.{u, v} M.carrier P) :
    HasSigmaBoundedCC M.carrier P := by
  let F (i p : ZFSet.{u}) := ∃ n : ℕ, i = zfNat n ∧ m.μ.real (m.c P.one) ≤ n * m.μ.real (m.c p)
  have hF : Definable2 M.carrier (fun i p ↦ p ∈ P.P ∧ F i p) := by
    have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
    refine ((((m.compare 1).reindex (fun | 0 => 0 | 1 => 3 | 2 => 1 | _ => 2)).spec
      (trans P.P_mem P.one_mem_P)).spec h1).of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨-, hp, a, b, ha, hb, h⟩
      obtain rfl := zfNat_injective (show zfNat.{u} 1 = zfNat a from ha)
      exact ⟨hp, b, hb, by simpa using h⟩
    · rintro ⟨hp, n, hn, h⟩
      exact ⟨P.one_mem_P, hp, 1, n, rfl, hn, by simpa using h⟩
  refine ⟨_, pairSep_mem hF omega_mem P.P_mem, fun p hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (m.μ.real (m.c P.one) / m.μ.real (m.c p))
  refine ⟨_, zfNat_mem_omega n, pair_mem_pairSep.mpr ⟨zfNat_mem_omega n, hp, hp, n, rfl,
    ((div_lt_iff₀ (m.pos _ hp)).mp hn).le⟩, n, fun f hf hi ↦ ?_⟩
  have hfP i := (ZFSet.mem_sep.mp (hf i)).1
  have hμ (i) : m.μ.real (m.c P.one) ≤ n * m.μ.real (m.c (f i)) := by
    obtain ⟨-, -, -, b, hb, h⟩ := pair_mem_pairSep.mp (ZFSet.mem_sep.mp (hf i)).2
    exact (zfNat_injective hb).symm ▸ h
  have hsum := m.sum_le Finset.univ f (fun i _ ↦ hfP i)
    (fun i _ j _ e ↦ m.null_of_not_compat (hfP i) (hfP j) (hi i j e))
    (fun i _ ↦ m.mono _ _ (ForcingPoset.le_one' (hfP i)))
  have hl := Finset.sum_le_sum (s := Finset.univ) (fun i _ ↦ hμ i)
  rw [← Finset.mul_sum] at hl
  replace hl := hl.trans (mul_le_mul_of_nonneg_left hsum (Nat.cast_nonneg n))
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    Nat.cast_add, Nat.cast_one] at hl
  linarith [m.pos _ P.one_mem_P]

/-- The one-step preservation criterion suffices for arbitrary forcing extensions preserving
`ω₁`. -/
theorem KeepsSystem.isTight_extend (hk : KeepsSystem P J O L R)
    (h : IsApprox M.carrier J O C L R) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsTight (M.extend P hG).carrier J O L R := by
  refine Approximation.isTight_extend h hG h1 fun D hD p hp ↦ ?_
  obtain ⟨β, hβ, hb⟩ := hk D hD.mem
  refine ⟨p, .refl hp, β, hβ, fun t ht r hr ↦ ?_⟩
  by_cases hn : ∀ s, P.Le s r → ∀ o ∈ O, Tr R o β t → ZFSet.pair s o ∉ D
  · exact ⟨r, .refl hr.mem_left, .inr hn⟩
  push Not at hn
  obtain ⟨s, hs, o, ho, hR, hso⟩ := hn
  obtain ⟨q, _, o', ho', hqo, hL, u, -, hus, huq⟩ := hb s hs.mem_left o ho t ht hso hR
  exact ⟨u, hus.trans hs, .inl ⟨o', ho', hL, hD.down hqo huq⟩⟩

end TopologyByExample.Forcing
