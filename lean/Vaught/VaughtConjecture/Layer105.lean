/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer085
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer099
public import VaughtConjecture.Layer101

/-!
# `VaughtConjecture.Layer105`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedDonorNormalization
section _Consolidated_001

/-! # Canonical normalization of the receiving family on the complete field inventory

The paired point/orbit normalization of the reviewer's `PairedSlotEncoding` /
`PairedSlotIncoming` (ported with attribution) instantiated on the **complete receiving-field
inventory** `Field P C` — every request field, every private field (present or future) and the
gate — at the current cutoff `j`.

* The **inventory** of a state is the set of ordinal values of its single source vector
  (`State.inventory`); the **canonical incoming encoder** is the paired-slot encoder of that
  inventory at grade `j` (`State.encoder`), a bottom-reflecting normalized witness with suppressor
  `gTop j` that leaves literal top literally.  **Normalization** applies it to every field
  (`normalizeState`); on the source vector it is exactly the paired-slot `normalize`
  (`sourceProfile_normalizeState`).
* **Preservation.**  Normalization preserves admissibility (`normalizeState_admissible`) and
  synchronization (`normalizeState_synchronized`) — this is `Admissible.map` at the *current*
  grade `j`, not the private arity: the encoder commutes with replacement through the grades
  present, and through `N` exactly when the cap is present.
* **Coded, short, literal top.**  Every normalized source value other than literal top lies in the
  coded alphabet with block bound `2·|Field P C|` (`normalizeState_coded`, the inventory count of
  the complete field vector, no boundary-cardinality substitute); every normalized source value
  is `j`-short (`normalizeState_short`); literal top and bottom are preserved
  (`normalizeState_top`, `normalizeState_bot_iff`).
* **Relative prefix preservation.**  Two states agreeing on every source field below a
  `j`-visible cut `h` have the same normalized value at every field whose value lies below `h`
  (`normalizeState_prefix`): the codes below the cut are determined by the prefix.
* **Normalized repairs stay in the catalogue.**  Both same-grade fibres on source profiles
  compose with normalization: the lift and its normalization are admissible and synchronized,
  the normalized lift is coded and short, and the cap receipts of the lift are those of the
  source-profile fibres (`exists_private_lift_normalized`, `exists_request_lift_normalized`).

Nothing here extracts a source profile from a physical section; the physical decoder side
(`PairedSlotDecoder`) is not used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

variable {nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

/-- The field inventory as a sum type. -/
def Field.equivSum : Field P C ≃ Cell P.scheme ⊕ Cell C.scheme ⊕ Unit where
  toFun
    | .req d => Sum.inl d
    | .priv d => Sum.inr (Sum.inl d)
    | .gate => Sum.inr (Sum.inr ())
  invFun
    | Sum.inl d => .req d
    | Sum.inr (Sum.inl d) => .priv d
    | Sum.inr (Sum.inr _) => .gate
  left_inv f := by cases f <;> rfl
  right_inv s := by rcases s with d | d | ⟨⟩ <;> rfl

instance : Fintype (Field P C) := Fintype.ofEquiv _ Field.equivSum.symm

namespace Ref

variable {I : Type*} [Fintype I] {N : ℕ} {R : Ref I nP N J P C}

/-! ## The inventory and the canonical incoming encoder -/

/-- The receiving inventory of a state: the ordinal values of its source vector. -/
noncomputable def State.inventory {j : ℕ} (st : R.State j) : Finset Ordinal.{0} :=
  PairedSlotEncoding.values st.sourceProfile

/-- The canonical incoming encoder of a state at its cutoff. -/
noncomputable def State.encoder {j : ℕ} (st : R.State j) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j st.inventory

theorem State.encoder_witness {j : ℕ} (st : R.State j) : Witness (gTop j) st.encoder :=
  PairedSlotIncoming.encoder_witness j st.inventory

theorem State.encoder_reflects_bottom {j : ℕ} (st : R.State j) (x : ExtOrd)
    (h : st.encoder x = ⊥) : x = ⊥ :=
  PairedSlotIncoming.encoder_reflects_bottom j st.inventory x h

/-- The encoder leaves literal top literally. -/
theorem State.encoder_top {j : ℕ} (st : R.State j) : st.encoder ⊤ = ⊤ := by
  unfold State.encoder PairedSlotIncoming.encoder
  rw [ite_eq_left rfl]

/-- **Canonical normalization** of a state: the encoder applied to every field. -/
noncomputable def normalizeState {j : ℕ} (st : R.State j) : R.State j := mapState st.encoder st

/-- On the source vector, normalization is the paired-slot normalization. -/
theorem sourceProfile_normalizeState {j : ℕ} (st : R.State j) (f : Field P C) :
    (normalizeState st).sourceProfile f = PairedSlotEncoding.normalize j st.sourceProfile f := by
  rw [normalizeState, sourceProfile_map]
  exact PairedSlotIncoming.encoder_profile j st.sourceProfile f

/-! ## Preservation -/

/-- Normalization preserves admissibility, at the current grade. -/
theorem normalizeState_admissible {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hst : R.Admissible st) : R.Admissible (normalizeState st) :=
  hst.map st.encoder_witness (min_le_left j J) hj st.encoder_reflects_bottom

/-- Normalization preserves synchronization. -/
theorem normalizeState_synchronized {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hs : Synchronized st) : Synchronized (normalizeState st) :=
  hs.map st.encoder_witness hj

/-! ## Coded, short, literal top -/

/-- Every normalized source value other than literal top lies in the coded alphabet with block
bound twice the size of the complete field inventory. -/
theorem normalizeState_coded {j : ℕ} (st : R.State j) (f : Field P C)
    (hf : st.sourceProfile f ≠ ⊤) :
    (normalizeState st).sourceProfile f ∈
      ExtOrd.codedAlphabet (2 * Fintype.card (Field P C)) j := by
  rw [sourceProfile_normalizeState]
  exact PairedSlotEncoding.normalize_mem j st.sourceProfile f hf

/-- Every normalized source value is `j`-short. -/
theorem normalizeState_short {j : ℕ} (st : R.State j) (f : Field P C) :
    SharpWitnessComposition.Short j ((normalizeState st).sourceProfile f) := by
  rw [sourceProfile_normalizeState]
  rcases ExtOrd.cases (st.sourceProfile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl ((PairedSlotEncoding.normalize_bot_iff j _ f).mpr hb)
  · exact Or.inr (Or.inl (by simp only [PairedSlotEncoding.normalize, ht]))
  · refine Or.inr (Or.inr ⟨_, PairedSlotEncoding.normalize_ofOrd ha, ?_⟩)
    rw [finitePart_mul_add]
    exact PairedSlotEncoding.offset_le j _ a

/-- Literal top is preserved. -/
theorem normalizeState_top {j : ℕ} (st : R.State j) (f : Field P C)
    (hf : st.sourceProfile f = ⊤) : (normalizeState st).sourceProfile f = ⊤ := by
  rw [sourceProfile_normalizeState]
  simp only [PairedSlotEncoding.normalize, hf]

/-- Bottom is preserved and reflected. -/
theorem normalizeState_bot_iff {j : ℕ} (st : R.State j) (f : Field P C) :
    (normalizeState st).sourceProfile f = ⊥ ↔ st.sourceProfile f = ⊥ := by
  rw [sourceProfile_normalizeState]
  exact PairedSlotEncoding.normalize_bot_iff j _ f

/-! ## Relative prefix preservation -/

/-- States agreeing on every source field below a `j`-visible cut have the same normalized value
at every field whose value lies below the cut. -/
theorem normalizeState_prefix {j : ℕ} {st st' : R.State j} {h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (hpq : ∀ f, min (st.sourceProfile f) (ofOrd h) = min (st'.sourceProfile f) (ofOrd h))
    (f : Field P C) (hf : st.sourceProfile f < ofOrd h) :
    (normalizeState st).sourceProfile f = (normalizeState st').sourceProfile f := by
  rw [sourceProfile_normalizeState, sourceProfile_normalizeState]
  exact PairedSlotEncoding.normalize_prefix hh hpq f hf

/-! ## Normalized repairs stay in the catalogue -/

/-- The private fibre on source profiles, followed by normalization: the lift and its
normalization are admissible and synchronized; the normalized lift is coded and short. -/
theorem exists_private_lift_normalized {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hst : R.Admissible st) (hs : Synchronized st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (st.v d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.v = v₁ ∧
      (∀ d, min (st₁.u d) γ = min (st.u d) γ) ∧ R.CapReceipts γ st st₁ ∧
      R.Admissible (normalizeState st₁) ∧ Synchronized (normalizeState st₁) ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeState st₁).sourceProfile f) := by
  obtain ⟨st₁, hst₁, hs₁, hv, hu, hrec⟩ := R.exists_private_lift_sync hst hs hv₁ hγ hagree
  exact ⟨st₁, hst₁, hs₁, hv, hu, hrec, normalizeState_admissible hj hst₁,
    normalizeState_synchronized hj hs₁, normalizeState_short st₁⟩

/-- The request fibre on source profiles, followed by normalization. -/
theorem exists_request_lift_normalized {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hst : R.Admissible st) (hs : Synchronized st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.u = u₁ ∧
      (∀ d, min (st₁.v d) γ = min (st.v d) γ) ∧ R.CapReceipts γ st st₁ ∧
      R.Admissible (normalizeState st₁) ∧ Synchronized (normalizeState st₁) ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeState st₁).sourceProfile f) := by
  obtain ⟨st₁, hst₁, hs₁, hu, hv, hrec⟩ := R.exists_request_lift_sync hst hs hu₁ hγ hagree
  exact ⟨st₁, hst₁, hs₁, hu, hv, hrec, normalizeState_admissible hj hst₁,
    normalizeState_synchronized hj hs₁, normalizeState_short st₁⟩

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthNormalization
section _Consolidated_002

/-! # Current-grade normalization of complete growth fields

This uses the growth request relation, not LOW or its private surgery. Future
fields are normalized together with present fields. Admission goes downward;
there is no assertion that an earlier source survives later activation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor.Ref SharpWitnessComposition
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}

namespace State
def encoder (j : ℕ) (S : State DA DQ) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j (PairedSlotEncoding.values S.profile)

def normalize (j : ℕ) (S : State DA DQ) : State DA DQ := S.map (S.encoder j)

theorem profile_normalize (j : ℕ) (S : State DA DQ) (f : Field DA DQ) :
    (S.normalize j).profile f = PairedSlotEncoding.normalize j S.profile f := by
  rw [normalize, profile_map]
  exact PairedSlotIncoming.encoder_profile j S.profile f
end State

variable (X : RelativeData DA semA DQ semQ)

theorem Admitted.map {j : ℕ} {S : State DA DQ} (hS : Admitted X j S)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ) (hj : 1 ≤ j)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) : Admitted X j (S.map σ) where
  private_lawful := map_respects_of_bottom_reflecting hS.private_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) hbot
  donor_lawful := map_respects_of_bottom_reflecting hS.donor_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) hbot
  visible f := by
    rw [State.profile_map]
    exact selfVis_map hσ hj (hS.visible f)
  shared d := congrArg σ (hS.shared d)
  correct hN hc := by
    have hc' : InClass X.ZA S.privateValues := by
      intro d
      constructor
      · intro hd
        apply (hc d).mp
        change σ (S.privateValues d.1) = ⊥
        rw [hd, hσ.bot]
      · intro hd
        exact hbot _ ((hc d).mpr hd)
    obtain ⟨hz, hf, ht⟩ := hS.correct hN hc'
    refine ⟨?_, ?_, ?_⟩
    · intro z hZ
      change min (σ (S.donorValues z)) (σ (S.privateValues X.req.C)) = ⊥
      rw [← hσ.mono.map_min]
      exact (congrArg σ (hz z hZ)).trans hσ.bot
    · intro f hF
      change min (σ (S.donorValues f)) (σ (S.privateValues X.req.C)) =
        min (extVisibilityReplace (σ (S.privateValues (X.req.ρ f).1)) X.req.N
          (X.req.off f)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ (X.off_lt f hF), ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact congrArg σ (hf f hF)
    · intro y hT
      change min (extVisibilityReplace (σ (S.privateValues X.req.a.1)) X.req.N X.req.R)
        (σ (S.privateValues X.req.C)) ≤
        min (σ (S.donorValues y)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ X.req.R_lt_N.le, ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact hσ.mono (ht y hT)

theorem normalize_admitted {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) : Admitted X j (S.normalize j) :=
  hS.map X (PairedSlotIncoming.encoder_witness j _) hj
    (PairedSlotIncoming.encoder_reflects_bottom j _)

theorem normalize_inventory (j : ℕ) {S : State DA DQ} (hp : ∀ f, S.profile f ≠ ⊤) :
    (S.normalize j).profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j := by
  rw [show (S.normalize j).profile = PairedSlotEncoding.normalize j S.profile from
    funext (State.profile_normalize j S)]
  exact CanonicalPairedProfiles.normalize_mem_inventory _ _ hp

theorem normalize_caps {j B : ℕ} {S T : State DA DQ}
    (hS : S.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j)
    (hcap : S.CapEq (ofOrd (Ordinal.omega0 * B + j)) T) :
    S.CapEq (ofOrd (Ordinal.omega0 * B + j)) (T.normalize j) := by
  intro f
  rw [State.profile_normalize]
  exact CanonicalPairedProfiles.normalize_cap _ _ hS (fun f => (hcap f).symm) f

/-- The fixed catalogue is the whole canonical admitted family, before any
lifting request. It does not depend on a proposed replacement. -/
def Catalogue (j : ℕ) :=
  {a : Field DA DQ → ExtOrd //
    a ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j ∧
    ∃ S : State DA DQ, Admitted X j S ∧ S.profile = a}

instance catalogueFinite (j : ℕ) : Finite (Catalogue X j) := by
  classical
  let := (CanonicalPairedProfiles.inventory_finite (Field DA DQ) j).fintype
  apply Finite.of_injective (fun a : Catalogue X j => (⟨a.1, a.2.1⟩ :
    ↥(CanonicalPairedProfiles.inventory (Field DA DQ) j)))
  intro a b h
  apply Subtype.ext
  exact congrArg (fun z : ↥(CanonicalPairedProfiles.inventory (Field DA DQ) j) => z.1) h

def normalizedMember {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) : Catalogue X j :=
  ⟨(S.normalize j).profile, normalize_inventory j hp,
    S.normalize j, normalize_admitted X hj hS, rfl⟩

/-- A catalogue seed obtained directly from the admitted zero state. -/
def zeroMember (j : ℕ) (hj : 1 ≤ j) : Catalogue X j :=
  normalizedMember X hj (zero_admitted X j) (fun f => by cases f <;> exact bot_ne_top)

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthFiniteReflection
section _Consolidated_003

/-! # Growth admission under finite complete-profile reflection

Adapted from the oracle's growth2 candidate (gr2, section 3.3).
A local chart need only reflect bottom on the complete source vector.
No reflection outside its represented values is assumed. This supplies
admission transport once a physical chart has established those receipts;
it does not construct that chart or prove mixed-scope lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor.Ref SharpWitnessComposition
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

/-- Finite reflection on the complete source vector suffices. No global
bottom-reflection property is asserted of the actual local chart. -/
theorem Admitted.map_on_profile {j : ℕ} {S : State DA DQ} (hS : Admitted X j S)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ) (hj : 1 ≤ j)
    (hbot : ∀ f : Field DA DQ, σ (S.profile f) = ⊥ → S.profile f = ⊥) : Admitted X j (S.map σ) where
  private_lawful := map_respects_of_bottom_reflection hS.private_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) (fun d => by
      constructor
      · exact hbot (.inl d.1)
      · intro hz; rw [hz, hσ.bot])
  donor_lawful := map_respects_of_bottom_reflection hS.donor_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) (fun d => by
      constructor
      · exact hbot (.inr d.1)
      · intro hz; rw [hz, hσ.bot])
  visible f := by
    rw [State.profile_map]
    exact selfVis_map hσ hj (hS.visible f)
  shared d := congrArg σ (hS.shared d)
  correct hN hc := by
    have hc' : InClass X.ZA S.privateValues := by
      intro d
      constructor
      · intro hd
        apply (hc d).mp
        change σ (S.privateValues d.1) = ⊥
        rw [hd, hσ.bot]
      · intro hd
        exact hbot (.inl d.1) ((hc d).mpr hd)
    obtain ⟨hz, hf, ht⟩ := hS.correct hN hc'
    refine ⟨?_, ?_, ?_⟩
    · intro z hZ
      change min (σ (S.donorValues z)) (σ (S.privateValues X.req.C)) = ⊥
      rw [← hσ.mono.map_min]
      exact (congrArg σ (hz z hZ)).trans hσ.bot
    · intro f hF
      change min (σ (S.donorValues f)) (σ (S.privateValues X.req.C)) =
        min (extVisibilityReplace (σ (S.privateValues (X.req.ρ f).1)) X.req.N
          (X.req.off f)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ (X.off_lt f hF), ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact congrArg σ (hf f hF)
    · intro y hT
      change min (extVisibilityReplace (σ (S.privateValues X.req.a.1)) X.req.N X.req.R)
        (σ (S.privateValues X.req.C)) ≤
        min (σ (S.donorValues y)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ X.req.R_lt_N.le, ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact hσ.mono (ht y hT)

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_003
