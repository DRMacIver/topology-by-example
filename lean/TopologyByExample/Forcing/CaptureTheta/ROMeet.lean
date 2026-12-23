/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanQuotient

/-!
# Regular-open meet laws and downward-closed `hquot` for `roFanTower`

We prove the clean Boolean-algebraic lemma turning downward-closed sets
`S A ⊆ Q.P` into the exact `hquot` hypothesis of `FanTower.roFanTower`:

1. `roClose_inter_of_down`: for any two downward-closed subsets
   `S₁, S₂ ⊆ Q.P`, `roClose Q S₁ ∩ roClose Q S₂ = roClose Q (S₁ ∩ S₂)`.
2. `roClose_mem_quotient_iff`: `roClose Q S` belongs to `quotientCarrier
   (roPoset P) (roPoset Q) (roProjGraph i) H` iff `roClose Q S ∈ M.carrier`
   and `roProjFn i (roClose Q S) ∈ H`.
3. `roClose_inter_not_mem_quotient`: if no condition in `S₁ ∩ S₂` has its
   `i`-projection compatible with `H` (i.e., `∀ q ∈ S₁ ∩ S₂, ∃ p ∈ H,
   roProjFn i (roClose Q { q }) ∩ p = ∅`), then
   `roClose Q S₁ ∩ roClose Q S₂ ∉ quotientCarrier`.
4. `ro_hquot_of_down`: packages (1)–(3) into the exact `hquot` conclusion
   of `FanTower.roFanTower` via `FanQuotient.fan_hquot_of_forced_map`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
  {X S S₁ S₂ : ZFSet.{u}} {k : ℕ}

/-- Downward-closed subset predicate on a forcing poset `Q`. -/
def IsDown (Q : ForcingPoset M.carrier) (S : ZFSet.{u}) : Prop :=
  S ⊆ Q.P ∧ ∀ q ∈ Q.P, ∀ p ∈ S, Q.Le q p → q ∈ S

/-- For any two downward-closed subsets `S₁, S₂ ⊆ Q.P`, regular-open closure
commutes strictly with binary intersection:
`roClose Q S₁ ∩ roClose Q S₂ = roClose Q (S₁ ∩ S₂)`. -/
theorem roClose_inter_of_down (h₁ : IsDown Q S₁) (h₂ : IsDown Q S₂) :
    roClose Q S₁ ∩ roClose Q S₂ = roClose Q (S₁ ∩ S₂) := by
  ext q
  simp only [ZFSet.mem_inter, mem_roClose]
  constructor
  · rintro ⟨⟨hq, hd₁⟩, ⟨-, hd₂⟩⟩
    refine ⟨hq, fun q' hq' hq'q ↦ ?_⟩
    obtain ⟨a₁, ha₁, r₁, hr₁, hr₁q', hr₁a₁⟩ := hd₁ q' hq' hq'q
    obtain ⟨a₂, ha₂, r₂, hr₂, hr₂r₁, hr₂a₂⟩ := hd₂ r₁ hr₁ (hr₁q'.trans hq'q)
    have hr₂S : r₂ ∈ S₁ ∧ r₂ ∈ S₂ :=
      ⟨h₁.2 r₂ hr₂ a₁ ha₁ (hr₂r₁.trans hr₁a₁), h₂.2 r₂ hr₂ a₂ ha₂ hr₂a₂⟩
    exact ⟨r₂, hr₂S, r₂, hr₂, hr₂r₁.trans hr₁q', Q.le_refl r₂ hr₂⟩
  · rintro ⟨hq, hd⟩
    refine ⟨⟨hq, fun q' hq' hq'q ↦ ?_⟩, ⟨hq, fun q' hq' hq'q ↦ ?_⟩⟩
    · obtain ⟨a, ha, hc⟩ := hd q' hq' hq'q
      exact ⟨a, ha.1, hc⟩
    · obtain ⟨a, ha, hc⟩ := hd q' hq' hq'q
      exact ⟨a, ha.2, hc⟩

/-- Every element of `S` lies in `roClose Q S`. -/
theorem mem_roClose_of_mem_down (hS : IsDown Q S) {q : ZFSet.{u}} (hq : q ∈ S) :
    q ∈ roClose Q S :=
  mem_roClose_of_mem (hS.1 hq) hq

/-- If `roClose Q S` is downward-closed and `q ∈ roClose Q S`, then `q` has a
strengthening belonging to `S`. -/
theorem exists_le_of_mem_roClose (hS : IsDown Q S) {q : ZFSet.{u}}
    (hq : q ∈ roClose Q S) :
    ∃ r ∈ S, Q.Le r q := by
  obtain ⟨hqQ, hd⟩ := mem_roClose.mp hq
  obtain ⟨a, ha, r, hr, hrq, hra⟩ := hd q hqQ (Q.le_refl q hqQ)
  exact ⟨r, hS.2 r hr a ha hra, hrq⟩

/-- Every condition in `roClose Q S` belongs to `Q.P`. -/
theorem roClose_mem_P {q : ZFSet.{u}} (hq : q ∈ roClose Q S) : q ∈ Q.P :=
  roClose_sub hq

/-- Clean semantic version of `roClose_inter_not_mem_quotient`:
if there exists `p₀ ∈ P.P` whose principal cone `roClose P { p₀ }` belongs
to `H` and every condition `r ∈ S₁ ∩ S₂` is incompatible with `apply i.fn p₀`
in `Q`, then `roClose Q S₁ ∩ roClose Q S₂` does NOT belong to `quotientCarrier`. -/
theorem roClose_inter_not_mem_quotient_of_incompat (i : CompleteEmbedding P Q)
    (hH : IsGeneric (roPoset P) H)
    (h₁ : IsDown Q S₁) (h₂ : IsDown Q S₂)
    {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ P.P) (hp₀H : roClose P { p₀ } ∈ H)
    (hinc : ∀ r ∈ S₁ ∩ S₂, Q.Incompat r (apply i.fn p₀)) :
    roClose Q S₁ ∩ roClose Q S₂ ∉
      quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H := by
  intro hmem
  let hπ := hasProjection_roProj i
  obtain ⟨hro, hprojH⟩ := (mem_quotientCarrier (hπ := hπ) hH).mp hmem
  have happ : apply (roProjGraph i) (roClose Q S₁ ∩ roClose Q S₂) =
      roProjFn i (roClose Q S₁ ∩ roClose Q S₂) :=
    apply_eq_of_mem (isFunction_of_isFunc hπ.func)
      (Filling.pair_mem_pairSep.mpr ⟨hro, roProjFn_mem_ro i hro, rfl⟩)
  rw [happ] at hprojH
  obtain ⟨C, hCH, hC₁, hC₂⟩ := hH.directed hprojH hp₀H
  have hCro : C ∈ roCarrier P := hH.subset hCH
  have hCsub₁ := (roPoset_le.mp hC₁).2.2
  have hCsub₂ := (roPoset_le.mp hC₂).2.2
  have hCne : ∃ a, a ∈ C := by
    by_contra hno
    push Not at hno
    exact (mem_roCarrier.mp hCro).2.2.1 (ZFSet.ext fun a ↦
      ⟨fun ha ↦ (hno a ha).elim, fun ha ↦ (ZFSet.notMem_empty a ha).elim⟩)
  obtain ⟨a, haC⟩ := hCne
  have haP : a ∈ P.P := (mem_roCarrier.mp hCro).2.1 haC
  have ha_proj : a ∈ roProjFn i (roClose Q S₁ ∩ roClose Q S₂) := hCsub₁ haC
  have ha_p₀ : a ∈ roClose P { p₀ } := hCsub₂ haC
  obtain ⟨b, hb_mem, r₁, hr₁, hr₁a, hr₁b⟩ := (mem_roClose.mp ha_p₀).2 a haP (P.le_refl a haP)
  rw [ZFSet.mem_singleton] at hb_mem
  subst b
  have hr₁_proj : r₁ ∈ roProjFn i (roClose Q S₁ ∩ roClose Q S₂) := by
    obtain ⟨_, hd⟩ := mem_roProjFn i |>.mp ha_proj
    exact (mem_roProjFn i).mpr ⟨hr₁, fun x hx hxr₁ ↦ hd x hx (hxr₁.trans hr₁a)⟩
  obtain ⟨q, hq, u, hu, hur₁, huq⟩ := (mem_roProjFn i).mp hr₁_proj |>.2 r₁ hr₁ (P.le_refl r₁ hr₁)
  rw [roClose_inter_of_down h₁ h₂] at hq
  obtain ⟨r, hr, hru⟩ := exists_le_of_mem_roClose
    ⟨fun _ hx ↦ h₁.1 (ZFSet.mem_inter.mp hx).1,
     fun x hx y hy hxy ↦ ZFSet.mem_inter.mpr
       ⟨h₁.2 x hx y (ZFSet.mem_inter.mp hy).1 hxy,
        h₂.2 x hx y (ZFSet.mem_inter.mp hy).2 hxy⟩⟩
    (by
      have hq' := mem_roClose.mp hq
      refine mem_roClose.mpr ⟨hu, fun x hx hxu ↦ ?_⟩
      obtain ⟨a₀, ha₀, w, hw, hwx, hwa⟩ := hq'.2 x hx (hxu.trans huq)
      exact ⟨a₀, ha₀, w, hw, hwx, hwa⟩)
  exact hinc r hr ⟨r, h₁.1 (ZFSet.mem_inter.mp hr).1,
    Q.le_refl r (h₁.1 (ZFSet.mem_inter.mp hr).1),
    (hru.trans hur₁).trans (i.mono r₁ hr₁ p₀ hp₀ hr₁b)⟩

/-- Package downward-closed sets `S A ⊆ Q.P` into the exact `hquot`
hypothesis of `FanTower.roFanTower`. -/
theorem ro_hquot_of_down (i : CompleteEmbedding P Q)
    (hH : IsGeneric (roPoset P) H) {k : ℕ}
    (S : ZFSet.{u} → ZFSet.{u})
    (hdown : ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
      IsDown Q (S A))
    (hmem_e : ∃ e ∈ (M.extend (roPoset P) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e ∧
      ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        apply e A = roClose Q (S A))
    (hinc : ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
      ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        ¬ Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B) →
        ∃ p₀ ∈ P.P, roClose P { p₀ } ∈ H ∧
          ∀ r ∈ S A ∩ S B, Q.Incompat r (apply i.fn p₀)) :
    ∃ e ∈ (M.extend (roPoset P) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e ∧
      ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
          (quotientPoset (roPoset P) (roPoset Q) (roProjGraph i)
            (hasProjection_roProj i) hH).Compat (apply e A) (apply e B) →
          Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B) := by
  obtain ⟨e, hem, hef, heq⟩ := hmem_e
  refine fan_hquot_of_forced_map i hH e hem hef fun A hA B hB hnot hmem ↦ ?_
  rw [heq A hA, heq B hB] at hmem
  obtain ⟨p₀, hp₀, hp₀H, hfor⟩ := hinc A hA B hB hnot
  exact roClose_inter_not_mem_quotient_of_incompat i hH (hdown A hA) (hdown B hB)
    hp₀ hp₀H hfor hmem

end TopologyByExample.Forcing.CaptureTheta
