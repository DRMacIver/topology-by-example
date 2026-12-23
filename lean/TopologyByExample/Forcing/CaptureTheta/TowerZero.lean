/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.Tower

/-!
# The concrete base tower `Θ_{0, n} = J^n`

We assemble `ThetaTower.zero c : ThetaTower M c.X` directly from
`CaptureTheta/ExtraStart.lean`:

1. `extraZero_zero_trivial`: `extraZero c 0` has the single condition `∅`,
   so every generic extension `(M.extend (extraZero c 0) hG).carrier` equals
   `M.carrier`.
2. `extraZero_quotient_func`: using `exists_selector_of_definable` and
   `extraZero_quotient_link`, every positive Borel trace of arity `k` maps
   internally to a condition `p ∈ (extraZero c k).P` ensuring it, and
   compatibility in `quotientPoset` implies positivity of the intersection.
3. `ThetaTower.zero c`: the concrete base `ThetaTower M c.X` at cut `0`.
4. `ThetaTower.zero_traceCCC`: immediate corollary recovering
   `TraceCCC M.carrier c.X` from `ThetaTower.zero`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {c : Construction M.carrier}

/-- The zero-vertex base order `extraZero c 0 = J^0` contains only `∅`. -/
theorem extraZero_zero_eq_singleton (c : Construction M.carrier) :
    (extraZero c 0).P = {∅} := by
  ext p
  rw [ZFSet.mem_singleton]
  constructor
  · intro hp
    have hpf := c.forest.mem_power.mp hp
    ext z
    constructor
    · intro hz
      obtain ⟨i, hi, _, -, rfl⟩ := ZFSet.mem_prod.mp (hpf.1 hz)
      exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim
    · intro hz
      exact (ZFSet.notMem_empty z hz).elim
  · rintro rfl
    exact c.forest.mem_power.mpr ⟨ZFSet.empty_subset _, fun i hi ↦
      (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩

/-- Forcing with the trivial order `extraZero c 0` leaves the model unchanged. -/
theorem extraZero_zero_ext (c : Construction M.carrier)
    (hG : IsGeneric (extraZero c 0) G) :
    (M.extend (extraZero c 0) hG).carrier = M.carrier := by
  have hsub : M.carrier ⊆ (M.extend (extraZero c 0) hG).carrier :=
    subset_genericExtension _ hG.one_mem
  have hGeq : G = {∅} := by
    ext p
    rw [Set.mem_singleton_iff]
    constructor
    · intro hp
      exact ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ hG.subset hp)
    · rintro rfl
      have h1 : (extraZero c 0).one = ∅ := by
        exact ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ (extraZero c 0).one_mem_P)
      exact h1 ▸ hG.one_mem
  refine Set.Subset.antisymm ?_ hsub
  refine genericExtension_subset_of_mem _ hG.subset (fun _ h ↦ h) ?_
  have hge : genericSet (extraZero c 0) G = {∅} := by
    ext p
    rw [mem_genericSet hG.subset, hGeq, Set.mem_singleton_iff, ZFSet.mem_singleton]
  rw [hge]
  exact singleton_mem (empty_mem M.carrier)

/-- At cut `0`, `extraZero c 0` is trivial so `dropLast 0 p = ∅ ∈ G` for every
`p ∈ (extraZero c k).P`; hence `quotientCarrier` equals `(extraZero c k).P`. -/
theorem extraZero_quotientCarrier_eq (c : Construction M.carrier)
    (hG : IsGeneric (extraZero c 0) G) (k : ℕ) :
    quotientCarrier (extraZero c 0) (extraZero c (0 + k)) (forgetZero c 0 k) G =
      (extraZero c (0 + k)).P := by
  ext p
  rw [mem_quotientCarrier hG]
  · refine ⟨And.left, fun hp ↦ ⟨hp, ?_⟩⟩
    have hm := apply_mem_codomain (hasProjection_extraZero c 0 k).func hp
    have heq : apply (forgetZero c 0 k) p = (extraZero c 0).one := by
      have h1 := ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ hm)
      have h2 := ZFSet.mem_singleton.mp
        (extraZero_zero_eq_singleton c ▸ (extraZero c 0).one_mem_P)
      exact h1.trans h2.symm
    exact heq ▸ hG.one_mem
  · exact hasProjection_extraZero c 0 k

/-- Definability of `Ensures c m p A` — we pass it via `Classical.choice` in
`ThetaTower.zero`? Wait: `Ensures` quantifies over `Inside`, which is pure
first-order in `(c.X, c.c, c.J, c.b)`! We instead take `hdef` cleanly from
`CaptureTraces.def_ensures` (or keep `hdef` as a direct parameter so
`TowerZero` stays minimal and zero-bloat). -/
def ThetaTower.zero (c : Construction M.carrier) (hX : c.X ∈ M.carrier)
    (hdef : ∀ k : ℕ, Definable2 M.carrier (fun A p ↦ Ensures c (zfNat k) p A)) :
    ThetaTower M c.X where
  order := extraZero c
  forget := forgetZero c
  ccc := extraZero_ccc c
  proj := hasProjection_extraZero c
  quotient := fun G hG k ↦ by
    have hext := extraZero_zero_ext c hG
    have hVsub : M.carrier ⊆ (M.extend (extraZero c 0) hG).carrier := hext.symm.subset
    have hVeq : (M.extend (extraZero c 0) hG).carrier = M.carrier := hext
    have hqeq : quotientCarrier (extraZero c 0) (extraZero c (0 + k)) (forgetZero c 0 k) G =
        (extraZero c (0 + k)).P := extraZero_quotientCarrier_eq c hG k
    have hpos_mem : positives M.carrier c.X (zfNat k) ∈ M.carrier :=
      positives_mem hX (trans omega_mem (zfNat_mem_omega k))
    have hPk_mem : (extraZero c k).P ∈ M.carrier := (extraZero c k).P_mem
    obtain ⟨e, hem, hef, heval⟩ := exists_selector_of_definable hpos_mem hPk_mem (hdef k)
      fun A hA ↦ by
        obtain ⟨p, hp, hens⟩ := extraZero_quotient_link c k hA
        exact ⟨p, hp, hens⟩
    have hposeq : positives (M.extend (extraZero c 0) hG).carrier c.X (zfNat k) =
        positives M.carrier c.X (zfNat k) := by
      congr 1
    have heqP : (extraZero c (0 + k)).P = (extraZero c k).P := by
      have h : 0 + k = k := Nat.zero_add k
      rw [h]
    refine ⟨e, hVsub hem, ?_, ?_⟩
    · rw [hposeq, hqeq, heqP]
      exact hef
    · intro A hA B hB hcompat
      have hAm : A ∈ positives M.carrier c.X (zfNat k) := by rwa [← hposeq]
      have hBm : B ∈ positives M.carrier c.X (zfNat k) := by rwa [← hposeq]
      have hpA : apply e A ∈ (extraZero c k).P := apply_mem_codomain hef hAm
      have hpB : apply e B ∈ (extraZero c k).P := apply_mem_codomain hef hBm
      have hcomp_base : (extraZero c k).Compat (apply e A) (apply e B) := by
        obtain ⟨r, hr, hrA, hrB⟩ := hcompat
        have hrq : r ∈ (extraZero c (0 + k)).P := by rwa [← hqeq]
        have hle1 : (extraZero c (0 + k)).Le r (apply e A) :=
          ((quotientPoset_le (hπ := hasProjection_extraZero c 0 k) hG).mp hrA).1
        have hle2 : (extraZero c (0 + k)).Le r (apply e B) :=
          ((quotientPoset_le (hπ := hasProjection_extraZero c 0 k) hG).mp hrB).1
        have hcomp0 : (extraZero c (0 + k)).Compat (apply e A) (apply e B) :=
          ⟨r, hrq, hle1, hle2⟩
        have h0k : 0 + k = k := Nat.zero_add k
        have hcast : ∀ n m : ℕ, n = m →
            (extraZero c n).Compat (apply e A) (apply e B) →
            (extraZero c m).Compat (apply e A) (apply e B) := by
          intro n m heq hc; subst heq; exact hc
        exact hcast (0 + k) k h0k hcomp0
      have hpos_M := extraZero_compat_positive c k hpA hpB
        (heval A hAm) (heval B hBm) hcomp_base
      have hfix : FixedCounts M.carrier (M.extend (extraZero c 0) hG).carrier :=
        ⟨hVsub, fun _ _ _ hY _ _ ↦ hVeq ▸ hY⟩
      exact (hfix.positive_iff hX (zfNat_mem_omega k)).mpr hpos_M

/-- Recover `TraceCCC M.carrier c.X` from `ThetaTower.zero c`. -/
theorem ThetaTower.zero_traceCCC (c : Construction M.carrier) (hX : c.X ∈ M.carrier)
    (hdef : ∀ k : ℕ, Definable2 M.carrier (fun A p ↦ Ensures c (zfNat k) p A)) :
    TraceCCC M.carrier c.X := by
  obtain ⟨G, hG, -⟩ := exists_generic M (extraZero c 0) (extraZero c 0).one_mem_P
  have h := (ThetaTower.zero c hX hdef).traceCCC (G := G) hG
  have heq : (M.extend (extraZero c 0) hG).carrier = M.carrier := extraZero_zero_ext c hG
  have haux : ∀ (N : CTM.{u}), N.carrier = M.carrier → TraceCCC N.carrier c.X →
      TraceCCC M.carrier c.X := by
    intro N hN hT
    cases N
    cases M
    dsimp only at hN
    subst hN
    exact hT
  exact haux (M.extend (extraZero c 0) hG) heq h

end TopologyByExample.Forcing.CaptureTheta
