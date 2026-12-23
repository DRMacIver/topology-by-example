/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTraces.Positive
public import TopologyByExample.Forcing.CaptureIteration.FanCode

/-!
# Lifting an ultrafilter along a Borel-generic tuple via `Φ`

We formalize the exact ultrafilter-lifting mechanism from
`notes/forcing/eight-models/extensions.md` (lines 236–250):

Given a ground model `V`, an extension `W ⊇ V`, a ground ultrafilter
`U₀ ∈ V` (`Narrow.IsUltra V U₀`), a Borel-family coding map `evalW` reading
each ground Borel set `B ∈ borel V X n` into `W`, and a ground operator `Φ`
sending every ground sequence `R : ω → borel V X n` to a ground Borel set
`Φ R ∈ borel V X n` that agrees with `U₀` on all ground tuples
`y ∈ tuples V X n`:

1. `liftUltra`: defines the lifted set of subsets of `ω` in `W` by declaring
   `A ∈ liftUltra` iff some ground family `R` representing `A` at the generic
   tuple `x` satisfies `x ∈ evalW (Φ R)`.
2. `liftUltra_wellDefined`: two ground families representing the same `A` at
   `x` yield the exact same decision `x ∈ evalW (Φ R)` (the discrepancy set is
   Borel in `V` and empty on `V`, hence misses `x`).
3. `liftUltra_isUltra`: `liftUltra` is a genuine nonprincipal ultrafilter on
   `ω` in `W` (`Narrow.IsUltra W liftUltra`).
4. `liftUltra_extends`: `liftUltra` agrees with `U₀` on every ground subset
   `A ∈ powersetIn V ω`.
5. `liftUltra_mem`: `liftUltra ∈ W` whenever `evalW`, `Φ`, and `x` are
   definable parameters in `W`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X n U₀ x A B R R₁ R₂ : ZFSet.{u}}

/-- Ground data required to lift a nonprincipal ultrafilter `U₀` in `V` along
an extra generic tuple `x ∈ tuples W X n` in an extension `W ⊇ V`
(`extensions.md` lines 236–250). -/
structure UltraLiftData (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (X n U₀ x : ZFSet.{u}) where
  /-- Ground vertex set belongs to `V`. -/
  X_mem : X ∈ V
  /-- Finite arity lies in `ω`. -/
  n_mem : n ∈ ZFSet.omega.{u}
  /-- `V ⊆ W`. -/
  sub : V ⊆ W
  /-- The base ultrafilter belongs to `V`. -/
  U₀_mem : U₀ ∈ V
  /-- `U₀` is a nonprincipal ultrafilter on `ω` in `V`. -/
  ultra : Narrow.IsUltra V U₀
  /-- The generic tuple lies in `tuples W X n`. -/
  x_mem : x ∈ tuples W X n
  /-- Ambient `W`-evaluation of ground Borel sets `B ∈ borel V X n`. -/
  evalW : ZFSet.{u} → ZFSet.{u}
  /-- `evalW` preserves membership of `∅` (empty ground Borel sets stay empty). -/
  evalW_empty : ∀ B ∈ borel V X n, (∀ y ∈ tuples V X n, y ∉ B) → x ∉ evalW B
  /-- `evalW` evaluates `tuples V X n` to contain `x`. -/
  evalW_top : x ∈ evalW (tuples V X n)
  /-- `evalW` commutes with complement inside `tuples V X n`. -/
  evalW_compl : ∀ B ∈ borel V X n,
    x ∈ evalW (tuples V X n \ B) ↔ x ∉ evalW B
  /-- `evalW` commutes with binary intersections. -/
  evalW_inter : ∀ B₁ ∈ borel V X n, ∀ B₂ ∈ borel V X n,
    x ∈ evalW (B₁ ∩ B₂) ↔ x ∈ evalW B₁ ∧ x ∈ evalW B₂
  /-- `evalW` commutes with countable unions indexed by `ω`. -/
  evalW_iUnion : ∀ R ∈ funsIn V ZFSet.omega.{u} (borel V X n),
    x ∈ evalW (ZFSet.sep (fun y ↦ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply R k) (tuples V X n)) ↔
      ∃ k ∈ ZFSet.omega.{u}, x ∈ evalW (apply R k)
  /-- The Borel ultrafilter-decision operator `Φ` on ground `ω`-sequences of
  Borel sets in `borel V X n`. -/
  phi : ZFSet.{u} → ZFSet.{u}
  /-- `Φ R` belongs to `borel V X n`. -/
  phi_borel : ∀ R ∈ funsIn V ZFSet.omega.{u} (borel V X n), phi R ∈ borel V X n
  /-- Agreement on ground tuples: `y ∈ Φ R ↔ { k ∈ ω | y ∈ apply R k } ∈ U₀`. -/
  phi_spec : ∀ R ∈ funsIn V ZFSet.omega.{u} (borel V X n), ∀ y ∈ tuples V X n,
    y ∈ phi R ↔ ZFSet.sep (fun k ↦ y ∈ apply R k) ZFSet.omega.{u} ∈ U₀
  /-- Every subset `A ⊆ ω` in `W` is represented at `x` by some ground family
  `R ∈ funsIn V ω (borel V X n)`. -/
  cover : ∀ A ∈ powersetIn W ZFSet.omega.{u},
    ∃ R ∈ funsIn V ZFSet.omega.{u} (borel V X n),
      ∀ k ∈ ZFSet.omega.{u}, k ∈ A ↔ x ∈ evalW (apply R k)

namespace UltraLiftData

variable (d : UltraLiftData V W X n U₀ x)
include d

/-- Convenience: `n ∈ V`. -/
theorem n_mem_V : n ∈ V := trans omega_mem d.n_mem

/-- Convenience: `tuples V X n ∈ V`. -/
theorem top_mem : tuples V X n ∈ V := tuples_mem _ d.X_mem _ d.n_mem_V

/-- Convenience: `SigmaClosed` instance for `borel V X n`. -/
theorem closed : SigmaClosed V (tuples V X n) (borel V X n) :=
  borel_closed d.X_mem d.n_mem_V

/-- Convenience: `∅ ∈ borel V X n`. -/
theorem empty_borel : (∅ : ZFSet.{u}) ∈ borel V X n := by
  have h := d.closed.join ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
  have heq : ZFSet.sUnion (∅ : ZFSet.{u}) = ∅ :=
    ZFSet.ext fun y ↦ by simp
  rwa [heq] at h

/-- Convenience: `tuples V X n \ B ∈ borel V X n`. -/
theorem compl_borel {B : ZFSet.{u}} (hB : B ∈ borel V X n) :
    tuples V X n \ B ∈ borel V X n :=
  d.closed.compl B hB

/-- Convenience: `tuples V X n ∈ borel V X n`. -/
theorem top_borel : tuples V X n ∈ borel V X n := by
  have hcompl := d.compl_borel d.empty_borel
  have heq : tuples V X n \ ∅ = tuples V X n :=
    ZFSet.ext fun y ↦ by simp [ZFSet.mem_sdiff]
  rwa [heq] at hcompl

omit [TransitiveModel W] d in
/-- Convenience: any unordered pair `{a, b}` is countable in `V`. -/
private theorem isCountableIn_upair' {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) :
    IsCountableIn V ({a, b} : ZFSet.{u}) := by
  by_cases hab : a = b
  · subst hab
    have h1 : ZFSet.pair a (zfNat.{u} 0) ∈ V := pair_mem ha (trans omega_mem (zfNat_mem_omega 0))
    refine ⟨{ZFSet.pair a (zfNat.{u} 0)}, singleton_mem h1, ⟨?_, ?_⟩, ?_⟩
    · intro z hz
      rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inl rfl), zfNat_mem_omega 0⟩
    · intro x hx
      have hxa : x = a := (ZFSet.mem_pair.mp hx).elim id id
      subst hxa
      exact ⟨zfNat.{u} 0, ZFSet.mem_singleton.mpr rfl, fun y hy ↦
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
    · intro x₁ hx₁ x₂ hx₂ _ _ _ _
      exact ((ZFSet.mem_pair.mp hx₁).elim id id).trans ((ZFSet.mem_pair.mp hx₂).elim id id).symm
  · have h1 : ZFSet.pair a (zfNat.{u} 0) ∈ V := pair_mem ha (trans omega_mem (zfNat_mem_omega 0))
    have h2 : ZFSet.pair b (zfNat.{u} 1) ∈ V := pair_mem hb (trans omega_mem (zfNat_mem_omega 1))
    refine ⟨{ZFSet.pair a (zfNat.{u} 0), ZFSet.pair b (zfNat.{u} 1)},
      insert_mem h1 (singleton_mem h2), ⟨?_, ?_⟩, ?_⟩
    · intro z hz
      rcases ZFSet.mem_pair.mp hz with rfl | rfl
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inl rfl), zfNat_mem_omega 0⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inr rfl), zfNat_mem_omega 1⟩
    · intro x hx
      rcases ZFSet.mem_pair.mp hx with rfl | rfl
      · refine ⟨zfNat.{u} 0, ZFSet.mem_pair.mpr (.inl rfl), fun y hy ↦ ?_⟩
        rcases ZFSet.mem_pair.mp hy with he | he
        · exact (ZFSet.pair_inj.mp he).2
        · exact (hab (ZFSet.pair_inj.mp he).1).elim
      · refine ⟨zfNat.{u} 1, ZFSet.mem_pair.mpr (.inr rfl), fun y hy ↦ ?_⟩
        rcases ZFSet.mem_pair.mp hy with he | he
        · exact (hab (ZFSet.pair_inj.mp he).1.symm).elim
        · exact (ZFSet.pair_inj.mp he).2
    · intro _ _ _ _ _ _ h1' h2'
      rcases ZFSet.mem_pair.mp h1' with e1 | e1 <;> rcases ZFSet.mem_pair.mp h2' with e2 | e2
      · exact (ZFSet.pair_inj.mp e1).1.trans (ZFSet.pair_inj.mp e2).1.symm
      · exfalso; exact (by decide : (0 : ℕ) ≠ 1)
          (zfNat_injective ((ZFSet.pair_inj.mp e1).2.symm.trans (ZFSet.pair_inj.mp e2).2))
      · exfalso; exact (by decide : (1 : ℕ) ≠ 0)
          (zfNat_injective ((ZFSet.pair_inj.mp e1).2.symm.trans (ZFSet.pair_inj.mp e2).2))
      · exact (ZFSet.pair_inj.mp e1).1.trans (ZFSet.pair_inj.mp e2).1.symm

/-- Convenience: `borel V X n` is closed under binary intersection. -/
theorem borel_inter {B₁ B₂ : ZFSet.{u}} (h₁ : B₁ ∈ borel V X n) (h₂ : B₂ ∈ borel V X n) :
    B₁ ∩ B₂ ∈ borel V X n := by
  have hc₁ := d.compl_borel h₁
  have hc₂ := d.compl_borel h₂
  have hBm := borel_mem _ d.X_mem _ d.n_mem_V
  have hu := d.closed.join {tuples V X n \ B₁, tuples V X n \ B₂}
    (insert_mem (TransitiveModel.trans hBm hc₁) (singleton_mem (TransitiveModel.trans hBm hc₂)))
    (fun z hz ↦ by rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption)
    (isCountableIn_upair' (TransitiveModel.trans hBm hc₁) (TransitiveModel.trans hBm hc₂))
  have hc := d.compl_borel hu
  have heq : tuples V X n \ ZFSet.sUnion {tuples V X n \ B₁, tuples V X n \ B₂} = B₁ ∩ B₂ := by
    ext y
    simp only [ZFSet.mem_sdiff, ZFSet.mem_sUnion, ZFSet.mem_pair, ZFSet.mem_inter]
    constructor
    · rintro ⟨hy, hn⟩
      refine ⟨?_, ?_⟩
      · by_contra h1; exact hn ⟨_, .inl rfl, ZFSet.mem_sdiff.mpr ⟨hy, h1⟩⟩
      · by_contra h2; exact hn ⟨_, .inr rfl, ZFSet.mem_sdiff.mpr ⟨hy, h2⟩⟩
    · rintro ⟨h1, h2⟩
      have hyt := borel_sub d.X_mem d.n_mem_V h₁ h1
      refine ⟨hyt, ?_⟩
      rintro ⟨C, rfl | rfl, hC⟩
      · exact (ZFSet.mem_sdiff.mp hC).2 h1
      · exact (ZFSet.mem_sdiff.mp hC).2 h2
  rwa [heq] at hc

/-- Convenience: `borel V X n` is closed under binary union. -/
theorem borel_binUnion {B₁ B₂ : ZFSet.{u}} (h₁ : B₁ ∈ borel V X n) (h₂ : B₂ ∈ borel V X n) :
    B₁ ∪ B₂ ∈ borel V X n := by
  have hBm := borel_mem _ d.X_mem _ d.n_mem_V
  have hu := d.closed.join {B₁, B₂}
    (insert_mem (TransitiveModel.trans hBm h₁) (singleton_mem (TransitiveModel.trans hBm h₂)))
    (fun z hz ↦ by rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption)
    (isCountableIn_upair' (TransitiveModel.trans hBm h₁) (TransitiveModel.trans hBm h₂))
  have heq : ZFSet.sUnion {B₁, B₂} = B₁ ∪ B₂ := by
    ext y
    simp only [ZFSet.mem_sUnion, ZFSet.mem_pair, ZFSet.mem_union]
    exact ⟨fun ⟨C, hC, hy⟩ ↦ hC.elim (fun e ↦ .inl (e ▸ hy)) (fun e ↦ .inr (e ▸ hy)),
      fun h ↦ h.elim (fun hy ↦ ⟨B₁, .inl rfl, hy⟩) (fun hy ↦ ⟨B₂, .inr rfl, hy⟩)⟩
  rwa [heq] at hu

/-- Convenience: `borel V X n` is closed under set difference. -/
theorem borel_sdiff {B₁ B₂ : ZFSet.{u}} (h₁ : B₁ ∈ borel V X n) (h₂ : B₂ ∈ borel V X n) :
    B₁ \ B₂ ∈ borel V X n := by
  have h := d.borel_inter h₁ (d.compl_borel h₂)
  have heq : B₁ ∩ (tuples V X n \ B₂) = B₁ \ B₂ := by
    ext y
    simp only [ZFSet.mem_inter, ZFSet.mem_sdiff]
    exact ⟨fun ⟨h1, _, h2⟩ ↦ ⟨h1, h2⟩,
      fun ⟨h1, h2⟩ ↦ ⟨h1, borel_sub d.X_mem d.n_mem_V h₁ h1, h2⟩⟩
  rwa [heq] at h

/-- Convenience: `borel V X n` is closed under `ω`-indexed unions. -/
theorem borel_iUnion {R : ZFSet.{u}} (hR : R ∈ funsIn V ZFSet.omega.{u} (borel V X n)) :
    ZFSet.sep (fun y ↦ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply R k) (tuples V X n) ∈ borel V X n := by
  obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem (borel_mem _ d.X_mem _ d.n_mem_V)).mp hR
  have hU := d.closed.join (ran R) (ran_mem hRm)
    (fun B hB ↦ by
      obtain ⟨k, hk⟩ := mem_ran.mp hB
      exact (ZFSet.pair_mem_prod.mp (hRf.1 hk)).2)
    (countable_range omega_mem isCountableIn_omega hRm hRf)
  have heq : ZFSet.sUnion (ran R) =
      ZFSet.sep (fun y ↦ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply R k) (tuples V X n) := by
    ext y
    rw [ZFSet.mem_sUnion, ZFSet.mem_sep]
    constructor
    · rintro ⟨B, hB, hyB⟩
      obtain ⟨k, hk⟩ := mem_ran.mp hB
      have hkω := (ZFSet.pair_mem_prod.mp (hRf.1 hk)).1
      have hBm : B ∈ borel V X n := (ZFSet.pair_mem_prod.mp (hRf.1 hk)).2
      have hBeq : apply R k = B := apply_eq_of_mem (isFunction_of_isFunc hRf) hk
      exact ⟨borel_sub d.X_mem d.n_mem_V hBm hyB, k, hkω, hBeq ▸ hyB⟩
    · rintro ⟨-, k, hkω, hyk⟩
      exact ⟨apply R k, mem_ran.mpr ⟨k, pair_apply_mem (isFunction_of_isFunc hRf)
        ((dom_eq_of_isFunc hRf).symm ▸ hkω)⟩, hyk⟩
  rwa [heq] at hU

/-- Convenience: `borel V X n` is closed under `ω`-indexed intersections. -/
theorem borel_iInter {R : ZFSet.{u}} (hR : R ∈ funsIn V ZFSet.omega.{u} (borel V X n)) :
    ZFSet.sep (fun y ↦ ∀ k ∈ ZFSet.omega.{u}, y ∈ apply R k) (tuples V X n) ∈ borel V X n := by
  have hBm := borel_mem _ d.X_mem _ d.n_mem_V
  obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem hBm).mp hR
  have hd : Definable2 V fun k C ↦ C = tuples V X n \ apply R k := by
    have htop := d.top_mem
    have h : Definable2 V fun k C ↦ ∀ y ∈ V, y ∈ C ↔ y ∈ tuples V X n ∧ y ∉ apply R k := by
      zfdef [def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun y ↦ ?_, fun he y _ ↦ ?_⟩
    · by_cases hy : y ∈ V
      · exact (hall y hy).trans ZFSet.mem_sdiff.symm
      · exact ⟨fun h' ↦ (hy (trans (hρ 1) h')).elim,
          fun h' ↦ (hy (trans htop (ZFSet.mem_sdiff.mp h').1)).elim⟩
    · rw [show ρ 1 = tuples V X n \ apply R (ρ 0) from he, ZFSet.mem_sdiff]
  obtain ⟨R', hR'm, hR'f, hR'eq⟩ := exists_selector_of_definable omega_mem hBm hd
    fun k hk ↦ ⟨tuples V X n \ apply R k,
      d.compl_borel (apply_mem_codomain hRf hk), rfl⟩
  have hR' : R' ∈ funsIn V ZFSet.omega.{u} (borel V X n) :=
    (mem_funsIn omega_mem hBm).mpr ⟨hR'm, hR'f⟩
  have hcompl := d.compl_borel (d.borel_iUnion hR')
  have heq : tuples V X n \
      ZFSet.sep (fun y ↦ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply R' k) (tuples V X n) =
      ZFSet.sep (fun y ↦ ∀ k ∈ ZFSet.omega.{u}, y ∈ apply R k) (tuples V X n) := by
    ext y
    simp only [ZFSet.mem_sdiff, ZFSet.mem_sep]
    refine ⟨fun ⟨hyt, hn⟩ ↦ ⟨hyt, fun k hk ↦ ?_⟩,
      fun ⟨hyt, hall⟩ ↦ ⟨hyt, fun ⟨_, k, hk, h⟩ ↦ ?_⟩⟩
    · by_contra hno
      refine hn ⟨hyt, k, hk, ?_⟩
      rw [hR'eq k hk]
      exact ZFSet.mem_sdiff.mpr ⟨hyt, hno⟩
    · rw [hR'eq k hk] at h
      exact (ZFSet.mem_sdiff.mp h).2 (hall k hk)
  rwa [heq] at hcompl

/-- Helper: `evalW` commutes with `ω`-indexed intersections. -/
theorem evalW_iInter {R : ZFSet.{u}} (hR : R ∈ funsIn V ZFSet.omega.{u} (borel V X n)) :
    x ∈ d.evalW (ZFSet.sep (fun y ↦ ∀ k ∈ ZFSet.omega.{u}, y ∈ apply R k) (tuples V X n)) ↔
      ∀ k ∈ ZFSet.omega.{u}, x ∈ d.evalW (apply R k) := by
  have hBm := borel_mem _ d.X_mem _ d.n_mem_V
  obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem hBm).mp hR
  have hd : Definable2 V fun k C ↦ C = tuples V X n \ apply R k := by
    have htop := d.top_mem
    have h : Definable2 V fun k C ↦ ∀ y ∈ V, y ∈ C ↔ y ∈ tuples V X n ∧ y ∉ apply R k := by
      zfdef [def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun y ↦ ?_, fun he y _ ↦ ?_⟩
    · by_cases hy : y ∈ V
      · exact (hall y hy).trans ZFSet.mem_sdiff.symm
      · exact ⟨fun h' ↦ (hy (trans (hρ 1) h')).elim,
          fun h' ↦ (hy (trans htop (ZFSet.mem_sdiff.mp h').1)).elim⟩
    · rw [show ρ 1 = tuples V X n \ apply R (ρ 0) from he, ZFSet.mem_sdiff]
  obtain ⟨R', hR'm, hR'f, hR'eq⟩ := exists_selector_of_definable omega_mem hBm hd
    fun k hk ↦ ⟨tuples V X n \ apply R k,
      d.compl_borel (apply_mem_codomain hRf hk), rfl⟩
  have hR' : R' ∈ funsIn V ZFSet.omega.{u} (borel V X n) :=
    (mem_funsIn omega_mem hBm).mpr ⟨hR'm, hR'f⟩
  have heq : ZFSet.sep (fun y ↦ ∀ k ∈ ZFSet.omega.{u}, y ∈ apply R k) (tuples V X n) =
      tuples V X n \ ZFSet.sep (fun y ↦ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply R' k) (tuples V X n) := by
    ext y
    simp only [ZFSet.mem_sep, ZFSet.mem_sdiff]
    refine ⟨fun ⟨hyt, hall⟩ ↦ ⟨hyt, fun ⟨_, k, hk, h⟩ ↦ ?_⟩,
      fun ⟨hyt, hn⟩ ↦ ⟨hyt, fun k hk ↦ ?_⟩⟩
    · rw [hR'eq k hk] at h; exact (ZFSet.mem_sdiff.mp h).2 (hall k hk)
    · by_contra hno
      exact hn ⟨hyt, k, hk, by rw [hR'eq k hk]; exact ZFSet.mem_sdiff.mpr ⟨hyt, hno⟩⟩
  rw [heq, d.evalW_compl _ (d.borel_iUnion hR'), d.evalW_iUnion R' hR']
  push Not
  refine forall₂_congr fun k hk ↦ ?_
  rw [hR'eq k hk, d.evalW_compl _ (apply_mem_codomain hRf hk)]
  exact not_not

/-- Helper: `evalW` commutes with `sdiff` inside `borel V X n`. -/
theorem evalW_sdiff {B₁ B₂ : ZFSet.{u}} (h₁ : B₁ ∈ borel V X n) (h₂ : B₂ ∈ borel V X n) :
    x ∈ d.evalW (B₁ \ B₂) ↔ x ∈ d.evalW B₁ ∧ x ∉ d.evalW B₂ := by
  have heq : B₁ \ B₂ = B₁ ∩ (tuples V X n \ B₂) := by
    ext y; simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
    exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, borel_sub d.X_mem d.n_mem_V h₁ h1, h2⟩,
      fun ⟨h1, _, h2⟩ ↦ ⟨h1, h2⟩⟩
  rw [heq, d.evalW_inter B₁ h₁ _ (d.compl_borel h₂), d.evalW_compl B₂ h₂]

/-- Helper: `evalW` commutes with binary unions inside `borel V X n`. -/
theorem evalW_binUnion {B₁ B₂ : ZFSet.{u}} (h₁ : B₁ ∈ borel V X n) (h₂ : B₂ ∈ borel V X n) :
    x ∈ d.evalW (B₁ ∪ B₂) ↔ x ∈ d.evalW B₁ ∨ x ∈ d.evalW B₂ := by
  have hc₁ := d.compl_borel h₁
  have hc₂ := d.compl_borel h₂
  have heq : B₁ ∪ B₂ = tuples V X n \ ((tuples V X n \ B₁) ∩ (tuples V X n \ B₂)) := by
    ext y; simp only [ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_inter]
    constructor
    · rintro (h | h)
      · exact ⟨borel_sub d.X_mem d.n_mem_V h₁ h, fun ⟨⟨_, hn⟩, _⟩ ↦ hn h⟩
      · exact ⟨borel_sub d.X_mem d.n_mem_V h₂ h, fun ⟨_, ⟨_, hn⟩⟩ ↦ hn h⟩
    · rintro ⟨hyt, hn⟩
      by_cases h1 : y ∈ B₁
      · exact .inl h1
      · right; by_contra h2; exact hn ⟨⟨hyt, h1⟩, ⟨hyt, h2⟩⟩
  rw [heq, d.evalW_compl _ (d.borel_inter hc₁ hc₂),
    d.evalW_inter _ hc₁ _ hc₂, d.evalW_compl B₁ h₁, d.evalW_compl B₂ h₂]
  tauto

/-- Helper: `evalW` is monotone on `borel V X n` (if `B₁ ⊆ B₂` on `V`, then
`x ∈ evalW B₁ → x ∈ evalW B₂`). -/
theorem evalW_mono {B₁ B₂ : ZFSet.{u}} (h₁ : B₁ ∈ borel V X n) (h₂ : B₂ ∈ borel V X n)
    (hsub : ∀ y ∈ tuples V X n, y ∈ B₁ → y ∈ B₂) (hx : x ∈ d.evalW B₁) :
    x ∈ d.evalW B₂ := by
  by_contra hnot
  exact d.evalW_empty (B₁ \ B₂) (d.borel_sdiff h₁ h₂)
    (fun y hy hmem ↦ (ZFSet.mem_sdiff.mp hmem).2 (hsub y hy (ZFSet.mem_sdiff.mp hmem).1))
    ((d.evalW_sdiff h₁ h₂).mpr ⟨hx, hnot⟩)

/-- Helper: well-definedness of `Φ`: any two ground families representing the
same subset of `ω` at `x` agree under `evalW ∘ phi`. -/
theorem phi_congr {R₁ R₂ : ZFSet.{u}}
    (hR₁ : R₁ ∈ funsIn V ZFSet.omega.{u} (borel V X n))
    (hR₂ : R₂ ∈ funsIn V ZFSet.omega.{u} (borel V X n))
    (heq : ∀ k ∈ ZFSet.omega.{u}, x ∈ d.evalW (apply R₁ k) ↔ x ∈ d.evalW (apply R₂ k)) :
    x ∈ d.evalW (d.phi R₁) ↔ x ∈ d.evalW (d.phi R₂) := by
  have hBm := borel_mem _ d.X_mem _ d.n_mem_V
  obtain ⟨hR₁m, hR₁f⟩ := (mem_funsIn omega_mem hBm).mp hR₁
  obtain ⟨hR₂m, hR₂f⟩ := (mem_funsIn omega_mem hBm).mp hR₂
  have htop := d.top_mem
  have hd : Definable2 V fun k C ↦
      C = (apply R₁ k ∩ apply R₂ k) ∪
        ((tuples V X n \ apply R₁ k) ∩ (tuples V X n \ apply R₂ k)) := by
    have h : Definable2 V fun k C ↦ ∀ y ∈ V, y ∈ C ↔
        (y ∈ apply R₁ k ∧ y ∈ apply R₂ k) ∨
        ((y ∈ tuples V X n ∧ y ∉ apply R₁ k) ∧ (y ∈ tuples V X n ∧ y ∉ apply R₂ k)) := by
      zfdef [def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun y ↦ ?_, fun he y _ ↦ ?_⟩
    · by_cases hy : y ∈ V
      · refine (hall y hy).trans ?_
        simp only [ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_sdiff]
      · refine ⟨fun h' ↦ (hy (trans (hρ 1) h')).elim, fun h' ↦ ?_⟩
        simp only [ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_sdiff] at h'
        rcases h' with ⟨h1, _⟩ | ⟨⟨ht, _⟩, _⟩
        · exact (hy (trans (apply_mem hR₁m (hρ 0)) h1)).elim
        · exact (hy (trans htop ht)).elim
    · rw [show ρ 1 = (apply R₁ (ρ 0) ∩ apply R₂ (ρ 0)) ∪
        ((tuples V X n \ apply R₁ (ρ 0)) ∩ (tuples V X n \ apply R₂ (ρ 0))) from he]
      simp only [ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_sdiff]
  have hcomb_mem : ∀ k ∈ ZFSet.omega.{u},
      (apply R₁ k ∩ apply R₂ k) ∪ ((tuples V X n \ apply R₁ k) ∩ (tuples V X n \ apply R₂ k)) ∈
        borel V X n := fun k hk ↦ by
    have h1 := apply_mem_codomain hR₁f hk
    have h2 := apply_mem_codomain hR₂f hk
    exact d.borel_binUnion (d.borel_inter h1 h2)
      (d.borel_inter (d.compl_borel h1) (d.compl_borel h2))
  obtain ⟨Req, hReqm, hReqf, hReq⟩ := exists_selector_of_definable omega_mem hBm hd
    fun k hk ↦ ⟨_, hcomb_mem k hk, rfl⟩
  have hReq' : Req ∈ funsIn V ZFSet.omega.{u} (borel V X n) :=
    (mem_funsIn omega_mem hBm).mpr ⟨hReqm, hReqf⟩
  let S := ZFSet.sep (fun y ↦ ∀ k ∈ ZFSet.omega.{u}, y ∈ apply Req k) (tuples V X n)
  have hSm : S ∈ borel V X n := d.borel_iInter hReq'
  have hxS : x ∈ d.evalW S := (d.evalW_iInter hReq').mpr fun k hk ↦ by
    have h1 := apply_mem_codomain hR₁f hk
    have h2 := apply_mem_codomain hR₂f hk
    rw [hReq k hk,
      d.evalW_binUnion (d.borel_inter h1 h2)
        (d.borel_inter (d.compl_borel h1) (d.compl_borel h2)),
      d.evalW_inter _ h1 _ h2,
      d.evalW_inter _ (d.compl_borel h1) _ (d.compl_borel h2),
      d.evalW_compl _ h1, d.evalW_compl _ h2]
    have hiff := heq k hk
    tauto
  have hS_eq : ∀ y ∈ tuples V X n, y ∈ S →
      ZFSet.sep (fun k ↦ y ∈ apply R₁ k) ZFSet.omega.{u} =
      ZFSet.sep (fun k ↦ y ∈ apply R₂ k) ZFSet.omega.{u} := by
    intro y hy hys
    ext k
    simp only [ZFSet.mem_sep]
    refine and_congr_right fun hk ↦ ?_
    have hk_mem := (ZFSet.mem_sep.mp hys).2 k hk
    rw [hReq k hk] at hk_mem
    rcases ZFSet.mem_union.mp hk_mem with h | h
    · exact ⟨fun _ ↦ (ZFSet.mem_inter.mp h).2, fun _ ↦ (ZFSet.mem_inter.mp h).1⟩
    · have h1 := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp h).1).2
      have h2 := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp h).2).2
      exact ⟨fun ha ↦ (h1 ha).elim, fun ha ↦ (h2 ha).elim⟩
  have hdir : ∀ {P₁ P₂ : ZFSet.{u}},
      P₁ ∈ funsIn V ZFSet.omega.{u} (borel V X n) →
      P₂ ∈ funsIn V ZFSet.omega.{u} (borel V X n) →
      (∀ y ∈ tuples V X n, y ∈ S →
        ZFSet.sep (fun k ↦ y ∈ apply P₁ k) ZFSet.omega.{u} =
        ZFSet.sep (fun k ↦ y ∈ apply P₂ k) ZFSet.omega.{u}) →
      x ∈ d.evalW (d.phi P₁) → x ∈ d.evalW (d.phi P₂) := by
    intro P₁ P₂ hP₁ hP₂ heqS hx1
    by_contra hx2
    have hbad := d.borel_sdiff (d.borel_inter hSm (d.phi_borel P₁ hP₁)) (d.phi_borel P₂ hP₂)
    refine d.evalW_empty _ hbad (fun y hy hmem ↦ ?_) ?_
    · obtain ⟨h12, hn2⟩ := ZFSet.mem_sdiff.mp hmem
      obtain ⟨hyS, hp1⟩ := ZFSet.mem_inter.mp h12
      have h := (d.phi_spec P₁ hP₁ y hy).mp hp1
      rw [heqS y hy hyS] at h
      exact hn2 ((d.phi_spec P₂ hP₂ y hy).mpr h)
    · exact (d.evalW_sdiff (d.borel_inter hSm (d.phi_borel P₁ hP₁))
        (d.phi_borel P₂ hP₂)).mpr
        ⟨(d.evalW_inter _ hSm _ (d.phi_borel P₁ hP₁)).mpr ⟨hxS, hx1⟩, hx2⟩
  exact ⟨hdir hR₁ hR₂ hS_eq, hdir hR₂ hR₁ fun y hy hys ↦ (hS_eq y hy hys).symm⟩

/-- The lifted ultrafilter on `ω` inside `W`. -/
def liftUltra : ZFSet.{u} :=
  ZFSet.sep (fun A ↦
    ∃ R ∈ funsIn V ZFSet.omega.{u} (borel V X n),
      (∀ k ∈ ZFSet.omega.{u}, k ∈ A ↔ x ∈ d.evalW (apply R k)) ∧
      x ∈ d.evalW (d.phi R))
    (powersetIn W ZFSet.omega.{u})

/-- Membership in `liftUltra`: independent of the chosen representative `R`. -/
theorem mem_liftUltra_iff {A R : ZFSet.{u}}
    (hA : A ∈ powersetIn W ZFSet.omega.{u})
    (hR : R ∈ funsIn V ZFSet.omega.{u} (borel V X n))
    (hrep : ∀ k ∈ ZFSet.omega.{u}, k ∈ A ↔ x ∈ d.evalW (apply R k)) :
    A ∈ d.liftUltra ↔ x ∈ d.evalW (d.phi R) := by
  rw [liftUltra, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, R', hR', hrep', hx'⟩
    exact (d.phi_congr hR' hR fun k hk ↦ (hrep' k hk).symm.trans (hrep k hk)).mp hx'
  · intro hx
    exact ⟨hA, R, hR, hrep, hx⟩

/-- Helper: constant family representing a ground set `A ∈ powersetIn V ω`. -/
theorem constFamily {A : ZFSet.{u}} (hA : A ∈ powersetIn V ZFSet.omega.{u}) :
    ∃ R ∈ funsIn V ZFSet.omega.{u} (borel V X n),
      ∀ k ∈ ZFSet.omega.{u},
        (k ∈ A → apply R k = tuples V X n) ∧ (k ∉ A → apply R k = ∅) := by
  have hBm := borel_mem _ d.X_mem _ d.n_mem_V
  have hAm := ((mem_powersetIn omega_mem).mp hA).1
  have htop := d.top_mem
  have hem : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hd : Definable2 V fun k C ↦
      (k ∈ A ∧ C = tuples V X n) ∨ (k ∉ A ∧ C = ∅) := by zfdef
  obtain ⟨R, hRm, hRf, hReq⟩ := exists_selector_of_definable omega_mem hBm hd
    fun k _ ↦ by
      by_cases hk : k ∈ A
      · exact ⟨tuples V X n, d.top_borel, .inl ⟨hk, rfl⟩⟩
      · exact ⟨∅, d.empty_borel, .inr ⟨hk, rfl⟩⟩
  refine ⟨R, (mem_funsIn omega_mem hBm).mpr ⟨hRm, hRf⟩, fun k hk ↦ ?_⟩
  rcases hReq k hk with ⟨hkA, he⟩ | ⟨hkA, he⟩
  · exact ⟨fun _ ↦ he, fun hn ↦ (hn hkA).elim⟩
  · exact ⟨fun h ↦ (hkA h).elim, fun _ ↦ he⟩

/-- `liftUltra` is a genuine nonprincipal ultrafilter on `ω` in `W`. -/
theorem liftUltra_isUltra : Narrow.IsUltra W d.liftUltra := by
  have hBm := borel_mem _ d.X_mem _ d.n_mem_V
  have htop := d.top_mem
  have hem : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hω_pow : ZFSet.omega.{u} ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩
  have hω_powW : ZFSet.omega.{u} ∈ powersetIn W ZFSet.omega.{u} :=
    (mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- `top`: `ω ∈ liftUltra`
    obtain ⟨R, hR, hReq⟩ := d.constFamily hω_pow
    refine (d.mem_liftUltra_iff hω_powW hR fun k hk ↦ ?_).mpr ?_
    · rw [(hReq k hk).1 hk]
      exact ⟨fun _ ↦ d.evalW_top, fun _ ↦ hk⟩
    · refine d.evalW_mono d.top_borel (d.phi_borel R hR) (fun y hy _ ↦ ?_) d.evalW_top
      refine (d.phi_spec R hR y hy).mpr ?_
      have heq : ZFSet.sep (fun k ↦ y ∈ apply R k) ZFSet.omega.{u} = ZFSet.omega.{u} := by
        ext k; simp only [ZFSet.mem_sep]
        exact ⟨And.left, fun hk ↦ ⟨hk, by rw [(hReq k hk).1 hk]; exact hy⟩⟩
      rw [heq]; exact d.ultra.top
  · -- `sub`: `liftUltra ⊆ powersetIn W ω`
    exact ZFSet.sep_subset
  · -- `unbounded`: every `A ∈ liftUltra` has elements above every `m ∈ ω`
    intro A hA m hm
    obtain ⟨hAp, R, hR, hrep, hxR⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem hBm).mp hR
    have hd : Definable2 V fun k C ↦
        (m ∈ k ∧ C = apply R k) ∨ (m ∉ k ∧ C = ∅) := by
      have hmm : m ∈ V := trans (omega_mem (M := V)) hm
      zfdef [def_app, app_mem]
    obtain ⟨R', hR'm, hR'f, hR'eq⟩ := exists_selector_of_definable omega_mem hBm hd
      fun k hk ↦ by
        by_cases hmk : m ∈ k
        · exact ⟨apply R k, apply_mem_codomain hRf hk, .inl ⟨hmk, rfl⟩⟩
        · exact ⟨∅, d.empty_borel, .inr ⟨hmk, rfl⟩⟩
    have hR' : R' ∈ funsIn V ZFSet.omega.{u} (borel V X n) :=
      (mem_funsIn omega_mem hBm).mpr ⟨hR'm, hR'f⟩
    let U := ZFSet.sep (fun y ↦ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply R' k) (tuples V X n)
    have hU := d.borel_iUnion hR'
    have hxU : x ∈ d.evalW U := by
      refine d.evalW_mono (d.phi_borel R hR) hU (fun y hy hyp ↦ ?_) hxR
      have hset := (d.phi_spec R hR y hy).mp hyp
      obtain ⟨k, hkω, hmk, hkA⟩ := d.ultra.unbounded _ hset m hm
      have hyk := (ZFSet.mem_sep.mp hkA).2
      refine ZFSet.mem_sep.mpr ⟨hy, k, hkω, ?_⟩
      rcases hR'eq k hkω with ⟨_, he⟩ | ⟨hno, _⟩
      · rwa [he]
      · exact (hno hmk).elim
    obtain ⟨k, hkω, hxk⟩ := (d.evalW_iUnion R' hR').mp hxU
    rcases hR'eq k hkω with ⟨hmk, he⟩ | ⟨_, he⟩
    · rw [he] at hxk
      exact ⟨k, hkω, hmk, (hrep k hkω).mpr hxk⟩
    · rw [he] at hxk
      exact (d.evalW_empty ∅ d.empty_borel
        (fun _ _ h ↦ ZFSet.notMem_empty _ h) hxk).elim
  · -- `inter`: closed under binary intersection
    intro A hA B hB
    obtain ⟨hAp, R₁, hR₁, hrep₁, hx₁⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨hBp, R₂, hR₂, hrep₂, hx₂⟩ := ZFSet.mem_sep.mp hB
    obtain ⟨hR₁m, hR₁f⟩ := (mem_funsIn omega_mem hBm).mp hR₁
    obtain ⟨hR₂m, hR₂f⟩ := (mem_funsIn omega_mem hBm).mp hR₂
    have hABp : A ∩ B ∈ powersetIn W ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr
        ⟨inter_mem ((mem_powersetIn omega_mem).mp hAp).1 ((mem_powersetIn omega_mem).mp hBp).1,
         fun _ h ↦ ((mem_powersetIn omega_mem).mp hAp).2 (ZFSet.mem_inter.mp h).1⟩
    have hd : Definable2 V fun k C ↦ C = apply R₁ k ∩ apply R₂ k := by
      have h : Definable2 V fun k C ↦ ∀ y ∈ V, y ∈ C ↔ y ∈ apply R₁ k ∧ y ∈ apply R₂ k := by
        zfdef [def_app, app_mem]
      refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun y ↦ ?_, fun he y _ ↦ ?_⟩
      · by_cases hy : y ∈ V
        · exact (hall y hy).trans ZFSet.mem_inter.symm
        · exact ⟨fun h' ↦ (hy (trans (hρ 1) h')).elim,
            fun h' ↦ (hy (trans (apply_mem hR₁m (hρ 0)) (ZFSet.mem_inter.mp h').1)).elim⟩
      · rw [show ρ 1 = apply R₁ (ρ 0) ∩ apply R₂ (ρ 0) from he, ZFSet.mem_inter]
    obtain ⟨R', hR'm, hR'f, hR'eq⟩ := exists_selector_of_definable omega_mem hBm hd
      fun k hk ↦ ⟨apply R₁ k ∩ apply R₂ k,
        d.borel_inter (apply_mem_codomain hR₁f hk) (apply_mem_codomain hR₂f hk), rfl⟩
    have hR' : R' ∈ funsIn V ZFSet.omega.{u} (borel V X n) :=
      (mem_funsIn omega_mem hBm).mpr ⟨hR'm, hR'f⟩
    refine (d.mem_liftUltra_iff hABp hR' fun k hk ↦ ?_).mpr ?_
    · rw [hR'eq k hk, d.evalW_inter _ (apply_mem_codomain hR₁f hk) _ (apply_mem_codomain hR₂f hk),
        ZFSet.mem_inter, hrep₁ k hk, hrep₂ k hk]
    · refine d.evalW_mono (d.borel_inter (d.phi_borel R₁ hR₁) (d.phi_borel R₂ hR₂))
        (d.phi_borel R' hR') (fun y hy hyp ↦ ?_)
        ((d.evalW_inter _ (d.phi_borel R₁ hR₁) _ (d.phi_borel R₂ hR₂)).mpr ⟨hx₁, hx₂⟩)
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hyp
      refine (d.phi_spec R' hR' y hy).mpr ?_
      have heq : ZFSet.sep (fun k ↦ y ∈ apply R' k) ZFSet.omega.{u} =
          ZFSet.sep (fun k ↦ y ∈ apply R₁ k) ZFSet.omega.{u} ∩
          ZFSet.sep (fun k ↦ y ∈ apply R₂ k) ZFSet.omega.{u} := by
        ext k; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
        refine ⟨fun ⟨hk, hm⟩ ↦ by
            rw [hR'eq k hk] at hm
            exact ⟨⟨hk, (ZFSet.mem_inter.mp hm).1⟩, ⟨hk, (ZFSet.mem_inter.mp hm).2⟩⟩,
          fun ⟨⟨hk, h1'⟩, ⟨_, h2'⟩⟩ ↦
            ⟨hk, by rw [hR'eq k hk]; exact ZFSet.mem_inter.mpr ⟨h1', h2'⟩⟩⟩
      rw [heq]
      exact d.ultra.inter _ ((d.phi_spec R₁ hR₁ y hy).mp h1) _ ((d.phi_spec R₂ hR₂ y hy).mp h2)
  · -- `ultra`: `A ∈ liftUltra ∨ ω \ A ∈ liftUltra`
    intro A hAp
    obtain ⟨R, hR, hrep⟩ := d.cover A hAp
    obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem hBm).mp hR
    have hCp : ZFSet.omega.{u} \ A ∈ powersetIn W ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr
        ⟨sdiff_mem omega_mem ((mem_powersetIn omega_mem).mp hAp).1,
         fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
    have hd : Definable2 V fun k C ↦ C = tuples V X n \ apply R k := by
      have h : Definable2 V fun k C ↦ ∀ y ∈ V, y ∈ C ↔ y ∈ tuples V X n ∧ y ∉ apply R k := by
        zfdef [def_app, app_mem]
      refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun y ↦ ?_, fun he y _ ↦ ?_⟩
      · by_cases hy : y ∈ V
        · exact (hall y hy).trans ZFSet.mem_sdiff.symm
        · exact ⟨fun h' ↦ (hy (trans (hρ 1) h')).elim,
            fun h' ↦ (hy (trans htop (ZFSet.mem_sdiff.mp h').1)).elim⟩
      · rw [show ρ 1 = tuples V X n \ apply R (ρ 0) from he, ZFSet.mem_sdiff]
    obtain ⟨R', hR'm, hR'f, hR'eq⟩ := exists_selector_of_definable omega_mem hBm hd
      fun k hk ↦ ⟨tuples V X n \ apply R k,
        d.compl_borel (apply_mem_codomain hRf hk), rfl⟩
    have hR' : R' ∈ funsIn V ZFSet.omega.{u} (borel V X n) :=
      (mem_funsIn omega_mem hBm).mpr ⟨hR'm, hR'f⟩
    have hor : x ∈ d.evalW (d.phi R ∪ d.phi R') := by
      refine d.evalW_mono d.top_borel
        (d.borel_binUnion (d.phi_borel R hR) (d.phi_borel R' hR')) (fun y hy _ ↦ ?_) d.evalW_top
      have hsetp : ZFSet.sep (fun k ↦ y ∈ apply R k) ZFSet.omega.{u} ∈
          powersetIn V ZFSet.omega.{u} :=
        (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable
          (by have hym := trans d.top_mem hy; zfdef [def_app, app_mem]) omega_mem,
          ZFSet.sep_subset⟩
      rcases d.ultra.ultra _ hsetp with h1 | h2
      · exact ZFSet.mem_union.mpr (.inl ((d.phi_spec R hR y hy).mpr h1))
      · have heq : ZFSet.omega.{u} \ ZFSet.sep (fun k ↦ y ∈ apply R k) ZFSet.omega.{u} =
            ZFSet.sep (fun k ↦ y ∈ apply R' k) ZFSet.omega.{u} := by
          ext k; simp only [ZFSet.mem_sdiff, ZFSet.mem_sep]
          refine ⟨fun ⟨hk, hn⟩ ↦ ⟨hk, by
              rw [hR'eq k hk]; exact ZFSet.mem_sdiff.mpr ⟨hy, fun h ↦ hn ⟨hk, h⟩⟩⟩,
            fun ⟨hk, hm⟩ ↦ by
              rw [hR'eq k hk] at hm
              exact ⟨hk, fun ⟨_, h⟩ ↦ (ZFSet.mem_sdiff.mp hm).2 h⟩⟩
        rw [heq] at h2
        exact ZFSet.mem_union.mpr (.inr ((d.phi_spec R' hR' y hy).mpr h2))
    rcases (d.evalW_binUnion (d.phi_borel R hR) (d.phi_borel R' hR')).mp hor with h1 | h2
    · exact .inl ((d.mem_liftUltra_iff hAp hR hrep).mpr h1)
    · refine .inr ((d.mem_liftUltra_iff hCp hR' fun k hk ↦ ?_).mpr h2)
      rw [ZFSet.mem_sdiff, hR'eq k hk, d.evalW_compl _ (apply_mem_codomain hRf hk), hrep k hk]
      exact ⟨And.right, fun hn ↦ ⟨hk, hn⟩⟩

/-- `liftUltra` extends `U₀` on every ground subset `A ∈ powersetIn V ω`. -/
theorem liftUltra_extends {A : ZFSet.{u}} (hA : A ∈ powersetIn V ZFSet.omega.{u}) :
    A ∈ d.liftUltra ↔ A ∈ U₀ := by
  obtain ⟨hAm, hAsub⟩ := (mem_powersetIn omega_mem).mp hA
  have hAW : A ∈ powersetIn W ZFSet.omega.{u} :=
    (mem_powersetIn omega_mem).mpr ⟨d.sub hAm, hAsub⟩
  obtain ⟨R, hR, hReq⟩ := d.constFamily hA
  have hrep : ∀ k ∈ ZFSet.omega.{u}, k ∈ A ↔ x ∈ d.evalW (apply R k) := by
    intro k hk
    by_cases hkA : k ∈ A
    · rw [(hReq k hk).1 hkA]; exact ⟨fun _ ↦ d.evalW_top, fun _ ↦ hkA⟩
    · rw [(hReq k hk).2 hkA]
      exact ⟨fun h ↦ (hkA h).elim, fun h ↦
        (d.evalW_empty ∅ d.empty_borel
          (fun _ _ hm ↦ ZFSet.notMem_empty _ hm) h).elim⟩
  rw [d.mem_liftUltra_iff hAW hR hrep]
  have hspec : ∀ y ∈ tuples V X n, y ∈ d.phi R ↔ A ∈ U₀ := by
    intro y hy
    refine (d.phi_spec R hR y hy).trans ?_
    have heq : ZFSet.sep (fun k ↦ y ∈ apply R k) ZFSet.omega.{u} = A := by
      ext k; simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨hk, hyk⟩
        by_contra hkA
        rw [(hReq k hk).2 hkA] at hyk
        exact ZFSet.notMem_empty _ hyk
      · intro hkA
        have hk := hAsub hkA
        exact ⟨hk, by rw [(hReq k hk).1 hkA]; exact hy⟩
    rw [heq]
  constructor
  · intro hx
    by_contra hno
    exact d.evalW_empty (d.phi R) (d.phi_borel R hR)
      (fun y hy hp ↦ hno ((hspec y hy).mp hp)) hx
  · intro hU
    exact d.evalW_mono d.top_borel (d.phi_borel R hR)
      (fun y hy _ ↦ (hspec y hy).mpr hU) d.evalW_top

end UltraLiftData

end TopologyByExample.Forcing.CaptureTheta
