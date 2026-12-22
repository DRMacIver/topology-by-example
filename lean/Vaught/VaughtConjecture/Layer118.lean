/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer031
public import VaughtConjecture.Layer087
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer105
public import VaughtConjecture.Layer111
public import VaughtConjecture.Layer116
public import VaughtConjecture.Layer117

/-!
# `VaughtConjecture.Layer118`

DAG-level consolidated bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.LowOnlyNormalization
section _Consolidated_001

/-! # Current-grade normalization of the complete gate-free LOW inventory

The inventory contains both complete original vectors and the cutoff, including
future occurrences. Common-root copies are equal but need not be quotiented.
Closure uses bottom-reflecting transport on long original rows. This is not
upward admission, and no physical auxiliary receipts are asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open SharpWitnessComposition

noncomputable section

variable {n K : ℕ} {P C : SemScheme n}

abbrev Field (P C : SemScheme n) := Cell P.scheme ⊕ (Cell C.scheme ⊕ Unit)

namespace State

def profile (S : State P C) : Field P C → ExtOrd
  | .inl d => S.u d
  | .inr (.inl d) => S.v d
  | .inr (.inr _) => S.b

/-- Recover both complete vectors and the stored cutoff from their coordinates. -/
def ofProfile (a : Field P C → ExtOrd) : State P C :=
  ⟨fun d => a (.inl d), fun d => a (.inr (.inl d)), a (.inr (.inr ()))⟩

@[simp] theorem ofProfile_profile (S : State P C) : ofProfile S.profile = S := rfl

@[simp] theorem profile_ofProfile (a : Field P C → ExtOrd) :
    (ofProfile a).profile = a := by
  funext f
  rcases f with d | d | ⟨⟩ <;> rfl

theorem profile_injective : Function.Injective (profile (P := P) (C := C)) := by
  intro S T h
  simpa only [ofProfile_profile] using congrArg ofProfile h

def map (σ : ExtOrd → ExtOrd) (S : State P C) : State P C :=
  ⟨fun d => σ (S.u d), fun d => σ (S.v d), σ S.b⟩

theorem profile_map (σ : ExtOrd → ExtOrd) (S : State P C) (d : Field P C) :
    (S.map σ).profile d = σ (S.profile d) := by
  rcases d with d | d | d <;> rfl

theorem capEq_iff_profile {S S' : State P C} {γ : ExtOrd} :
    S.CapEq γ S' ↔ ∀ d, min (S'.profile d) γ = min (S.profile d) γ := by
  constructor
  · rintro ⟨hu, hv, hb⟩ (d | d | d)
    · exact hu d
    · exact hv d
    · exact hb
  · intro h
    exact ⟨fun d => h (.inl d), fun d => h (.inr (.inl d)), h (.inr (.inr ()))⟩

def encoder (j : ℕ) (S : State P C) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j (PairedSlotEncoding.values S.profile)

def normalize (j : ℕ) (S : State P C) : State P C := S.map (S.encoder j)

theorem profile_normalize (j : ℕ) (S : State P C) (d : Field P C) :
    (S.normalize j).profile d = PairedSlotEncoding.normalize j S.profile d := by
  rw [normalize, profile_map]
  exact PairedSlotIncoming.encoder_profile j S.profile d

theorem profile_count : Fintype.card (Field P C) =
    Fintype.card (Cell P.scheme) + Fintype.card (Cell C.scheme) + 1 := by
  simp only [Field, Fintype.card_sum, Fintype.card_unit, Nat.add_assoc]

end State

namespace Family

variable (F : Family P C K)

theorem maximum_map {j : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ)
    (S : State P C) : F.maximum (S.map σ) = σ (F.maximum S) := by
  classical
  unfold maximum nonTopMax
  rw [Finset.apply_sup_eq_sup_comp σ (fun _ _ => hσ.mono.map_max) hσ.bot]
  rfl

/-- Current-grade, bottom-reflecting maps preserve the gate-free relation. -/
theorem Admissible.map {j : ℕ} {S : State P C} (hS : F.Admissible j S)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ) (hj : 1 ≤ j)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) : F.Admissible j (S.map σ) where
  lawfulP := map_respects_of_bottom_reflecting hS.lawfulP
    (fun d => d.2.2.trans (min_le_left _ _)) (boundedMap_of_witness hσ) hbot
  lawfulC := map_respects_of_bottom_reflecting hS.lawfulC
    (fun d => d.2.2.trans (min_le_left _ _)) (boundedMap_of_witness hσ) hbot
  shared a := congrArg σ (hS.shared a)
  futureP d hd := selfVis_map hσ hj (hS.futureP d hd)
  futureC d hd := selfVis_map hσ hj (hS.futureC d hd)
  cutoff := selfVis_map hσ (min_le_left _ _) hS.cutoff
  low hK hm d hd := by
    rw [F.maximum_map hσ] at hm
    have hm' : F.maximum S < S.b := lt_of_not_ge (fun h => not_le.mpr hm (hσ.mono h))
    change max (σ S.b)
      (min (σ (S.v F.gap.c)) (extVisibilityReplace (σ (S.v F.gap.r.1)) K K)) ≤ σ (S.u d)
    rw [← map_comm hσ hK _ le_rfl, ← hσ.mono.map_min, ← hσ.mono.map_max]
    exact hσ.mono (hS.low hK hm' d hd)

theorem normalize_admissible {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) : F.Admissible j (S.normalize j) :=
  hS.map F (PairedSlotIncoming.encoder_witness j _) hj
    (PairedSlotIncoming.encoder_reflects_bottom j _)

/-- Proper normalized sources belong to the unchanged canonical complete-field inventory. -/
theorem normalize_inventory (j : ℕ) {S : State P C} (hp : ∀ d, S.profile d ≠ ⊤) :
    (S.normalize j).profile ∈ CanonicalPairedProfiles.inventory (Field P C) j := by
  have he : (S.normalize j).profile = PairedSlotEncoding.normalize j S.profile :=
    funext (State.profile_normalize j S)
  rw [he]
  exact CanonicalPairedProfiles.normalize_mem_inventory _ _ hp

theorem normalize_short (j : ℕ) (S : State P C) (d : Field P C) :
    Short j ((S.normalize j).profile d) := by
  rw [State.profile_normalize]
  exact PairedSlotProfiles.normalize_short j S.profile d

theorem normalize_bottom (j : ℕ) (S : State P C) (d : Field P C) :
    (S.normalize j).profile d = ⊥ ↔ S.profile d = ⊥ := by
  rw [State.profile_normalize]
  exact PairedSlotEncoding.normalize_bot_iff j S.profile d

/-- Relative normalization fixes the complete prefix against a canonical input. -/
theorem normalize_caps {j B : ℕ} {S S' : State P C}
    (hS : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    (hcap : S.CapEq (ofOrd (Ordinal.omega0 * B + j)) S') :
    S.CapEq (ofOrd (Ordinal.omega0 * B + j)) (S'.normalize j) := by
  apply State.capEq_iff_profile.mpr
  intro d
  rw [State.profile_normalize]
  exact CanonicalPairedProfiles.normalize_cap _ _ hS
    (fun d => (State.capEq_iff_profile.mp hcap d).symm) d

/-- Normalizing a constructed private repair preserves admission; literal readback
and complete caps refer to the raw repair, before normalization. -/
theorem private_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧ S.CapEq γ S' ∧ S.FutureEq j S' ∧
      F.Admissible j (S'.normalize j) := by
  obtain ⟨S', hS', hv', hcap, hfuture⟩ := F.private_lift hS hv hγ hag
  exact ⟨S', hS', hv', hcap, hfuture, F.normalize_admissible hj hS'⟩

theorem donor_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧ S.CapEq γ S' ∧ S.FutureEq j S' ∧
      F.Admissible j (S'.normalize j) := by
  obtain ⟨S', hS', hu', hcap, hfuture⟩ := F.donor_lift hS hu hγ hag
  exact ⟨S', hS', hu', hcap, hfuture, F.normalize_admissible hj hS'⟩

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyTerminal
section _Consolidated_002

/-! # Literal-top insertion in the gate-free canonical catalogue

Attribution: the fresh terminal block and scalar whole-block collapse are the
construction in `CappedDonorLowHighNormalization`. Only those scalar tools are
reused here; no `Ref`, LOW/HIGH state, or gate is constructed. Exact decoding is
on the complete original-field inventory, not on uninstalled physical rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref

noncomputable section

variable {n K : ℕ} {P C : SemScheme n}

namespace State

def freshFloor (S : State P C) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h (PairedSlotEncoding.values S.profile)).sup id + 1)

theorem freshFloor_limit (S : State P C) (h : Ordinal.{0}) :
    limitPart (S.freshFloor h) = S.freshFloor h := limitPart_omega0_mul _

theorem lt_freshFloor (S : State P C) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h (PairedSlotEncoding.values S.profile)) : a < S.freshFloor h := by
  unfold freshFloor
  set m := (insert h (PairedSlotEncoding.values S.profile)).sup id
  exact (Order.lt_add_one_iff.mpr (Finset.le_sup (f := id) ha)).trans_le
    (Ordinal.le_mul_right (m + 1) Ordinal.omega0_pos)

theorem profile_lt_freshFloor (S : State P C) (h : Ordinal.{0}) (d : Field P C) :
    S.profile d < ofOrd (S.freshFloor h) ∨ S.profile d = ⊤ := by
  rcases ExtOrd.cases (S.profile d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact S.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨d, ha⟩))

end State

namespace Family

variable (F : Family P C K)

/-- Every admitted complete vector, including literal top, has an admitted proper
canonical representative and an exact outgoing decoder. Properization preserves
the prescribed raw prefix; no unused physical-grid fixation is claimed. -/
theorem terminal_insertion {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (h : Ordinal.{0}) :
    ∃ S₀ Q : State P C, F.Admissible j S₀ ∧ (∀ d, S₀.profile d ≠ ⊤) ∧
      S.CapEq (ofOrd h) S₀ ∧ Q = S₀.normalize j ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧ ∀ d, δ (Q.profile d) = S.profile d := by
  let l := S.freshFloor h
  have hlim : limitPart l = l := S.freshFloor_limit h
  let β : ExtOrd := ofOrd (l + j)
  have hβvis : SelfVis j β := by
    change SelfVis j (ofOrd (l + j))
    rw [selfVis_ofOrd_iff]
    have h := finitePart_limitPart_add_nat l j
    rw [hlim] at h
    exact h.ge
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  let S₀ := S.map (fun x => min x β)
  have hS₀ : F.Admissible j S₀ :=
    hS.map F (capWitness hβvis hβbot) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : S.CapEq (ofOrd h) S₀ := by
    apply State.capEq_iff_profile.mpr
    intro d
    rw [State.profile_map, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _)).le).trans hlβ)]
  refine ⟨S₀, S₀.normalize j, hS₀, hproper, hprefix, rfl,
    F.normalize_admissible hj hS₀, normalize_inventory j hproper, ?_⟩
  have hG : ∀ z ∈ (∅ : Finset ExtOrd), SelfVis j z :=
    fun z hz => absurd hz (Finset.notMem_empty z)
  refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode j
    (PairedSlotEncoding.values S₀.profile) ∅ β,
    Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
      (collapseBlock_witness j hlim) le_rfl (collapseBlock_reflects_bottom l), ?_⟩
  intro d
  rw [Function.comp_apply, State.profile_normalize,
    PairedSlotDecoder.decode_normalize hG hβvis hproper d, State.profile_map]
  exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)

/-- Both stages of the private repair, with no supplied admitted replacement.
The raw repair retains the prescription and all caps; the canonical member
decodes to that entire raw vector, cutoff and future coordinates included. -/
theorem private_catalogue_repair {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S' Q : State P C, F.Admissible j S' ∧ S'.lowerC j = v ∧
      S.CapEq γ S' ∧ S.FutureEq j S' ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧ ∀ d, δ (Q.profile d) = S'.profile d := by
  obtain ⟨S', hS', hv', hcap, hfuture⟩ := F.private_lift hS hv hγ hag
  obtain ⟨_, Q, _, _, _, _, hQ, hcanon, hdecode⟩ := F.terminal_insertion hj hS' 0
  exact ⟨S', Q, hS', hv', hcap, hfuture, hQ, hcanon, hdecode⟩

/-- The donor-prescribed catalogue fibre uses private release, not an exchange
of the asymmetric LOW relation. -/
theorem donor_catalogue_repair {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S' Q : State P C, F.Admissible j S' ∧ S'.lowerP j = u ∧
      S.CapEq γ S' ∧ S.FutureEq j S' ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧ ∀ d, δ (Q.profile d) = S'.profile d := by
  obtain ⟨S', hS', hu', hcap, hfuture⟩ := F.donor_lift hS hu hγ hag
  obtain ⟨_, Q, _, _, _, _, hQ, hcanon, hdecode⟩ := F.terminal_insertion hj hS' 0
  exact ⟨S', Q, hS', hu', hcap, hfuture, hQ, hcanon, hdecode⟩

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlySupportedRepair
section _Consolidated_003

/-! # Protected terminal decoding for the gate-free LOW family

This specializes the supported-terminal construction of `ReceivingSupportedRepair`
to the already-proved gate-free fibres. The complete vector includes future fields
and the cutoff. Whole-block collapse is above the protected cut, so even unused
grid endpoints below that cut survive. No physical prefix hypothesis is hidden in
this source-level result; its ladder application is in `LowOnlyLadderRepair`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CanonicalPairedInverse
noncomputable section
variable {n K j B : ℕ} {P C : SemScheme n}

namespace Family
variable (F : Family P C K)

/-- Constructed source repair, including protected unused grid endpoints. -/
structure ProtectedRepair (a : Field P C → ExtOrd) (S : State P C) (j B : ℕ) where
  encoded : State P C
  admitted : F.Admissible j encoded
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j
  prefix_eq : ∀ d, min (encoded.profile d) (grid j B) = min (a d) (grid j B)
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ d, decoder (encoded.profile d) = S.profile d
  grid_fixed : ∀ b < B, decoder (grid j b) = grid j b
  reaches : grid j B ≤ decoder (grid j B)
  boundary_fixed : ∀ d, a d < grid j B → decoder (a d) = a d

/-- Properize above the cut, use the supported inverse, then collapse the whole
terminal block. Literal top does not sacrifice any protected grid point. -/
theorem exists_protected_repair (hj : 1 ≤ j) {a : Field P C → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {S : State P C} (hS : F.Admissible j S)
    (hag : ∀ d, min (a d) (grid j B) = min (S.profile d) (grid j B)) :
    Nonempty (F.ProtectedRepair a S j B) := by
  let h : Ordinal.{0} := Ordinal.omega0 * B + j
  let l := S.freshFloor h
  let β : ExtOrd := ofOrd (l + j)
  have hlim : limitPart l = l := S.freshFloor_limit h
  have hh : grid j B < ofOrd l :=
    ofOrd_lt_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _))
  have hβ : SelfVis j β := by
    apply selfVis_ofOrd_iff.mpr
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcutβ : grid j B ≤ β := hh.le.trans hlβ
  let V := S.map (fun x => min x β)
  have hV : F.Admissible j V :=
    hS.map F (capWitness hβ (ofOrd_ne_bot _)) hj
      (capWitness_reflects_bottom (ofOrd_ne_bot _))
  have hproper : ∀ d, V.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ (min_eq_top.mp ht).2
  have hagV : ∀ d, min (a d) (grid j B) = min (V.profile d) (grid j B) := by
    intro d
    rw [State.profile_map, min_assoc, min_eq_right hcutβ]
    exact hag d
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ := exists_supported_inverse ha hproper hagV
  let Q := V.normalize j
  have hprefix : ∀ d, min (Q.profile d) (grid j B) = min (a d) (grid j B) := by
    intro d
    rw [State.profile_normalize]
    exact CanonicalPairedProfiles.normalize_cap (Field P C) j ha hagV d
  let δ := collapseBlock l ∘ κ
  have hδ : Witness (gTop j) δ :=
    Witness.comp_of_bottom_reflecting hw (collapseBlock_witness j hlim) le_rfl
      (collapseBlock_reflects_bottom l)
  have hδread (d) : δ (Q.profile d) = S.profile d := by
    dsimp only [δ, Function.comp_apply]
    rw [State.profile_normalize, hread, State.profile_map]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  refine ⟨{
    encoded := Q
    admitted := F.normalize_admissible hj hV
    canonical := normalize_inventory j hproper
    prefix_eq := hprefix
    decoder := δ
    witness := hδ
    readback := hδread
    grid_fixed := ?_
    reaches := ?_
    boundary_fixed := ?_
  }⟩
  · intro b hb
    dsimp only [δ, Function.comp_apply]
    rw [hfix b hb]
    apply collapseBlock_of_lt
    apply lt_of_le_of_lt _ hh
    exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
  · calc
      grid j B = collapseBlock l (grid j B) := (collapseBlock_of_lt hh).symm
      _ ≤ collapseBlock l (κ (grid j B)) := (collapseBlock_witness j hlim).mono hreach
  · intro d hd
    have hqa := PairedSlotEncoding.eq_of_cap_eq_lt (hprefix d).symm hd
    have hpa := PairedSlotEncoding.eq_of_cap_eq_lt (hag d) hd
    exact (congrArg δ hqa).trans ((hδread d).trans hpa.symm)

/-- Fixation extends to every represented replacement orbit, not to arbitrary
unhosted invisible values. -/
theorem ProtectedRepair.orbit_fixed {a : Field P C → ExtOrd} {S : State P C}
    (r : F.ProtectedRepair a S j B) (d : Field P C) (hd : a d < grid j B)
    {k i : ℕ} (hk : k ≤ j) (hi : i ≤ k) :
    r.decoder (extVisibilityReplace (a d) k i) = extVisibilityReplace (a d) k i := by
  rw [r.witness.clause5 _ k (by rw [gTop_of_le hk]; exact le_top) i hi,
    r.boundary_fixed d hd]

/-- The private fibre constructs admission and agreement before normalization. -/
theorem private_protected_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.lowerC j d) (grid j B)) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧
      S.CapEq (grid j B) S' ∧ S.FutureEq j S' ∧
      Nonempty (F.ProtectedRepair S.profile S' j B) := by
  obtain ⟨S', hS', hv', hcap, hfuture⟩ :=
    F.private_lift hS hv ((grid_visible j B).mono (min_le_left _ _)) hag
  exact ⟨S', hS', hv', hcap, hfuture, F.exists_protected_repair hj hcanon hS'
    (fun d => (State.capEq_iff_profile.mp hcap d).symm)⟩

/-- Donor prescription uses the checked release fibre, not a face exchange. -/
theorem donor_protected_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.lowerP j d) (grid j B)) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧
      S.CapEq (grid j B) S' ∧ S.FutureEq j S' ∧
      Nonempty (F.ProtectedRepair S.profile S' j B) := by
  obtain ⟨S', hS', hu', hcap, hfuture⟩ :=
    F.donor_lift hS hu ((grid_visible j B).mono (min_le_left _ _)) hag
  exact ⟨S', hS', hu', hcap, hfuture, F.exists_protected_repair hj hcanon hS'
    (fun d => (State.capEq_iff_profile.mp hcap d).symm)⟩

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyTerminalSupport
section _Consolidated_004

/-! # Supported literal-top insertion for the LOW catalogue

The terminal cap is included in the decoder grid. Consequently every decoded
value, not just represented fields, is supported by the original complete
vector with bottom and top allowed. This adapts the ordinary receiver's
supported terminal insertion without changing LOW or the existing API.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Literal-top insertion with all-output support, including unused decoder
arguments. The fresh terminal block need not lie below the final model stage. -/
theorem terminal_insertion_supported {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (h : Ordinal.{0}) :
    ∃ S₀ Q : State P C, F.Admissible j S₀ ∧ (∀ d, S₀.profile d ≠ ⊤) ∧
      S.CapEq (ofOrd h) S₀ ∧ Q = S₀.normalize j ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ d, δ (Q.profile d) = S.profile d) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) S.profile (δ x) := by
  let l := S.freshFloor h
  have hlim : limitPart l = l := S.freshFloor_limit h
  let β : ExtOrd := ofOrd (l + j)
  have hβvis : SelfVis j β := by
    change SelfVis j (ofOrd (l + j))
    rw [selfVis_ofOrd_iff]
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  let S₀ := S.map (fun x => min x β)
  have hS₀ : F.Admissible j S₀ :=
    hS.map F (capWitness hβvis hβbot) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : S.CapEq (ofOrd h) S₀ := by
    apply State.capEq_iff_profile.mpr
    intro d
    rw [State.profile_map, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _)).le).trans hlβ)]
  refine ⟨S₀, S₀.normalize j, hS₀, hproper, hprefix, rfl,
    F.normalize_admissible hj hS₀, normalize_inventory j hproper, ?_⟩
  have hG : ∀ z ∈ ({β} : Finset ExtOrd), SelfVis j z := fun z hz => by
    rw [Finset.mem_singleton.mp hz]
    exact hβvis
  refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode j
    (PairedSlotEncoding.values S₀.profile) {β} β,
    Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
      (collapseBlock_witness j hlim) le_rfl (collapseBlock_reflects_bottom l), ?_, ?_⟩
  · intro d
    rw [Function.comp_apply, State.profile_normalize,
      PairedSlotDecoder.decode_normalize hG hβvis hproper d, State.profile_map]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  · intro x
    rw [Function.comp_apply]
    rcases PairedSlotDecoder.decode_supported (j := j) (K := j) (p := S₀.profile)
        le_rfl (Finset.mem_singleton_self β) x with hz | hβ | ⟨d, i, hi, he⟩
    · rw [hz]
      exact Or.inl (collapseBlock_witness j hlim).bot
    · rw [Finset.mem_singleton.mp (Finset.mem_coe.mp hβ), collapseBlock_of_le hlβ]
      exact Or.inr (Or.inl (Set.mem_singleton _))
    · rw [he, State.profile_map]
      rcases S.profile_lt_freshFloor h d with hlt | ht
      · rw [min_eq_left (hlt.le.trans hlβ),
          collapseBlock_of_lt (evr_lt_of_lt_limit hlim hlt j i)]
        exact Or.inr (Or.inr ⟨d, i, hi, rfl⟩)
      · rw [ht, min_top_left, evr_eq_self_of_selfVis hβvis i, collapseBlock_of_le hlβ]
        exact Or.inr (Or.inl (Set.mem_singleton _))

/-- A catalogue member and exact decoder with the finite bottom reflection
needed by the long padded rows, and support on every decoder argument. -/
theorem exists_supported_decoder {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) :
    ∃ Q : State P C, F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ d, δ (Q.profile d) = S.profile d) ∧
        (∀ d, δ (Q.profile d) = ⊥ → Q.profile d = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) S.profile (δ x) := by
  obtain ⟨S₀, Q, _, _, hcap, hQeq, hQ, hcanon, δ, hδ, hread, hsupp⟩ :=
    F.terminal_insertion_supported hj hS 0
  refine ⟨Q, hQ, hcanon, δ, hδ, hread, ?_, hsupp⟩
  intro d hd
  have hSd : S.profile d = ⊥ := (hread d).symm.trans hd
  have he := State.capEq_iff_profile.mp hcap d
  rw [hSd, min_bot_left] at he
  have hS₀ : S₀.profile d = ⊥ := (min_eq_bot.mp he).resolve_right (ofOrd_ne_bot 0)
  rw [hQeq, State.profile_normalize]
  exact (PairedSlotEncoding.normalize_bot_iff j S₀.profile d).mpr hS₀

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowSeparatorPaired
section _Consolidated_005

/-! # The LOW separator on the paired-slot catalogue (grades `K ≥ 2`)

The scalar separator argument of newapproach18 new41 §2 on the existing canonical paired-slot
catalogue (`CanonicalPairedProfiles.inventory`), for a complete field type `X` with a designated
cutoff field `b` and a designated set `N` of non-top donor fields:

* **The partner profile** (`partner`): from a canonical complete profile `s` with
  `h := R_K(M(s)) < s b`, lower only the cutoff field to `h` and normalize.  The partner is
  canonical (`partner_mem`), **its cutoff is exactly `h`** (`partner_cutoff`): `h` is the
  `K`-endpoint `ω·bl + K` of the block `bl` hosting the non-top maximum in `s`'s own canonical
  code (`cutoffCut_eq_endpoint`), and inserting that endpoint into the inventory changes neither
  the orbit flags (its offset is `K`, so it witnesses no orbit) nor the keys below its own key,
  while removing the old cutoff value — which lies at or above the next block — changes nothing
  below `ω·bl + K + 1` (`rank_congr_below`); so its paired code has block `bl` and offset `K`.
  This is represented-endpoint fixation on the actual inventory, not an assumption that
  normalization fixes arbitrary unused endpoints.  All future fields are retained in every
  comparison, since `X` is the complete field type.
* **Prefix agreement** `t ∧ h = s ∧ h` (`partner_cap`, by `normalize_cap` at the grid cut `h`),
  and **the common cut** `κ_K(s, t) = h` (`cut_partner`), `κ` being `SourcePrefixRows.cut` on the
  paired source grid, which coincides with `PairedSlotComparison.largestCommonCut` on canonical
  profiles (`largestCommonCut_eq_cut`).
* **Strict comparison activates LOW** (`activation_of_cut_lt`, `activation_of_chart_lt`): for
  any profile `a`, `κ(a, t) < κ(a, s)` forces `κ(a, t) = h < κ(a, s)` (the ultrametric
  identity), hence every non-top donor field of `a` equals that of `s` (all lie below `h`),
  `M(a) = M(s)`, and `a b > h`: `M(a) < a b`.  A monotone chart reading `κ(a, t)` strictly below
  `κ(a, s)` gives the same.

The family section instantiates this on KVC's `LowOnly.Family`: the partner state is admissible
and canonical, and the strict comparison at an admitted serving state activates its LOW
relation; a chart through `K` reading the private owner and low source as `⊤` then reads every
designated donor top as `⊤` (`donor_top_readback`).  No physical receiver is used: the actual
chart equations `σ (κ(a, t)) < σ (κ(a, s))`, `σ (a c) = ⊤`, `σ (a r) = ⊤` are hypotheses.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowSeparator

open Transform Value ExtOrd PairedSlotEncoding PairedSlotComparison SharpWitnessComposition
  SourcePrefixRows

noncomputable section

/-! ## The non-top donor maximum and the rounded frontier -/

section Scalar

variable {X : Type*} [Fintype X] (K : ℕ) (N : X → Prop) [DecidablePred N] (b : X)

/-- The non-top donor maximum of a complete profile. -/
def donorMax (s : X → ExtOrd) : ExtOrd := (Finset.univ.filter N).sup s

theorem le_donorMax (s : X → ExtOrd) {d : X} (hd : N d) : s d ≤ donorMax N s :=
  Finset.le_sup (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)

theorem donorMax_le {s : X → ExtOrd} {c : ExtOrd} (h : ∀ d, N d → s d ≤ c) : donorMax N s ≤ c :=
  Finset.sup_le fun d hd => h d (Finset.mem_filter.mp hd).2

theorem donorMax_congr {s a : X → ExtOrd} (h : ∀ d, N d → a d = s d) :
    donorMax N a = donorMax N s :=
  Finset.sup_congr rfl fun d hd => h d (Finset.mem_filter.mp hd).2

theorem donorMax_ne_top {s : X → ExtOrd} (hs : ∀ d, s d ≠ ⊤) : donorMax N s ≠ ⊤ :=
  ne_of_lt ((Finset.sup_lt_iff bot_lt_top).mpr fun d _ => lt_top_iff_ne_top.mpr (hs d))

/-- The non-top maximum is bottom or attained. -/
theorem donorMax_cases (s : X → ExtOrd) :
    donorMax N s = ⊥ ∨ ∃ d, N d ∧ s d = donorMax N s := by
  by_cases hne : (Finset.univ.filter N).Nonempty
  · obtain ⟨d, hd, he⟩ := Finset.exists_mem_eq_sup _ hne s
    exact Or.inr ⟨d, (Finset.mem_filter.mp hd).2, he.symm⟩
  · left
    unfold donorMax
    rw [Finset.not_nonempty_iff_eq_empty.mp hne, Finset.sup_empty]

/-- The rounded frontier `R_K(M(s))`. -/
def cutoffCut (s : X → ExtOrd) : ExtOrd := extVisibilityReplace (donorMax N s) K K

theorem donorMax_le_cutoffCut (s : X → ExtOrd) : donorMax N s ≤ cutoffCut K N s :=
  TopSupport.le_evr_self _ _

theorem cutoffCut_selfVis (s : X → ExtOrd) : SelfVis K (cutoffCut K N s) :=
  TopSupport.selfVis_evr_self K _

theorem cutoffCut_ne_top {s : X → ExtOrd} (hs : ∀ d, s d ≠ ⊤) : cutoffCut K N s ≠ ⊤ :=
  TopSupport.evr_ne_top (donorMax_ne_top N hs) K K

/-- The partner: lower only the cutoff field to the rounded frontier, then normalize. -/
def partner [DecidableEq X] (s : X → ExtOrd) : X → ExtOrd :=
  PairedSlotEncoding.normalize K (Function.update s b (cutoffCut K N s))

/-! ## The frontier is a grid endpoint of the canonical code -/

/-- In a canonical profile the non-top maximum is bottom or a canonical code `ω·bl + off` with
`off ≤ K`, and its rounding is the block endpoint `ω·bl + K`. -/
theorem cutoffCut_eq_endpoint {s : X → ExtOrd}
    (hs : s ∈ CanonicalPairedProfiles.inventory X K) :
    cutoffCut K N s = ⊥ ∨
      ∃ (m₀ : Ordinal.{0}) (d₀ : X), N d₀ ∧ s d₀ = ofOrd m₀ ∧ donorMax N s = ofOrd m₀ ∧
        m₀ = Ordinal.omega0 * block K (values s) m₀ + offset K (values s) m₀ ∧
        cutoffCut K N s = ofOrd (Ordinal.omega0 * block K (values s) m₀ + K) := by
  rcases ExtOrd.cases (donorMax N s) with hM | hM | ⟨m₀, hM⟩
  · left
    unfold cutoffCut
    rw [hM]
    rfl
  · exact absurd hM (donorMax_ne_top N hs.2)
  · right
    obtain ⟨d₀, hd₀, hd₀M⟩ : ∃ d, N d ∧ s d = donorMax N s := by
      rcases donorMax_cases N s with h | h
      · exact absurd (h.symm.trans hM) (ofOrd_ne_bot m₀).symm
      · exact h
    have hm₀ : s d₀ = ofOrd m₀ := hd₀M.trans hM
    have hcode : encode K (values s) m₀ = ofOrd m₀ := by
      have h := congrFun hs.1 d₀
      rw [PairedSlotEncoding.normalize_ofOrd hm₀, hm₀] at h
      exact h
    set bl := block K (values s) m₀ with hbl
    set off := offset K (values s) m₀ with hoffdef
    have hdec : m₀ = Ordinal.omega0 * bl + off := (ofOrd_inj.mp hcode).symm
    have hlim : limitPart m₀ = Ordinal.omega0 * bl := by rw [hdec]; exact limitPart_mul_add _ _
    have hfin : finitePart m₀ = off := by rw [hdec]; exact finitePart_mul_add _ _
    have hoff : off ≤ K := offset_le K (values s) m₀
    refine ⟨m₀, d₀, hd₀, hm₀, hM, hdec, ?_⟩
    unfold cutoffCut
    rw [hM]
    change extVisibilityReplace (ofOrd m₀) K K = ofOrd (Ordinal.omega0 * bl + K)
    rcases lt_or_eq_of_le hoff with hlt | heq
    · rw [extVisibilityReplace_of_finitePart_lt (by rw [hfin]; exact hlt) K, hlim]
    · rw [extVisibilityReplace_of_le_finitePart (by rw [hfin, heq]) K, hdec, heq]

/-! ## The partner's cutoff is the frontier: represented-endpoint fixation -/

section Partner

variable [DecidableEq X]

theorem mem_values_update {s : X → ExtOrd} {x : ExtOrd} {c : Ordinal.{0}} :
    c ∈ values (Function.update s b x) ↔ x = ofOrd c ∨ ∃ d, d ≠ b ∧ s d = ofOrd c := by
  rw [mem_values]
  constructor
  · rintro ⟨d, hd⟩
    by_cases hdb : d = b
    · subst hdb
      rw [Function.update_self] at hd
      exact Or.inl hd
    · rw [Function.update_of_ne hdb] at hd
      exact Or.inr ⟨d, hdb, hd⟩
  · rintro (h | ⟨d, hdb, hd⟩)
    · exact ⟨b, by rw [Function.update_self]; exact h⟩
    · exact ⟨d, by rw [Function.update_of_ne hdb]; exact hd⟩

/-- **Represented-endpoint fixation.**  Inserting the `K`-endpoint `ω·bl + K` of the block of a
canonical code `m₀ = ω·bl + off` (`off ≤ K`) into the inventory and removing a value above that
endpoint leaves its paired code at block `bl`, offset `K`: the endpoint witnesses no orbit, the
keys below its key are those below `m₀`'s key, and the removed value lies at or above
`ω·bl + K + 1`. -/
theorem encode_endpoint {s : X → ExtOrd} {m₀ : Ordinal.{0}} {d₀ : X} (hm₀ : s d₀ = ofOrd m₀)
    (hdec : m₀ = Ordinal.omega0 * block K (values s) m₀ + offset K (values s) m₀)
    (hsb : ofOrd (Ordinal.omega0 * block K (values s) m₀ + K) < s b) :
    encode K (values (Function.update s b (ofOrd (Ordinal.omega0 * block K (values s) m₀ + K))))
      (Ordinal.omega0 * block K (values s) m₀ + K) =
      ofOrd (Ordinal.omega0 * block K (values s) m₀ + K) := by
  classical
  set S := values s with hSdef
  set bl := block K S m₀ with hbl
  set off := offset K S m₀ with hoffdef
  set h₀ : Ordinal.{0} := Ordinal.omega0 * bl + K with hh₀
  set T := values (Function.update s b (ofOrd h₀)) with hTdef
  set S' : Finset Ordinal.{0} := insert h₀ S with hS'def
  have hoff : off ≤ K := offset_le K S m₀
  have hm₀S : m₀ ∈ S := mem_values.mpr ⟨d₀, hm₀⟩
  have hh₀lim : limitPart h₀ = Ordinal.omega0 * bl := limitPart_mul_add _ _
  have hh₀fin : finitePart h₀ = K := finitePart_mul_add _ _
  have hm₀lim : limitPart m₀ = Ordinal.omega0 * bl := by rw [hdec]; exact limitPart_mul_add _ _
  have hm₀fin : finitePart m₀ = off := by rw [hdec]; exact finitePart_mul_add _ _
  -- (a) the endpoint witnesses no orbit
  have horb : ∀ c, Orbit K S' c ↔ Orbit K S c := by
    intro c
    constructor
    · rintro ⟨hf, e, he, hej, hec⟩
      rcases Finset.mem_insert.mp he with rfl | he
      · rw [hh₀fin] at hej
        exact absurd hej (lt_irrefl K)
      · exact ⟨hf, e, he, hej, hec⟩
    · rintro ⟨hf, e, he, hej, hec⟩
      exact ⟨hf, e, Finset.mem_insert_of_mem he, hej, hec⟩
  have hkey : ∀ c, key K S' c = key K S c := by
    intro c
    by_cases ho : Orbit K S c
    · simp only [key, ite_eq_left ho, ite_eq_left ((horb c).mpr ho)]
    · simp only [key, ite_eq_right ho, ite_eq_right (fun h => ho ((horb c).mp h))]
  -- (b) the endpoint and the maximum share their orbit status and key in `S`
  have horb₀ : Orbit K S h₀ ↔ Orbit K S m₀ := by
    constructor
    · rintro ⟨-, e, he, hej, hec⟩
      exact ⟨hm₀fin ▸ hoff, e, he, hej, hec.trans (hh₀lim.trans hm₀lim.symm)⟩
    · rintro ⟨-, e, he, hej, hec⟩
      exact ⟨hh₀fin ▸ le_rfl, e, he, hej, hec.trans (hm₀lim.trans hh₀lim.symm)⟩
  have hkey₀ : key K S h₀ = key K S m₀ := by
    by_cases ho : Orbit K S m₀
    · simp only [key, ite_eq_left ho, ite_eq_left (horb₀.mpr ho), hh₀lim, hm₀lim]
    · have hoffK : off = K := by
        by_contra hne
        exact ho (orbit_of_invisible hm₀S (by rw [hm₀fin]; exact lt_of_le_of_ne hoff hne))
      have hm₀h₀ : m₀ = h₀ := by rw [hdec, hoffK]
      rw [hm₀h₀]
  -- (c) the keys below the common key are unchanged by the insertion
  have hkeys : (PairedSlotEncoding.keys K S').filter (· < key K S m₀) =
      (PairedSlotEncoding.keys K S).filter (· < key K S m₀) := by
    have himg : PairedSlotEncoding.keys K S' =
        insert (key K S h₀) (PairedSlotEncoding.keys K S) := by
      change S'.image (key K S') = insert (key K S h₀) (S.image (key K S))
      rw [hS'def, Finset.image_insert, hkey h₀]
      exact congrArg _ (Finset.image_congr (fun c _ => hkey c))
    rw [himg, Finset.filter_insert, ite_eq_right (by rw [hkey₀]; exact lt_irrefl _)]
  have hrank' : PairedSlotEncoding.rank K S' h₀ = PairedSlotEncoding.rank K S m₀ := by
    unfold PairedSlotEncoding.rank
    rw [hkey h₀, hkey₀, hkeys]
  -- (d) below `ω·bl + K + 1` the actual inventory of the partner is the enlarged inventory
  set h' : Ordinal.{0} := Ordinal.omega0 * bl + ((K + 1 : ℕ) : Ordinal.{0}) with hh'
  have hh'fin : K ≤ finitePart h' := by rw [finitePart_mul_add]; exact Nat.le_succ K
  have hh₀h' : h₀ < h' := by
    rw [hh₀, hh']
    exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr (Nat.lt_succ_self K))
  have heq : ∀ c, c < h' → (c ∈ T ↔ c ∈ S') := by
    intro c hc
    rw [hTdef, mem_values_update, hS'def, Finset.mem_insert, hSdef, mem_values]
    constructor
    · rintro (h | ⟨d, -, hd⟩)
      · exact Or.inl (ofOrd_inj.mp h).symm
      · exact Or.inr ⟨d, hd⟩
    · rintro (h | ⟨d, hd⟩)
      · exact Or.inl (by rw [h])
      · by_cases hdb : d = b
        · subst hdb
          exfalso
          have h1 : h₀ < c := ofOrd_lt_ofOrd.mp (hd ▸ hsb)
          have h2 : c ≤ h₀ := by
            have hc' : c < h₀ + 1 := by
              rw [hh'] at hc
              rw [hh₀]
              rw [Nat.cast_succ, ← add_assoc] at hc
              exact hc
            exact Order.lt_add_one_iff.mp hc'
          exact absurd h1 (not_lt.mpr h2)
        · exact Or.inr ⟨d, hdb, hd⟩
  have hrankT : PairedSlotEncoding.rank K T h₀ = PairedSlotEncoding.rank K S' h₀ :=
    rank_congr_below hh'fin heq hh₀h'
  have horbT : Orbit K T h₀ ↔ Orbit K S' h₀ :=
    orbit_congr_below hh'fin heq (by rw [hh₀lim]; exact hh₀h'.trans_le' (by
      rw [hh₀]; exact le_self_add))
  -- (e) the code of the endpoint in the partner inventory
  have hblock : block K T h₀ = bl := by
    change block K T h₀ = block K S m₀
    unfold block
    rw [hrankT, hrank']
    by_cases ho : Orbit K S m₀
    · rw [ite_eq_left (((horbT.trans (horb h₀)).trans horb₀).mpr ho), ite_eq_left ho]
    · rw [ite_eq_right (fun h => ho (((horbT.trans (horb h₀)).trans horb₀).mp h)),
        ite_eq_right ho]
  have hoffT : offset K T h₀ = K := by
    unfold offset
    split_ifs
    · exact hh₀fin
    · rfl
  unfold encode
  rw [hblock, hoffT]

end Partner

/-- The paired source grid of the complete field type. -/
abbrev grid : Finset ExtOrd := sourceGrid K (Fintype.card X)

theorem grid_bot : (⊥ : ExtOrd) ∈ grid (X := X) K := sourceGrid_bot _ _

/-- The reserved ceiling of the source grid. -/
def ceiling : ExtOrd := ofOrd (Ordinal.omega0 * (2 * Fintype.card X + 1 : ℕ) + K)

theorem ceiling_mem : ceiling (X := X) K ∈ grid (X := X) K := sourceGrid_endpoint le_rfl

theorem grid_le_ceiling {e : ExtOrd} (he : e ∈ grid (X := X) K) : e ≤ ceiling (X := X) K := by
  classical
  rcases Finset.mem_insert.mp he with rfl | he
  · exact bot_le
  · obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp he
    have hc' : (c : Ordinal.{0}) ≤ ((2 * Fintype.card X + 1 : ℕ) : Ordinal.{0}) := by
      apply Nat.cast_le.mpr
      have := Finset.mem_range.mp hc
      omega
    unfold ceiling
    apply ofOrd_le_ofOrd.mpr
    have hm : Ordinal.omega0 * (c : Ordinal.{0}) ≤
        Ordinal.omega0 * ((2 * Fintype.card X + 1 : ℕ) : Ordinal.{0}) := by gcongr
    exact add_le_add_left hm _

/-! ## The partner: canonical, cutoff `h`, prefix agreement, common cut `h` -/

section PartnerProfile

variable [DecidableEq X] {s : X → ExtOrd} (hs : s ∈ CanonicalPairedProfiles.inventory X K)
  (hb : ¬ N b) (hlt : cutoffCut K N s < s b)

include hs in
theorem partner_mem : partner K N b s ∈ CanonicalPairedProfiles.inventory X K := by
  apply CanonicalPairedProfiles.normalize_mem_inventory
  intro d
  by_cases hdb : d = b
  · subst hdb
    rw [Function.update_self]
    exact cutoffCut_ne_top K N hs.2
  · rw [Function.update_of_ne hdb]
    exact hs.2 d

include hs hlt in
/-- **The partner's cutoff is exactly the frontier.** -/
theorem partner_cutoff : partner K N b s b = cutoffCut K N s := by
  unfold partner
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, hdec, hend⟩
  · rw [h0]
    exact (PairedSlotEncoding.normalize_bot_iff K _ b).mpr (by rw [Function.update_self])
  · rw [PairedSlotEncoding.normalize_ofOrd (by rw [Function.update_self, hend]), hend]
    rw [hend] at hlt
    exact encode_endpoint K b hm₀ hdec hlt

include hs hlt in
/-- **Prefix agreement** `t ∧ h = s ∧ h`, on every complete field. -/
theorem partner_cap (d : X) :
    min (partner K N b s d) (cutoffCut K N s) = min (s d) (cutoffCut K N s) := by
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, hdec, hend⟩
  · rw [h0, min_eq_right bot_le, min_eq_right bot_le]
  · rw [hend]
    unfold partner
    rw [hend]
    refine CanonicalPairedProfiles.normalize_cap X K hs (fun e => ?_) d
    by_cases heb : e = b
    · subst heb
      rw [Function.update_self, min_self, min_eq_right]
      rw [hend] at hlt
      exact hlt.le
    · rw [Function.update_of_ne heb]

omit [DecidableEq X] in
include hs in
theorem cutoffCut_mem_grid : cutoffCut K N s ∈ grid (X := X) K := by
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, -, hend⟩
  · rw [h0]; exact grid_bot K
  · rw [hend]
    apply sourceGrid_endpoint
    have h1 := block_le_twice_card (j := K) (mem_values.mpr ⟨d₀, hm₀⟩)
    have h2 := values_card_le s
    omega

omit [DecidableEq X] in
include hs in
theorem cutoffCut_lt_ceiling : cutoffCut K N s < ceiling (X := X) K := by
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, -, hend⟩
  · rw [h0]; exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  · rw [hend]
    unfold ceiling
    apply ofOrd_lt_ofOrd.mpr
    have h1 := block_le_twice_card (j := K) (mem_values.mpr ⟨d₀, hm₀⟩)
    have h2 := values_card_le s
    have h3 : block K (values s) m₀ < 2 * Fintype.card X + 1 := by omega
    exact (code_add_lt_mul (Nat.cast_lt.mpr h3) K).trans_le le_self_add

include hs hlt in
/-- **The common cut of `s` and its partner is the frontier**: `κ_K(s, t) = h`. -/
theorem cut_partner : cut (grid (X := X) K) s (partner K N b s) = cutoffCut K N s := by
  apply le_antisymm
  · apply le_of_not_gt
    intro hgt
    have hag := agree_cut (grid_bot (X := X) K) s (partner K N b s) b
    rw [partner_cutoff K N b hs hlt, min_eq_left hgt.le] at hag
    have : cutoffCut K N s < min (s b) (cut (grid (X := X) K) s (partner K N b s)) := lt_min hlt hgt
    rw [hag] at this
    exact lt_irrefl _ this
  · exact le_cut (cutoffCut_mem_grid K N hs) (fun x => (partner_cap K N b hs hlt x).symm)

omit [DecidableEq X] in
/-- The raw selected pair: the diagonal cut is the reserved ceiling, strictly above the
frontier. -/
theorem cut_self : cut (grid (X := X) K) s s = ceiling (X := X) K :=
  cut_refl (ceiling_mem K) (fun _ he => grid_le_ceiling K he) s

include hs in
theorem largestCommonCut_eq_cut :
    largestCommonCut K s (partner K N b s) = cut (grid (X := X) K) s (partner K N b s) := by
  have ht := partner_mem K N b hs
  unfold largestCommonCut cut
  apply Finset.sup_congr
  · ext e
    simp only [Finset.mem_filter, Agree, hs.1, ht.1]
  · intros
    rfl

end PartnerProfile

/-! ## Strict comparison activates LOW -/

section Activation

variable [DecidableEq X] {s : X → ExtOrd} (hs : s ∈ CanonicalPairedProfiles.inventory X K)
  (hlt : cutoffCut K N s < s b)

include hs hlt in
/-- The ultrametric identity: a strict comparison of the two common cuts pins the partner cut at
the frontier and puts the other cut strictly above it. -/
theorem cut_partner_eq_of_lt {a : X → ExtOrd}
    (h : cut (grid (X := X) K) a (partner K N b s) < cut (grid (X := X) K) a s) :
    cut (grid (X := X) K) a (partner K N b s) = cutoffCut K N s ∧
      cutoffCut K N s < cut (grid (X := X) K) a s := by
  have hst := cut_partner K N b hs hlt
  have h1 := cut_triangle (grid_bot (X := X) K) a s (partner K N b s)
  have h2 := cut_triangle (grid_bot (X := X) K) s a (partner K N b s)
  rw [hst] at h1 h2
  rw [cut_symm (grid_bot (X := X) K) s a] at h2
  have hcu : cutoffCut K N s < cut (grid (X := X) K) a s := by
    by_contra hn
    rw [min_eq_left (not_lt.mp hn)] at h1
    exact absurd (h1.trans_lt h) (lt_irrefl _)
  refine ⟨le_antisymm ?_ ?_, hcu⟩
  · rw [min_eq_right h.le] at h2
    exact h2
  · rw [min_eq_right hcu.le] at h1
    exact h1

include hs hlt in
/-- **Strict comparison activates LOW**: the non-top donor maximum is unchanged and the cutoff
of the serving profile exceeds the frontier. -/
theorem activation_of_cut_lt {a : X → ExtOrd}
    (h : cut (grid (X := X) K) a (partner K N b s) < cut (grid (X := X) K) a s) :
    donorMax N a = donorMax N s ∧ cutoffCut K N s < a b := by
  obtain ⟨-, hu⟩ := cut_partner_eq_of_lt K N b hs hlt h
  have hag := agree_cut (grid_bot (X := X) K) a s
  refine ⟨donorMax_congr N (fun d hd => ?_), ?_⟩
  · have hsd : s d < cut (grid (X := X) K) a s :=
      ((le_donorMax N s hd).trans (donorMax_le_cutoffCut K N s)).trans_lt hu
    exact (eq_of_cap_eq_lt (hag d).symm hsd).symm
  · have hb' := hag b
    have hgt : cutoffCut K N s < min (s b) (cut (grid (X := X) K) a s) := lt_min hlt hu
    rw [← hb'] at hgt
    exact hgt.trans_le (min_le_left _ _)

include hs hlt in
/-- A monotone chart reading the partner cut strictly below the diagonal cut activates LOW. -/
theorem activation_of_chart_lt {a : X → ExtOrd} {σ : ExtOrd → ExtOrd} (hσ : Monotone σ)
    (h : σ (cut (grid (X := X) K) a (partner K N b s)) < σ (cut (grid (X := X) K) a s)) :
    donorMax N a = donorMax N s ∧ cutoffCut K N s < a b :=
  activation_of_cut_lt K N b hs hlt (lt_of_not_ge fun hle => not_lt.mpr (hσ hle) h)

end Activation

end Scalar

/-! ## The family instance: KVC's gate-free LOW family -/

section Family

open LowOnly

variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

/-- The non-top donor fields among the complete fields. -/
def donorField : LowOnly.Field P C → Prop
  | .inl d => F.p d ≠ ⊤
  | .inr _ => False

noncomputable instance : DecidablePred (donorField F) := Classical.decPred _

/-- The cutoff field. -/
abbrev cutoffField : LowOnly.Field P C := Sum.inr (Sum.inr ())

theorem cutoffField_not_donor : ¬ donorField F (cutoffField (P := P) (C := C)) := fun h => h

/-- The family's non-top maximum is the donor maximum of the complete profile. -/
theorem maximum_eq_donorMax (S : State P C) :
    F.maximum S = donorMax (donorField F) S.profile := by
  apply le_antisymm
  · unfold LowOnly.Family.maximum LowOnly.nonTopMax
    apply Finset.sup_le
    intro d hd
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hd
    exact le_donorMax (donorField F) S.profile (d := Sum.inl d) hd
  · unfold donorMax
    apply Finset.sup_le
    intro x hx
    have hx' : donorField F x := (Finset.mem_filter.mp hx).2
    rcases x with d | d | d
    · exact LowOnly.le_nonTopMax S.u hx'
    · exact hx'.elim
    · exact hx'.elim

/-- The partner state: only the cutoff is lowered to the frontier, then normalized. -/
def partnerState (S : State P C) : State P C :=
  (⟨S.u, S.v, cutoffCut K (donorField F) S.profile⟩ : State P C).normalize K

theorem partnerState_profile (S : State P C) :
    (partnerState F S).profile =
      partner K (donorField F) (cutoffField (P := P) (C := C)) S.profile := by
  funext d
  unfold partnerState partner
  rw [State.profile_normalize]
  congr 1
  funext e
  rcases e with e | e | e
  · rfl
  · rfl
  · rfl

theorem partnerState_cutoff {S : State P C} (hcan : S.profile ∈
      CanonicalPairedProfiles.inventory (LowOnly.Field P C) K)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) :
    (partnerState F S).b = cutoffCut K (donorField F) S.profile := by
  have h := congrFun (partnerState_profile F S) cutoffField
  change (partnerState F S).b = _ at h
  rw [h]
  exact partner_cutoff K (donorField F) cutoffField hcan hlt

theorem partnerState_mem {S : State P C} (hcan : S.profile ∈
      CanonicalPairedProfiles.inventory (LowOnly.Field P C) K) :
    (partnerState F S).profile ∈ CanonicalPairedProfiles.inventory (LowOnly.Field P C) K := by
  rw [partnerState_profile]
  exact partner_mem K (donorField F) cutoffField hcan

/-- **The partner state is admitted**: lowering the cutoff keeps both original sections and the
root; if the new LOW premise is active the old one was (the frontier bounds the maximum and lies
below the old cutoff), and the old bound dominates the new one; normalization preserves
admission. -/
theorem partnerState_admissible {S : State P C} (hS : F.Admissible K S)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) (hK : 1 ≤ K) :
    F.Admissible K (partnerState F S) := by
  have hm : F.maximum S < S.b := by
    rw [maximum_eq_donorMax]
    exact (donorMax_le_cutoffCut K (donorField F) S.profile).trans_lt hlt
  have hS' : F.Admissible K (⟨S.u, S.v, cutoffCut K (donorField F) S.profile⟩ : State P C) :=
    { lawfulP := hS.lawfulP
      lawfulC := hS.lawfulC
      shared := hS.shared
      futureP := hS.futureP
      futureC := hS.futureC
      cutoff := by
        rw [min_self]
        exact cutoffCut_selfVis K (donorField F) S.profile
      low := fun hj _ d hd => (max_le_max hlt.le le_rfl).trans (hS.low hj hm d hd) }
  exact F.normalize_admissible hK hS'

/-- **Donor-top readback at an active state**: a chart through `K` reading the private owner
and the low source as `⊤` reads every designated donor top as `⊤`, by LOW. -/
theorem donor_top_readback {S : State P C} (hS : F.Admissible K S) (hm : F.maximum S < S.b)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ) (hc : σ (S.v F.gap.c) = ⊤)
    (hr : σ (S.v F.gap.r.1) = ⊤) (d : Cell P.scheme) (hd : F.p d = ⊤) : σ (S.u d) = ⊤ := by
  have hlow := hS.low le_rfl hm d hd
  change max S.b (min (S.v F.gap.c) (extVisibilityReplace (S.v F.gap.r.1) K K)) ≤ S.u d at hlow
  have h1 := hσ.mono ((le_max_right _ _).trans hlow)
  rw [hσ.mono.map_min, hσ.comm_gTop _ le_rfl, hc, hr, extVisibilityReplace_top, min_self] at h1
  exact top_le_iff.mp h1

/-- **Strict comparison at a serving state activates LOW there**: a monotone chart reading the
partner cut strictly below the diagonal cut at an admitted serving profile forces the serving
state's non-top maximum below its cutoff. -/
theorem activation_of_serving {S A : State P C}
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (LowOnly.Field P C) K)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) {σ : ExtOrd → ExtOrd} (hσ : Monotone σ)
    (h : σ (cut (grid (X := LowOnly.Field P C) K) A.profile (partnerState F S).profile) <
      σ (cut (grid (X := LowOnly.Field P C) K) A.profile S.profile)) :
    F.maximum A < A.b := by
  rw [partnerState_profile] at h
  obtain ⟨heq, hab⟩ := activation_of_chart_lt K (donorField F) cutoffField hcan hlt hσ h
  rw [maximum_eq_donorMax, heq]
  exact (donorMax_le_cutoffCut K (donorField F) S.profile).trans_lt hab

/-- **The separator readback**: at an admitted serving state whose chart reads the partner cut
strictly below the diagonal cut and reads the private owner and low source as `⊤`, every
designated donor top reads `⊤`. -/
theorem serving_readback {S A : State P C} (hA : F.Admissible K A)
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (LowOnly.Field P C) K)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop K) σ)
    (h : σ (cut (grid (X := LowOnly.Field P C) K) A.profile (partnerState F S).profile) <
      σ (cut (grid (X := LowOnly.Field P C) K) A.profile S.profile))
    (hc : σ (A.v F.gap.c) = ⊤) (hr : σ (A.v F.gap.r.1) = ⊤) (d : Cell P.scheme)
    (hd : F.p d = ⊤) : σ (A.u d) = ⊤ :=
  donor_top_readback F hA (activation_of_serving F hcan hlt hσ.mono h) hσ hc hr d hd

end Family

end

end VaughtConjecture.Knight.LowSeparator

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyActualState
section _Consolidated_006

/-! # An active LOW state below a limit stage

Two lawful, literally shared original sections, with the donor equal to the
family's designated labelling, have a stage-bounded active state. The cutoff
is constructed above the rounded non-top donor maximum and below the stage.
Admission is proved at every grade, not transported upward from a catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyActualState
open Transform Value ExtOrd CappedDonor LowOnly LowSeparator
noncomputable section

/-- A proper visible value strictly above any value below a limit stage. -/
theorem exists_visible_above {α : LimitStage} (K : ℕ) {x : ExtOrd}
    (hx : x < ofOrd α.1) :
    ∃ b : ExtOrd, SelfVis K b ∧ x < b ∧ b < ofOrd α.1 := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · refine ⟨ofOrd ((K + 1 : ℕ) : Ordinal.{0}), ?_, bot_lt_ofOrd _, ?_⟩
    · simpa only [zero_add] using
        (FiniteCoverReceiving.selfVis_ofOrd_add_nat 0 (K + 1)).mono (Nat.le_succ K)
    · exact ofOrd_lt_ofOrd.mpr (by
        simpa only [zero_add] using FiniteCoverReceiving.add_nat_lt_limitStage (α := α) α.2.pos (K
          + 1))
  · exact (not_top_lt hx).elim
  · refine ⟨ofOrd (ν + ((K + 1 : ℕ) : Ordinal.{0})),
      (FiniteCoverReceiving.selfVis_ofOrd_add_nat ν (K + 1)).mono (Nat.le_succ K), ?_, ?_⟩
    · exact ofOrd_lt_ofOrd.mpr (lt_add_of_pos_right ν (by positivity))
    · exact ofOrd_lt_ofOrd.mpr (FiniteCoverReceiving.add_nat_lt_limitStage (ofOrd_lt_ofOrd.mp hx) _)

variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

/-- The cutoff does not contribute to the designated non-top donor maximum. -/
theorem cutoffCut_actual (v : Cell C.scheme → ExtOrd) (b : ExtOrd) :
    cutoffCut K (donorField F) (State.profile (⟨F.p, v, b⟩ : State P C)) =
      cutoffCut K (donorField F) (State.profile (⟨F.p, v, ⊥⟩ : State P C)) := by
  unfold cutoffCut
  congr 1
  apply donorMax_congr
  intro d hd
  rcases d with d | d | d
  · rfl
  · exact hd.elim
  · exact hd.elim

/-- Construct the active state, with all original proper fields and the cutoff
below the stage. This uses only the two original lawful labellings. -/
theorem exists_active {α : LimitStage} (v : Cell C.scheme → ExtOrd)
    (hv : RespectsSemantics C.rows v) (hshared : F.root.Shared F.p v)
    (hpbound : ∀ d, F.p d ≠ ⊤ → F.p d < ofOrd α.1)
    (hvbound : ∀ d, v d ≠ ⊤ → v d < ofOrd α.1) :
    ∃ b : ExtOrd,
      b < ofOrd α.1 ∧
      (∀ j, F.Admissible j (⟨F.p, v, b⟩ : State P C)) ∧
      cutoffCut K (donorField F) (State.profile (⟨F.p, v, b⟩ : State P C)) < b ∧
      ∀ f, (State.profile (⟨F.p, v, b⟩ : State P C)) f ≠ ⊤ →
        (State.profile (⟨F.p, v, b⟩ : State P C)) f < ofOrd α.1 := by
  classical
  let S₀ : State P C := ⟨F.p, v, ⊥⟩
  have hm : donorMax (donorField F) S₀.profile < ofOrd α.1 := by
    apply (Finset.sup_lt_iff (bot_lt_ofOrd _)).mpr
    intro f hf
    have hd := (Finset.mem_filter.mp hf).2
    rcases f with d | d | d
    · exact hpbound d hd
    · exact hd.elim
    · exact hd.elim
  have hcut : cutoffCut K (donorField F) S₀.profile < ofOrd α.1 :=
    evr_lt_of_lt_limit (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)) hm K K
  obtain ⟨b, hbvis, hactive, hb⟩ := exists_visible_above K hcut
  refine ⟨b, hb, ?_, (cutoffCut_actual F v b).trans_lt hactive, ?_⟩
  · intro j
    exact
      { lawfulP := F.p_lawful.toBelow _
        lawfulC := hv.toBelow _
        shared := hshared
        futureP := fun d _ => SelfVis.mono (show SelfVis (P.scheme.grade d) (F.p d)
          from (F.p_lawful.orderly d).symm) (P.scheme.grade_pos d)
        futureC := fun d _ => SelfVis.mono (show SelfVis (C.scheme.grade d) (v d)
          from (hv.orderly d).symm) (C.scheme.grade_pos d)
        cutoff := hbvis.mono (min_le_right _ _)
        low := fun _ _ d hd => le_top.trans_eq hd.symm }
  · intro f hf
    rcases f with d | d | d
    · exact hpbound d hf
    · exact hvbound d hf
    · exact hb

end
end VaughtConjecture.Knight.LowOnlyActualState

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LowOnlySupplement
section _Consolidated_007

/-! # Two supplementary lemmas on the LOW-only family

Both are consequences of the existing family; neither discharges the admissibility of a serving
profile, and nothing about the cutoff, the non-top maximum, the source gap, or the future fields
is weakened or removed.

* **Projection** (`project`): every compatible pair of lawful current sections of the two original
  schemes, literally equal on the current common root, is the current projection of an admitted
  state with cutoff bottom and every future field bottom.  The LOW clause is vacuous because the
  cutoff is bottom, so this records only that LOW imposes no restriction on the current
  projection; it says nothing about the admissibility of any serving profile with a positive
  cutoff.
* **Conditional selected-controller readback** (`Certified`, `certified_of_admissible`,
  `certified_readback`): the readback calculation of `donor_top_readback` uses only the inequality
  `e ≤ evr (u d) K K` at each donor top, where `e` is the private frontier.  That inequality is
  isolated as an explicit certificate on a state; an admitted state whose LOW clause is active
  carries it (`certified_of_admissible`), and a chart reading the owner and low source as top
  reads every donor top as top from the certificate alone (`certified_readback`).  The
  certificate is a hypothesis of the readback, not a conclusion about serving profiles.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.LowSeparator

open Transform Value ExtOrd AmalgamationPlan CappedDonor SharpWitnessComposition LowOnly

variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

section Projection

/-- **Current-boundary projection.**  Lawful current sections `u`, `v` of the two original
schemes, literally equal on the current common root, are the current projection of an admitted
state with cutoff `⊥` and every future field `⊥` (`FutureEq` with the zero state). -/
theorem project {j : ℕ} {u : P.scheme.below (effC n j) → ExtOrd}
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (hface : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a))) :
    ∃ S : State P C, F.Admissible j S ∧ S.lowerP j = u ∧ S.lowerC j = v ∧ S.b = ⊥ ∧
      (Family.zero : State P C).FutureEq j S :=
  ⟨(Family.zero : State P C).replace u v ⊥,
    ⟨(F.zero_admissible j).toSource.replace F hu hv ⊥ hface, selfVis_bot _,
      fun _ hm => (not_lt_bot hm).elim⟩,
    State.replace_lowerP _ _ _ _, State.replace_lowerC _ _ _ _, rfl,
    State.replace_future _ _ _ _⟩

end Projection

section Certificate

/-- **The readback certificate of a state**: at every donor top the private frontier
`min (v c) (evr (v r) K K)` lies below the `K`-replacement of the donor-top source.  This is
exactly what the readback calculation consumes; the LOW clause of an admitted state supplies the
stronger `max b e ≤ u d`. -/
def Certified (S : State P C) : Prop :=
  ∀ d, F.p d = ⊤ →
    min (S.v F.gap.c) (extVisibilityReplace (S.v F.gap.r.1) K K) ≤
      extVisibilityReplace (S.u d) K K

/-- An admitted state whose LOW clause is active is certified. -/
theorem certified_of_admissible {S : State P C} (hS : F.Admissible K S)
    (hm : F.maximum S < S.b) : Certified F S := by
  intro d hd
  have hlow := hS.low le_rfl hm d hd
  change max S.b (min (S.v F.gap.c) (extVisibilityReplace (S.v F.gap.r.1) K K)) ≤ S.u d at hlow
  exact ((le_max_right _ _).trans hlow).trans (TopSupport.le_evr_self _ _)

/-- **Conditional selected-controller readback**: a chart reading the owner and the low source of
a certified state as top reads every donor top as top.  The certificate is a hypothesis; nothing
here shows that a serving profile is admitted. -/
theorem certified_readback {S : State P C} (hS : Certified F S) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop K) σ) (hc : σ (S.v F.gap.c) = ⊤) (hr : σ (S.v F.gap.r.1) = ⊤)
    (d : Cell P.scheme) (hd : F.p d = ⊤) : σ (S.u d) = ⊤ := by
  have h1 := hσ.mono (hS d hd)
  rw [hσ.mono.map_min, hσ.comm_gTop _ le_rfl, hσ.comm_gTop _ le_rfl, hc, hr,
    extVisibilityReplace_top, min_self] at h1
  by_contra hne
  exact TopSupport.evr_ne_top hne K K (top_le_iff.mp h1)

/-- `donor_top_readback` is the composite of the two lemmas above. -/
theorem donor_top_readback' {S : State P C} (hS : F.Admissible K S) (hm : F.maximum S < S.b)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ) (hc : σ (S.v F.gap.c) = ⊤)
    (hr : σ (S.v F.gap.r.1) = ⊤) (d : Cell P.scheme) (hd : F.p d = ⊤) : σ (S.u d) = ⊤ :=
  certified_readback F (certified_of_admissible F hS hm) hσ hc hr d hd

end Certificate

end VaughtConjecture.Knight.LowSeparator

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.LowSeparatorRank
section _Consolidated_008

/-! # The LOW separator on the rank ladder (grade `K = 1`)

The grade-one regime of newapproach19 new45 §5, kept distinct from the paired-slot regime: the
grade-one base is the actual long rank ladder (`SupportLadderRows`), whose anchors are rank
profiles (`LadderScalarRendering.fieldRank`) and whose spare tips are `SupportLadderRows.leaf`.
No paired-profile leaf is identified with a ladder tip.

* **The rank partner** (`rankPartner`): lower only the cutoff to the non-top maximum `M(s)` and
  re-rank.  Its cutoff rank is `k := rank_s(M(s))` (`rankPartner_cutoff`; `k = 0` for a bottom
  maximum), it agrees with `s`'s rank profile through `k` (`rankPartner_agree`, ties and future
  fields included since ranks are over the complete field type), and the **common rank cut** is
  exactly `k` (`cut_rankPartner`).
* **Strict comparison activates LOW** (`activation_of_cut_lt`, `activation_of_source`): a rank
  profile `a` with `Δ(a, t) < Δ(a, ŝ)` has `Δ(a, t) = k < Δ(a, ŝ)`, so every non-top donor rank
  is at most `k` and the cutoff rank exceeds `k`; for the actual source `a'` with ranks `a`,
  every non-top donor field lies strictly below the cutoff: `M(a') < a' b`.
* **The two-spare-tip separator on the actual ladder** (`ladder_separator`,
  `ladder_readback`): a lawful ladder section reading the partner's tip strictly below `s`'s tip
  is served by one anchor with a positive monotone table (`Lawful.exists_shape`); the tip
  readings are the table at the two common rank cuts, so LOW is active at the serving source,
  and a monotone rank table reading the private owner and low source as `⊤` reads every
  designated donor top as `⊤` (`readout_image`).
* **The selected readings** (`render_tip_partner`, `render_tip_self`): the ceiling-filled
  rendering of `s` reads the partner's tip at `M(s)` and its own tip at the ceiling, a strict
  comparison whenever the ceiling exceeds the cutoff.

The family section instantiates the activation and readback on KVC's `LowOnly.Family` at
`K = 1`.  No physical installation, bountifulness or model application is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowSeparatorRank

open Transform Value ExtOrd LadderScalarRendering FiniteProfileControllers SupportLadderRows
  LowSeparator

noncomputable section

section Scalar

variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N] (b : X)

/-- The rank partner: only the cutoff is lowered, to the non-top maximum. -/
def rankPartner [DecidableEq X] (s : X → ExtOrd) : X → ExtOrd :=
  Function.update s b (donorMax N s)

theorem rankPartner_apply_self [DecidableEq X] (s : X → ExtOrd) :
    rankPartner N b s b = donorMax N s := Function.update_self b _ s

theorem rankPartner_apply_of_ne [DecidableEq X] (s : X → ExtOrd) {d : X} (hdb : d ≠ b) :
    rankPartner N b s d = s d := Function.update_of_ne hdb _ s

/-- The cutoff rank of the partner: the rank of the non-top maximum in `s`. -/
def rankCut (s : X → ExtOrd) : ℕ := LadderScalarRendering.rank (values s) (donorMax N s)

theorem donorMax_mem_values {s : X → ExtOrd} (hne : donorMax N s ≠ ⊥) :
    donorMax N s ∈ values s := by
  rcases donorMax_cases N s with h | ⟨d, -, hd⟩
  · exact absurd h hne
  · exact mem_values.mpr ⟨hne, d, hd⟩

theorem rankCut_le (s : X → ExtOrd) : rankCut N s ≤ Fintype.card X :=
  (rank_le_card _ _).trans (values_card_le s)

variable {s : X → ExtOrd} (hlt : donorMax N s < s b)

include hlt in
theorem sb_mem_values : s b ∈ values s :=
  mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hlt), b, rfl⟩

include hlt in
theorem rankCut_lt_cutoff : rankCut N s < fieldRank s b :=
  rank_strict (sb_mem_values N b hlt) hlt

section Partner

variable [DecidableEq X]

include hlt in
/-- Below the old cutoff, the partner's inventory is `s`'s. -/
theorem values_rankPartner_below :
    ∀ y, y < s b → (y ∈ values (rankPartner N b s) ↔ y ∈ values s) := by
  intro y hy
  rw [mem_values, mem_values]
  constructor
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, ?_⟩
    by_cases hdb : d = b
    · rw [hdb, rankPartner_apply_self N b] at hd
      obtain ⟨_, e, he⟩ := mem_values.mp (donorMax_mem_values N (hd ▸ hz))
      exact ⟨e, he.trans hd⟩
    · rw [rankPartner_apply_of_ne N b s hdb] at hd
      exact ⟨d, hd⟩
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, ?_⟩
    by_cases hdb : d = b
    · subst hdb
      exact absurd (hd ▸ hy) (lt_irrefl _)
    · exact ⟨d, by rw [rankPartner_apply_of_ne N b s hdb]; exact hd⟩

include hlt in
/-- **The partner's cutoff rank is `k`.** -/
theorem rankPartner_cutoff : fieldRank (rankPartner N b s) b = rankCut N s := by
  unfold fieldRank rankCut
  rw [rankPartner_apply_self N b]
  exact rank_congr_below (values_rankPartner_below N b hlt) hlt

include hlt in
/-- **Rank-prefix agreement through `k`**, on every complete field. -/
theorem rankPartner_agree :
    Agree (fieldRank s) (fieldRank (rankPartner N b s)) (rankCut N s) := by
  intro d
  by_cases hdb : d = b
  · rw [hdb, rankPartner_cutoff N b hlt, min_self,
      min_eq_right (rankCut_lt_cutoff N b hlt).le]
  · unfold fieldRank
    rw [rankPartner_apply_of_ne N b s hdb]
    by_cases hsd : s d < s b
    · rw [rank_congr_below (values_rankPartner_below N b hlt) hsd]
    · have h1 : rankCut N s ≤ LadderScalarRendering.rank (values s) (s d) :=
        (rankCut_lt_cutoff N b hlt).le.trans (rank_mono _ (not_lt.mp hsd))
      have h2 : rankCut N s ≤ LadderScalarRendering.rank (values (rankPartner N b s)) (s d) := by
        have h := rank_mono (values (rankPartner N b s)) (hlt.le.trans (not_lt.mp hsd))
        have hk : LadderScalarRendering.rank (values (rankPartner N b s)) (donorMax N s) =
            rankCut N s := by
          have := rankPartner_cutoff N b hlt
          unfold fieldRank at this
          rw [rankPartner_apply_self N b] at this
          exact this
        rw [← hk]
        exact h
      rw [min_eq_right h1, min_eq_right h2]

include hlt in
/-- **The common rank cut is `k`.** -/
theorem cut_rankPartner {H : ℕ} (hH : Fintype.card X ≤ H) :
    cut H (fieldRank s) (fieldRank (rankPartner N b s)) = rankCut N s := by
  apply le_antisymm
  · apply le_of_not_gt
    intro hgt
    have hag := agree_cut H (fieldRank s) (fieldRank (rankPartner N b s)) b
    rw [rankPartner_cutoff N b hlt, min_eq_left hgt.le] at hag
    have h1 := rankCut_lt_cutoff N b hlt
    have : rankCut N s <
        min (fieldRank s b) (cut H (fieldRank s) (fieldRank (rankPartner N b s))) :=
      lt_min h1 hgt
    omega
  · exact le_cut ((rankCut_le N s).trans hH) (rankPartner_agree N b hlt)

include hlt in
/-- The ultrametric identity on rank cuts: a strict comparison pins the partner cut at `k`. -/
theorem cut_rankPartner_eq_of_lt {H : ℕ} (hH : Fintype.card X ≤ H) {a : X → ℕ}
    (h : cut H a (fieldRank (rankPartner N b s)) < cut H a (fieldRank s)) :
    cut H a (fieldRank (rankPartner N b s)) = rankCut N s ∧
      rankCut N s < cut H a (fieldRank s) := by
  have hst := cut_rankPartner N b hlt hH
  have h1 := cut_triangle H a (fieldRank s) (fieldRank (rankPartner N b s))
  have h2 := cut_triangle H (fieldRank s) a (fieldRank (rankPartner N b s))
  rw [hst] at h1 h2
  rw [cut_symm H (fieldRank s) a] at h2
  omega

include hlt in
/-- **Strict comparison activates LOW at the rank level**: every non-top donor rank of the
serving profile is at most `k`, and its cutoff rank exceeds `k`. -/
theorem activation_of_cut_lt {H : ℕ} (hH : Fintype.card X ≤ H) {a : X → ℕ}
    (h : cut H a (fieldRank (rankPartner N b s)) < cut H a (fieldRank s)) :
    (∀ d, N d → a d ≤ rankCut N s) ∧ rankCut N s < a b := by
  obtain ⟨-, hu⟩ := cut_rankPartner_eq_of_lt N b hlt hH h
  have hag := agree_cut H a (fieldRank s)
  refine ⟨fun d hd => ?_, ?_⟩
  · have hsd : fieldRank s d ≤ rankCut N s := rank_mono _ (le_donorMax N s hd)
    have := hag d
    omega
  · have := hag b
    have hb := rankCut_lt_cutoff N b hlt
    omega

end Partner

/-- **Activation at the actual source**: a source whose rank profile has every non-top donor
rank at most `k` and cutoff rank above `k` has its non-top maximum strictly below its cutoff. -/
theorem activation_of_source {k : ℕ} (a : X → ExtOrd)
    (hlow : ∀ d, N d → fieldRank a d ≤ k) (hb : k < fieldRank a b) :
    donorMax N a < a b := by
  have hab : ⊥ < a b := by
    apply bot_lt_iff_ne_bot.mpr
    intro hz
    have : fieldRank a b = 0 := by
      unfold fieldRank
      rw [hz]
      exact rank_bot (bot_not_values a)
    omega
  apply (Finset.sup_lt_iff hab).mpr
  intro d hd
  have hd' : N d := (Finset.mem_filter.mp hd).2
  by_contra hn
  have := rank_mono (values a) (not_lt.mp hn)
  have := hlow d hd'
  unfold fieldRank at *
  omega

end Scalar

/-! ## The two-spare-tip separator on the actual ladder -/

section Ladder

variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N] (b : X)
  {Q : Type*} [Finite Q] {H : ℕ} (profile : Q → X → ℕ)
  (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
  (src : Q → X → ExtOrd) (hsrc : ∀ a, profile a = fieldRank (src a))

include hbound hH hsrc in
/-- **The separator**: a lawful ladder section reading the partner's tip strictly below the
selected anchor's tip is served by an anchor whose source satisfies `M(a') < a' b`. -/
theorem ladder_separator [DecidableEq X] [Nonempty Q] {s : X → ExtOrd} (hlt : donorMax N s < s b)
    (hHX : Fintype.card X ≤ H) {qs qt : Q} (hqs : src qs = s) (hqt : src qt = rankPartner N b s)
    {q : Point H X Q → ExtOrd} (hq : Lawful profile q)
    (hcmp : q (leaf hH qt) < q (leaf hH qs)) :
    ∃ (a : Q) (g : ℕ → ExtOrd), Monotone g ∧ (∀ v, q v = image profile a g v) ∧
      donorMax N (src a) < src a b := by
  obtain ⟨a, g, hg, -, -, he⟩ := hq.exists_shape hbound hH
  refine ⟨a, g, hg, he, ?_⟩
  have hcut : cut H (profile a) (profile qt) < cut H (profile a) (profile qs) := by
    apply lt_of_not_ge
    intro hle
    have := hg hle
    rw [he, he, image, image, index_leaf, index_leaf] at hcmp
    exact absurd hcmp (not_lt.mpr this)
  rw [hsrc qt, hsrc qs, hqt, hqs, hsrc a] at hcut
  obtain ⟨hlow, hb⟩ := activation_of_cut_lt N b hlt hHX hcut
  exact activation_of_source N b (src a) hlow hb

omit [DecidablePred N] in
include hbound hsrc in
/-- **Donor-top readback on the ladder**: for a section rendered by a monotone table on an
anchor whose source satisfies the LOW bound, top readouts at the private owner and low source
force top readouts at every designated donor top. -/
theorem ladder_readback {a : Q} {g : ℕ → ExtOrd} (hg : Monotone g)
    {q : Point H X Q → ExtOrd} (he : ∀ v, q v = image profile a g v)
    {T : X → Prop} {c r : X}
    (hlow : ∀ d, T d → min (src a c) (src a r) ≤ src a d)
    (hc : readout q c = ⊤) (hr : readout q r = ⊤) (d : X) (hd : T d) : readout q d = ⊤ := by
  have hq : q = image profile a g := funext he
  subst hq
  rw [readout_image hbound a hg, hsrc] at hc hr ⊢
  have key : min (src a c) (src a r) ≤ src a d := hlow d hd
  rcases min_choice (src a c) (src a r) with h | h
  · rw [h] at key
    have h1 : g (fieldRank (src a) c) ≤ g (fieldRank (src a) d) := hg (rank_mono _ key)
    rw [hc] at h1
    exact top_le_iff.mp h1
  · rw [h] at key
    have h1 : g (fieldRank (src a) r) ≤ g (fieldRank (src a) d) := hg (rank_mono _ key)
    rw [hr] at h1
    exact top_le_iff.mp h1

end Ladder

/-! ## The selected rendered readings -/

section Selected

variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N] (b : X)
  {Q : Type*} [Finite Q] {H : ℕ} (profile : Q → X → ℕ) (hH : 0 < H)

omit [Finite Q] in
include hH in
/-- The rendering of `s` reads the partner's tip at the non-top maximum. -/
theorem render_tip_partner [DecidableEq X] {s : X → ExtOrd} (hlt : donorMax N s < s b)
    (hHX : Fintype.card X ≤ H) {qs qt : Q} (hqs : profile qs = fieldRank s)
    (hqt : profile qt = fieldRank (rankPartner N b s)) (C : ExtOrd) :
    render profile qs s C (leaf hH qt) = donorMax N s := by
  unfold render
  rw [image, index_leaf, hqs, hqt, cut_rankPartner N b hlt hHX]
  by_cases hM : donorMax N s = ⊥
  · unfold rankCut
    rw [hM, rank_bot (bot_not_values s), level_zero]
  · exact level_rank (donorMax_mem_values N hM) C

omit [DecidablePred N] [Finite Q] in
include hH in
/-- The rendering of `s` reads its own tip at the ceiling. -/
theorem render_tip_self (s : X → ExtOrd) (hHX : Fintype.card X < H) (qs : Q) (C : ExtOrd) :
    render profile qs s C (leaf hH qs) = C := by
  classical
  unfold render
  rw [image, index_leaf, cut_refl, LadderScalarRendering.level,
    ite_eq_left ((values_card_le s).trans_lt hHX)]

end Selected

/-! ## The family instance at `K = 1` -/

section Family

open LowOnly

variable {n : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C 1)

/-- At grade one, the LOW bound of an active admitted state is the plain minimum of the private
owner and low source. -/
theorem low_min_le {A : State P C} (hA : F.Admissible 1 A) (hm : F.maximum A < A.b)
    (d : Cell P.scheme) (hd : F.p d = ⊤) : min (A.v F.gap.c) (A.v F.gap.r.1) ≤ A.u d := by
  have hlow := hA.low le_rfl hm d hd
  change max A.b (min (A.v F.gap.c) (extVisibilityReplace (A.v F.gap.r.1) 1 1)) ≤ A.u d at hlow
  have hvis : SelfVis 1 (A.v F.gap.r.1) := by
    have h := (hA.lawfulC.orderly (CellScheme.below.mono (F.gap.domLe le_rfl) F.gap.r)).symm
    change SelfVis (C.scheme.grade F.gap.r.1) (A.v F.gap.r.1) at h
    exact h.mono (C.scheme.grade_pos _)
  rw [evr_eq_self_of_selfVis hvis] at hlow
  exact (le_max_right _ _).trans hlow

/-- **The rank-ladder separator on the family**: anchors are the rank profiles of admitted
sources; a lawful section reading the partner's tip strictly below the selected tip is served by
an active source, and top readouts at the private owner and low source force top readouts at
every designated donor top. -/
theorem family_ladder_readback {Q : Type*} [Finite Q] [Nonempty Q] {H : ℕ}
    (profile : Q → LowOnly.Field P C → ℕ) (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
    (hHX : Fintype.card (LowOnly.Field P C) ≤ H) (src : Q → State P C)
    (hadm : ∀ a, F.Admissible 1 (src a)) (hsrc : ∀ a, profile a = fieldRank (src a).profile)
    {S : State P C} (hlt : donorMax (donorField F) S.profile < S.b) {qs qt : Q}
    (hqs : (src qs).profile = S.profile)
    (hqt : (src qt).profile = rankPartner (donorField F) cutoffField S.profile)
    {q : Point H (LowOnly.Field P C) Q → ExtOrd} (hq : Lawful profile q)
    (hcmp : q (leaf hH qt) < q (leaf hH qs))
    (hc : readout q (Sum.inr (Sum.inl F.gap.c)) = ⊤)
    (hr : readout q (Sum.inr (Sum.inl F.gap.r.1)) = ⊤) (d : Cell P.scheme) (hd : F.p d = ⊤) :
    readout q (Sum.inl d) = ⊤ := by
  obtain ⟨a, g, hg, he, hact⟩ := ladder_separator (donorField F) cutoffField profile hbound hH
    (fun a => (src a).profile) hsrc hlt hHX hqs hqt hq hcmp
  have hm : F.maximum (src a) < (src a).b := by
    rw [maximum_eq_donorMax]
    exact hact
  exact ladder_readback profile hbound (fun a => (src a).profile) hsrc hg he
    (T := fun x => ∃ e, x = Sum.inl e ∧ F.p e = ⊤) (c := Sum.inr (Sum.inl F.gap.c))
    (r := Sum.inr (Sum.inl F.gap.r.1))
    (fun x hx => by
      obtain ⟨e, rfl, he'⟩ := hx
      exact low_min_le F (hadm a) hm e he')
    hc hr (Sum.inl d) ⟨d, rfl, hd⟩

end Family

end

end VaughtConjecture.Knight.LowSeparatorRank

end

end _Consolidated_008
