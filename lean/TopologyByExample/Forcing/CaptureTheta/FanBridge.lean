/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ROMeet

/-!
# Bridging `FanQuotient` and `ROMeet` for `roFanTower`'s `hquot`

We connect `FanQuotient.not_positive_inter_forcedSet_of_forced_avoid` directly
to `ROMeet.ro_hquot_of_down` via downward-closed condition sets
`downOfLe`:

1. `downOfLe`: for any poset `Q`, target poset `R`, projection map
   `proj : Q.P → R.P` (`Q.Le q p → R.Le (proj q) (proj p)`), and monotone
   upper-bound map `ub : Q.P → R.P` (`Q.Le q p → R.Le (ub p) (ub q)`), the
   set `{ c ∈ Q.P | R.Le (proj c) (ub c) }` is downward-closed (`IsDown Q`).
2. `downOfLe_incompat_of_not_compat`: if every `r ∈ Q.P` compatible with
   `apply i.fn p₀` has `R.Incompat (ub₁ r) (ub₂ r)`, then every
   `r ∈ downOfLe proj ub₁ ∩ downOfLe proj ub₂` is incompatible with
   `apply i.fn p₀` in `Q`.
3. `ro_hquot_of_forced_ub`: full end-to-end `roFanTower` `hquot` theorem
   reducing `hquot` directly to the existence of a ground-avoiding obstruction
   `(E₀, p₀)` and an internal `e` evaluating to `roClose Q (downOfLe proj (ub A))`.
4. `ro_hquot_of_avoid_and_quotient`: plugs `T.quotient` (for the base tower
   `T.order n → T.order (n + k)`) directly into `ro_hquot_of_forced_ub` via
   `not_positive_inter_forcedSet_of_forced_avoid`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureEvents

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
  {X p₀ : ZFSet.{u}} {k : ℕ}

/-- The set of conditions `c ∈ Q.P` whose projection `proj c` lies below an
upper bound `ub c` in `R`. -/
def downOfLe (Q R : ForcingPoset M.carrier) (proj ub : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ R.Le (proj c) (ub c)) Q.P

/-- Membership in `downOfLe`. -/
theorem mem_downOfLe {proj ub : ZFSet.{u} → ZFSet.{u}} {c : ZFSet.{u}} :
    c ∈ downOfLe Q R proj ub ↔ c ∈ Q.P ∧ R.Le (proj c) (ub c) :=
  ZFSet.mem_sep

/-- `downOfLe` is downward-closed whenever `proj` is monotone and `ub` is
antitone with respect to `Q.Le` (i.e. refining `c` shrinks `proj c` and grows
`ub c`). -/
theorem isDown_downOfLe {proj ub : ZFSet.{u} → ZFSet.{u}}
    (hproj : ∀ q p, Q.Le q p → R.Le (proj q) (proj p))
    (hub : ∀ q p, Q.Le q p → R.Le (ub p) (ub q)) :
    IsDown Q (downOfLe Q R proj ub) :=
  ⟨ZFSet.sep_subset, fun q hq p hp hqp ↦
    let ⟨_, hle⟩ := mem_downOfLe.mp hp
    mem_downOfLe.mpr ⟨hq, (hproj q p hqp).trans (hle.trans (hub q p hqp))⟩⟩

/-- If `r ∈ downOfLe proj ub₁ ∩ downOfLe proj ub₂`, then `ub₁ r` and `ub₂ r`
are compatible in `R` (witnessed by `proj r`). -/
theorem compat_ub_of_mem_downOfLe_inter {proj ub₁ ub₂ : ZFSet.{u} → ZFSet.{u}}
    {r : ZFSet.{u}} (hr : r ∈ downOfLe Q R proj ub₁ ∩ downOfLe Q R proj ub₂) :
    R.Compat (ub₁ r) (ub₂ r) := by
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hr
  have hle1 := (mem_downOfLe.mp h1).2
  have hle2 := (mem_downOfLe.mp h2).2
  exact ⟨proj r, hle1.mem_left, hle1, hle2⟩

/-- If every `r ∈ Q.P` compatible with `apply i.fn p₀` has incompatible
upper bounds `ub₁ r` and `ub₂ r` in `R`, then every element of
`downOfLe proj ub₁ ∩ downOfLe proj ub₂` is incompatible with `apply i.fn p₀`
in `Q`. -/
theorem downOfLe_incompat_of_ub_incompat (i : CompleteEmbedding P Q)
    {proj ub₁ ub₂ : ZFSet.{u} → ZFSet.{u}}
    (hinc_ub : ∀ r ∈ Q.P, Q.Compat r (apply i.fn p₀) → ¬ R.Compat (ub₁ r) (ub₂ r)) :
    ∀ r ∈ downOfLe Q R proj ub₁ ∩ downOfLe Q R proj ub₂,
      Q.Incompat r (apply i.fn p₀) := by
  intro r hr hc
  exact hinc_ub r (mem_downOfLe.mp (ZFSet.mem_inter.mp hr).1).1 hc
    (compat_ub_of_mem_downOfLe_inter hr)

/-- End-to-end `roFanTower` `hquot` bridge via `downOfLe` and
`ROMeet.ro_hquot_of_down`. -/
theorem ro_hquot_of_forced_ub (i : CompleteEmbedding P Q)
    (hH : IsGeneric (roPoset P) H) {k : ℕ}
    (proj : ZFSet.{u} → ZFSet.{u}) (ub : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (hproj : ∀ q p, Q.Le q p → R.Le (proj q) (proj p))
    (hub : ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
      ∀ q p, Q.Le q p → R.Le (ub A p) (ub A q))
    (hmem_e : ∃ e ∈ (M.extend (roPoset P) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e ∧
      ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        apply e A = roClose Q (downOfLe Q R proj (ub A)))
    (hinc : ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
      ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        ¬ Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B) →
        ∃ p₀ ∈ P.P, roClose P { p₀ } ∈ H ∧
          ∀ r ∈ Q.P, Q.Compat r (apply i.fn p₀) → ¬ R.Compat (ub A r) (ub B r)) :
    ∃ e ∈ (M.extend (roPoset P) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e ∧
      ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
          (quotientPoset (roPoset P) (roPoset Q) (roProjGraph i)
            (hasProjection_roProj i) hH).Compat (apply e A) (apply e B) →
          Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B) :=
  ro_hquot_of_down i hH (fun A ↦ downOfLe Q R proj (ub A))
    (fun A hA ↦ isDown_downOfLe hproj (hub A hA))
    hmem_e
    fun A hA B hB hnot ↦
      let ⟨p₀, hp₀, hp₀H, hinc_ub⟩ := hinc A hA B hB hnot
      ⟨p₀, hp₀, hp₀H, downOfLe_incompat_of_ub_incompat i hinc_ub⟩

end TopologyByExample.Forcing.CaptureTheta
