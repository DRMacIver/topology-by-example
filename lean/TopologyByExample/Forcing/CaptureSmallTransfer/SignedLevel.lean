/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.RuleStamp
public import TopologyByExample.Forcing.CaptureSmall.StationTransfer

/-!
# Extracting single-level signed data and ratio-cut properties

We unpack a signed guide certificate into its single-level `Codes`,
`Ranked`, `Standard`, and club-indexed `AtRow` components using
`Rule.stamped_iff`. We also record basic monotonicity, linearity,
bound preservation, and constant-limit properties for `Walsh.ratioLimit`
and `Walsh.project` used when transporting bounded-degree sign
polynomials across cuts.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel PartitionForcing Capture.Trace Filter Topology
open CaptureSmall CaptureSmall.Rule CaptureSmall.Walsh CaptureSmall.Program
open CaptureSmall.Germ CaptureSmall.Levels CaptureSmall.Language

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B Ω π w q J D T R : ZFSet.{u}} {N : Device.{u}}

/-- The unpacked single-level certificate extracted from a signed guide. -/
structure LevelData (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (S B Ω π w q J D : ZFSet.{u}) where
  /-- Rank enumeration of the test family `B`. -/
  r : ZFSet.{u}
  /-- Rank enumeration of the variable index set. -/
  s : ZFSet.{u}
  /-- Pairwise comparison table on variable indices. -/
  E : ZFSet.{u}
  /-- Constant-germ table on variable indices. -/
  Q : ZFSet.{u}
  /-- Standard-representative map on variable indices. -/
  c : ZFSet.{u}
  /-- Club of ordinals where the row requirements hold. -/
  b : ZFSet.{u}
  /-- `r` ranks `B` in `V`. -/
  rankedB : Ranked V B r
  /-- `s` ranks `indices S B Ω` in `V`. -/
  rankedI : Ranked V (indices S B Ω) s
  /-- Comparison and constant tables match the level guide `D`. -/
  codes : Levels.Codes V S B Ω π D E Q
  /-- `c` belongs to `V`. -/
  c_mem : c ∈ V
  /-- `c` maps variable indices into `B`. -/
  c_func : ZFSet.IsFunc (indices S B Ω) B c
  /-- `c` satisfies the standard-representative specification. -/
  standard : Standard S B r (indices S B Ω) E c
  /-- `b` belongs to `V`. -/
  b_mem : b ∈ V
  /-- `b` is a club in `aleph1In V`. -/
  club : IsClubIn V b
  /-- Every ordinal in `b` satisfies the row requirements. -/
  atRow : ∀ δ ∈ b, AtRow N S B (indices S B Ω) r s w q J D E Q c δ

/-- Extract single-level data from a stamped guide certificate via `Rule.stamped_iff`. -/
theorem extract_level (ht : T ∈ V) (hB : B ∈ V) (hn : N.Correct q)
    (hs : Stamped N S B (aleph1In V) Ω π w q J D T) :
    Nonempty (LevelData V N S B Ω π w q J D) := by
  obtain ⟨r, s, E, Q, c, b, -, hr, hsi, hc, hcm, hcf, hst, hbm, hcl, hrow⟩ :=
    (stamped_iff ht hB hn).mp hs
  exact ⟨⟨r, s, E, Q, c, b, hr, hsi, hc, hcm, hcf, hst, hbm, hcl, hrow⟩⟩

/-- Extract single-level data directly from a raw signed guide record. -/
theorem extract_signed (hR : R ∈ V) (hB : B ∈ V) (hn : N.Correct q)
    (hs : Signed N S B (aleph1In V) Ω π w q J R) :
    Nonempty (LevelData V N S B Ω π w q J (restrict R Ω)) :=
  extract_level (apply_mem hR aleph1In_mem) hB hn hs.2

section RatioCut

variable {α : Type*} {F : Filter α} {f g : α → ℝ} {C L : ℝ}

/-- An eventual upper bound passes to `ratioLimit`. -/
theorem ratioLimit_le [F.NeBot] (hb : ∀ᶠ x in F, |f x| ≤ C)
    (hd : ∀ r, (∀ᶠ x in F, fraction r < f x) ∨ ∀ᶠ x in F, ¬fraction r < f x)
    (hu : ∀ᶠ x in F, f x ≤ L) : ratioLimit F f ≤ L :=
  le_of_tendsto (ratioLimit_spec hb hd) hu

/-- An eventual lower bound passes to `ratioLimit`. -/
theorem le_ratioLimit [F.NeBot] (hb : ∀ᶠ x in F, |f x| ≤ C)
    (hd : ∀ r, (∀ᶠ x in F, fraction r < f x) ∨ ∀ᶠ x in F, ¬fraction r < f x)
    (hl : ∀ᶠ x in F, L ≤ f x) : L ≤ ratioLimit F f :=
  ge_of_tendsto (ratioLimit_spec hb hd) hl

/-- Eventual equality of bounded real fields gives equal ratio limits. -/
theorem ratioLimit_congr [F.NeBot] (hb : ∀ᶠ x in F, |f x| ≤ C)
    (hd : ∀ r, (∀ᶠ x in F, fraction r < f x) ∨ ∀ᶠ x in F, ¬fraction r < f x)
    (he : ∀ᶠ x in F, f x = g x) : ratioLimit F f = ratioLimit F g := by
  have h1 := ratioLimit_spec hb hd
  have h2 := ratioLimit_spec (hb.mp (he.mono fun _ h hx ↦ h ▸ hx))
    (fun r ↦ (hd r).imp (fun h ↦ h.mp (he.mono fun _ h' hx ↦ h' ▸ hx))
      (fun h ↦ h.mp (he.mono fun _ h' hx ↦ h' ▸ hx)))
  exact tendsto_nhds_unique (h1.congr' he) h2

/-- A constant real field has itself as ratio limit. -/
theorem ratioLimit_const [F.NeBot] (c : ℝ) : ratioLimit F (fun _ ↦ c) = c := by
  have hb : ∀ᶠ _ in F, |c| ≤ |c| := .of_forall fun _ ↦ le_rfl
  have hd : ∀ r, (∀ᶠ _ in F, fraction r < c) ∨ ∀ᶠ _ in F, ¬fraction r < c :=
    fun r ↦ by
      by_cases h : fraction r < c
      · exact .inl (.of_forall fun _ ↦ h)
      · exact .inr (.of_forall fun _ ↦ h)
  exact tendsto_nhds_unique (ratioLimit_spec hb hd) tendsto_const_nhds

/-- `ratioLimit` is linear on bounded decided fields. -/
theorem ratioLimit_add [F.NeBot] {C₁ C₂ : ℝ}
    (hb₁ : ∀ᶠ x in F, |f x| ≤ C₁) (hb₂ : ∀ᶠ x in F, |g x| ≤ C₂)
    (hd₁ : ∀ r, (∀ᶠ x in F, fraction r < f x) ∨ ∀ᶠ x in F, ¬fraction r < f x)
    (hd₂ : ∀ r, (∀ᶠ x in F, fraction r < g x) ∨ ∀ᶠ x in F, ¬fraction r < g x)
    (hd : ∀ r, (∀ᶠ x in F, fraction r < f x + g x) ∨ ∀ᶠ x in F, ¬fraction r < f x + g x) :
    ratioLimit F (fun x ↦ f x + g x) = ratioLimit F f + ratioLimit F g := by
  have hb : ∀ᶠ x in F, |f x + g x| ≤ C₁ + C₂ :=
    (hb₁.and hb₂).mono fun _ ⟨h1, h2⟩ ↦ (abs_add_le _ _).trans (add_le_add h1 h2)
  exact tendsto_nhds_unique (ratioLimit_spec hb hd)
    ((ratioLimit_spec hb₁ hd₁).add (ratioLimit_spec hb₂ hd₂))

/-- Coefficient bounds pass through `Walsh.project`. -/
theorem project_abs_le [F.NeBot] {G : α → Series ℕ} {σ : α → Finset ℕ → Finset ℕ}
    {d : ℕ} (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s r, (∀ᶠ x in F, fraction r < G x (σ x s)) ∨
      ∀ᶠ x in F, ¬fraction r < G x (σ x s))
    (hB : 0 ≤ L) (hbound : ∀ s, ∀ᶠ x in F, |G x (σ x s)| ≤ L) (s : Finset ℕ) :
    |project F σ G s| ≤ L := by
  have := hB
  exact abs_le.mpr
    ⟨le_ratioLimit (hb.mono fun _ h ↦ h.abs_le _) (hd s)
        ((hbound s).mono fun _ h ↦ (abs_le.mp h).1),
      ratioLimit_le (hb.mono fun _ h ↦ h.abs_le _) (hd s)
        ((hbound s).mono fun _ h ↦ (abs_le.mp h).2)⟩

/-- A zero constant coefficient stays zero under `Walsh.project` when `σ x ∅ = ∅`. -/
theorem project_empty_zero [F.NeBot] {G : α → Series ℕ} {σ : α → Finset ℕ → Finset ℕ}
    (hσ : ∀ᶠ x in F, σ x ∅ = ∅) (hz : ∀ᶠ x in F, G x ∅ = 0) :
    project F σ G ∅ = 0 := by
  have he : ∀ᶠ x in F, G x (σ x ∅) = 0 :=
    (hσ.and hz).mono fun _ ⟨h1, h2⟩ ↦ by rw [h1, h2]
  have hb : ∀ᶠ x in F, |G x (σ x ∅)| ≤ (0 : ℝ) := he.mono fun _ h ↦ by simp [h]
  have hd : ∀ r, (∀ᶠ x in F, fraction r < G x (σ x ∅)) ∨
      ∀ᶠ x in F, ¬fraction r < G x (σ x ∅) := fun r ↦ by
    by_cases h : fraction r < 0
    · exact .inl (he.mono fun _ he' ↦ he' ▸ h)
    · exact .inr (he.mono fun _ he' ↦ he' ▸ h)
  exact (ratioLimit_congr hb hd he).trans (ratioLimit_const 0)

end RatioCut

end TopologyByExample.Forcing.CaptureSmallTransfer
