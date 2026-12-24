/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LiftedGuideCode
public import TopologyByExample.Forcing.CaptureBorelStep.PrincipalTable
public import TopologyByExample.Forcing.CaptureSymmetry.Maximal
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Maximum-principle `T.order 0`-name for `BorelGuideLiftSeq.Φ_tab`

Proves `exists_guideLiftSeq_name`: given a ccc forcing `P` over `M` preserving
`ℵ₁`, `CHIn`, `Sections`, and `HasPosExt`, and a `P`-name `B₀` forced to lie
in `positives M[G] X (zfNat l)`, there is a single `P`-name `Φ_name ∈ M`
such that in every `P`-generic extension `M[G]` there exists
`L : BorelGuideLiftSeq M[G] X l (val G B₀)` with `L.Φ_tab = val G Φ_name`.

We obtain this directly from `CaptureSymmetry.maximal_principle` by showing
that the conjunction of the `BorelGuideLiftSeq` axioms (with `κ = aleph1In M`
passed as a constant parameter, since `P` preserves `ℵ₁`) is `Uniform`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureBorelStep CaptureSymmetry CaptureFormula TreePoset

/-! ### 1. `Uniform` predicates for `tuples`, `cylinders`, `SigmaClosed`, and `borel` -/

/-- Helper: `Uniform` predicate for `ρ 0 ∈ ρ 1`. -/
private theorem umem (i j : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ i ∈ ρ j :=
  ⟨.mem i j, fun _ _ _ _ ↦ Iff.rfl⟩

/-- Helper: `Uniform` predicate for `∀ x ∈ ρ a, P (envCons x ρ)`. -/
private theorem uall_mem {a : ℕ}
    {P : ∀ (V : Set ZFSet.{u}), [TransitiveModel V] → (ℕ → ZFSet.{u}) → Prop}
    (hP : Uniform.{u} P) :
    Uniform.{u} fun V _ ρ ↦ ∀ x ∈ ρ a, P V (envCons x ρ) :=
  (Uniform.ex ((umem 0 (a + 1)).and hP.not)).not.of_iff fun V _ ρ hρ ↦ by
    constructor
    · intro hh x hx
      exact by_contra fun hn ↦ hh ⟨x, TransitiveModel.trans (hρ a) hx, hx, hn⟩
    · rintro hall ⟨x, _, hx, hn⟩; exact hn (hall x hx)

/-- Helper: `Uniform` predicate for `∃ x ∈ ρ a, P (envCons x ρ)`. -/
private theorem uex_mem {a : ℕ}
    {P : ∀ (V : Set ZFSet.{u}), [TransitiveModel V] → (ℕ → ZFSet.{u}) → Prop}
    (hP : Uniform.{u} P) :
    Uniform.{u} fun V _ ρ ↦ ∃ x ∈ ρ a, P V (envCons x ρ) :=
  (Uniform.ex ((umem 0 (a + 1)).and hP)).of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨x, _, hx, hp⟩ ↦ ⟨x, hx, hp⟩,
     fun ⟨x, hx, hp⟩ ↦ ⟨x, TransitiveModel.trans (hρ a) hx, hx, hp⟩⟩

/-- Helper: `Uniform` predicate for `ρ 0 = ρ 1`. -/
private theorem ueq (i j : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ i = ρ j :=
  ⟨.eq i j, fun _ _ _ _ ↦ Iff.rfl⟩

/-- Helper: `Uniform` predicate for `ρ i ⊆ ρ j`. -/
private theorem usub (i j : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ i ⊆ ρ j :=
  (uall_mem (a := i) (umem 0 (j + 1))).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Helper: `Uniform` predicate for `ρ 0 = ZFSet.pair (ρ 1) (ρ 2)`. -/
private theorem ueq_pair (z a b : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ ρ z = ZFSet.pair (ρ a) (ρ b) := by
  uform

/-- Helper: `Uniform` predicate for `ZFSet.IsFunc (ρ d) (ρ c) (ρ f)`. -/
private theorem uisFunc (d c f : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ ZFSet.IsFunc (ρ d) (ρ c) (ρ f) := by
  have h1 : Uniform.{u} fun _ _ ρ ↦
      ∀ z ∈ ρ f, ∃ a ∈ ρ d, ∃ b ∈ ρ c, z = ZFSet.pair a b :=
    uall_mem (a := f) (uex_mem (a := d + 1)
      (uex_mem (a := c + 2) (ueq_pair 2 1 0)))
  have h2 : Uniform.{u} fun V _ ρ ↦
      ∀ a ∈ ρ d, ∃ b ∈ ρ c, ZFSet.pair a b ∈ ρ f ∧
        ∀ b' ∈ V, ZFSet.pair a b' ∈ ρ f → b' = b :=
    uall_mem (a := d) (uex_mem (a := c + 1)
      ((by uform : Uniform.{u} fun _ _ ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ (f + 2)).and
        (by uform : Uniform.{u} fun V _ ρ ↦
          ∀ b' ∈ V, ZFSet.pair (ρ 1) b' ∈ ρ (f + 2) → b' = ρ 0)))
  exact (h1.and h2).of_iff fun V _ ρ hρ ↦ by
    constructor
    · rintro ⟨hs, ht⟩
      refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := hs z hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · obtain ⟨b, hb, hab, hu⟩ := ht a ha
        exact ⟨b, hab, fun b' hb' ↦ hu b' (by
          obtain ⟨_, _, b₀, hb₀, he⟩ := hs _ hb'
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he
          exact TransitiveModel.trans (hρ c) hb₀) hb'⟩
    · rintro ⟨hs, ht⟩
      refine ⟨fun z hz ↦ let ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hs hz)
          ⟨a, ha, b, hb, he⟩,
        fun a ha ↦ let ⟨b, hab, hu⟩ := ht a ha
          ⟨b, (ZFSet.pair_mem_prod.mp (hs hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩

/-- Helper: `Uniform` predicate for `ρ 0 = ZFSet.omega.{u}`. -/
private theorem ueq_omega : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.omega.{u} := by
  have h0 : Uniform.{u} fun _ _ ρ ↦ (∅ : ZFSet.{u}) ∈ ρ 0 := by uform
  have hs : Uniform.{u} fun _ _ ρ ↦ ∀ x ∈ ρ 0, insert x x ∈ ρ 0 := by uform
  have hmin : Uniform.{u} fun V _ ρ ↦
      ∀ y ∈ V, (∅ ∈ y ∧ ∀ x ∈ y, insert x x ∈ y) → ρ 0 ⊆ y := by uform
  exact (h0.and (hs.and hmin)).of_iff fun V _ ρ _ ↦ by
    constructor
    · rintro ⟨h0, hs, hmin⟩
      have hsub : ZFSet.omega.{u} ⊆ ρ 0 := fun n hn ↦ by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        induction k with
        | zero => exact h0
        | succ k ih => exact hs _ (ih (zfNat_mem_omega k))
      have hsup : ρ 0 ⊆ ZFSet.omega.{u} := hmin ZFSet.omega.{u} omega_mem
        ⟨ZFSet.omega_zero, fun _ hx ↦ by
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp hx
          have hmem : zfNat.{u} (k + 1) ∈ ZFSet.omega.{u} := zfNat_mem_omega (k + 1)
          simpa [zfNat] using hmem⟩
      exact ZFSet.ext fun x ↦ ⟨fun h ↦ hsup h, fun h ↦ hsub h⟩
    · rintro he; rw [he]
      refine ⟨ZFSet.omega_zero, fun x hx ↦ by
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp hx
          have hmem : zfNat.{u} (k + 1) ∈ ZFSet.omega.{u} := zfNat_mem_omega (k + 1)
          simpa [zfNat] using hmem,
        fun y _ ⟨h0, hs⟩ n hn ↦ by
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
          induction k with
          | zero => exact h0
          | succ k ih => exact hs _ (ih (zfNat_mem_omega k))⟩

/-- Helper: `Uniform` predicate for `IsCountableIn V (ρ a)`. -/
private theorem uisCountable (a : ℕ) :
    Uniform.{u} fun V _ ρ ↦ IsCountableIn V (ρ a) := by
  have hω := ueq_omega.{u}
  have hf : Uniform.{u} fun _ _ ρ ↦
      ∀ z ∈ ρ 0, ∃ p ∈ ρ (a + 2), ∃ n ∈ ρ 1, z = ZFSet.pair p n :=
    uall_mem (a := 0) (uex_mem (a := a + 3)
      (uex_mem (a := 3) (ueq_pair 2 1 0)))
  have htot : Uniform.{u} fun _ _ ρ ↦
      ∀ p ∈ ρ (a + 2), ∃ n ∈ ρ 1, ZFSet.pair p n ∈ ρ 0 := by uform
  have hinj : Uniform.{u} fun _ _ ρ ↦
      ∀ p₁ ∈ ρ (a + 2), ∀ p₂ ∈ ρ (a + 2), ∀ n ∈ ρ 1,
        ZFSet.pair p₁ n ∈ ρ 0 → ZFSet.pair p₂ n ∈ ρ 0 → p₁ = p₂ := by uform
  have hfn : Uniform.{u} fun _ _ ρ ↦
      ∀ p ∈ ρ (a + 2), ∀ n₁ ∈ ρ 1, ∀ n₂ ∈ ρ 1,
        ZFSet.pair p n₁ ∈ ρ 0 → ZFSet.pair p n₂ ∈ ρ 0 → n₁ = n₂ := by uform
  have hbody := Uniform.ex (hω.and (Uniform.ex (hf.and (htot.and (hinj.and hfn)))))
  exact hbody.of_iff fun V _ ρ _ ↦ by
    unfold IsCountableIn HasInjectionIn
    constructor
    · rintro ⟨ω, _, hωe, f, hfm, hsub, htot, hinj, hfn⟩
      change ω = ZFSet.omega.{u} at hωe
      subst hωe
      dsimp only [envCons] at hsub htot hinj hfn
      exact ⟨f, hfm, ⟨fun z hz ↦ let ⟨p, hp, n, hn, he⟩ := hsub z hz
          he ▸ ZFSet.pair_mem_prod.mpr ⟨hp, hn⟩,
        fun p hp ↦ let ⟨n, hn, hpn⟩ := htot p hp
          ⟨n, hpn, fun n' hn' ↦ hfn p hp n' (by
            obtain ⟨_, _, n₀, hn₀, he⟩ := hsub _ hn'
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he; exact hn₀) n hn hn' hpn⟩⟩,
        fun p₁ hp₁ p₂ hp₂ n h1 h2 ↦ hinj p₁ hp₁ p₂ hp₂ n h1 h2⟩
    · rintro ⟨f, hfm, ⟨hsub, htot⟩, hinj⟩
      refine ⟨ZFSet.omega.{u}, omega_mem, rfl, f, hfm, ?_, ?_, ?_, ?_⟩
      · dsimp only [envCons]
        intro z hz; obtain ⟨p, hp, n, hn, he⟩ := ZFSet.mem_prod.mp (hsub hz)
        exact ⟨p, hp, n, hn, he⟩
      · dsimp only [envCons]
        intro p hp; obtain ⟨n, hpn, _⟩ := htot p hp
        exact ⟨n, (ZFSet.pair_mem_prod.mp (hsub hpn)).2, hpn⟩
      · dsimp only [envCons]
        intro p₁ hp₁ p₂ hp₂ n hn h1 h2; exact hinj p₁ hp₁ p₂ hp₂ n hn h1 h2
      · dsimp only [envCons]
        intro p hp n₁ _ n₂ _ h1 h2
        obtain ⟨n, hpn, hu⟩ := htot p hp
        exact (hu n₁ h1).trans (hu n₂ h2).symm

/-- Helper: `Uniform` equivalence `A ↔ B`. -/
private theorem uiff {A B : ∀ (V : Set ZFSet.{u}), [TransitiveModel V] → (ℕ → ZFSet.{u}) → Prop}
    (hA : Uniform.{u} A) (hB : Uniform.{u} B) :
    Uniform.{u} fun V _ ρ ↦ A V ρ ↔ B V ρ :=
  ((hA.not.or hB).and (hB.not.or hA)).of_iff fun V _ ρ _ ↦ by
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨fun ha ↦ h1.elim (fun h ↦ (h ha).elim) id,
             fun hb ↦ h2.elim (fun h ↦ (h hb).elim) id⟩
    · intro h
      exact ⟨(em (A V ρ)).elim (fun ha ↦ .inr (h.mp ha)) .inl,
             (em (B V ρ)).elim (fun hb ↦ .inr (h.mpr hb)) .inl⟩

/-- `Uniform` predicate for `ρ t = tuples V (ρ x) (ρ m)`. -/
private theorem ueq_tuples (t x m : ℕ) :
    Uniform.{u} fun V _ ρ ↦ ρ t = tuples V (ρ x) (ρ m) := by
  have hfn := uisFunc (m + 1) (x + 1) 0
  have h := (Uniform.ex (uiff (umem 0 (t + 1)) hfn).not).not
  exact h.of_iff fun V _ ρ hρ ↦ by
    constructor
    · intro hh; ext z
      by_cases hz : z ∈ V
      · rw [tuples, mem_funsIn (hρ m) (hρ x)]
        have hiff := by_contra fun hn ↦ hh ⟨z, hz, hn⟩
        exact ⟨fun h1 ↦ ⟨hz, hiff.mp h1⟩, fun ⟨_, h2⟩ ↦ hiff.mpr h2⟩
      · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ t) h1)).elim,
          fun h1 ↦ (hz (TransitiveModel.trans (tuples_mem _ (hρ x) _ (hρ m)) h1)).elim⟩
    · rintro he ⟨z, hz, hn⟩
      exact hn (by
        change z ∈ ρ t ↔ _
        rw [he, tuples, mem_funsIn (hρ m) (hρ x)]
        exact ⟨fun h ↦ h.2, fun h ↦ ⟨hz, h⟩⟩)

/-- `Uniform` predicate for `ρ c = cylinders V (ρ x) (ρ m)`. -/
private theorem ueq_cylinders (c x m : ℕ) :
    Uniform.{u} fun V _ ρ ↦ ρ c = cylinders V (ρ x) (ρ m) := by
  have ht := ueq_tuples 0 (x + 2) (m + 2)
  have hcyl : Uniform.{u} fun _ _ ρ ↦
      ∀ t ∈ ρ 1, t ∈ ρ 0 ↔ apply (apply t (ρ 2)) (ρ 3) = ρ 4 := by
    uform [CaptureFormula.Term.value]
  have hω := ueq_omega.{u}
  have hcyl_r : Uniform.{u} fun _ _ ρ ↦
      ∀ t ∈ ρ 4, t ∈ ρ 3 ↔ apply (apply t (ρ 2)) (ρ 1) = ρ 0 :=
    (hcyl.reindex fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 1 | _ => 0).of_iff fun _ _ _ _ ↦ Iff.rfl
  have ha : Uniform.{u} fun V _ ρ ↦
      ∀ A ∈ V, A ∈ ρ (c + 2) ↔ A ⊆ ρ 0 ∧
        ∃ i ∈ ρ (m + 2), ∃ j ∈ ρ 1, ∃ k ∈ ρ 1,
          ∀ t ∈ ρ 0, t ∈ A ↔ apply (apply t i) j = k :=
    (Uniform.ex (uiff (umem 0 (c + 3))
      ((usub 0 1).and (uex_mem (a := m + 3) (uex_mem (a := 3) (uex_mem (a := 4)
        hcyl_r))))).not).not.of_iff fun _ _ _ _ ↦
      ⟨fun hno A hAm ↦ by_contra fun hn ↦ hno ⟨A, hAm, hn⟩,
       fun hall ⟨A, hAm, hn⟩ ↦ hn (hall A hAm)⟩
  exact (Uniform.ex (hω.and (Uniform.ex (ht.and ha)))).of_iff fun V _ ρ hρ ↦ by
    constructor
    · rintro ⟨ω, _, hωe, T, _, hTe, hall⟩
      change ω = ZFSet.omega.{u} at hωe
      subst hωe
      change T = tuples V (ρ x) (ρ m) at hTe
      subst hTe
      ext A
      by_cases hAm : A ∈ V
      · exact (hall A hAm).trans (by
          rw [mem_cylinders (hρ x) (hρ m)]
          exact ⟨fun h ↦ ⟨hAm, h⟩, And.right⟩)
      · exact ⟨fun h1 ↦ (hAm (TransitiveModel.trans (hρ c) h1)).elim,
          fun h1 ↦ (hAm (TransitiveModel.trans (cylinders_mem _ (hρ x) _ (hρ m)) h1)).elim⟩
    · rintro he
      refine ⟨ZFSet.omega.{u}, omega_mem, rfl, tuples V (ρ x) (ρ m),
        tuples_mem _ (hρ x) _ (hρ m), rfl, fun A hAm ↦ ?_⟩
      change A ∈ ρ c ↔ _
      rw [he, mem_cylinders (hρ x) (hρ m)]
      exact ⟨And.right, fun h ↦ ⟨hAm, h⟩⟩

/-- `Uniform` predicate for `SigmaClosed V (ρ p) (ρ b)`. -/
private theorem uSigmaClosed (p b : ℕ) :
    Uniform.{u} fun V _ ρ ↦ SigmaClosed V (ρ p) (ρ b) := by
  have h1 := uall_mem (a := b) (usub 0 (p + 1))
  have h2 := uall_mem (a := b) (uex_mem (a := b + 1)
    (uall_mem (a := p + 2) (by uform : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 1 ↔ ρ 0 ∉ ρ 2)))
  have h3 := (Uniform.ex ((uisCountable 0).and ((usub 0 (b + 1)).and
    ((uex_mem (a := b + 1) (by uform : Uniform.{u} fun V _ ρ ↦
      ∀ x ∈ V, x ∈ ρ 0 ↔ ∃ y ∈ ρ 1, x ∈ y))).not))).not
  exact (h1.and (h2.and h3)).of_iff fun V _ ρ hρ ↦ by
    constructor
    · rintro ⟨hs, hc, hj⟩
      refine ⟨hs, fun A hA ↦ ?_, fun C hCm hCB hCc ↦ ?_⟩
      · obtain ⟨B, hBb, hBiff⟩ := hc A hA
        have hBeq : B = neg (ρ p) A := ZFSet.ext fun x ↦ by
          by_cases hxp : x ∈ ρ p
          · simp only [neg, ZFSet.mem_sep, hxp, true_and]; exact hBiff x hxp
          · exact ⟨fun h ↦ (hxp (hs B hBb h)).elim,
              fun h ↦ (hxp (ZFSet.mem_sep.mp h).1).elim⟩
        exact hBeq ▸ hBb
      · exact by_contra fun hn ↦ hj ⟨C, hCm, hCc, hCB, fun ⟨U, hUb, hUiff⟩ ↦
          hn ((ZFSet.ext fun x ↦ by
            by_cases hxm : x ∈ V
            · exact (hUiff x hxm).trans ZFSet.mem_sUnion.symm
            · exact ⟨fun h ↦ (hxm (TransitiveModel.trans
                  (TransitiveModel.trans (hρ b) hUb) h)).elim,
                fun h ↦ (hxm (TransitiveModel.trans (sUnion_mem hCm) h)).elim⟩) ▸ hUb)⟩
    · intro hS
      refine ⟨hS.sub, fun A hA ↦ ⟨neg (ρ p) A, hS.compl A hA, fun x hxp ↦ ?_⟩,
        fun ⟨C, hCm, hCc, hCB, hno⟩ ↦ hno ⟨ZFSet.sUnion C, hS.join C hCm hCB hCc,
          fun x _ ↦ ZFSet.mem_sUnion⟩⟩
      change x ∈ neg (ρ p) A ↔ x ∉ A
      exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hxp, h⟩⟩

/-- `Uniform` predicate for `ρ y = borel V (ρ x) (ρ m)`. -/
private theorem ueq_borel (y x m : ℕ) :
    Uniform.{u} fun V _ ρ ↦ ρ y = borel V (ρ x) (ρ m) := by
  have ht := ueq_tuples 0 (x + 1) (m + 1)
  have hc := ueq_cylinders 0 (x + 2) (m + 2)
  have hsc := uSigmaClosed 3 0
  have hinner : Uniform.{u} fun V _ ρ ↦
      ∀ B ∈ V, SigmaClosed V (ρ 2) B → ρ 1 ⊆ B → ρ 0 ∈ B :=
    (Uniform.ex ((hsc.and (usub 2 0)).and (umem 1 0).not)).not.of_iff fun V _ ρ _ ↦ by
      constructor
      · intro hno B hBm hBsc hGB
        exact by_contra fun hn ↦ hno ⟨B, hBm, ⟨hBsc, hGB⟩, hn⟩
      · rintro hall ⟨B, hBm, ⟨hBsc, hGB⟩, hn⟩; exact hn (hall B hBm hBsc hGB)
  have ha := (Uniform.ex (uiff (umem 0 (y + 3)) ((usub 0 2).and hinner)).not).not
  exact (Uniform.ex (ht.and (Uniform.ex (hc.and ha)))).of_iff fun V _ ρ hρ ↦ by
    constructor
    · rintro ⟨P, _, hPe, G, _, hGe, hall⟩
      change P = tuples V (ρ x) (ρ m) at hPe
      subst hPe
      change G = cylinders V (ρ x) (ρ m) at hGe
      subst hGe
      ext A
      by_cases hAm : A ∈ V
      · have hAiff : A ∈ ρ y ↔ A ⊆ tuples V (ρ x) (ρ m) ∧
            ∀ B ∈ V, SigmaClosed V (tuples V (ρ x) (ρ m)) B →
              cylinders V (ρ x) (ρ m) ⊆ B → A ∈ B :=
          by_contra fun hn ↦ hall ⟨A, hAm, hn⟩
        rw [hAiff, borel, mem_generated (tuples_mem _ (hρ x) _ (hρ m))]
        exact ⟨fun h ↦ ⟨hAm, h⟩, And.right⟩
      · exact ⟨fun h ↦ (hAm (TransitiveModel.trans (hρ y) h)).elim,
          fun h ↦ (hAm (TransitiveModel.trans (borel_mem _ (hρ x) _ (hρ m)) h)).elim⟩
    · rintro he
      refine ⟨tuples V (ρ x) (ρ m), tuples_mem _ (hρ x) _ (hρ m), rfl,
        cylinders V (ρ x) (ρ m), cylinders_mem _ (hρ x) _ (hρ m), rfl, fun ⟨A, hAm, hn⟩ ↦ hn ?_⟩
      change A ∈ ρ y ↔ A ⊆ tuples V (ρ x) (ρ m) ∧
        ∀ B ∈ V, SigmaClosed V (tuples V (ρ x) (ρ m)) B →
          cylinders V (ρ x) (ρ m) ⊆ B → A ∈ B
      rw [he, borel, mem_generated (tuples_mem _ (hρ x) _ (hρ m))]
      exact ⟨And.right, fun h ↦ ⟨hAm, h⟩⟩

/-! ### 2. `Uniform` predicate for `IsGuideLiftTab` and `exists_guideLiftSeq_name` -/

/-- Set-theoretic predicate capturing all fields of `BorelGuideLiftSeq` that
depend on `Φ_tab`, with `κ` passed as an explicit parameter (`aleph1In M` in
our `ℵ₁`-preserving ccc forcing). -/
def IsGuideLiftTab (V : Set ZFSet.{u}) [TransitiveModel V]
    (κ X B Φ_tab : ZFSet.{u}) (l : ℕ) : Prop :=
  (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u},
    ZFSet.IsFunc (borel V X (ordAdd m (zfNat l))) (borel V X m)
      (apply Φ_tab (ZFSet.pair r m))) ∧
  (∀ r ∈ κ, ∀ n ∈ ZFSet.omega.{u}, ∀ R₁ ∈ borel V X (ordAdd n (zfNat l)),
    ∀ R₂ ∈ borel V X (ordAdd (ordAdd n (zfNat 1)) (zfNat l)),
      (∀ u ∈ tuples V X (ordAdd n (zfNat 1)), ∀ z ∈ B,
        (∃ t₁ ∈ tuples V X (ordAdd n (zfNat l)),
          (∀ i ∈ n, apply t₁ i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t₁ (ordAdd n q) = apply z q) ∧ t₁ ∈ R₁) ↔
        (∃ t₂ ∈ tuples V X (ordAdd (ordAdd n (zfNat 1)) (zfNat l)),
          (∀ i ∈ ordAdd n (zfNat 1), apply t₂ i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t₂ (ordAdd (ordAdd n (zfNat 1)) q) = apply z q) ∧ t₂ ∈ R₂)) →
      ¬ Positive V X (ordAdd n (zfNat 1)) (ZFSet.sep (fun u ↦
        ¬ ((∃ u' ∈ tuples V X n, (∀ i ∈ n, apply u' i = apply u i) ∧
              u' ∈ apply (apply Φ_tab (ZFSet.pair r n)) R₁) ↔
           u ∈ apply (apply Φ_tab (ZFSet.pair r (ordAdd n (zfNat 1)))) R₂))
        (tuples V X (ordAdd n (zfNat 1))))) ∧
  (∀ r ∈ κ, IsBorelUltra V X (zfNat l) B
    (ZFSet.sep (fun A ↦ (∅ : ZFSet.{u}) ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat 0))) A)
      (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X (zfNat l))))) ∧
  (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V X (ordAdd m (zfNat l)),
    ∀ u ∈ tuples V X m, u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R →
      Positive V X (zfNat l) (ZFSet.sep (fun z ↦
        ∃ t ∈ tuples V X (ordAdd m (zfNat l)),
          (∀ i ∈ m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R) B)) ∧
  (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V X (ordAdd m (zfNat l)),
    ∀ u ∈ tuples V X m,
      (∀ z ∈ B, ∃ t ∈ tuples V X (ordAdd m (zfNat l)),
        (∀ i ∈ m, apply t i = apply u i) ∧
        (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R) →
      u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R) ∧
  (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u},
    ∀ R₁ ∈ borel V X (ordAdd m (zfNat l)),
    ∀ R₂ ∈ borel V X (ordAdd m (zfNat l)),
    ∀ R₃ ∈ borel V X (ordAdd m (zfNat l)),
    ∀ u ∈ tuples V X m,
      u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₁ →
      u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₂ →
      (∀ z ∈ B,
        ((∃ t ∈ tuples V X (ordAdd m (zfNat l)),
          (∀ i ∈ m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R₁) ∧
         (∃ t ∈ tuples V X (ordAdd m (zfNat l)),
          (∀ i ∈ m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R₂)) →
        (∃ t ∈ tuples V X (ordAdd m (zfNat l)),
          (∀ i ∈ m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R₃)) →
      u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₃) ∧
  (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u},
    ∀ R₁ ∈ borel V X (ordAdd m (zfNat l)),
    ∀ R₂ ∈ borel V X (ordAdd m (zfNat l)),
    ∀ u ∈ tuples V X m,
      (∀ z ∈ B,
        (∃ t ∈ tuples V X (ordAdd m (zfNat l)),
          (∀ i ∈ m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R₁) ∨
        (∃ t ∈ tuples V X (ordAdd m (zfNat l)),
          (∀ i ∈ m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R₂)) →
      u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₁ ∨
      u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₂) ∧
  (∀ r ∈ κ, ∀ N ∈ ZFSet.omega.{u}, ∀ m₁ ∈ ZFSet.omega.{u}, ∀ m₂ ∈ ZFSet.omega.{u},
    ∀ σ₁ ∈ funsIn V m₁ N, ∀ σ₂ ∈ funsIn V m₂ N,
    ∀ R₁ ∈ borel V X (ordAdd m₁ (zfNat l)), ∀ R₂ ∈ borel V X (ordAdd m₂ (zfNat l)),
      ∃ E ∈ V, E ⊆ X ∧ IsCountableIn V E ∧
        ∀ u ∈ tuples V X N, Distinct N u → CaptureVertices.Avoids N u E →
          (∀ z ∈ B,
            (∃ u₁ ∈ tuples V X m₁, (∀ i ∈ m₁, apply u₁ i = apply u (apply σ₁ i)) ∧
              ∃ t₁ ∈ tuples V X (ordAdd m₁ (zfNat l)),
                (∀ i ∈ m₁, apply t₁ i = apply u₁ i) ∧
                (∀ q ∈ zfNat l, apply t₁ (ordAdd m₁ q) = apply z q) ∧ t₁ ∈ R₁) ↔
            (∃ u₂ ∈ tuples V X m₂, (∀ i ∈ m₂, apply u₂ i = apply u (apply σ₂ i)) ∧
              ∃ t₂ ∈ tuples V X (ordAdd m₂ (zfNat l)),
                (∀ i ∈ m₂, apply t₂ i = apply u₂ i) ∧
                (∀ q ∈ zfNat l, apply t₂ (ordAdd m₂ q) = apply z q) ∧ t₂ ∈ R₂)) →
          ((∃ u₁ ∈ tuples V X m₁, (∀ i ∈ m₁, apply u₁ i = apply u (apply σ₁ i)) ∧
              u₁ ∈ apply (apply Φ_tab (ZFSet.pair r m₁)) R₁) ↔
           (∃ u₂ ∈ tuples V X m₂, (∀ i ∈ m₂, apply u₂ i = apply u (apply σ₂ i)) ∧
              u₂ ∈ apply (apply Φ_tab (ZFSet.pair r m₂)) R₂))) ∧
  (∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V X (ordAdd m (zfNat l)),
    Positive V X (ordAdd m (zfNat l)) (ZFSet.sep (fun t ↦
      ∃ z ∈ B, ∀ q ∈ zfNat l, apply z q = apply t (ordAdd m q)) R) →
    ∃ r ∈ κ, ∃ S₀ ∈ positives V X m,
      ¬ Positive V X m (ZFSet.sep (fun u ↦
        u ∉ apply (apply Φ_tab (ZFSet.pair r m)) R) S₀))

/-- Every `L : BorelGuideLiftSeq V X l B` with `κ = aleph1In V` satisfies
`IsGuideLiftTab V κ X B L.Φ_tab l`. -/
theorem BorelGuideLiftSeq.to_isGuideLiftTab {V : Set ZFSet.{u}} [TransitiveModel V]
    {X B : ZFSet.{u}} {l : ℕ} (hx : X ∈ V) (hB : B ∈ positives V X (zfNat l))
    (L : BorelGuideLiftSeq V X l B) :
    IsGuideLiftTab V (aleph1In V) X B L.Φ_tab l := by
  have hBsub : B ⊆ tuples V X (zfNat l) :=
    borel_sub hx (TransitiveModel.trans omega_mem (zfNat_mem_omega l)) (mem_positives.mp hB).1
  have hcat_iff : ∀ {m : ℕ} {u z R : ZFSet.{u}},
      u ∈ tuples V X (zfNat m) → z ∈ tuples V X (zfNat l) →
      ((∃ t ∈ tuples V X (zfNat (m + l)),
          (∀ i ∈ zfNat m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd (zfNat m) q) = apply z q) ∧ t ∈ R) ↔
        concatTuple m l u z ∈ R) := fun {m u z R} hu hz ↦ by
    have hct := concatTuple_mem_tuples hx hu hz
    constructor
    · rintro ⟨t, htt, h1, h2, htR⟩
      have heq : t = concatTuple m l u z := func_ext
        ((mem_tuples hx (zfNat_mem_omega (m + l))).mp htt)
        ((mem_tuples hx (zfNat_mem_omega (m + l))).mp hct) fun idx hidx ↦ by
          obtain ⟨k, rfl⟩ := index_cases hidx
          by_cases hk : k.val < m
          · rw [apply_concatTuple_lt' hk]; exact h1 _ (zfNat_mem_iff.mpr hk)
          · have hkeq : k.val = m + (k.val - m) := by omega
            rw [hkeq, apply_concatTuple_add' (by omega),
              ← ordAdd_zfNat m (k.val - m)]
            exact h2 _ (zfNat_mem_iff.mpr (by omega))
      rwa [← heq]
    · intro hm
      exact ⟨concatTuple m l u z, hct,
        fun i hi ↦ by obtain ⟨k, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' k.isLt,
        fun q hq ↦ by
          obtain ⟨k, rfl⟩ := index_cases hq
          rw [ordAdd_zfNat]; exact apply_concatTuple_add' k.isLt, hm⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro r hr m hm
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    rw [ordAdd_zfNat]; exact L.Φ_func r hr m'
  · intro r hr n hn R₁ hR₁ R₂ hR₂ hagree
    obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn
    rw [ordAdd_zfNat] at hR₁
    rw [ordAdd_zfNat, ordAdd_zfNat] at hR₂
    rw [ordAdd_zfNat n' 1]
    have hdis := L.padRight_disagree_nonpos (k := 1) r hr hR₁ hR₂ fun u hu z hz ↦ by
      have hdu := reindexTuple_mem_tuples hx (Fin.castLE (Nat.le_add_right n' 1)) hu
      rw [← hcat_iff hdu (hBsub hz), ← hcat_iff hu (hBsub hz)]
      have heq_u : ∀ t₁, (∀ i ∈ zfNat n', apply t₁ i = apply u i) ↔
          (∀ i ∈ zfNat n', apply t₁ i =
            apply (reindexTuple (n' + 1) n' (Fin.castLE (Nat.le_add_right n' 1)) u) i) :=
        fun t₁ ↦ forall₂_congr fun i hi ↦ by
          obtain ⟨k, rfl⟩ := index_cases hi
          rw [apply_reindexTuple]; rfl
      have hagr := hagree u (by rwa [ordAdd_zfNat n' 1]) z hz
      rw [ordAdd_zfNat n' 1, ordAdd_zfNat (n' + 1) l, ordAdd_zfNat n' l] at hagr
      exact (exists_congr fun t₁ ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ (heq_u t₁).symm).trans hagr
    intro hp; refine hdis (positive_mono hp fun u hu ↦ ?_)
    obtain ⟨hut, hne⟩ := ZFSet.mem_sep.mp hu
    have hdu := reindexTuple_mem_tuples hx (Fin.castLE (Nat.le_add_right n' 1)) hut
    have hdu_iff : (∃ u' ∈ tuples V X (zfNat n'),
        (∀ i ∈ zfNat n', apply u' i = apply u i) ∧
        u' ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat n'))) R₁) ↔
        reindexTuple (n' + 1) n' (Fin.castLE (Nat.le_add_right n' 1)) u ∈
          apply (apply L.Φ_tab (ZFSet.pair r (zfNat n'))) R₁ := by
      constructor
      · rintro ⟨u', hu't, happ, hm⟩
        have heq : u' = reindexTuple (n' + 1) n' (Fin.castLE (Nat.le_add_right n' 1)) u :=
          func_ext ((mem_tuples hx (zfNat_mem_omega n')).mp hu't)
            ((mem_tuples hx (zfNat_mem_omega n')).mp hdu) fun idx hidx ↦ by
              obtain ⟨k, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple, happ _ hidx]; rfl
        rwa [← heq]
      · intro hm
        exact ⟨_, hdu, fun i hi ↦ by
          obtain ⟨k, rfl⟩ := index_cases hi; rw [apply_reindexTuple]; rfl, hm⟩
    exact ZFSet.mem_sep.mpr ⟨hut, by rwa [← hdu_iff]⟩
  · exact L.ultra_zero
  · intro r hr m hm R hR u hu hmem
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    rw [ordAdd_zfNat] at hR ⊢
    refine positive_mono (L.pos_of_mem_Φ r hr hR hu hmem) fun z hz ↦ ?_
    obtain ⟨hzB, hcz⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.mem_sep.mpr ⟨hzB, (hcat_iff hu (hBsub hzB)).mpr hcz⟩
  · intro r hr m hm R hR u hu hcov
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    rw [ordAdd_zfNat] at hR hcov
    exact L.top_mem_Φ r hr hR hu fun z hz ↦ (hcat_iff hu (hBsub hz)).mp (hcov z hz)
  · intro r hr m hm R₁ hR₁ R₂ hR₂ R₃ hR₃ u hu hm₁ hm₂ hcov
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    rw [ordAdd_zfNat] at hR₁ hR₂ hR₃ hcov
    exact L.inter_mem_Φ r hr hR₁ hR₂ hR₃ hu hm₁ hm₂ fun z hz ⟨h1, h2⟩ ↦
      (hcat_iff hu (hBsub hz)).mp (hcov z hz
        ⟨(hcat_iff hu (hBsub hz)).mpr h1, (hcat_iff hu (hBsub hz)).mpr h2⟩)
  · intro r hr m hm R₁ hR₁ R₂ hR₂ u hu hcov
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    rw [ordAdd_zfNat] at hR₁ hR₂ hcov
    exact L.decide_mem_Φ r hr hR₁ hR₂ hu fun z hz ↦
      (hcov z hz).imp (hcat_iff hu (hBsub hz)).mp (hcat_iff hu (hBsub hz)).mp
  · intro r hr N hN m₁ hm₁ m₂ hm₂ σ₁ hσ₁ σ₂ hσ₂ R₁ hR₁ R₂ hR₂
    obtain ⟨N', rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp hm₁
    obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp hm₂
    rw [ordAdd_zfNat] at hR₁ hR₂
    have hfin_of_func : ∀ {m : ℕ} {σ : ZFSet.{u}}, σ ∈ funsIn V (zfNat m) (zfNat N') →
        ∃ f : Fin m → Fin N', ∀ i : Fin m, apply σ (zfNat i.val) = zfNat (f i).val :=
      fun {m σ} hσ ↦ by
        have hsf := (mem_funsIn (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
          (TransitiveModel.trans omega_mem (zfNat_mem_omega N'))).mp hσ
        have hex : ∀ i : Fin m, ∃ j : Fin N', apply σ (zfNat i.val) = zfNat j.val := fun i ↦ by
          have hm := apply_mem_codomain hsf.2 (zfNat_mem_iff.mpr i.isLt)
          obtain ⟨j, hj⟩ := index_cases hm
          exact ⟨j, hj⟩
        exact ⟨fun i ↦ (hex i).choose, fun i ↦ (hex i).choose_spec⟩
    obtain ⟨f₁, hf₁⟩ := hfin_of_func hσ₁
    obtain ⟨f₂, hf₂⟩ := hfin_of_func hσ₂
    have hre_iff : ∀ {m : ℕ} {σ : ZFSet.{u}} {f : Fin m → Fin N'} {u : ZFSet.{u}},
        (∀ i : Fin m, apply σ (zfNat i.val) = zfNat (f i).val) →
        u ∈ tuples V X (zfNat N') →
        ∀ u', u' ∈ tuples V X (zfNat m) ∧ (∀ i ∈ zfNat m, apply u' i = apply u (apply σ i)) ↔
          u' = reindexTuple N' m f u := fun {m σ f u} hf hu u' ↦ by
      have hrt := reindexTuple_mem_tuples hx f hu
      constructor
      · rintro ⟨hu't, happ⟩
        exact func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp hu't)
          ((mem_tuples hx (zfNat_mem_omega m)).mp hrt) fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            rw [happ _ hidx, hf i, apply_reindexTuple]
      · rintro rfl
        refine ⟨hrt, fun idx hidx ↦ ?_⟩
        obtain ⟨i, rfl⟩ := index_cases hidx
        rw [hf i, apply_reindexTuple]
    let U := ZFSet.sep (fun u ↦ ∀ z ∈ B,
        concatTuple m₁' l (reindexTuple N' m₁' f₁ u) z ∈ R₁ ↔
        concatTuple m₂' l (reindexTuple N' m₂' f₂ u) z ∈ R₂)
      (tuples V X (zfNat N'))
    have hdis := L.disagree_nonpos (U := U) r hr f₁ f₂ hR₁ hR₂ ZFSet.sep_subset
      (fun u hu z hz ↦ (ZFSet.mem_sep.mp hu).2 z hz)
    unfold Positive at hdis; push Not at hdis
    obtain ⟨E, hEm, hEX, hEc, hno⟩ := hdis
    refine ⟨E, hEm, hEX, hEc, fun u hu hud hua hagr ↦ ?_⟩
    have huU : u ∈ U := ZFSet.mem_sep.mpr ⟨hu, fun z hz ↦ by
      have h1 := hagr z hz
      have hre1 := hre_iff hf₁ hu
      have hre2 := hre_iff hf₂ hu
      have hcat1 := hcat_iff (R := R₁) (reindexTuple_mem_tuples hx f₁ hu) (hBsub hz)
      have hcat2 := hcat_iff (R := R₂) (reindexTuple_mem_tuples hx f₂ hu) (hBsub hz)
      constructor
      · intro hc
        obtain ⟨t₁, ht₁t, ht₁a, ht₁q, ht₁R⟩ := hcat1.mpr hc
        have hstep := h1.mp ⟨reindexTuple N' m₁' f₁ u, ((hre1 _).mpr rfl).1,
          ((hre1 _).mpr rfl).2, t₁, by rwa [ordAdd_zfNat], ht₁a,
          fun q hq ↦ ht₁q q hq, ht₁R⟩
        obtain ⟨u₂, hu₂t, hu₂a, t₂, ht₂t, ht₂a, ht₂q, ht₂R⟩ := hstep
        have heq₂ := (hre2 u₂).mp ⟨hu₂t, hu₂a⟩
        rw [heq₂] at ht₂a
        exact hcat2.mp ⟨t₂, by rwa [← ordAdd_zfNat], ht₂a,
          fun q hq ↦ ht₂q q hq, ht₂R⟩
      · intro hc
        obtain ⟨t₂, ht₂t, ht₂a, ht₂q, ht₂R⟩ := hcat2.mpr hc
        have hstep := h1.mpr ⟨reindexTuple N' m₂' f₂ u, ((hre2 _).mpr rfl).1,
          ((hre2 _).mpr rfl).2, t₂, by rwa [ordAdd_zfNat], ht₂a,
          fun q hq ↦ ht₂q q hq, ht₂R⟩
        obtain ⟨u₁, hu₁t, hu₁a, t₁, ht₁t, ht₁a, ht₁q, ht₁R⟩ := hstep
        have heq₁ := (hre1 u₁).mp ⟨hu₁t, hu₁a⟩
        rw [heq₁] at ht₁a
        exact hcat1.mp ⟨t₁, by rwa [← ordAdd_zfNat], ht₁a,
          fun q hq ↦ ht₁q q hq, ht₁R⟩⟩
    have hiff : reindexTuple N' m₁' f₁ u ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat m₁'))) R₁ ↔
        reindexTuple N' m₂' f₂ u ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat m₂'))) R₂ :=
      by_contra fun hn ↦ hno u hu hud hua (ZFSet.mem_sep.mpr ⟨huU, by tauto⟩)
    constructor
    · rintro ⟨u₁, hu₁t, hu₁a, hm₁⟩
      have heq := (hre_iff hf₁ hu u₁).mp ⟨hu₁t, hu₁a⟩
      exact ⟨reindexTuple N' m₂' f₂ u,
        ((hre_iff hf₂ hu _).mpr rfl).1, ((hre_iff hf₂ hu _).mpr rfl).2,
        hiff.mp (heq ▸ hm₁)⟩
    · rintro ⟨u₂, hu₂t, hu₂a, hm₂⟩
      have heq := (hre_iff hf₂ hu u₂).mp ⟨hu₂t, hu₂a⟩
      exact ⟨reindexTuple N' m₁' f₁ u,
        ((hre_iff hf₁ hu _).mpr rfl).1, ((hre_iff hf₁ hu _).mpr rfl).2,
        hiff.mpr (heq ▸ hm₂)⟩
  · intro m hm R hR hpos
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    rw [ordAdd_zfNat] at hR hpos
    have hseed : Positive V X (zfNat (m' + l))
        (ZFSet.sep (fun t ↦ zfFinSeq l (fun q ↦ apply t (zfNat (m' + q.val))) ∈ B) R) := by
      refine positive_mono hpos fun t ht ↦ ?_
      obtain ⟨htR, z, hzB, happ⟩ := ZFSet.mem_sep.mp ht
      have heq : z = zfFinSeq l (fun q ↦ apply t (zfNat (m' + q.val))) :=
        func_ext ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB))
          (tuple_func fun q ↦ apply_mem_codomain
            ((mem_tuples hx (zfNat_mem_omega (m' + l))).mp (borel_sub hx
              (TransitiveModel.trans omega_mem (zfNat_mem_omega (m' + l))) hR htR))
            (zfNat_mem_iff.mpr (by omega)))
          fun idx hidx ↦ by
            obtain ⟨q, rfl⟩ := index_cases hidx
            rw [happ _ (zfNat_mem_iff.mpr q.isLt), ordAdd_zfNat,
              tuple_apply (f := fun q ↦ apply t (zfNat (m' + q.val))) q]
      exact ZFSet.mem_sep.mpr ⟨htR, heq ▸ hzB⟩
    exact L.covers_seed m' R hR hseed

/-- Converse: every `IsGuideLiftTab V (aleph1In V) X B Φ_tab l` with
`Φ_tab ∈ V` yields a `BorelGuideLiftSeq V X l B` with the same `Φ_tab`. -/
theorem IsGuideLiftTab.toBorelGuideLiftSeq {V : Set ZFSet.{u}} [TransitiveModel V]
    {X B Φ_tab : ZFSet.{u}} {l : ℕ} (hx : X ∈ V) (hB : B ∈ positives V X (zfNat l))
    (hΦm : Φ_tab ∈ V) (hG : IsGuideLiftTab V (aleph1In V) X B Φ_tab l) :
    ∃ L : BorelGuideLiftSeq V X l B, L.Φ_tab = Φ_tab := by
  obtain ⟨hfunc, hpad, hult, hposΦ, htopΦ, hinterΦ, hdecΦ, hdis, hcov⟩ := hG
  have hBsub : B ⊆ tuples V X (zfNat l) :=
    borel_sub hx (TransitiveModel.trans omega_mem (zfNat_mem_omega l)) (mem_positives.mp hB).1
  have hcat_iff : ∀ {m : ℕ} {u z R : ZFSet.{u}},
      u ∈ tuples V X (zfNat m) → z ∈ tuples V X (zfNat l) →
      ((∃ t ∈ tuples V X (zfNat (m + l)),
          (∀ i ∈ zfNat m, apply t i = apply u i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd (zfNat m) q) = apply z q) ∧ t ∈ R) ↔
        concatTuple m l u z ∈ R) := fun {m u z R} hu hz ↦ by
    have hct := concatTuple_mem_tuples hx hu hz
    constructor
    · rintro ⟨t, htt, h1, h2, htR⟩
      have heq : t = concatTuple m l u z := func_ext
        ((mem_tuples hx (zfNat_mem_omega (m + l))).mp htt)
        ((mem_tuples hx (zfNat_mem_omega (m + l))).mp hct) fun idx hidx ↦ by
          obtain ⟨k, rfl⟩ := index_cases hidx
          by_cases hk : k.val < m
          · rw [apply_concatTuple_lt' hk]; exact h1 _ (zfNat_mem_iff.mpr hk)
          · have hkeq : k.val = m + (k.val - m) := by omega
            rw [hkeq, apply_concatTuple_add' (by omega), ← ordAdd_zfNat m (k.val - m)]
            exact h2 _ (zfNat_mem_iff.mpr (by omega))
      rwa [← heq]
    · intro hm
      exact ⟨concatTuple m l u z, hct,
        fun i hi ↦ by obtain ⟨k, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' k.isLt,
        fun q hq ↦ by
          obtain ⟨k, rfl⟩ := index_cases hq
          rw [ordAdd_zfNat]; exact apply_concatTuple_add' k.isLt, hm⟩
  have hdis_all : ∀ r ∈ aleph1In V, ∀ {N m₁ m₂ : ℕ}
      (σ₁ : Fin m₁ → Fin N) (σ₂ : Fin m₂ → Fin N) {R₁ R₂ U : ZFSet.{u}},
      R₁ ∈ borel V X (zfNat (m₁ + l)) →
      R₂ ∈ borel V X (zfNat (m₂ + l)) →
      U ⊆ tuples V X (zfNat N) →
      (∀ u ∈ U, ∀ z ∈ B,
        concatTuple m₁ l (reindexTuple N m₁ σ₁ u) z ∈ R₁ ↔
        concatTuple m₂ l (reindexTuple N m₂ σ₂ u) z ∈ R₂) →
      ¬ Positive V X (zfNat N) (ZFSet.sep (fun u ↦
        ¬ (reindexTuple N m₁ σ₁ u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m₁))) R₁ ↔
           reindexTuple N m₂ σ₂ u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m₂))) R₂)) U) := by
    intro r hr N m₁ m₂ σ₁ σ₂ R₁ R₂ U hR₁ hR₂ hU hagree
    have hmk_σ : ∀ {m : ℕ} (σ : Fin m → Fin N),
        zfFinSeq m (fun i ↦ zfNat (σ i).val) ∈ funsIn V (zfNat m) (zfNat N) :=
      fun {m} σ ↦
        have hm := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
        have hN := TransitiveModel.trans omega_mem (zfNat_mem_omega N)
        have hf := tuple_func (fun i : Fin m ↦ zfNat_mem_iff.mpr (σ i).isLt)
        (mem_funsIn hm hN).mpr ⟨tuple_mem fun _ ↦
          TransitiveModel.trans omega_mem (zfNat_mem_omega _), hf⟩
    have hre_iff : ∀ {m : ℕ} (σ : Fin m → Fin N) {u : ZFSet.{u}},
        u ∈ tuples V X (zfNat N) →
        ∀ u', u' ∈ tuples V X (zfNat m) ∧
          (∀ i ∈ zfNat m, apply u' i = apply u (apply (zfFinSeq m fun j ↦ zfNat (σ j).val) i)) ↔
          u' = reindexTuple N m σ u := fun {m} σ {u} hu u' ↦ by
      have hrt := reindexTuple_mem_tuples hx σ hu
      constructor
      · rintro ⟨hu't, happ⟩
        exact func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp hu't)
          ((mem_tuples hx (zfNat_mem_omega m)).mp hrt) fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            rw [happ _ hidx, tuple_apply (f := fun j ↦ zfNat (σ j).val) i, apply_reindexTuple]
      · rintro rfl
        refine ⟨hrt, fun idx hidx ↦ ?_⟩
        obtain ⟨i, rfl⟩ := index_cases hidx
        rw [tuple_apply (f := fun j ↦ zfNat (σ j).val) i, apply_reindexTuple]
    obtain ⟨E, hEm, hEX, hEc, hEok⟩ := hdis r hr (zfNat N) (zfNat_mem_omega N)
      (zfNat m₁) (zfNat_mem_omega m₁) (zfNat m₂) (zfNat_mem_omega m₂)
      _ (hmk_σ σ₁) _ (hmk_σ σ₂)
      R₁ (by rwa [ordAdd_zfNat]) R₂ (by rwa [ordAdd_zfNat])
    intro hp
    obtain ⟨u, _, hud, hua, hmemU⟩ := hp E hEm hEX hEc
    obtain ⟨huU, hne⟩ := ZFSet.mem_sep.mp hmemU
    have huN := hU huU
    have hiff := hEok u huN hud hua fun z hz ↦ by
      have h1 := hagree u huU z hz
      constructor
      · rintro ⟨u₁, hu₁t, hu₁a, t₁, ht₁t, ht₁a, ht₁q, ht₁R⟩
        have heq₁ : u₁ = reindexTuple N m₁ σ₁ u := (hre_iff σ₁ huN u₁).mp ⟨hu₁t, hu₁a⟩
        subst heq₁
        have hcat₁ : concatTuple m₁ l (reindexTuple N m₁ σ₁ u) z ∈ R₁ :=
          (hcat_iff (reindexTuple_mem_tuples hx σ₁ huN) (hBsub hz)).mp
            ⟨t₁, by rwa [← ordAdd_zfNat], ht₁a, fun q hq ↦ ht₁q q hq, ht₁R⟩
        obtain ⟨t₂, ht₂t, ht₂a, ht₂q, ht₂R⟩ :=
          (hcat_iff (reindexTuple_mem_tuples hx σ₂ huN) (hBsub hz)).mpr (h1.mp hcat₁)
        exact ⟨reindexTuple N m₂ σ₂ u,
          ((hre_iff σ₂ huN _).mpr rfl).1, ((hre_iff σ₂ huN _).mpr rfl).2,
          t₂, by rwa [ordAdd_zfNat], ht₂a, fun q hq ↦ ht₂q q hq, ht₂R⟩
      · rintro ⟨u₂, hu₂t, hu₂a, t₂, ht₂t, ht₂a, ht₂q, ht₂R⟩
        have heq₂ : u₂ = reindexTuple N m₂ σ₂ u := (hre_iff σ₂ huN u₂).mp ⟨hu₂t, hu₂a⟩
        subst heq₂
        have hcat₂ : concatTuple m₂ l (reindexTuple N m₂ σ₂ u) z ∈ R₂ :=
          (hcat_iff (reindexTuple_mem_tuples hx σ₂ huN) (hBsub hz)).mp
            ⟨t₂, by rwa [← ordAdd_zfNat], ht₂a, fun q hq ↦ ht₂q q hq, ht₂R⟩
        obtain ⟨t₁, ht₁t, ht₁a, ht₁q, ht₁R⟩ :=
          (hcat_iff (reindexTuple_mem_tuples hx σ₁ huN) (hBsub hz)).mpr (h1.mpr hcat₂)
        exact ⟨reindexTuple N m₁ σ₁ u,
          ((hre_iff σ₁ huN _).mpr rfl).1, ((hre_iff σ₁ huN _).mpr rfl).2,
          t₁, by rwa [ordAdd_zfNat], ht₁a, fun q hq ↦ ht₁q q hq, ht₁R⟩
    refine hne ?_
    constructor
    · intro hm₁
      obtain ⟨u₂, hu₂t, hu₂a, hm₂⟩ := hiff.mp
        ⟨_, ((hre_iff σ₁ huN _).mpr rfl).1, ((hre_iff σ₁ huN _).mpr rfl).2, hm₁⟩
      rwa [← (hre_iff σ₂ huN u₂).mp ⟨hu₂t, hu₂a⟩]
    · intro hm₂
      obtain ⟨u₁, hu₁t, hu₁a, hm₁⟩ := hiff.mpr
        ⟨_, ((hre_iff σ₂ huN _).mpr rfl).1, ((hre_iff σ₂ huN _).mpr rfl).2, hm₂⟩
      rwa [← (hre_iff σ₁ huN u₁).mp ⟨hu₁t, hu₁a⟩]
  refine ⟨{
    𝒞_tab := ∅
    𝒞_tab_mem := empty_mem V
    Φ_tab := Φ_tab
    Φ_tab_mem := hΦm
    Φ_func := fun r hr m ↦ by simpa [ordAdd_zfNat] using hfunc r hr (zfNat m) (zfNat_mem_omega m)
    padRight_disagree_nonpos := fun r hr {n k R₁ R₂} hR₁ hR₂ hagree ↦ by
      have hri : ∀ u ∈ tuples V X (zfNat (n + k)), reindexTuple (n + k) (n + k) id u = u :=
        fun u hu ↦ func_ext
          ((mem_tuples hx (zfNat_mem_omega (n + k))).mp (reindexTuple_mem_tuples hx id hu))
          ((mem_tuples hx (zfNat_mem_omega (n + k))).mp hu) fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx; rw [apply_reindexTuple]; rfl
      have h := hdis_all r hr (Fin.castLE (Nat.le_add_right n k)) id hR₁ hR₂ (fun _ h ↦ h)
        fun u hu z hz ↦ by simpa [hri u hu] using hagree u hu z hz
      have hsep_eq : ZFSet.sep (fun u ↦
          ¬ (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u ∈
                apply (apply Φ_tab (ZFSet.pair r (zfNat n))) R₁ ↔
             reindexTuple (n + k) (n + k) id u ∈
                apply (apply Φ_tab (ZFSet.pair r (zfNat (n + k)))) R₂))
          (tuples V X (zfNat (n + k))) =
        ZFSet.sep (fun u ↦
          ¬ (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u ∈
                apply (apply Φ_tab (ZFSet.pair r (zfNat n))) R₁ ↔
             u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat (n + k)))) R₂))
          (tuples V X (zfNat (n + k))) := ZFSet.ext fun u ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun hu ↦ by rw [hri u hu]
      rwa [hsep_eq] at h
    disagree_nonpos := hdis_all
    ultra_zero := hult
    pos_of_mem_Φ := fun r hr {m R u} hR hu hm ↦ by
      have h := hposΦ r hr (zfNat m) (zfNat_mem_omega m) R (by rwa [ordAdd_zfNat]) u hu hm
      refine positive_mono h fun z hz ↦ ?_
      obtain ⟨hzB, hex⟩ := ZFSet.mem_sep.mp hz
      rw [ordAdd_zfNat] at hex
      exact ZFSet.mem_sep.mpr ⟨hzB, (hcat_iff hu (hBsub hzB)).mp hex⟩
    top_mem_Φ := fun r hr {m R u} hR hu hcov' ↦
      htopΦ r hr (zfNat m) (zfNat_mem_omega m) R (by rwa [ordAdd_zfNat]) u hu fun z hz ↦ by
        rw [ordAdd_zfNat]; exact (hcat_iff hu (hBsub hz)).mpr (hcov' z hz)
    inter_mem_Φ := fun r hr {m R₁ R₂ R₃ u} hR₁ hR₂ hR₃ hu hm₁ hm₂ hcov' ↦
      hinterΦ r hr (zfNat m) (zfNat_mem_omega m)
        R₁ (by rwa [ordAdd_zfNat]) R₂ (by rwa [ordAdd_zfNat]) R₃ (by rwa [ordAdd_zfNat])
        u hu hm₁ hm₂ fun z hz ⟨h1, h2⟩ ↦ by
          rw [ordAdd_zfNat] at h1 h2 ⊢
          exact (hcat_iff hu (hBsub hz)).mpr
            (hcov' z hz ⟨(hcat_iff hu (hBsub hz)).mp h1, (hcat_iff hu (hBsub hz)).mp h2⟩)
    decide_mem_Φ := fun r hr {m R₁ R₂ u} hR₁ hR₂ hu hcov' ↦
      hdecΦ r hr (zfNat m) (zfNat_mem_omega m)
        R₁ (by rwa [ordAdd_zfNat]) R₂ (by rwa [ordAdd_zfNat]) u hu fun z hz ↦ by
          rw [ordAdd_zfNat]
          exact (hcov' z hz).imp (hcat_iff hu (hBsub hz)).mpr (hcat_iff hu (hBsub hz)).mpr
    covers_seed := fun m R hR hpos ↦ by
      have hpos' : Positive V X (ordAdd (zfNat m) (zfNat l)) (ZFSet.sep (fun t ↦
          ∃ z ∈ B, ∀ q ∈ zfNat l, apply z q = apply t (ordAdd (zfNat m) q)) R) := by
        rw [ordAdd_zfNat]
        refine positive_mono hpos fun t ht ↦ ?_
        obtain ⟨htR, hzB⟩ := ZFSet.mem_sep.mp ht
        refine ZFSet.mem_sep.mpr ⟨htR, zfFinSeq l (fun q ↦ apply t (zfNat (m + q.val))), hzB,
          fun q hq ↦ ?_⟩
        obtain ⟨k, rfl⟩ := index_cases hq
        rw [tuple_apply (f := fun q ↦ apply t (zfNat (m + q.val))) k, ordAdd_zfNat]
      simpa [ordAdd_zfNat] using hcov (zfNat m) (zfNat_mem_omega m) R (by rwa [ordAdd_zfNat]) hpos'
  }, rfl⟩

/-! ### 3. `Uniform` predicate for `IsGuideLiftTab` and `exists_guideLiftSeq_name` -/

/-- `Uniform` predicate for `ρ z = zfNat k` (fixed `k : ℕ`). -/
private theorem ueq_zfNat (z : ℕ) : ∀ k : ℕ, Uniform.{u} fun _ _ ρ ↦ ρ z = zfNat.{u} k
  | 0 => (by uform : Uniform.{u} fun _ _ ρ ↦ ρ z = ∅).of_iff fun _ _ _ _ ↦ Iff.rfl
  | k + 1 => (Uniform.ex ((ueq_zfNat 0 k).and
      (by uform : Uniform.{u} fun _ _ ρ ↦ ρ (z + 1) = insert (ρ 0) (ρ 0)))).of_iff
      fun V _ ρ _ ↦ by
        constructor
        · rintro ⟨w, _, hwe, he⟩; change w = zfNat k at hwe; subst hwe; exact he
        · intro he
          exact ⟨zfNat k, TransitiveModel.trans omega_mem (zfNat_mem_omega k), rfl, he⟩

/-- `Uniform` predicate for `ρ c = ordAdd (ρ a) (ρ b)` assuming `ρ a, ρ b ∈ ω`. -/
private theorem uordAdd_omega (c a b : ℕ) :
    Uniform.{u} fun _ _ ρ ↦
      ρ a ∈ ZFSet.omega.{u} ∧ ρ b ∈ ZFSet.omega.{u} ∧ ρ c = ordAdd (ρ a) (ρ b) := by
  have hω0 := ueq_omega.{u}
  have hbody : Uniform.{u} fun V _ ρ ↦
      ∃ ω ∈ V, ω = ZFSet.omega.{u} ∧ ρ a ∈ ω ∧ ρ b ∈ ω ∧
      ∃ g ∈ V, IsFunction g ∧
        ZFSet.pair ∅ (ρ a) ∈ g ∧
        ZFSet.pair (ρ b) (ρ c) ∈ g ∧
        ∀ k ∈ ρ b, ∀ v ∈ V, ZFSet.pair k v ∈ g →
          ZFSet.pair (insert k k) (insert v v) ∈ g := by
    have hstep : Uniform.{u} fun V _ ρ ↦
        ∀ k ∈ ρ (b + 2), ∀ v ∈ V, ZFSet.pair k v ∈ ρ 0 →
          ZFSet.pair (insert k k) (insert v v) ∈ ρ 0 := by uform
    have hg : Uniform.{u} fun V _ ρ ↦
        IsFunction (ρ 0) ∧ ZFSet.pair ∅ (ρ (a + 2)) ∈ ρ 0 ∧
        ZFSet.pair (ρ (b + 2)) (ρ (c + 2)) ∈ ρ 0 ∧
        ∀ k ∈ ρ (b + 2), ∀ v ∈ V, ZFSet.pair k v ∈ ρ 0 →
          ZFSet.pair (insert k k) (insert v v) ∈ ρ 0 := by
      have hisf : Uniform.{u} fun _ _ ρ ↦ IsFunction (ρ 0) := FormulaMeta.u_isFunction
      uform [hisf, hstep]
    exact (Uniform.ex (hω0.and ((umem (a + 1) 0).and ((umem (b + 1) 0).and
      (Uniform.ex hg))))).of_iff fun _ _ _ _ ↦ Iff.rfl
  exact hbody.of_iff fun V _ ρ _ ↦ by
    constructor
    · rintro ⟨ω, _, hωe, ha, hb, g, _, hgf, h0, hbc, hst⟩
      change ω = ZFSet.omega.{u} at hωe; subst hωe
      obtain ⟨na, hna⟩ := mem_omega_iff.mp ha
      obtain ⟨nb, hnb⟩ := mem_omega_iff.mp hb
      have hind : ∀ j : ℕ, j ≤ nb → ZFSet.pair (zfNat j) (zfNat (na + j)) ∈ g := by
        intro j hj
        induction j with
        | zero =>
          change ZFSet.pair ∅ (ρ a) ∈ g at h0
          rwa [hna] at h0
        | succ j ih =>
          have hkj : zfNat.{u} j ∈ ρ b := by rw [hnb]; exact zfNat_mem_iff.mpr (by omega)
          have hmem := hst (zfNat j) hkj (zfNat (na + j))
            (TransitiveModel.trans omega_mem (zfNat_mem_omega _)) (ih (by omega))
          simpa [zfNat, Nat.add_succ] using hmem
      have hbc' : ZFSet.pair (zfNat nb) (ρ c) ∈ g := by rwa [hnb] at hbc
      have huniq := hgf.2 (zfNat nb) _ _ hbc' (hind nb le_rfl)
      exact ⟨hna ▸ zfNat_mem_omega na, hnb ▸ zfNat_mem_omega nb, by
        rw [huniq, hna, hnb, ← ordAdd_zfNat]⟩
    · rintro ⟨ha, hb, hce⟩
      obtain ⟨na, hna⟩ := mem_omega_iff.mp ha
      obtain ⟨nb, hnb⟩ := mem_omega_iff.mp hb
      rw [hna, hnb, ordAdd_zfNat] at hce
      let g := zfFinSeq (nb + 1) fun j ↦ zfNat.{u} (na + j.val)
      have hgf : ZFSet.IsFunc (zfNat (nb + 1)) ZFSet.omega.{u} g :=
        tuple_func fun j ↦ zfNat_mem_omega _
      have hgm : g ∈ V :=
        tuple_mem fun _ ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega _)
      refine ⟨ZFSet.omega.{u}, omega_mem, rfl, hna ▸ zfNat_mem_omega na,
        hnb ▸ zfNat_mem_omega nb, g, hgm, isFunction_of_isFunc hgf, ?_, ?_, ?_⟩
      · have hp := pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_iff.mpr (Nat.zero_lt_succ nb))
        rw [tuple_apply (f := fun j ↦ zfNat.{u} (na + j.val)) ⟨0, Nat.zero_lt_succ nb⟩] at hp
        simpa [zfNat, hna] using hp
      · have hp := pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self nb))
        rw [tuple_apply (f := fun j ↦ zfNat.{u} (na + j.val)) ⟨nb, Nat.lt_succ_self nb⟩] at hp
        simpa [hnb, hce] using hp
      · intro k hk v _ hkv
        have hkb : k ∈ zfNat nb := hnb ▸ hk
        obtain ⟨j, rfl⟩ := index_cases hkb
        have hp0 := pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt j.isLt))
        rw [tuple_apply (f := fun j ↦ zfNat.{u} (na + j.val)) ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩]
          at hp0
        have hv : v = zfNat (na + j.val) := (isFunction_of_isFunc hgf).2 _ _ _ hkv hp0
        subst hv
        have hp1 := pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_iff.mpr (Nat.succ_lt_succ j.isLt))
        rw [tuple_apply (f := fun j ↦ zfNat.{u} (na + j.val))
          ⟨j.val + 1, Nat.succ_lt_succ j.isLt⟩] at hp1
        simpa [zfNat, Nat.add_succ] using hp1

/-- `Uniform` helper: `ρ y = positives V (ρ x) (ρ m)`. -/
private theorem ueq_positives (y x m : ℕ) :
    Uniform.{u} fun V _ ρ ↦ ρ y = positives V (ρ x) (ρ m) := by
  have hb := ueq_borel 0 (x + 1) (m + 1)
  have hpos : Uniform.{u} fun V _ ρ ↦ Positive V (ρ (x + 2)) (ρ (m + 2)) (ρ 0) :=
    (CaptureBorelStep.uniform_positive.reindex
      fun | 0 => x + 2 | 1 => m + 2 | _ => 0).of_iff fun _ _ _ _ ↦ Iff.rfl
  have ha : Uniform.{u} fun V _ ρ ↦
      ∀ A ∈ V, A ∈ ρ (y + 1) ↔ A ∈ ρ 0 ∧ Positive V (ρ (x + 1)) (ρ (m + 1)) A :=
    (Uniform.ex (uiff (umem 0 (y + 2)) ((umem 0 1).and hpos)).not).not.of_iff fun _ _ _ _ ↦
      ⟨fun hno A hAm ↦ by_contra fun hn ↦ hno ⟨A, hAm, hn⟩,
       fun hall ⟨A, hAm, hn⟩ ↦ hn (hall A hAm)⟩
  exact (Uniform.ex (hb.and ha)).of_iff fun V _ ρ hρ ↦ by
    constructor
    · rintro ⟨B, _, hBe, hall⟩
      change B = borel V (ρ x) (ρ m) at hBe; subst hBe
      ext A
      by_cases hAm : A ∈ V
      · exact (hall A hAm).trans mem_positives.symm
      · exact ⟨fun h ↦ (hAm (TransitiveModel.trans (hρ y) h)).elim,
          fun h ↦ (hAm (TransitiveModel.trans (positives_mem (hρ x) (hρ m)) h)).elim⟩
    · rintro he
      refine ⟨borel V (ρ x) (ρ m), borel_mem _ (hρ x) _ (hρ m), rfl, fun A hAm ↦ ?_⟩
      change A ∈ ρ y ↔ A ∈ borel V (ρ x) (ρ m) ∧ Positive V (ρ x) (ρ m) A
      rw [he, mem_positives]

/-- `Uniform` helper: `IsBorelUltra V (ρ x) (ρ m) (ρ b) (ρ f)`. -/
private theorem uisBorelUltra (x m b f : ℕ) :
    Uniform.{u} fun V _ ρ ↦ IsBorelUltra V (ρ x) (ρ m) (ρ b) (ρ f) := by
  have hp := ueq_positives 0 (x + 1) (m + 1)
  have hsub := uall_mem (a := f + 1) ((umem 0 1).and (usub 0 (b + 2)))
  have htop := umem (b + 1) (f + 1)
  have hinter : Uniform.{u} fun V _ ρ ↦
      ∀ A₁ ∈ ρ (f + 1), ∀ A₂ ∈ ρ (f + 1), ∃ C ∈ ρ (f + 1),
        ∀ z ∈ V, z ∈ C ↔ z ∈ A₁ ∧ z ∈ A₂ :=
    uall_mem (a := f + 1) (uall_mem (a := f + 2) (uex_mem (a := f + 3)
      (by uform : Uniform.{u} fun V _ ρ ↦ ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ ρ 2 ∧ z ∈ ρ 1)))
  have hup := uall_mem (a := f + 1) (uall_mem (a := 1)
    ((usub 0 (b + 3)).not.or ((usub 1 0).not.or (umem 0 (f + 3)))))
  have hdec := uall_mem (a := 0) ((usub 0 (b + 2)).not.or
    ((umem 0 (f + 2)).or (uex_mem (a := f + 2)
      (by uform : Uniform.{u} fun V _ ρ ↦ ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ ρ (b + 3) ∧ z ∉ ρ 1))))
  exact (Uniform.ex (hp.and (hsub.and (htop.and (hinter.and (hup.and hdec)))))).of_iff
    fun V _ ρ hρ ↦ by
      constructor
      · rintro ⟨P, _, hPe, hs, ht, hi, hu, hd⟩
        change P = positives V (ρ x) (ρ m) at hPe; subst hPe
        refine ⟨⟨hs, ht, fun A₁ h₁ A₂ h₂ ↦ ?_, fun A₁ h₁ A₂ h₂ h₂B h12 ↦ ?_⟩,
          fun A hA hAB ↦ ?_⟩
        · obtain ⟨C, hCf, hCiff⟩ := hi A₁ h₁ A₂ h₂
          have hCeq : C = A₁ ∩ A₂ := ZFSet.ext fun z ↦ by
            by_cases hzm : z ∈ V
            · exact (hCiff z hzm).trans ZFSet.mem_inter.symm
            · exact ⟨fun h ↦ (hzm (TransitiveModel.trans
                  (TransitiveModel.trans (hρ f) hCf) h)).elim,
                fun h ↦ (hzm (TransitiveModel.trans
                  (TransitiveModel.trans (hρ f) h₁) (ZFSet.mem_inter.mp h).1)).elim⟩
          exact hCeq ▸ hCf
        · exact (hu A₁ h₁ A₂ h₂).elim (fun h ↦ (h h₂B).elim)
            fun h ↦ h.elim (fun h' ↦ (h' h12).elim) id
        · refine (hd A hA).elim (fun h ↦ (h hAB).elim) fun h ↦ h.imp id ?_
          rintro ⟨C, hCf, hCiff⟩
          have hCeq : C = ρ b \ A := ZFSet.ext fun z ↦ by
            by_cases hzm : z ∈ V
            · exact (hCiff z hzm).trans ZFSet.mem_sdiff.symm
            · exact ⟨fun h ↦ (hzm (TransitiveModel.trans
                  (TransitiveModel.trans (hρ f) hCf) h)).elim,
                fun h ↦ (hzm (TransitiveModel.trans (hρ b) (ZFSet.mem_sdiff.mp h).1)).elim⟩
          exact hCeq ▸ hCf
      · intro hU
        refine ⟨positives V (ρ x) (ρ m), positives_mem (hρ x) (hρ m), rfl,
          hU.sub, hU.top_mem,
          fun A₁ h₁ A₂ h₂ ↦ ⟨A₁ ∩ A₂, hU.inter_mem A₁ h₁ A₂ h₂,
            fun _ _ ↦ ZFSet.mem_inter⟩,
          fun A₁ h₁ A₂ h₂ ↦ (em (A₂ ⊆ ρ b)).elim
            (fun h₂B ↦ .inr ((em (A₁ ⊆ A₂)).elim
              (fun h12 ↦ .inr (hU.upward A₁ h₁ A₂ h₂ h₂B h12)) .inl)) .inl,
          fun A hA ↦ (em (A ⊆ ρ b)).elim
            (fun hAB ↦ .inr ((hU.decide A hA hAB).imp id fun hs ↦
              ⟨ρ b \ A, hs, fun _ _ ↦ ZFSet.mem_sdiff⟩)) .inl⟩

/-- `Uniform` helper: `ρ f ∈ funsIn V (ρ a) (ρ b)`. -/
private theorem umem_funsIn (f a b : ℕ) :
    Uniform.{u} fun V _ ρ ↦ ρ f ∈ funsIn V (ρ a) (ρ b) :=
  (uisFunc a b f).of_iff fun _ _ _ hρ ↦ by
    rw [mem_funsIn (hρ a) (hρ b)]
    exact ⟨fun h ↦ ⟨hρ f, h⟩, And.right⟩

/-- Helper: lift a 2-argument `CaptureFormula.Term` to arbitrary subterms. -/
private theorem term_bin_gln
    {f : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hf_mem : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] {a b}, a ∈ V → b ∈ V → f V a b ∈ V)
    (hf_gr : Uniform.{u} fun V _ ρ ↦ ρ 0 = f V (ρ 1) (ρ 2))
    {t₁ t₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂) :
    CaptureFormula.Term.{u} fun V _ ρ ↦ f V (t₁ V ρ) (t₂ V ρ) :=
  ⟨fun V _ ρ hρ ↦ hf_mem V (h₁.mem V ρ hρ) (h₂.mem V ρ hρ),
   (Uniform.ex ((h₁.graph.reindex fun | 0 => 0 | n + 1 => n + 2).and
     (Uniform.ex ((h₂.graph.reindex fun | 0 => 0 | n + 1 => n + 3).and
       (hf_gr.reindex fun | 0 => 2 | 1 => 1 | _ => 0))))).of_iff fun V _ ρ hρ ↦ by
     constructor
     · rintro ⟨a, _, ha, b, _, hb, he⟩
       change a = t₁ V (fun i ↦ ρ (i + 1)) at ha
       change b = t₂ V (fun i ↦ ρ (i + 1)) at hb
       change ρ 0 = f V a b at he
       rwa [ha, hb] at he
     · intro he
       exact ⟨t₁ V (fun i ↦ ρ (i + 1)), h₁.mem V _ (fun i ↦ hρ (i + 1)), rfl,
         t₂ V (fun i ↦ ρ (i + 1)), h₂.mem V _ (fun i ↦ hρ (i + 1)), rfl, he⟩⟩

/-- `Term` for `ZFSet.omega.{u}`. -/
private theorem term_omega_gln : CaptureFormula.Term.{u} fun _ _ _ ↦ ZFSet.omega.{u} :=
  ⟨fun _ _ _ _ ↦ omega_mem, ueq_omega.{u}⟩

/-- `Term` for `zfNat.{u} k`. -/
private theorem term_zfNat_gln (k : ℕ) : CaptureFormula.Term.{u} fun _ _ _ ↦ zfNat.{u} k :=
  ⟨fun _ _ _ _ ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega k), ueq_zfNat 0 k⟩

/-- `Term` for `tuples V (t₁ V ρ) (t₂ V ρ)`. -/
private theorem term_tuples_gln
    {t₁ t₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂) :
    CaptureFormula.Term.{u} fun V _ ρ ↦ tuples V (t₁ V ρ) (t₂ V ρ) :=
  term_bin_gln (fun _ _ _ _ ha hb ↦ tuples_mem _ ha _ hb) (ueq_tuples 0 1 2) h₁ h₂

/-- `Term` for `borel V (t₁ V ρ) (t₂ V ρ)`. -/
private theorem term_borel_gln
    {t₁ t₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂) :
    CaptureFormula.Term.{u} fun V _ ρ ↦ borel V (t₁ V ρ) (t₂ V ρ) :=
  term_bin_gln (fun _ _ _ _ ha hb ↦ borel_mem _ ha _ hb) (ueq_borel 0 1 2) h₁ h₂

/-- `Term` for `positives V (t₁ V ρ) (t₂ V ρ)`. -/
private theorem term_positives_gln
    {t₁ t₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂) :
    CaptureFormula.Term.{u} fun V _ ρ ↦ positives V (t₁ V ρ) (t₂ V ρ) :=
  term_bin_gln (fun _ _ _ _ ha hb ↦ positives_mem ha hb) (ueq_positives 0 1 2) h₁ h₂

/-- Total `ω`-addition helper (equal to `ordAdd` on `ZFSet.omega`, `∅` elsewhere). -/
private def ordAddO (a b : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if a ∈ ZFSet.omega.{u} ∧ b ∈ ZFSet.omega.{u} then ordAdd a b else ∅

private theorem ordAddO_eq {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hb : b ∈ ZFSet.omega.{u}) : ordAddO a b = ordAdd a b := by
  unfold ordAddO; exact ite_eq_left ⟨ha, hb⟩

/-- `Term` for `ordAddO (t₁ V ρ) (t₂ V ρ)`. -/
private theorem term_ordAddO_gln
    {t₁ t₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂) :
    CaptureFormula.Term.{u} fun V _ ρ ↦ ordAddO (t₁ V ρ) (t₂ V ρ) := by
  have ha := uordAdd_omega 0 1 2
  have hb : Uniform.{u} fun _ _ ρ ↦
      (ρ 1 ∉ ZFSet.omega.{u} ∨ ρ 2 ∉ ZFSet.omega.{u}) ∧ ρ 0 = ∅ := by
    have hω := ueq_omega.{u}
    have hz : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ∅ := by uform
    exact (Uniform.ex (hω.and (((umem 2 0).not.or (umem 3 0).not).and
      (hz.reindex fun _ ↦ 1)))).of_iff fun _ _ _ _ ↦
      ⟨fun ⟨ω, _, hωe, hnot, he⟩ ↦ by change ω = ZFSet.omega at hωe; subst hωe; exact ⟨hnot, he⟩,
       fun ⟨hnot, he⟩ ↦ ⟨ZFSet.omega, omega_mem, rfl, hnot, he⟩⟩
  refine term_bin_gln (fun _ _ a b _ _ ↦ ?_) ((ha.or hb).of_iff fun _ _ ρ _ ↦ ?_) h₁ h₂
  · unfold ordAddO
    by_cases h : a ∈ ZFSet.omega.{u} ∧ b ∈ ZFSet.omega.{u}
    · rw [ite_eq_left h]
      obtain ⟨na, hna⟩ := mem_omega_iff.mp h.1
      obtain ⟨nb, hnb⟩ := mem_omega_iff.mp h.2
      rw [hna, hnb, ordAdd_zfNat]
      exact TransitiveModel.trans omega_mem (zfNat_mem_omega _)
    · rw [ite_eq_right h]; exact empty_mem _
  · unfold ordAddO
    by_cases h : ρ 1 ∈ ZFSet.omega.{u} ∧ ρ 2 ∈ ZFSet.omega.{u}
    · rw [ite_eq_left h]
      exact ⟨fun hh ↦ hh.elim (fun x ↦ x.2.2) fun x ↦
          (x.1.elim (fun hn ↦ hn h.1) (fun hn ↦ hn h.2)).elim,
        fun he ↦ .inl ⟨h.1, h.2, he⟩⟩
    · rw [ite_eq_right h]
      exact ⟨fun hh ↦ hh.elim (fun x ↦ (h ⟨x.1, x.2.1⟩).elim) And.right,
        fun he ↦ .inr ⟨not_and_or.mp h, he⟩⟩

/-- Combinator helper: `Uniform` for `IsBorelUltra V (t₁) (t₂) (t₃) (t₄)`. -/
private theorem u_isBorelUltra_gln
    {t₁ t₂ t₃ t₄ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂)
    (h₃ : CaptureFormula.Term.{u} t₃) (h₄ : CaptureFormula.Term.{u} t₄) :
    Uniform.{u} fun V _ ρ ↦ IsBorelUltra V (t₁ V ρ) (t₂ V ρ) (t₃ V ρ) (t₄ V ρ) :=
  FormulaMeta.app₄ (uisBorelUltra 0 1 2 3) h₁ h₂ h₃ h₄

/-- Combinator helper: `Uniform` for `Distinct (t₁) (t₂)`. -/
private theorem u_distinct_gln
    {t₁ t₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂) :
    Uniform.{u} fun V _ ρ ↦ Distinct (t₁ V ρ) (t₂ V ρ) := by
  have hraw : Uniform.{u} fun _ _ ρ ↦
      ∀ i ∈ ρ 0, ∀ j ∈ ρ 0, apply (ρ 1) i = apply (ρ 1) j → i = j := by
    uform [CaptureFormula.Term.value]
  exact (Uniform.ex (h₁.graph.and (Uniform.ex
    ((h₂.graph.reindex fun | 0 => 0 | n + 1 => n + 2).and
      (hraw.reindex fun | 0 => 1 | _ => 0))))).of_iff fun V _ ρ hρ ↦
    ⟨fun ⟨a, _, ha, b, _, hb, hd⟩ ↦ by
        change a = t₁ V ρ at ha; change b = t₂ V ρ at hb; rwa [← ha, ← hb],
     fun hd ↦ ⟨t₁ V ρ, h₁.mem V ρ hρ, rfl, t₂ V ρ, h₂.mem V ρ hρ, rfl, hd⟩⟩

/-- Combinator helper: `Uniform` for `CaptureVertices.Avoids (t₁) (t₂) (t₃)`. -/
private theorem u_avoids_gln
    {t₁ t₂ t₃ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : CaptureFormula.Term.{u} t₁) (h₂ : CaptureFormula.Term.{u} t₂)
    (h₃ : CaptureFormula.Term.{u} t₃) :
    Uniform.{u} fun V _ ρ ↦ CaptureVertices.Avoids (t₁ V ρ) (t₂ V ρ) (t₃ V ρ) := by
  have hraw : Uniform.{u} fun _ _ ρ ↦
      ∀ i ∈ ρ 0, apply (ρ 1) i ∉ ρ 2 := by
    uform [CaptureFormula.Term.value]
  exact (Uniform.ex (h₁.graph.and (Uniform.ex
    ((h₂.graph.reindex fun | 0 => 0 | n + 1 => n + 2).and
      (Uniform.ex ((h₃.graph.reindex fun | 0 => 0 | n + 1 => n + 3).and
        (hraw.reindex fun | 0 => 2 | 1 => 1 | _ => 0))))))).of_iff fun V _ ρ hρ ↦
    ⟨fun ⟨a, _, ha, b, _, hb, c, _, hc, hv⟩ ↦ by
        change a = t₁ V ρ at ha; change b = t₂ V ρ at hb; change c = t₃ V ρ at hc
        rwa [← ha, ← hb, ← hc],
     fun hv ↦ ⟨t₁ V ρ, h₁.mem V ρ hρ, rfl, t₂ V ρ, h₂.mem V ρ hρ, rfl,
       t₃ V ρ, h₃.mem V ρ hρ, rfl, hv⟩⟩

set_option linter.longDeclaration false in
/-- `Uniform` predicate for `ρ 3 ⊆ tuples V (ρ 2) (zfNat l)` together with
`IsGuideLiftTab V (ρ 1) (ρ 2) (ρ 3) (ρ 0) l`. -/
theorem uniform_isGuideLiftTab (l : ℕ) :
    Uniform.{u} fun V _ ρ ↦
      ρ 3 ⊆ tuples V (ρ 2) (zfNat l) ∧ IsGuideLiftTab V (ρ 1) (ρ 2) (ρ 3) (ρ 0) l := by
  have hnot_pos_sep : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {X m T : ZFSet.{u}}
      {P : ZFSet.{u} → Prop}, T ⊆ tuples V X m →
      ((¬ Positive V X m (ZFSet.sep (fun u ↦ ¬ P u) T)) ↔
        ∃ E ∈ V, E ⊆ X ∧ IsCountableIn V E ∧
          ∀ u ∈ T, Distinct m u → CaptureVertices.Avoids m u E → P u) := by
    intro V _ X m T P hT; unfold Positive; push Not
    constructor
    · rintro ⟨E, hE, hEX, hEc, h⟩
      exact ⟨E, hE, hEX, hEc, fun u hu hd ha ↦
        by_contra fun hn ↦ h u (hT hu) hd ha (ZFSet.mem_sep.mpr ⟨hu, hn⟩)⟩
    · rintro ⟨E, hE, hEX, hEc, h⟩
      exact ⟨E, hE, hEX, hEc, fun u _ hd ha hu ↦
        (ZFSet.mem_sep.mp hu).2 (h u (ZFSet.mem_sep.mp hu).1 hd ha)⟩
  have hpos_sep : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {X m T : ZFSet.{u}}
      {P : ZFSet.{u} → Prop}, T ⊆ tuples V X m →
      (Positive V X m (ZFSet.sep P T) ↔
        ∀ E ∈ V, E ⊆ X → IsCountableIn V E →
          ∃ u ∈ T, P u ∧ Distinct m u ∧ CaptureVertices.Avoids m u E) := by
    intro V _ X m T P hT; unfold Positive
    constructor
    · intro h E hE hEX hEc
      obtain ⟨u, _, hd, ha, hu⟩ := h E hE hEX hEc
      obtain ⟨huT, hP⟩ := ZFSet.mem_sep.mp hu
      exact ⟨u, huT, hP, hd, ha⟩
    · intro h E hE hEX hEc
      obtain ⟨u, huT, hP, hd, ha⟩ := h E hE hEX hEc
      exact ⟨u, hT huT, hd, ha, ZFSet.mem_sep.mpr ⟨huT, hP⟩⟩
  have h1 : ∀ V [TransitiveModel V] (κ X B Φ_tab : ZFSet.{u}),
      X ∈ V → B ∈ V → B ⊆ tuples V X (zfNat l) → Φ_tab ∈ V → κ ∈ V →
      (IsGuideLiftTab V κ X B Φ_tab l ↔
        (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.IsFunc (borel V X (ordAddO m (zfNat l))) (borel V X m)
            (apply Φ_tab (ZFSet.pair r m))) ∧
        (∀ r ∈ κ, ∀ n ∈ ZFSet.omega.{u}, ∀ R₁ ∈ borel V X (ordAddO n (zfNat l)),
          ∀ R₂ ∈ borel V X (ordAddO (ordAddO n (zfNat 1)) (zfNat l)),
            (∀ u ∈ tuples V X (ordAddO n (zfNat 1)), ∀ z ∈ B,
              (∃ t₁ ∈ tuples V X (ordAddO n (zfNat l)),
                (∀ i ∈ n, apply t₁ i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t₁ (ordAddO n q) = apply z q) ∧ t₁ ∈ R₁) ↔
              (∃ t₂ ∈ tuples V X (ordAddO (ordAddO n (zfNat 1)) (zfNat l)),
                (∀ i ∈ ordAddO n (zfNat 1), apply t₂ i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t₂ (ordAddO (ordAddO n (zfNat 1)) q) = apply z q) ∧
                t₂ ∈ R₂)) →
            ∃ E ∈ V, E ⊆ X ∧ IsCountableIn V E ∧
              ∀ u ∈ tuples V X (ordAddO n (zfNat 1)),
                Distinct (ordAddO n (zfNat 1)) u →
                CaptureVertices.Avoids (ordAddO n (zfNat 1)) u E →
                  ((∃ u' ∈ tuples V X n, (∀ i ∈ n, apply u' i = apply u i) ∧
                      u' ∈ apply (apply Φ_tab (ZFSet.pair r n)) R₁) ↔
                   u ∈ apply (apply Φ_tab (ZFSet.pair r (ordAddO n (zfNat 1)))) R₂)) ∧
        (∀ r ∈ κ, ∃ F ∈ V,
          (∀ A ∈ V, A ∈ F ↔
            A ∈ positives V X (zfNat l) ∧ A ⊆ B ∧
            (∅ : ZFSet.{u}) ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat 0))) A) ∧
          IsBorelUltra V X (zfNat l) B F) ∧
        (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V X (ordAddO m (zfNat l)),
          ∀ u ∈ tuples V X m, u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R →
            ∀ E ∈ V, E ⊆ X → IsCountableIn V E →
              ∃ z ∈ B,
                (∃ t ∈ tuples V X (ordAddO m (zfNat l)),
                  (∀ i ∈ m, apply t i = apply u i) ∧
                  (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R) ∧
                Distinct (zfNat l) z ∧ CaptureVertices.Avoids (zfNat l) z E) ∧
        (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V X (ordAddO m (zfNat l)),
          ∀ u ∈ tuples V X m,
            (∀ z ∈ B, ∃ t ∈ tuples V X (ordAddO m (zfNat l)),
              (∀ i ∈ m, apply t i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R) →
            u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R) ∧
        (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u},
          ∀ R₁ ∈ borel V X (ordAddO m (zfNat l)),
          ∀ R₂ ∈ borel V X (ordAddO m (zfNat l)),
          ∀ R₃ ∈ borel V X (ordAddO m (zfNat l)),
          ∀ u ∈ tuples V X m,
            u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₁ →
            u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₂ →
            (∀ z ∈ B,
              ((∃ t ∈ tuples V X (ordAddO m (zfNat l)),
                (∀ i ∈ m, apply t i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₁) ∧
               (∃ t ∈ tuples V X (ordAddO m (zfNat l)),
                (∀ i ∈ m, apply t i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₂)) →
              (∃ t ∈ tuples V X (ordAddO m (zfNat l)),
                (∀ i ∈ m, apply t i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₃)) →
            u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₃) ∧
        (∀ r ∈ κ, ∀ m ∈ ZFSet.omega.{u},
          ∀ R₁ ∈ borel V X (ordAddO m (zfNat l)),
          ∀ R₂ ∈ borel V X (ordAddO m (zfNat l)),
          ∀ u ∈ tuples V X m,
            (∀ z ∈ B,
              (∃ t ∈ tuples V X (ordAddO m (zfNat l)),
                (∀ i ∈ m, apply t i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₁) ∨
              (∃ t ∈ tuples V X (ordAddO m (zfNat l)),
                (∀ i ∈ m, apply t i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₂)) →
            u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₁ ∨
            u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R₂) ∧
        (∀ r ∈ κ, ∀ N ∈ ZFSet.omega.{u}, ∀ m₁ ∈ ZFSet.omega.{u}, ∀ m₂ ∈ ZFSet.omega.{u},
          ∀ σ₁ ∈ funsIn V m₁ N, ∀ σ₂ ∈ funsIn V m₂ N,
          ∀ R₁ ∈ borel V X (ordAddO m₁ (zfNat l)),
          ∀ R₂ ∈ borel V X (ordAddO m₂ (zfNat l)),
            ∃ E ∈ V, E ⊆ X ∧ IsCountableIn V E ∧
              ∀ u ∈ tuples V X N, Distinct N u → CaptureVertices.Avoids N u E →
                (∀ z ∈ B,
                  (∃ u₁ ∈ tuples V X m₁, (∀ i ∈ m₁, apply u₁ i = apply u (apply σ₁ i)) ∧
                    ∃ t₁ ∈ tuples V X (ordAddO m₁ (zfNat l)),
                      (∀ i ∈ m₁, apply t₁ i = apply u₁ i) ∧
                      (∀ q ∈ zfNat l, apply t₁ (ordAddO m₁ q) = apply z q) ∧ t₁ ∈ R₁) ↔
                  (∃ u₂ ∈ tuples V X m₂, (∀ i ∈ m₂, apply u₂ i = apply u (apply σ₂ i)) ∧
                    ∃ t₂ ∈ tuples V X (ordAddO m₂ (zfNat l)),
                      (∀ i ∈ m₂, apply t₂ i = apply u₂ i) ∧
                      (∀ q ∈ zfNat l, apply t₂ (ordAddO m₂ q) = apply z q) ∧ t₂ ∈ R₂)) →
                ((∃ u₁ ∈ tuples V X m₁, (∀ i ∈ m₁, apply u₁ i = apply u (apply σ₁ i)) ∧
                    u₁ ∈ apply (apply Φ_tab (ZFSet.pair r m₁)) R₁) ↔
                 (∃ u₂ ∈ tuples V X m₂, (∀ i ∈ m₂, apply u₂ i = apply u (apply σ₂ i)) ∧
                    u₂ ∈ apply (apply Φ_tab (ZFSet.pair r m₂)) R₂))) ∧
        (∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V X (ordAddO m (zfNat l)),
          (∀ E ∈ V, E ⊆ X → IsCountableIn V E →
            ∃ t ∈ R, (∃ z ∈ B, ∀ q ∈ zfNat l, apply z q = apply t (ordAddO m q)) ∧
              Distinct (ordAddO m (zfNat l)) t ∧
              CaptureVertices.Avoids (ordAddO m (zfNat l)) t E) →
          ∃ r ∈ κ, ∃ S₀ ∈ positives V X m,
            ∃ E ∈ V, E ⊆ X ∧ IsCountableIn V E ∧
              ∀ u ∈ S₀, Distinct m u → CaptureVertices.Avoids m u E →
                u ∈ apply (apply Φ_tab (ZFSet.pair r m)) R)) := by
    intro V _ κ X B Φ_tab hX hBm hBsub hΦm hκm
    have hO : ∀ {m : ZFSet.{u}} {k : ℕ}, m ∈ ZFSet.omega.{u} →
        ordAddO m (zfNat k) = ordAdd m (zfNat k) := fun hm ↦
      ordAddO_eq hm (zfNat_mem_omega _)
    have hOq : ∀ {m q : ZFSet.{u}}, m ∈ ZFSet.omega.{u} → q ∈ zfNat.{u} l →
        ordAddO m q = ordAdd m q := fun hm hq ↦
      ordAddO_eq hm (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hq)
    have hO1ω : ∀ {n : ZFSet.{u}}, n ∈ ZFSet.omega.{u} →
        ordAddO n (zfNat 1) ∈ ZFSet.omega.{u} := fun {n} hn ↦ by
      rw [hO hn]
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      rw [ordAdd_zfNat]; exact zfNat_mem_omega _
    have hultra_iff : ∀ r ∈ κ,
        ZFSet.IsFunc (borel V X (ordAdd (zfNat 0) (zfNat l))) (borel V X (zfNat 0))
          (apply Φ_tab (ZFSet.pair r (zfNat 0))) →
        (IsBorelUltra V X (zfNat l) B
          (ZFSet.sep (fun A ↦ (∅ : ZFSet.{u}) ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat 0))) A)
            (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X (zfNat l)))) ↔
        ∃ F ∈ V,
          (∀ A ∈ V, A ∈ F ↔
            A ∈ positives V X (zfNat l) ∧ A ⊆ B ∧
            (∅ : ZFSet.{u}) ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat 0))) A) ∧
          IsBorelUltra V X (zfNat l) B F) := fun r hr hAf ↦ by
      let F₀ := ZFSet.sep
        (fun A ↦ (∅ : ZFSet.{u}) ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat 0))) A)
        (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X (zfNat l)))
      have hF₀m : F₀ ∈ V := by
        have hPm : positives V X (zfNat l) ∈ V :=
          positives_mem hX (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l))
        have hsub_m : ZFSet.sep (fun A ↦ A ⊆ B) (positives V X (zfNat l)) ∈ V :=
          sep_mem_of_definable (by zfdef) hPm
        let fr := apply Φ_tab (ZFSet.pair r (zfNat 0))
        have hfrm : fr ∈ V :=
          apply_mem hΦm (pair_mem (TransitiveModel.trans hκm hr)
            (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)))
        have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
        have hdef : Definable1 V fun A ↦
            A ∈ positives V X (zfNat l) → (∅ : ZFSet.{u}) ∈ apply fr A := by
          have hd : Definable1 V fun A ↦
              A ∈ positives V X (zfNat l) →
                ∃ y ∈ V, ZFSet.pair A y ∈ fr ∧ (∅ : ZFSet.{u}) ∈ y := by zfdef
          exact hd.of_iff fun ρ hρ ↦ imp_congr_right fun hAp ↦ by
            have hAb : ρ 0 ∈ borel V X (ordAdd (zfNat 0) (zfNat l)) := by
              rw [ordAdd_zfNat, Nat.zero_add]; exact (mem_positives.mp hAp).1
            exact ⟨fun ⟨y, _, hp, h0⟩ ↦ by
                have he := apply_eq_of_mem (isFunction_of_isFunc hAf) hp
                change apply fr (ρ 0) = y at he; rwa [he],
              fun h0 ↦ ⟨apply fr (ρ 0), apply_mem hfrm (hρ 0),
                CaptureVertices.graph hAf hAb, h0⟩⟩
        have heq : F₀ = ZFSet.sep
            (fun A ↦ A ∈ positives V X (zfNat l) → (∅ : ZFSet.{u}) ∈ apply fr A)
            (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X (zfNat l))) :=
          ZFSet.ext fun A ↦ by
            simp only [F₀, ZFSet.mem_sep]
            exact ⟨fun ⟨⟨hAp, hAB⟩, h0⟩ ↦ ⟨⟨hAp, hAB⟩, fun _ ↦ h0⟩,
              fun ⟨⟨hAp, hAB⟩, h0⟩ ↦ ⟨⟨hAp, hAB⟩, h0 hAp⟩⟩
        rw [heq]; exact sep_mem_of_definable hdef hsub_m
      constructor
      · intro hU
        refine ⟨F₀, hF₀m, fun A _ ↦ by
          simp only [F₀, ZFSet.mem_sep]; tauto, hU⟩
      · rintro ⟨F, hFm, hFiff, hU⟩
        have heq : F = F₀ := ZFSet.ext fun A ↦ by
          by_cases hAm : A ∈ V
          · rw [hFiff A hAm]; simp only [F₀, ZFSet.mem_sep]; tauto
          · exact ⟨fun h ↦ (hAm (TransitiveModel.trans hFm h)).elim,
              fun h ↦ (hAm (TransitiveModel.trans hF₀m h)).elim⟩
        change IsBorelUltra V X (zfNat l) B F₀
        exact heq ▸ hU
    have hO_ext : ∀ {m u z R : ZFSet.{u}}, m ∈ ZFSet.omega.{u} →
        ((∃ t ∈ tuples V X (ordAdd m (zfNat l)),
            (∀ i ∈ m, apply t i = apply u i) ∧
            (∀ q ∈ zfNat l, apply t (ordAdd m q) = apply z q) ∧ t ∈ R) ↔
         (∃ t ∈ tuples V X (ordAdd m (zfNat l)),
            (∀ i ∈ m, apply t i = apply u i) ∧
            (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R)) :=
      fun {m u z R} hm ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_left fun _ ↦
          forall₂_congr fun q hq ↦ by rw [hOq hm hq]
    unfold IsGuideLiftTab
    have hand_dep : ∀ {A A' B B' : Prop}, (A ↔ A') → (A' → (B ↔ B')) → (A ∧ B ↔ A' ∧ B') :=
      fun ha hb ↦ ⟨fun ⟨a, b⟩ ↦ ⟨ha.mp a, (hb (ha.mp a)).mp b⟩,
        fun ⟨a', b'⟩ ↦ ⟨ha.mpr a', (hb a').mpr b'⟩⟩
    refine hand_dep (forall₂_congr fun _ _ ↦ forall₂_congr fun m hm ↦ by rw [hO hm]) fun hfunc ↦ ?_
    have hfunc0 : ∀ r ∈ κ, ZFSet.IsFunc (borel V X (ordAdd (zfNat 0) (zfNat l)))
        (borel V X (zfNat 0)) (apply Φ_tab (ZFSet.pair r (zfNat 0))) := fun r hr ↦ by
      have h := hfunc r hr (zfNat 0) (zfNat_mem_omega 0)
      rwa [hO (zfNat_mem_omega 0)] at h
    refine and_congr (forall₂_congr fun _ _ ↦ forall₂_congr fun n hn ↦ by
      have h1ω := hO1ω hn
      rw [hO hn, hO h1ω]
      simp only [hO hn]
      refine forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ imp_congr ?_ ?_
      · exact forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦
          iff_congr (hO_ext hn) (hO_ext (by rwa [← hO hn]))
      · rw [hnot_pos_sep (fun _ h ↦ h)]) ?_
    refine and_congr (forall₂_congr fun r hr ↦ hultra_iff r hr (hfunc0 r hr)) ?_
    refine and_congr (forall₂_congr fun _ _ ↦ forall₂_congr fun m hm ↦ by
      rw [hO hm]
      refine forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ ?_
      rw [hpos_sep hBsub]
      exact forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ hO_ext hm) ?_
    refine and_congr (forall₂_congr fun _ _ ↦ forall₂_congr fun m hm ↦ by
      rw [hO hm]
      exact forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ imp_congr_left
        (forall₂_congr fun _ _ ↦ hO_ext hm)) ?_
    refine and_congr (forall₂_congr fun _ _ ↦ forall₂_congr fun m hm ↦ by
      rw [hO hm]
      exact forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦
        forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          imp_congr_left (forall₂_congr fun _ _ ↦
            imp_congr (and_congr (hO_ext hm) (hO_ext hm)) (hO_ext hm))) ?_
    refine and_congr (forall₂_congr fun _ _ ↦ forall₂_congr fun m hm ↦ by
      rw [hO hm]
      exact forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦
        imp_congr_left (forall₂_congr fun _ _ ↦ or_congr (hO_ext hm) (hO_ext hm))) ?_
    refine and_congr (forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦
      forall₂_congr fun m₁ hm₁ ↦ forall₂_congr fun m₂ hm₂ ↦ by
      rw [hO hm₁, hO hm₂]
      exact forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦
        forall₂_congr fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦
            imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_left
              (forall₂_congr fun _ _ ↦ iff_congr
                (exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ hO_ext hm₁)
                (exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                  hO_ext hm₂))) ?_
    exact forall₂_congr fun m hm ↦ by
      rw [hO hm]
      refine forall₂_congr fun R hR ↦ ?_
      have hRsub : R ⊆ tuples V X (ordAdd m (zfNat l)) := by
        obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
        rw [ordAdd_zfNat] at hR ⊢
        exact borel_sub hX (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)) hR
      rw [hpos_sep hRsub]
      refine imp_congr ?_ ?_
      · exact forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
              forall₂_congr fun q hq ↦ by rw [hOq hm hq]
      · exact exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun S₀ ↦ and_congr_right fun hS₀ ↦
            hnot_pos_sep (borel_sub hX (TransitiveModel.trans (M := V) omega_mem hm)
              (mem_positives.mp hS₀).1)
  have u_ext : ∀ {X_t m_t u_t z_t R_t :
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}},
      CaptureFormula.Term.{u} X_t → CaptureFormula.Term.{u} m_t →
      CaptureFormula.Term.{u} u_t → CaptureFormula.Term.{u} z_t →
      CaptureFormula.Term.{u} R_t →
      Uniform.{u} fun V _ ρ ↦
        ∃ t ∈ tuples V (X_t V ρ) (ordAddO (m_t V ρ) (zfNat l)),
          (∀ i ∈ m_t V ρ, apply t i = apply (u_t V ρ) i) ∧
          (∀ q ∈ zfNat l, apply t (ordAddO (m_t V ρ) q) = apply (z_t V ρ) q) ∧
          t ∈ R_t V ρ := by
    intro X_t m_t u_t z_t R_t hXt hmt hut hzt hRt
    exact CaptureFormula.bex (term_tuples_gln hXt (term_ordAddO_gln hmt (term_zfNat_gln l)))
      ((CaptureFormula.ball hmt.shift
          (CaptureFormula.eq
            (FormulaMeta.term_apply (CaptureFormula.Term.var 1) (CaptureFormula.Term.var 0))
            (FormulaMeta.term_apply hut.shift.shift (CaptureFormula.Term.var 0)))).and
        ((CaptureFormula.ball (term_zfNat_gln l)
            (CaptureFormula.eq
              (FormulaMeta.term_apply (CaptureFormula.Term.var 1)
                (term_ordAddO_gln hmt.shift.shift (CaptureFormula.Term.var 0)))
              (FormulaMeta.term_apply hzt.shift.shift (CaptureFormula.Term.var 0)))).and
          (CaptureFormula.mem (CaptureFormula.Term.var 0) hRt.shift)))
  have u_re_ext : ∀ {X_t m_t u_t σ_t z_t R_t :
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}},
      CaptureFormula.Term.{u} X_t → CaptureFormula.Term.{u} m_t →
      CaptureFormula.Term.{u} u_t → CaptureFormula.Term.{u} σ_t →
      CaptureFormula.Term.{u} z_t → CaptureFormula.Term.{u} R_t →
      Uniform.{u} fun V _ ρ ↦
        ∃ u' ∈ tuples V (X_t V ρ) (m_t V ρ),
          (∀ i ∈ m_t V ρ, apply u' i = apply (u_t V ρ) (apply (σ_t V ρ) i)) ∧
          ∃ t ∈ tuples V (X_t V ρ) (ordAddO (m_t V ρ) (zfNat l)),
            (∀ i ∈ m_t V ρ, apply t i = apply u' i) ∧
            (∀ q ∈ zfNat l, apply t (ordAddO (m_t V ρ) q) = apply (z_t V ρ) q) ∧
            t ∈ R_t V ρ := by
    intro X_t m_t u_t σ_t z_t R_t hXt hmt hut hσt hzt hRt
    exact CaptureFormula.bex (term_tuples_gln hXt hmt)
      ((CaptureFormula.ball hmt.shift
          (CaptureFormula.eq
            (FormulaMeta.term_apply (CaptureFormula.Term.var 1) (CaptureFormula.Term.var 0))
            (FormulaMeta.term_apply hut.shift.shift
              (FormulaMeta.term_apply hσt.shift.shift (CaptureFormula.Term.var 0))))).and
        (u_ext hXt.shift hmt.shift (CaptureFormula.Term.var 0) hzt.shift hRt.shift))
  have u_re_phi : ∀ {X_t m_t u_t σ_t Φ_t r_t R_t :
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}},
      CaptureFormula.Term.{u} X_t → CaptureFormula.Term.{u} m_t →
      CaptureFormula.Term.{u} u_t → CaptureFormula.Term.{u} σ_t →
      CaptureFormula.Term.{u} Φ_t → CaptureFormula.Term.{u} r_t →
      CaptureFormula.Term.{u} R_t →
      Uniform.{u} fun V _ ρ ↦
        ∃ u' ∈ tuples V (X_t V ρ) (m_t V ρ),
          (∀ i ∈ m_t V ρ, apply u' i = apply (u_t V ρ) (apply (σ_t V ρ) i)) ∧
          u' ∈ apply (apply (Φ_t V ρ) (ZFSet.pair (r_t V ρ) (m_t V ρ))) (R_t V ρ) := by
    intro X_t m_t u_t σ_t Φ_t r_t R_t hXt hmt hut hσt hΦt hrt hRt
    exact CaptureFormula.bex (term_tuples_gln hXt hmt)
      ((CaptureFormula.ball hmt.shift
          (CaptureFormula.eq
            (FormulaMeta.term_apply (CaptureFormula.Term.var 1) (CaptureFormula.Term.var 0))
            (FormulaMeta.term_apply hut.shift.shift
              (FormulaMeta.term_apply hσt.shift.shift (CaptureFormula.Term.var 0))))).and
        (CaptureFormula.mem (CaptureFormula.Term.var 0)
          (FormulaMeta.term_apply
            (FormulaMeta.term_apply hΦt.shift (CaptureFormula.Term.pair hrt.shift hmt.shift))
            hRt.shift)))
  have hb1 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.IsFunc (borel V (ρ 2) (ordAddO m (zfNat l))) (borel V (ρ 2) m)
          (apply (ρ 0) (ZFSet.pair r m)) := by
    uform_auto [term_omega_gln, term_zfNat_gln l, term_borel_gln, term_ordAddO_gln]
  have hb2 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∀ n ∈ ZFSet.omega.{u}, ∀ R₁ ∈ borel V (ρ 2) (ordAddO n (zfNat l)),
        ∀ R₂ ∈ borel V (ρ 2) (ordAddO (ordAddO n (zfNat 1)) (zfNat l)),
          (∀ u ∈ tuples V (ρ 2) (ordAddO n (zfNat 1)), ∀ z ∈ ρ 3,
            (∃ t₁ ∈ tuples V (ρ 2) (ordAddO n (zfNat l)),
              (∀ i ∈ n, apply t₁ i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t₁ (ordAddO n q) = apply z q) ∧ t₁ ∈ R₁) ↔
            (∃ t₂ ∈ tuples V (ρ 2) (ordAddO (ordAddO n (zfNat 1)) (zfNat l)),
              (∀ i ∈ ordAddO n (zfNat 1), apply t₂ i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t₂ (ordAddO (ordAddO n (zfNat 1)) q) = apply z q) ∧
              t₂ ∈ R₂)) →
          ∃ E ∈ V, E ⊆ ρ 2 ∧ IsCountableIn V E ∧
            ∀ u ∈ tuples V (ρ 2) (ordAddO n (zfNat 1)),
              Distinct (ordAddO n (zfNat 1)) u →
              CaptureVertices.Avoids (ordAddO n (zfNat 1)) u E →
                ((∃ u' ∈ tuples V (ρ 2) n, (∀ i ∈ n, apply u' i = apply u i) ∧
                    u' ∈ apply (apply (ρ 0) (ZFSet.pair r n)) R₁) ↔
                 u ∈ apply (apply (ρ 0) (ZFSet.pair r (ordAddO n (zfNat 1)))) R₂) := by
    let v := CaptureFormula.Term.var
    let o1 := fun {nt : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
      (hnt : CaptureFormula.Term.{u} nt) ↦ term_ordAddO_gln hnt (term_zfNat_gln 1)
    refine CaptureFormula.ball (v 1) ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball (term_borel_gln (v 4)
      (term_ordAddO_gln (v 0) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_borel_gln (v 5)
      (term_ordAddO_gln (o1 (v 1)) (term_zfNat_gln l))) ?_
    refine CaptureFormula.imp ?_ ?_
    · refine CaptureFormula.ball (term_tuples_gln (v 6) (o1 (v 2))) ?_
      refine CaptureFormula.ball (v 8) ?_
      exact Uniform.iff
        (u_ext (v 8) (v 4) (v 1) (v 0) (v 3))
        (u_ext (v 8) (o1 (v 4)) (v 1) (v 0) (v 2))
    · refine CaptureFormula.ex ((CaptureFormula.sub (v 0) (v 7)).and
        ((FormulaMeta.u_isCountableIn.reindex (fun _ ↦ 0)).and ?_))
      refine CaptureFormula.ball (term_tuples_gln (v 7) (o1 (v 3))) ?_
      refine CaptureFormula.imp (u_distinct_gln (o1 (v 4)) (v 0)) ?_
      refine CaptureFormula.imp (u_avoids_gln (o1 (v 4)) (v 0) (v 1)) ?_
      refine Uniform.iff ?_ ?_
      · exact CaptureFormula.bex (term_tuples_gln (v 8) (v 4))
          ((CaptureFormula.ball (v 5)
              (CaptureFormula.eq (FormulaMeta.term_apply (v 1) (v 0))
                (FormulaMeta.term_apply (v 2) (v 0)))).and
            (CaptureFormula.mem (v 0)
              (FormulaMeta.term_apply (FormulaMeta.term_apply (v 7)
                (CaptureFormula.Term.pair (v 6) (v 5))) (v 4))))
      · exact CaptureFormula.mem (v 0)
          (FormulaMeta.term_apply (FormulaMeta.term_apply (v 6)
            (CaptureFormula.Term.pair (v 5) (o1 (v 4)))) (v 2))
  have hb3 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∃ F ∈ V,
        (∀ A ∈ V, A ∈ F ↔
          A ∈ positives V (ρ 2) (zfNat l) ∧ A ⊆ ρ 3 ∧
          (∅ : ZFSet.{u}) ∈ apply (apply (ρ 0) (ZFSet.pair r (zfNat 0))) A) ∧
        IsBorelUltra V (ρ 2) (zfNat l) (ρ 3) F := by
    uform_auto [term_zfNat_gln l, term_zfNat_gln 0, term_positives_gln, u_isBorelUltra_gln]
  have hb4 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        ∀ u ∈ tuples V (ρ 2) m, u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R →
          ∀ E ∈ V, E ⊆ ρ 2 → IsCountableIn V E →
            ∃ z ∈ ρ 3,
              (∃ t ∈ tuples V (ρ 2) (ordAddO m (zfNat l)),
                (∀ i ∈ m, apply t i = apply u i) ∧
                (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R) ∧
              Distinct (zfNat l) z ∧ CaptureVertices.Avoids (zfNat l) z E := by
    let v := CaptureFormula.Term.var
    refine CaptureFormula.ball (v 1) ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball (term_borel_gln (v 4)
      (term_ordAddO_gln (v 0) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_tuples_gln (v 5) (v 1)) ?_
    refine CaptureFormula.imp (CaptureFormula.mem (v 0)
      (FormulaMeta.term_apply (FormulaMeta.term_apply (v 4)
        (CaptureFormula.Term.pair (v 3) (v 2))) (v 1))) ?_
    refine CaptureFormula.all ?_
    refine CaptureFormula.imp (CaptureFormula.sub (v 0) (v 7)) ?_
    refine CaptureFormula.imp (FormulaMeta.u_isCountableIn.reindex (fun _ ↦ 0)) ?_
    refine CaptureFormula.bex (v 8) ?_
    exact (u_ext (v 8) (v 4) (v 2) (v 0) (v 3)).and
      ((u_distinct_gln (term_zfNat_gln l) (v 0)).and
        (u_avoids_gln (term_zfNat_gln l) (v 0) (v 1)))
  have hb5 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        ∀ u ∈ tuples V (ρ 2) m,
          (∀ z ∈ ρ 3, ∃ t ∈ tuples V (ρ 2) (ordAddO m (zfNat l)),
            (∀ i ∈ m, apply t i = apply u i) ∧
            (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R) →
          u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R := by
    let v := CaptureFormula.Term.var
    refine CaptureFormula.ball (v 1) ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball (term_borel_gln (v 4)
      (term_ordAddO_gln (v 0) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_tuples_gln (v 5) (v 1)) ?_
    refine CaptureFormula.imp
      (CaptureFormula.ball (v 7) (u_ext (v 7) (v 3) (v 1) (v 0) (v 2)))
      (CaptureFormula.mem (v 0)
        (FormulaMeta.term_apply (FormulaMeta.term_apply (v 4)
          (CaptureFormula.Term.pair (v 3) (v 2))) (v 1)))
  have hb6 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∀ m ∈ ZFSet.omega.{u},
        ∀ R₁ ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        ∀ R₂ ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        ∀ R₃ ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        ∀ u ∈ tuples V (ρ 2) m,
          u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R₁ →
          u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R₂ →
          (∀ z ∈ ρ 3,
            ((∃ t ∈ tuples V (ρ 2) (ordAddO m (zfNat l)),
              (∀ i ∈ m, apply t i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₁) ∧
             (∃ t ∈ tuples V (ρ 2) (ordAddO m (zfNat l)),
              (∀ i ∈ m, apply t i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₂)) →
            (∃ t ∈ tuples V (ρ 2) (ordAddO m (zfNat l)),
              (∀ i ∈ m, apply t i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₃)) →
          u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R₃ := by
    let v := CaptureFormula.Term.var
    refine CaptureFormula.ball (v 1) ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball (term_borel_gln (v 4)
      (term_ordAddO_gln (v 0) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_borel_gln (v 5)
      (term_ordAddO_gln (v 1) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_borel_gln (v 6)
      (term_ordAddO_gln (v 2) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_tuples_gln (v 7) (v 3)) ?_
    refine CaptureFormula.imp (CaptureFormula.mem (v 0)
      (FormulaMeta.term_apply (FormulaMeta.term_apply (v 6)
        (CaptureFormula.Term.pair (v 5) (v 4))) (v 3))) ?_
    refine CaptureFormula.imp (CaptureFormula.mem (v 0)
      (FormulaMeta.term_apply (FormulaMeta.term_apply (v 6)
        (CaptureFormula.Term.pair (v 5) (v 4))) (v 2))) ?_
    refine CaptureFormula.imp ?_ (CaptureFormula.mem (v 0)
      (FormulaMeta.term_apply (FormulaMeta.term_apply (v 6)
        (CaptureFormula.Term.pair (v 5) (v 4))) (v 1)))
    refine CaptureFormula.ball (v 9) ?_
    exact CaptureFormula.imp
      ((u_ext (v 9) (v 5) (v 1) (v 0) (v 4)).and (u_ext (v 9) (v 5) (v 1) (v 0) (v 3)))
      (u_ext (v 9) (v 5) (v 1) (v 0) (v 2))
  have hb7 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∀ m ∈ ZFSet.omega.{u},
        ∀ R₁ ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        ∀ R₂ ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        ∀ u ∈ tuples V (ρ 2) m,
          (∀ z ∈ ρ 3,
            (∃ t ∈ tuples V (ρ 2) (ordAddO m (zfNat l)),
              (∀ i ∈ m, apply t i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₁) ∨
            (∃ t ∈ tuples V (ρ 2) (ordAddO m (zfNat l)),
              (∀ i ∈ m, apply t i = apply u i) ∧
              (∀ q ∈ zfNat l, apply t (ordAddO m q) = apply z q) ∧ t ∈ R₂)) →
          u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R₁ ∨
          u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R₂ := by
    let v := CaptureFormula.Term.var
    refine CaptureFormula.ball (v 1) ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball (term_borel_gln (v 4)
      (term_ordAddO_gln (v 0) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_borel_gln (v 5)
      (term_ordAddO_gln (v 1) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_tuples_gln (v 6) (v 2)) ?_
    refine CaptureFormula.imp
      (CaptureFormula.ball (v 8)
        ((u_ext (v 8) (v 4) (v 1) (v 0) (v 3)).or (u_ext (v 8) (v 4) (v 1) (v 0) (v 2))))
      ((CaptureFormula.mem (v 0)
        (FormulaMeta.term_apply (FormulaMeta.term_apply (v 5)
          (CaptureFormula.Term.pair (v 4) (v 3))) (v 2))).or
       (CaptureFormula.mem (v 0)
        (FormulaMeta.term_apply (FormulaMeta.term_apply (v 5)
          (CaptureFormula.Term.pair (v 4) (v 3))) (v 1))))
  have hb8 : Uniform.{u} fun V _ ρ ↦
      ∀ r ∈ ρ 1, ∀ N ∈ ZFSet.omega.{u}, ∀ m₁ ∈ ZFSet.omega.{u}, ∀ m₂ ∈ ZFSet.omega.{u},
        ∀ σ₁ ∈ funsIn V m₁ N, ∀ σ₂ ∈ funsIn V m₂ N,
        ∀ R₁ ∈ borel V (ρ 2) (ordAddO m₁ (zfNat l)),
        ∀ R₂ ∈ borel V (ρ 2) (ordAddO m₂ (zfNat l)),
          ∃ E ∈ V, E ⊆ ρ 2 ∧ IsCountableIn V E ∧
            ∀ u ∈ tuples V (ρ 2) N, Distinct N u → CaptureVertices.Avoids N u E →
              (∀ z ∈ ρ 3,
                (∃ u₁ ∈ tuples V (ρ 2) m₁, (∀ i ∈ m₁, apply u₁ i = apply u (apply σ₁ i)) ∧
                  ∃ t₁ ∈ tuples V (ρ 2) (ordAddO m₁ (zfNat l)),
                    (∀ i ∈ m₁, apply t₁ i = apply u₁ i) ∧
                    (∀ q ∈ zfNat l, apply t₁ (ordAddO m₁ q) = apply z q) ∧ t₁ ∈ R₁) ↔
                (∃ u₂ ∈ tuples V (ρ 2) m₂, (∀ i ∈ m₂, apply u₂ i = apply u (apply σ₂ i)) ∧
                  ∃ t₂ ∈ tuples V (ρ 2) (ordAddO m₂ (zfNat l)),
                    (∀ i ∈ m₂, apply t₂ i = apply u₂ i) ∧
                    (∀ q ∈ zfNat l, apply t₂ (ordAddO m₂ q) = apply z q) ∧ t₂ ∈ R₂)) →
              ((∃ u₁ ∈ tuples V (ρ 2) m₁, (∀ i ∈ m₁, apply u₁ i = apply u (apply σ₁ i)) ∧
                  u₁ ∈ apply (apply (ρ 0) (ZFSet.pair r m₁)) R₁) ↔
               (∃ u₂ ∈ tuples V (ρ 2) m₂, (∀ i ∈ m₂, apply u₂ i = apply u (apply σ₂ i)) ∧
                  u₂ ∈ apply (apply (ρ 0) (ZFSet.pair r m₂)) R₂)) := by
    refine CaptureFormula.ball (CaptureFormula.Term.var 1) ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball (FormulaMeta.term_funsIn
      (CaptureFormula.Term.var 1) (CaptureFormula.Term.var 2)) ?_
    refine CaptureFormula.ball (FormulaMeta.term_funsIn
      (CaptureFormula.Term.var 1) (CaptureFormula.Term.var 3)) ?_
    refine CaptureFormula.ball (term_borel_gln (CaptureFormula.Term.var 8)
      (term_ordAddO_gln (CaptureFormula.Term.var 3) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ball (term_borel_gln (CaptureFormula.Term.var 9)
      (term_ordAddO_gln (CaptureFormula.Term.var 3) (term_zfNat_gln l))) ?_
    refine CaptureFormula.ex ((CaptureFormula.sub (CaptureFormula.Term.var 0)
        (CaptureFormula.Term.var 11)).and
      ((FormulaMeta.u_isCountableIn.reindex (fun _ ↦ 0)).and ?_))
    refine CaptureFormula.ball (term_tuples_gln (CaptureFormula.Term.var 11)
      (CaptureFormula.Term.var 7)) ?_
    refine CaptureFormula.imp (u_distinct_gln (CaptureFormula.Term.var 8)
      (CaptureFormula.Term.var 0)) ?_
    refine CaptureFormula.imp (u_avoids_gln (CaptureFormula.Term.var 8)
      (CaptureFormula.Term.var 0) (CaptureFormula.Term.var 1)) ?_
    refine CaptureFormula.imp ?_ ?_
    · refine CaptureFormula.ball (CaptureFormula.Term.var 13) ?_
      exact Uniform.iff
        (u_re_ext (CaptureFormula.Term.var 13) (CaptureFormula.Term.var 8)
          (CaptureFormula.Term.var 1) (CaptureFormula.Term.var 6)
          (CaptureFormula.Term.var 0) (CaptureFormula.Term.var 4))
        (u_re_ext (CaptureFormula.Term.var 13) (CaptureFormula.Term.var 7)
          (CaptureFormula.Term.var 1) (CaptureFormula.Term.var 5)
          (CaptureFormula.Term.var 0) (CaptureFormula.Term.var 3))
    · exact Uniform.iff
        (u_re_phi (CaptureFormula.Term.var 12) (CaptureFormula.Term.var 7)
          (CaptureFormula.Term.var 0) (CaptureFormula.Term.var 5)
          (CaptureFormula.Term.var 10) (CaptureFormula.Term.var 9)
          (CaptureFormula.Term.var 3))
        (u_re_phi (CaptureFormula.Term.var 12) (CaptureFormula.Term.var 6)
          (CaptureFormula.Term.var 0) (CaptureFormula.Term.var 4)
          (CaptureFormula.Term.var 10) (CaptureFormula.Term.var 9)
          (CaptureFormula.Term.var 2))
  have hb9 : Uniform.{u} fun V _ ρ ↦
      ∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ borel V (ρ 2) (ordAddO m (zfNat l)),
        (∀ E ∈ V, E ⊆ ρ 2 → IsCountableIn V E →
          ∃ t ∈ R, (∃ z ∈ ρ 3, ∀ q ∈ zfNat l, apply z q = apply t (ordAddO m q)) ∧
            Distinct (ordAddO m (zfNat l)) t ∧
            CaptureVertices.Avoids (ordAddO m (zfNat l)) t E) →
        ∃ r ∈ ρ 1, ∃ S₀ ∈ positives V (ρ 2) m,
          ∃ E ∈ V, E ⊆ ρ 2 ∧ IsCountableIn V E ∧
            ∀ u ∈ S₀, Distinct m u → CaptureVertices.Avoids m u E →
              u ∈ apply (apply (ρ 0) (ZFSet.pair r m)) R := by
    let v := CaptureFormula.Term.var
    refine CaptureFormula.ball term_omega_gln ?_
    refine CaptureFormula.ball (term_borel_gln (v 3)
      (term_ordAddO_gln (v 0) (term_zfNat_gln l))) ?_
    refine CaptureFormula.imp ?_ ?_
    · refine CaptureFormula.all ?_
      refine CaptureFormula.imp (CaptureFormula.sub (v 0) (v 5)) ?_
      refine CaptureFormula.imp (FormulaMeta.u_isCountableIn.reindex (fun _ ↦ 0)) ?_
      refine CaptureFormula.bex (v 1) ?_
      exact (CaptureFormula.bex (v 7)
          (CaptureFormula.ball (term_zfNat_gln l)
            (CaptureFormula.eq (FormulaMeta.term_apply (v 1) (v 0))
              (FormulaMeta.term_apply (v 2)
                (term_ordAddO_gln (v 5) (v 0)))))).and
        ((u_distinct_gln (term_ordAddO_gln (v 3) (term_zfNat_gln l)) (v 0)).and
          (u_avoids_gln (term_ordAddO_gln (v 3) (term_zfNat_gln l)) (v 0) (v 1)))
    · refine CaptureFormula.bex (v 3) ?_
      refine CaptureFormula.bex (term_positives_gln (v 5) (v 2)) ?_
      refine CaptureFormula.ex ((CaptureFormula.sub (v 0) (v 7)).and
        ((FormulaMeta.u_isCountableIn.reindex (fun _ ↦ 0)).and ?_))
      refine CaptureFormula.ball (v 1) ?_
      refine CaptureFormula.imp (u_distinct_gln (v 5) (v 0)) ?_
      refine CaptureFormula.imp (u_avoids_gln (v 5) (v 0) (v 1)) ?_
      exact CaptureFormula.mem (v 0)
        (FormulaMeta.term_apply (FormulaMeta.term_apply (v 6)
          (CaptureFormula.Term.pair (v 3) (v 5))) (v 4))
  have hb0 : Uniform.{u} fun V _ ρ ↦ ρ 3 ⊆ tuples V (ρ 2) (zfNat l) :=
    CaptureFormula.sub (CaptureFormula.Term.var 3)
      (term_tuples_gln (CaptureFormula.Term.var 2) (term_zfNat_gln l))
  have hbody := hb0.and (hb1.and (hb2.and (hb3.and (hb4.and (hb5.and (hb6.and
    (hb7.and (hb8.and hb9))))))))
  exact hbody.of_iff fun V _ ρ hρ ↦
    ⟨fun ⟨hsub, hrest⟩ ↦
        ⟨hsub, (h1 V (ρ 1) (ρ 2) (ρ 3) (ρ 0) (hρ 2) (hρ 3) hsub (hρ 0) (hρ 1)).mpr hrest⟩,
     fun ⟨hsub, htab⟩ ↦
        ⟨hsub, (h1 V (ρ 1) (ρ 2) (ρ 3) (ρ 0) (hρ 2) (hρ 3) hsub (hρ 0) (hρ 1)).mp htab⟩⟩

set_option linter.longDeclaration false in
/-- **Main theorem of `GuideLiftName.lean`:** given a ccc forcing `P` over `M`
preserving `ℵ₁` and such that every `P`-generic extension `M[G]` satisfies
`CHIn`, `Sections`, and `HasPosExt`, and a `P`-name `B₀` forced to lie in
`positives M[G] X (zfNat l)`, there is a single `P`-name `Φ_name ∈ M.carrier`
such that in every `P`-generic extension `M[G]` there exists
`L : BorelGuideLiftSeq M[G] X l (val G B₀)` with `L.Φ_tab = val G Φ_name`. -/
theorem exists_guideLiftSeq_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X B₀ : ZFSet.{u}} {l : ℕ}
    (hx : X ∈ M.carrier) (hreals : X ⊆ omegaFunsIn M.carrier)
    (hB₀m : B₀ ∈ M.carrier) (hB₀n : IsName P.P B₀)
    (hκ_eq : ∀ G, ∀ hG : IsGeneric P G,
      aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hB₀_pos : ∀ G, ∀ hG : IsGeneric P G,
      val G B₀ ∈ positives (M.extend P hG).carrier X (zfNat l))
    (hCH : ∀ G, ∀ hG : IsGeneric P G, CHIn (M.extend P hG).carrier)
    (hsec : ∀ G, ∀ hG : IsGeneric P G, Sections (M.extend P hG).carrier X)
    (hpe : ∀ G, ∀ hG : IsGeneric P G, HasPosExt (M.extend P hG).carrier X) :
    ∃ Φ_name ∈ M.carrier, IsName P.P Φ_name ∧
      ∀ G, ∀ hG : IsGeneric P G,
        ∃ L : BorelGuideLiftSeq (M.extend P hG).carrier X l (val G B₀),
          L.Φ_tab = val G Φ_name := by
  obtain ⟨φ, hφ⟩ := uniform_isGuideLiftTab.{u} l
  let p : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => check P.one (aleph1In M.carrier)
    | 1 => check P.one X
    | _ => B₀
  have hρm : ∀ i, p i ∈ M.carrier := fun i ↦ by
    cases i with
    | zero => exact check_mem P.one_mem (aleph1In_mem (M := M.carrier))
    | succ i => cases i with
      | zero => exact check_mem P.one_mem hx
      | succ _ => exact hB₀m
  have hρn : ∀ i, IsName P.P (p i) := fun i ↦ by
    cases i with
    | zero => exact isName_check P.one_mem_P (aleph1In M.carrier)
    | succ i => cases i with
      | zero => exact isName_check P.one_mem_P X
      | succ _ => exact hB₀n
  have hex : ∀ G, ∀ hG : IsGeneric P G,
      ∃ x ∈ (M.extend P hG).carrier, Realize (M.extend P hG).carrier φ
        (envCons x (val G ∘ p)) := fun G hG ↦ by
    let W := (M.extend P hG).carrier
    have hMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
    have hreals' : X ⊆ omegaFunsIn W := fun x hxx ↦
      let ⟨hm, hf⟩ := (mem_funsIn omega_mem omega_mem).mp (hreals hxx)
      (mem_funsIn omega_mem omega_mem).mpr ⟨hMW hm, hf⟩
    have hB := hB₀_pos G hG
    have hBsub : val G B₀ ⊆ tuples W X (zfNat l) :=
      borel_sub (hMW hx) (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
        (mem_positives.mp hB).1
    obtain ⟨L⟩ := (hpe G hG).exists_guideLiftSeq (hCH G hG) (hMW hx) hreals' (hsec G hG) hB
    have htab := L.to_isGuideLiftTab (hMW hx) hB
    rw [hκ_eq G hG] at htab
    have hval0 : val G (check P.one (aleph1In M.carrier)) = aleph1In M.carrier :=
      val_check hG.one_mem _
    have hval1 : val G (check P.one X) = X := val_check hG.one_mem _
    refine ⟨L.Φ_tab, L.Φ_tab_mem, (hφ W (envCons L.Φ_tab (val G ∘ p)) fun i ↦ ?_).mpr ?_⟩
    · cases i with
      | zero => exact L.Φ_tab_mem
      | succ i => exact ⟨p i, hρm i, hρn i, rfl⟩
    · simpa [p, envCons, Function.comp_def, hval0, hval1] using And.intro hBsub htab
  obtain ⟨Φ_name, hΦm, hΦn, hall⟩ := maximal_principle P φ hρm hρn hex
  refine ⟨Φ_name, hΦm, hΦn, fun G hG ↦ ?_⟩
  let W := (M.extend P hG).carrier
  have hMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hval0 : val G (check P.one (aleph1In M.carrier)) = aleph1In M.carrier :=
    val_check hG.one_mem _
  have hval1 : val G (check P.one X) = X := val_check hG.one_mem _
  have hreal := hall G hG
  have htab : IsGuideLiftTab W (aleph1In M.carrier) X (val G B₀) (val G Φ_name) l := by
    have h := (hφ W (envCons (val G Φ_name) _) fun i ↦ by
      cases i with
      | zero => exact ⟨Φ_name, hΦm, hΦn, rfl⟩
      | succ i => exact ⟨p i, hρm i, hρn i, rfl⟩).mp hreal
    have h2 : val G B₀ ⊆ tuples W X (zfNat l) ∧
        IsGuideLiftTab W (aleph1In M.carrier) X (val G B₀) (val G Φ_name) l := by
      simpa [p, envCons, Function.comp_def, hval0, hval1] using h
    exact h2.2
  rw [← hκ_eq G hG] at htab
  exact htab.toBorelGuideLiftSeq (hMW hx) (hB₀_pos G hG) ⟨Φ_name, hΦm, hΦn, rfl⟩

end TopologyByExample.Forcing.CaptureWideModels
