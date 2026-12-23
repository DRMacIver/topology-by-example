/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Run
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Existence of runs

Runs of the construction exist, and they are arithmetical in the reals of a larger submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N f β τ 𝒜 : ZFSet.{u}} {l ℓ : ℕ → ℕ} {x : ℕ → Bool}
  {S F b G : ℕ → ZFSet.{u}}

namespace Setting

variable (h : Setting D V T Y H θ N l)

include h

/-- The relation between the numbers of the steps, the old and the new index is arithmetical. -/
theorem ar_entry (hs : IsSeq (D.conds V T Y) H H f ℓ S F) (hf : f ∈ N) (hA : 𝒜 ∈ N) (hβ : β ∈ N)
    (hτ : τ ∈ N) (hbA : ∀ n, b n ∈ 𝒜) (hb : ∀ (n : ℕ) y, ZFSet.pair (zfNat n) y ∈ β ↔ y = b n)
    (hGH : ∀ n, G n ∈ H) (hG : ∀ (n : ℕ) y, ZFSet.pair (zfNat n) y ∈ τ ↔ y = G n) :
    Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ (PointKept.env D V T Y H).Entry (S p.1.2) (F p.1.2)
      (b p.1.1) (zfNat (p.1.1 + 1)) (G p.1.1) (zfNat p.2.unpair.2) (zfNat (ℓ p.2)) (S p.2)
        (F p.2) := by
  have hN := h.model
  have h𝒩 := hN.arithClosed
  have hne := hN.nonempty
  have hω := hN.omega
  have hE := h.env
  have hCF : ZFSet.prod (D.conds V T Y) H ∈ N := hE.entry
  have hC : D.conds V T Y ∈ N := hE.C
  have hH : H ∈ N := hE.H
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun q n v ↦ ∃ v' : ℕ, encode ((n, v), v') = q)
    (by arith h𝒩)
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model hN (R := fun q m v' ↦ ∃ n v : ℕ,
    encode ((n, v), v') = q ∧ m = n + 1) (by arith h𝒩)
  obtain ⟨χ, hχ, hχi⟩ := exists_rel_model hN (R := fun q L _ ↦ ∃ (n v v' : ℕ),
    encode ((n, v), v') = q ∧ L = v'.unpair.2) (by arith h𝒩 [Primrec.unpair])
  have h1 := MeasuredQSet.ar_mem (hN.real (R := fun q ↦ ∃ n ∈ ZFSet.omega.{u},
    ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair q (ZFSet.pair n v) ∈ φ ∧ ∃ m ∈ ZFSet.omega.{u},
    ∃ v' ∈ ZFSet.omega.{u}, ZFSet.pair q (ZFSet.pair m v') ∈ ψ ∧ ∃ L ∈ ZFSet.omega.{u},
    ZFSet.pair q (ZFSet.pair L L) ∈ χ ∧ ∃ a ∈ 𝒜, ZFSet.pair n a ∈ β ∧ ∃ g ∈ H, ZFSet.pair n g ∈ τ ∧
      ∃ k ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod (D.conds V T Y) H, ZFSet.pair v (ZFSet.pair k z) ∈ f ∧
        ∃ S₁ ∈ D.conds V T Y, ∃ F₁ ∈ H, z = ZFSet.pair S₁ F₁ ∧
      ∃ k' ∈ ZFSet.omega, ∃ z' ∈ ZFSet.prod (D.conds V T Y) H,
        ZFSet.pair v' (ZFSet.pair k' z') ∈ f ∧ ∃ S₂ ∈ D.conds V T Y, ∃ F₂ ∈ H,
          z' = ZFSet.pair S₂ F₂ ∧ (PointKept.env D V T Y H).Entry S₁ F₁ a m g L k' S₂ F₂) (by
      obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h.env
      simp only [Set.mem_ofPred_eq, PointKept.env] at *
      unfold Env.Entry Env.Adds Env.IsStep Env.DecBelow Env.DecAll Env.Dec Env.IsCone Env.BigFrom
        Env.Snoc Env.Right
      dsimp only [PointKept.env]
      bdef hne))
  refine (h1.comp h𝒩 Primrec.encode).of_iff fun ⟨⟨n, v⟩, v'⟩ ↦ ?_
  constructor
  · rintro ⟨n₁, hn₁, v₁, hv₁, h2, m, hm, v₂, hv₂, h3, L, hL, h4, a, -, h5, g, -, h6, h7⟩
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨v₁, rfl⟩ := mem_omega_iff.mp hv₁
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨v₂, rfl⟩ := mem_omega_iff.mp hv₂
    obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
    obtain ⟨_, i2⟩ := (hφi _ _ _).mp h2
    obtain ⟨j2, -⟩ := Prod.mk.inj (encode_injective i2)
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj j2
    obtain ⟨_, _, i3, rfl⟩ := (hψi _ _ _).mp h3
    obtain ⟨j3, rfl⟩ := Prod.mk.inj (encode_injective i3)
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj j3
    obtain ⟨_, _, _, i4, rfl⟩ := (hχi _ _ _).mp h4
    obtain ⟨-, rfl⟩ := Prod.mk.inj (encode_injective i4)
    obtain rfl := (hb _ _).mp h5
    obtain rfl := (hG _ _).mp h6
    have h8 := (hs.entry_iff (R := fun _ S₁ F₁ ↦ ∃ k' ∈ ZFSet.omega,
      ∃ z' ∈ ZFSet.prod (D.conds V T Y) H, ZFSet.pair _ (ZFSet.pair k' z') ∈ f ∧
        ∃ S₂ ∈ D.conds V T Y, ∃ F₂ ∈ H, z' = ZFSet.pair S₂ F₂ ∧
          (PointKept.env D V T Y H).Entry S₁ F₁ _ _ _ _ k' S₂ F₂)).mp h7
    exact (hs.entry_iff (R := fun k' S₂ F₂ ↦
      (PointKept.env D V T Y H).Entry _ _ _ _ _ _ k' S₂ F₂)).mp h8
  · intro h2
    refine ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega v, (hφi _ _ _).mpr ⟨v', rfl⟩, _,
      zfNat_mem_omega (n + 1), _, zfNat_mem_omega v', (hψi _ _ _).mpr ⟨n, v, rfl, rfl⟩, _,
      zfNat_mem_omega v'.unpair.2, (hχi _ _ _).mpr ⟨n, v, v', rfl, rfl⟩, _, hbA n,
      (hb _ _).mpr rfl, _, hGH n, (hG _ _).mpr rfl, ?_⟩
    exact (hs.entry_iff (R := fun _ S₁ F₁ ↦ ∃ k' ∈ ZFSet.omega,
      ∃ z' ∈ ZFSet.prod (D.conds V T Y) H, ZFSet.pair _ (ZFSet.pair k' z') ∈ f ∧
        ∃ S₂ ∈ D.conds V T Y, ∃ F₂ ∈ H, z' = ZFSet.pair S₂ F₂ ∧
          (PointKept.env D V T Y H).Entry S₁ F₁ _ _ _ _ k' S₂ F₂)).mpr
      ((hs.entry_iff (R := fun k' S₂ F₂ ↦
        (PointKept.env D V T Y H).Entry _ _ _ _ _ _ k' S₂ F₂)).mpr h2)

end Setting

/-- Dependent choice for an arithmetical relation, along the numbers which arise. -/
theorem exists_seq_of_step {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {R : ℕ → ℕ → ℕ → Prop}
    (hR : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ R p.1.1 p.1.2 p.2) {Q : ℕ → Prop} {i₀ : ℕ} (h0 : Q i₀)
    (h : ∀ n v, Q v → ∃ v', R n v v' ∧ Q v') (hQ : ∀ n v v', Q v → R n v v' → Q v') :
    ∃ I : ℕ → ℕ, I 0 = i₀ ∧ (∀ n, R n (I n) (I (n + 1))) ∧ (∀ n, Q (I n)) ∧
      Ar 𝒩 fun p : ℕ × ℕ ↦ I p.1 = p.2 := by
  obtain ⟨P, hP, hPR⟩ : ∃ P : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 P ∧ ∀ n v v', R n v v' ↔ P ((n, v), v') :=
    ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
  let R' (j v v' : ℕ) : Prop := (j = 0 ∧ v' = i₀) ∨
    ∃ n, j = n + 1 ∧ ((∃ w, P ((n, v), w)) → P ((n, v), v'))
  have hR' : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ R' p.1 p.2.1 p.2.2 := by
    simp only [R']
    arith h𝒩 [hP]
  obtain ⟨g, -, hg, hgA⟩ := hR'.exists_seq h𝒩 (fun j v ↦ by
    rcases j with _ | n
    · exact ⟨i₀, .inl ⟨rfl, rfl⟩⟩
    · by_cases h1 : ∃ w, P ((n, v), w)
      · obtain ⟨w, hw⟩ := h1
        exact ⟨w, .inr ⟨n, rfl, fun _ ↦ hw⟩⟩
      · exact ⟨0, .inr ⟨n, rfl, fun h2 ↦ (h1 h2).elim⟩⟩)
  have hstep (n : ℕ) (hq : Q (g (n + 1))) : R n (g (n + 1)) (g (n + 1 + 1)) := by
    rcases hg (n + 1) with ⟨h1, -⟩ | ⟨m, h1, h2⟩
    · omega
    · obtain rfl : n = m := by omega
      obtain ⟨w, hw, -⟩ := h n _ hq
      exact (hPR _ _ _).mpr (h2 ⟨w, (hPR _ _ _).mp hw⟩)
  have h1 : g 1 = i₀ := by
    rcases hg 0 with ⟨-, h1⟩ | ⟨m, h1, -⟩
    · exact h1
    · omega
  have hq (n : ℕ) : Q (g (n + 1)) := by
    induction n with
    | zero => exact h1 ▸ h0
    | succ n ih => exact hQ n _ _ ih (hstep n ih)
  refine ⟨fun n ↦ g (n + 1), h1, fun n ↦ hstep n (hq n), hq, ?_⟩
  exact hgA.comp h𝒩 (f := fun p : ℕ × ℕ ↦ (p.1 + 1, p.2)) (by arith h𝒩)

end TopologyByExample.Forcing.PointKept
