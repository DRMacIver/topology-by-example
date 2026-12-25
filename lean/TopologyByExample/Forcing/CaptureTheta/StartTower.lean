/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerZero
public import TopologyByExample.Forcing.CaptureTheta.ExtraModel
public import TopologyByExample.Forcing.CaptureStart.Borel

/-!
# Unconditional base tower `Θ_{0, n} = J^n` and lifting helpers

We close the definability hypothesis of `ThetaTower.zero` using
`CaptureTraces.def_ensures`, and supply the base-case lifting, cardinality,
and projection-positivity lemmas used at cut `0` of the wide iteration:

1. `ThetaTower.zero'`: unconditional `ThetaTower M c.X` with
   `order n = extraZero c n = c.forest.power n`.
2. `ThetaTower.zero_traceCCC'`: unconditional `TraceCCC M.carrier c.X`.
3. `ThetaTower.lift`: lifting any `ThetaTower M X` across a `ClosedOver M N`
   extension (such as the wide preparation `prep ω₂ true`) preserves `HasCCC`,
   `HasProjection`, and the quotient link (since `ClosedOver` preserves
   countable sets and Borel sets).
4. `extraZero_ext_positive`: base-case extension property for `dropLast n`:
   if `p ∈ J^{n+k}` ensures a Borel set `A ⊆ X^{n+k}`, then every
   strengthening of `dropLast n p` extends to a condition ensuring `A` on
   distinct tuples avoiding any prescribed countable set of vertices.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide

variable {M N : CTM.{u}} {G : Set ZFSet.{u}} {c : Construction M.carrier}
  {X A p q D : ZFSet.{u}}

/-- Unconditional base tower `Θ_{0, n} = J^n` at cut `0`. -/
def ThetaTower.zero' (c : Construction M.carrier) : ThetaTower M c.X :=
  ThetaTower.zero c c.mem_X fun k ↦
    ((def_ensures c (TransitiveModel.trans omega_mem (zfNat_mem_omega k))).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- Unconditional `TraceCCC M.carrier c.X` from `ThetaTower.zero'`. -/
theorem ThetaTower.zero_traceCCC' (c : Construction M.carrier) :
    TraceCCC M.carrier c.X :=
  ThetaTower.zero_traceCCC c c.mem_X fun k ↦
    ((def_ensures c (TransitiveModel.trans omega_mem (zfNat_mem_omega k))).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- `extraZero c n` remains ccc in any `ClosedOver M N` extension. -/
theorem extraZero_closed_ccc (c : Construction M.carrier) (hclosed : ClosedOver M N) (n : ℕ) :
    HasCCC N.carrier ((extraZero c n).lift hclosed.fixed.sub) :=
  hclosed.ccc (extraZero_ccc c n)

/-- Base-case `ExtensionProp` positivity witness: if `p ∈ J^{n+k}` ensures
`A ⊆ X^{n+k}`, then `A` is positive on `X^{n+k}` (so every countable
exclusion set `D ⊆ X` admits a distinct tuple `(x, y)` avoiding `D` in `A`). -/
theorem extraZero_ensures_positive (c : Construction M.carrier) {n k : ℕ}
    (hp : p ∈ (extraZero c (n + k)).P) (hA : Ensures c (zfNat (n + k)) p A) :
    Positive M.carrier c.X (zfNat (n + k)) A :=
  hA.positive (zfNat_mem_omega (n + k)) (c.forest.mem_power.mp hp)

/-- For any `p ∈ J^{n+k}` ensuring `A` and any countable `D ⊆ X`, there is a
distinct tuple `t ∈ A` avoiding `D` whose `dropLast n` projection lies on
`dropLast n p` (giving fresh `y ∈ X^k` extending `x` in `A`). -/
theorem extraZero_fresh_extension (c : Construction M.carrier) {n k : ℕ}
    (hp : p ∈ (extraZero c (n + k)).P) (hA : Ensures c (zfNat (n + k)) p A)
    (hD : D ∈ M.carrier) (hDX : D ⊆ c.X) (hDc : IsCountableIn M.carrier D) :
    ∃ t ∈ tuples M.carrier c.X (zfNat (n + k)),
      Distinct (zfNat (n + k)) t ∧ CaptureVertices.Avoids (zfNat (n + k)) t D ∧
      On (zfNat n) t (dropLast n p) ∧ t ∈ A := by
  have hpf := c.forest.mem_power.mp hp
  obtain ⟨α, hα, hins⟩ := hA
  obtain ⟨β, hβ, he⟩ := c.bound hD hDc hDX
  obtain ⟨δ, hδ, h₁, h₂⟩ := higher hα hβ
  obtain ⟨t, hlate, hon⟩ := late_rectangle c (zfNat_mem_omega (n + k)) hpf hδ
  have hsub : zfNat.{u} n ⊆ zfNat (n + k) := by
    intro i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    exact index_mem (Fin.castAdd k j)
  have hon_drop : On (zfNat n) t (dropLast n p) := fun i hi ↦ by
    rw [apply_dropLast hpf hi]
    exact hon i (hsub hi)
  exact ⟨t, hlate.1, hlate.2.1, (hlate.earlier (sub_stage hδ h₂)).2.2.mono he,
    hon_drop, hins t (hlate.earlier (sub_stage hδ h₁)) hon⟩

/-- Lifting `extraZero_ccc` and `hasProjection_extraZero` across a
`ClosedOver M N` extension yields the `HasCCC` + `HasProjection` skeleton at
cut `0` in the prepared model `N`. -/
theorem extraZero_lift_proj (c : Construction M.carrier) (hclosed : ClosedOver M N) (n k : ℕ) :
    HasCCC N.carrier ((extraZero c n).lift hclosed.fixed.sub) ∧
    HasProjection ((extraZero c n).lift hclosed.fixed.sub)
      ((extraZero c (n + k)).lift hclosed.fixed.sub) (forgetZero c n k) :=
  ⟨extraZero_closed_ccc c hclosed n,
   (hasProjection_extraZero c n k).lift_model hclosed.fixed.sub⟩

/-- A `ClosedOver` extension preserves `CaptureTraces.Sections` directly. -/
theorem closed_sections (hclosed : ClosedOver M N) (hX : X ∈ M.carrier)
    (hs : CaptureTraces.Sections M.carrier X) :
    CaptureTraces.Sections N.carrier X :=
  hclosed.fixed.sections hX hs

/-- A `ClosedOver` extension preserves `TraceCCC` directly. -/
theorem closed_traceCCC (hclosed : ClosedOver M N) (hX : X ∈ M.carrier)
    (ht : TraceCCC M.carrier X) :
    TraceCCC N.carrier X :=
  hclosed.fixed.traceCCC hX ht fun P hP ↦ by
    have hccc := hclosed.ccc hP
    exact fun A hA hs ha ↦ hccc A hA ⟨hs, ha⟩

/-- The zero-vertex order `(extraZero c 0).lift h` leaves any `N ⊇ M` unchanged. -/
theorem extraZero_zero_lift_ext (c : Construction M.carrier) (hsub : M.carrier ⊆ N.carrier)
    (hG : IsGeneric ((extraZero c 0).lift hsub) G) :
    (N.extend _ hG).carrier = N.carrier := by
  have h1 : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hGeq : G = {∅} := by
    ext r
    rw [Set.mem_singleton_iff]
    constructor
    · intro hr
      have : r ∈ (extraZero c 0).P := hG.subset hr
      exact ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ this)
    · rintro rfl
      have h0 : (extraZero c 0).one = ∅ :=
        ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ (extraZero c 0).one_mem_P)
      exact h0 ▸ hG.one_mem
  refine Set.Subset.antisymm ?_ h1
  refine genericExtension_subset_of_mem _ hG.subset (fun _ h ↦ h) ?_
  have hge : genericSet ((extraZero c 0).lift hsub) G = {∅} := by
    ext r
    rw [mem_genericSet hG.subset, hGeq, Set.mem_singleton_iff, ZFSet.mem_singleton]
  rw [hge]
  exact singleton_mem (empty_mem N.carrier)

/-- Every `ThetaTower` with `order n = (extraZero c n).lift hclosed.fixed.sub`
gives `extraZero_quotient_link` in any `ClosedOver M N` extension (since
`ClosedOver` preserves countable sets and Borel sets). -/
@[nolint defsWithUnderscore]
def ThetaTower.zero_lift (c : Construction M.carrier) (hclosed : ClosedOver M N) :
    ThetaTower N c.X where
  order n := (extraZero c n).lift hclosed.fixed.sub
  forget := forgetZero c
  ccc n := extraZero_closed_ccc c hclosed n
  proj n k := (hasProjection_extraZero c n k).lift_model hclosed.fixed.sub
  quotient G hG k := by
    have hext := extraZero_zero_lift_ext c hclosed.fixed.sub hG
    have hVsub : N.carrier ⊆ (N.extend _ hG).carrier := hext.symm.subset
    have hMsub : M.carrier ⊆ N.carrier := hclosed.fixed.sub
    have hX := c.mem_X
    have hk := zfNat_mem_omega.{u} k
    have hqeq : quotientCarrier ((extraZero c 0).lift hMsub)
        ((extraZero c (0 + k)).lift hMsub) (forgetZero c 0 k) G = (extraZero c (0 + k)).P := by
      ext r
      rw [mem_quotientCarrier hG (hπ := (hasProjection_extraZero c 0 k).lift_model hMsub)]
      refine ⟨And.left, fun hr ↦ ⟨hr, ?_⟩⟩
      have hm := apply_mem_codomain (hasProjection_extraZero c 0 k).func hr
      have h1 := ZFSet.mem_singleton.mp (extraZero_zero_eq_singleton c ▸ hm)
      have h2 := ZFSet.mem_singleton.mp
        (extraZero_zero_eq_singleton c ▸ (extraZero c 0).one_mem_P)
      exact (h1.trans h2.symm) ▸ hG.one_mem
    have hpos_M : positives N.carrier c.X (zfNat k) = positives M.carrier c.X (zfNat k) := by
      ext A
      rw [mem_positives, mem_positives, hclosed.fixed.borel_eq hX hk,
        hclosed.fixed.positive_iff hX hk]
    have hpos_mem : positives M.carrier c.X (zfNat k) ∈ M.carrier :=
      positives_mem hX (TransitiveModel.trans omega_mem hk)
    have hdef_swap : Definable2 M.carrier fun A p ↦ Ensures c (zfNat k) p A :=
      ((def_ensures c (TransitiveModel.trans omega_mem hk)).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨e, hem, hef, heval⟩ := exists_selector_of_definable hpos_mem (extraZero c k).P_mem
      hdef_swap fun A hA ↦ extraZero_quotient_link c k hA
    have hposeq : positives (N.extend _ hG).carrier c.X (zfNat k) =
        positives M.carrier c.X (zfNat k) := by
      have : ∀ (W : CTM.{u}), W.carrier = N.carrier →
          positives W.carrier c.X (zfNat k) = positives N.carrier c.X (zfNat k) := by
        intro W hW
        have hEq : W = N := model_eq hW
        subst hEq; rfl
      exact (this _ hext).trans hpos_M
    have heqP : (extraZero c (0 + k)).P = (extraZero c k).P := by rw [Nat.zero_add]
    refine ⟨e, hVsub (hMsub hem), ?_, ?_⟩
    · rw [hposeq, hqeq, heqP]; exact hef
    · intro A hA B hB hcompat
      have hAm : A ∈ positives M.carrier c.X (zfNat k) := by rwa [← hposeq]
      have hBm : B ∈ positives M.carrier c.X (zfNat k) := by rwa [← hposeq]
      have hpA : apply e A ∈ (extraZero c k).P := apply_mem_codomain hef hAm
      have hpB : apply e B ∈ (extraZero c k).P := apply_mem_codomain hef hBm
      have hcomp_base : (extraZero c k).Compat (apply e A) (apply e B) := by
        obtain ⟨r, hr, hrA, hrB⟩ := hcompat
        have hrq : r ∈ (extraZero c (0 + k)).P := by rwa [← hqeq]
        have hle1 := ((quotientPoset_le
          (hπ := (hasProjection_extraZero c 0 k).lift_model hMsub) hG).mp hrA).1
        have hle2 := ((quotientPoset_le
          (hπ := (hasProjection_extraZero c 0 k).lift_model hMsub) hG).mp hrB).1
        have hcomp0 : (extraZero c (0 + k)).Compat (apply e A) (apply e B) :=
          ⟨r, hrq, hle1, hle2⟩
        have hcast : ∀ a b : ℕ, a = b →
            (extraZero c a).Compat (apply e A) (apply e B) →
            (extraZero c b).Compat (apply e A) (apply e B) := by
          intro a b he hc; subst he; exact hc
        exact hcast (0 + k) k (Nat.zero_add k) hcomp0
      have hpos := extraZero_compat_positive c k hpA hpB
        (heval A hAm) (heval B hBm) hcomp_base
      have hposN := (hclosed.fixed.positive_iff hX hk).mpr hpos
      have hfix : FixedCounts N.carrier (N.extend _ hG).carrier :=
        ⟨hVsub, fun _ _ _ hY _ _ ↦ hext ▸ hY⟩
      exact (hfix.positive_iff (hMsub hX) hk).mpr hposN

end TopologyByExample.Forcing.CaptureTheta
