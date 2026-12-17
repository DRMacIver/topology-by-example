/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer058
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer101
public import VaughtConjecture.Layer105
public import VaughtConjecture.Layer111

/-!
# `VaughtConjecture.Layer116`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedDonorDecoderStage
section _Consolidated_001

/-! # Selected-decoder support and the stage bound

Exact readback of the original fields does not bound the *auxiliary* labels of a selected
display: the decoder is also applied to unused grid points and to the terminal region.  The
strengthened terminal insertion (`Admitted.exists_terminal'`) sends **every** value to one
supported by the original field vector with bottom and top allowed
(`OrbitPrefixSupport.Supported N {⊤} a`).  This file derives the stage bound from that support:

* `supported_lt_limit`: at a limit `λ`, a value supported by a vector whose proper entries lie
  below `λ` and by a set whose non-top members lie below `λ` is itself below `λ` unless it is top
  (replacement never crosses a limit, `evr_lt_of_lt_limit`).
* `bottom_supply_lt_stage`: at a nonzero limit stage `α`, if every proper original field of the
  bottom-cap supply is below `α`, every proper decoded value is below `α` — unused grid points
  and the terminal region included, gate-off sources included.

No model-side receiving wrapper is introduced.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

/-- A supported value below a limit: replacement never crosses the limit, and the supporting set
is below it apart from top. -/
theorem supported_lt_limit {X : Type*} {K : ℕ} {l : Ordinal.{0}} (hl : limitPart l = l)
    {S : Set ExtOrd} (hS : ∀ z ∈ S, z ≠ ⊤ → z < ofOrd l) {a : X → ExtOrd}
    (ha : ∀ f, a f ≠ ⊤ → a f < ofOrd l) {x : ExtOrd}
    (hx : OrbitPrefixSupport.Supported K S a x) (hne : x ≠ ⊤) : x < ofOrd l := by
  rcases hx with rfl | hS' | ⟨f, i, -, rfl⟩
  · exact bot_lt_ofOrd _
  · exact hS x hS' hne
  · by_cases hf : a f = ⊤
    · rw [hf, extVisibilityReplace_top] at hne
      exact absurd rfl hne
    · exact evr_lt_of_lt_limit hl (ha f hf) K i

/-- The bound for values supported by the original vector with only top added. -/
theorem supported_top_lt_limit {X : Type*} {K : ℕ} {l : Ordinal.{0}} (hl : limitPart l = l)
    {a : X → ExtOrd} (ha : ∀ f, a f ≠ ⊤ → a f < ofOrd l) {x : ExtOrd}
    (hx : OrbitPrefixSupport.Supported K ({⊤} : Set ExtOrd) a x) (hne : x ≠ ⊤) :
    x < ofOrd l :=
  supported_lt_limit hl (fun _ hz hz' => absurd (Set.mem_singleton_iff.mp hz) hz') ha hx hne

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- **The stage bound of the bottom-cap selected display.**  At a nonzero limit stage `α`, the
bottom-cap private supply's decoder sends every value whose original fields are proper and below
`α` to a value below `α`, unless it is top: unused grid points and the terminal region included,
the gate off. -/
theorem bottom_supply_lt_stage (α : LimitStage) {v₁ : C.scheme.below (effC J N) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁) :
    ∃ a : Field P C → ExtOrd, R.Admitted a ∧
      (∀ d : C.scheme.below (effC J N), a (.priv d.1) = v₁ d) ∧ a .gate = ⊥ ∧
      ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
        PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
        ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
          (∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f) ∧
          ((∀ f, a f ≠ ⊤ → a f < ofOrd α.1) → ∀ x, δ x ≠ ⊤ → δ x < ofOrd α.1) := by
  obtain ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread, hsupp⟩ := bottom_supply' (R := R) hv₁
  refine ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread, fun ha x hne => ?_⟩
  exact supported_top_lt_limit (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)) ha (hsupp x) hne

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthSupportedRepair
section _Consolidated_002

/-! # Supported growth catalogue insertion

The terminal-block and protected-grid calculations are adapted from
`LowOnlyTerminalSupport` and `LowOnlySupportedRepair`; their admission step is
the independently proved growth `Admitted.map`, not the LOW fibre. Top-valued
inputs are first capped above the entire protected prefix, then the whole fresh
terminal block is collapsed. No physical renderer lawfulness is assumed or claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CanonicalPairedInverse
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  {j B : ℕ}

namespace State

def freshFloor (S : State DA DQ) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h (PairedSlotEncoding.values S.profile)).sup id + 1)

theorem freshFloor_limit (S : State DA DQ) (h : Ordinal.{0}) :
    limitPart (S.freshFloor h) = S.freshFloor h := limitPart_omega0_mul _

theorem lt_freshFloor (S : State DA DQ) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h (PairedSlotEncoding.values S.profile)) : a < S.freshFloor h := by
  unfold freshFloor
  set m := (insert h (PairedSlotEncoding.values S.profile)).sup id
  exact (Order.lt_add_one_iff.mpr (Finset.le_sup (f := id) ha)).trans_le
    (Ordinal.le_mul_right (m + 1) Ordinal.omega0_pos)

theorem profile_lt_freshFloor (S : State DA DQ) (h : Ordinal.{0}) (d : Field DA DQ) :
    S.profile d < ofOrd (S.freshFloor h) ∨ S.profile d = ⊤ := by
  rcases ExtOrd.cases (S.profile d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact S.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨d, ha⟩))

end State

variable (X : RelativeData DA semA DQ semQ)

/-- Literal-top insertion with all-output support, including unused decoder
arguments. The fresh terminal block need not lie below the final model stage. -/
theorem terminal_insertion_supported {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) (h : Ordinal.{0}) :
    ∃ S₀ Q : State DA DQ, Admitted X j S₀ ∧ (∀ d, S₀.profile d ≠ ⊤) ∧
      S.CapEq (ofOrd h) S₀ ∧ Q = S₀.normalize j ∧ Admitted X j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j ∧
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
  have hS₀ : Admitted X j S₀ :=
    hS.map X (capWitness hβvis hβbot) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : S.CapEq (ofOrd h) S₀ := by
    intro d
    rw [State.profile_map, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _)).le).trans hlβ)]
  refine ⟨S₀, S₀.normalize j, hS₀, hproper, hprefix, rfl,
    normalize_admitted X hj hS₀, normalize_inventory j hproper, ?_⟩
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
theorem exists_supported_decoder {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) :
    ∃ Q : State DA DQ, Admitted X j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ d, δ (Q.profile d) = S.profile d) ∧
        (∀ d, δ (Q.profile d) = ⊥ → Q.profile d = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) S.profile (δ x) := by
  obtain ⟨S₀, Q, _, _, hcap, hQeq, hQ, hcanon, δ, hδ, hread, hsupp⟩ :=
    terminal_insertion_supported X hj hS 0
  refine ⟨Q, hQ, hcanon, δ, hδ, hread, ?_, hsupp⟩
  intro d hd
  have hSd : S.profile d = ⊥ := (hread d).symm.trans hd
  have he := hcap d
  rw [hSd, min_bot_left] at he
  have hS₀ : S₀.profile d = ⊥ := (min_eq_bot.mp he).resolve_right (ofOrd_ne_bot 0)
  rw [hQeq, State.profile_normalize]
  exact (PairedSlotEncoding.normalize_bot_iff j S₀.profile d).mpr hS₀

/-- Constructed source repair, including protected unused grid endpoints. -/
structure ProtectedRepair (a : Field DA DQ → ExtOrd) (S : State DA DQ) (j B : ℕ) where
  encoded : State DA DQ
  admitted : Admitted X j encoded
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j
  prefix_eq : ∀ d, min (encoded.profile d) (grid j B) = min (a d) (grid j B)
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ d, decoder (encoded.profile d) = S.profile d
  grid_fixed : ∀ b < B, decoder (grid j b) = grid j b
  reaches : grid j B ≤ decoder (grid j B)
  boundary_fixed : ∀ d, a d < grid j B → decoder (a d) = a d

/-- Properize above the cut, use the supported inverse, then collapse the whole
terminal block. Literal top does not sacrifice any protected grid point. -/
theorem exists_protected_repair (hj : 1 ≤ j) {a : Field DA DQ → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j)
    {S : State DA DQ} (hS : Admitted X j S)
    (hag : ∀ d, min (a d) (grid j B) = min (S.profile d) (grid j B)) :
    Nonempty (ProtectedRepair X a S j B) := by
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
  have hV : Admitted X j V :=
    hS.map X (capWitness hβ (ofOrd_ne_bot _)) hj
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
    exact CanonicalPairedProfiles.normalize_cap (Field DA DQ) j ha hagV d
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
    admitted := normalize_admitted X hj hV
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
theorem ProtectedRepair.orbit_fixed {a : Field DA DQ → ExtOrd} {S : State DA DQ}
    (r : ProtectedRepair X a S j B) (d : Field DA DQ) (hd : a d < grid j B)
    {k i : ℕ} (hk : k ≤ j) (hi : i ≤ k) :
    r.decoder (extVisibilityReplace (a d) k i) = extVisibilityReplace (a d) k i := by
  rw [r.witness.clause5 _ k (by rw [gTop_of_le hk]; exact le_top) i hi,
    r.boundary_fixed d hd]

/-- Source-level active private repair, followed by insertion into the same
fixed catalogue and a protected decoder. No admitted replacement is supplied.
The native grid cut here is not an arbitrary external physical comparison cap. -/
theorem private_protected_repair (hj : 1 ≤ j) (hN : X.req.N ≤ j)
    {S : State DA DQ} (hS : Admitted X j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j)
    {p : DA.below (A, j) → ExtOrd} (hp : RespectsSemanticsBelow semA (A, j) p)
    (hag : ∀ d, min (p d) (grid j B) = min (S.privateValues d.1) (grid j B)) :
    ∃ T : State DA DQ, Admitted X j T ∧
      (∀ d : DA.below (A, j), T.privateValues d.1 = p d) ∧
      S.CapEq (grid j B) T ∧
      (∀ d, j < DA.grade d → T.privateValues d = S.privateValues d) ∧
      Nonempty (ProtectedRepair X S.profile T j B) := by
  obtain ⟨T, hT, hread, hcap, hfuture⟩ := private_repair X hN hS hp
    (grid_visible j B) hag
  exact ⟨T, hT, hread, hcap, hfuture,
    exists_protected_repair X hj hcanon hT (fun f => (hcap f).symm)⟩

/-- Independent bottom-cap catalogue supply, with literal top in the input and
finite bottom reflection in the outgoing decoder. This is scalar supply, not
lawfulness of a physical decoder image through long inherited rows. -/
theorem private_bottom_catalogue (hj : 1 ≤ j) (hN : X.req.N ≤ j)
    {p : DA.below (A, j) → ExtOrd} (hp : RespectsSemanticsBelow semA (A, j) p) :
    ∃ T : State DA DQ, Admitted X j T ∧
      (∀ d : DA.below (A, j), T.privateValues d.1 = p d) ∧
      ∃ a : Catalogue X j, ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ f, δ (a.1 f) = T.profile f) ∧
        (∀ f, δ (a.1 f) = ⊥ → a.1 f = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) T.profile (δ x) := by
  obtain ⟨T, hT, hread⟩ := private_bottom_supply X hN hp
  obtain ⟨U, hU, hcanon, δ, hw, hdecode, hbot, hsupp⟩ := exists_supported_decoder X hj hT
  exact ⟨T, hT, hread, ⟨U.profile, hcanon, U, hU, rfl⟩, δ, hw, hdecode, hbot, hsupp⟩

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthScalarLedger
section _Consolidated_003

/-! # Required original-face growth scalar repairs at every cutoff

Private prescriptions repair at every cutoff. Donor prescriptions at a valid
donor grade repair before activation; strict donor arity below activation
excludes the remaining active same-grade owner case. This is not an assertion
that every arbitrary donor replacement above activation preserves the relation.
No physical lifting or renderer lawfulness is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CanonicalPairedInverse
noncomputable section

variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  {F : SemScheme r} {fP : Fin r ↪ Fin (n + 1)}
  {hvP : Finset.univ.image fP ∈ P.scheme.plan} {hP : P.restrictFace fP hvP = F}
  {fC : Fin r ↪ Fin J} {hvC : Finset.univ.image fC ∈ C.scheme.plan}
  {hC : C.restrictFace fC hvC = F}
  {X : RelativeData C.scheme C.rows P.scheme P.rows}
  (R : RootAttachment F fP hvP hP fC hvC hC X)

namespace RootAttachment
include R

/-- All-cutoff private scalar repair. Future fields on both sides stay literal;
after activation the donor future receipt is vacuous by the actual grade bound. -/
theorem private_all {j : ℕ} {S : State C.scheme P.scheme} (hS : Admitted X j S)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (u d) γ = min (S.privateValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d := by
  by_cases hj : j < X.req.N
  · exact R.private_before hj hS hu hγ hag
  · obtain ⟨T, hT, hread, hcap, hfuture⟩ := private_repair X (not_lt.mp hj) hS hu hγ hag
    exact ⟨T, hT, hread, hcap, hfuture,
      fun d hd => (not_lt.mpr ((X.grade_le d).trans (not_lt.mp hj)) hd).elim⟩

/-- A fixed canonical private source is repaired at every positive encoding
grade, with protected unused endpoints and supported orbits supplied by the
constructed `ProtectedRepair`. -/
theorem private_protected_all {j B : ℕ} (hj : 1 ≤ j) {S : State C.scheme P.scheme}
    (hS : Admitted X j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) j)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.privateValues d.1) (grid j B)) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      S.CapEq (grid j B) T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      (∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d) ∧
      Nonempty (ProtectedRepair X S.profile T j B) := by
  obtain ⟨T, hT, hread, hcap, hfa, hfq⟩ := R.private_all hS hu (grid_visible j B) hag
  exact ⟨T, hT, hread, hcap, hfa, hfq,
    exists_protected_repair X hj hcanon hT (fun f => (hcap f).symm)⟩

theorem donor_protected_before {j B : ℕ} (hj : 1 ≤ j) (hN : j < X.req.N)
    {S : State C.scheme P.scheme} (hS : Admitted X j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) j)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.donorValues d.1) (grid j B)) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      S.CapEq (grid j B) T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      (∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d) ∧
      Nonempty (ProtectedRepair X S.profile T j B) := by
  obtain ⟨T, hT, hread, hcap, hfa, hfq⟩ := R.donor_before hN hS hv (grid_visible j B) hag
  exact ⟨T, hT, hread, hcap, hfa, hfq,
    exists_protected_repair X hj hcanon hT (fun f => (hcap f).symm)⟩

/-- Independent scalar bottom supply, before any catalogue insertion or decoding. -/
theorem private_bottom_state {j : ℕ}
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      ∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d := by
  obtain ⟨T, hT, hread, _, _, _⟩ := R.private_all (zero_admitted X j) hu
    (selfVis_bot j) (fun _ => by simp)
  exact ⟨T, hT, hread⟩

/-- Donor scalar bottom supply at a preactivation cutoff. -/
theorem donor_bottom_state {j : ℕ} (hN : j < X.req.N)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      ∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d := by
  obtain ⟨T, hT, hread, _, _, _⟩ := R.donor_before hN (zero_admitted X j) hv
    (selfVis_bot j) (fun _ => by simp)
  exact ⟨T, hT, hread⟩

/-- Independent bottom supply followed by exact supported terminal insertion.
It does not assert physical lawfulness of the decoded section. -/
theorem private_bottom_all {j : ℕ} (hj : 1 ≤ j)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      ∃ a : Catalogue X j, ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ f, δ (a.1 f) = T.profile f) ∧
        (∀ f, δ (a.1 f) = ⊥ → a.1 f = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) T.profile (δ x) := by
  obtain ⟨T, hT, hread⟩ := R.private_bottom_state hu
  obtain ⟨U, hU, hcanon, δ, hw, hdecode, hbot, hsupp⟩ := exists_supported_decoder X hj hT
  exact ⟨T, hT, hread, ⟨U.profile, hcanon, U, hU, rfl⟩, δ, hw, hdecode, hbot, hsupp⟩

theorem donor_bottom_before {j : ℕ} (hj : 1 ≤ j) (hN : j < X.req.N)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      ∃ a : Catalogue X j, ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ f, δ (a.1 f) = T.profile f) ∧
        (∀ f, δ (a.1 f) = ⊥ → a.1 f = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) T.profile (δ x) := by
  obtain ⟨T, hT, hread⟩ := R.donor_bottom_state hN hv
  obtain ⟨U, hU, hcanon, δ, hw, hdecode, hbot, hsupp⟩ := exists_supported_decoder X hj hT
  exact ⟨T, hT, hread, ⟨U.profile, hcanon, U, hU, rfl⟩, δ, hw, hdecode, hbot, hsupp⟩

end RootAttachment

/-- Strict donor arity is an independent geometric input, not a consequence
of the weak `RelativeData.grade_le` bound. -/
theorem donor_grade_lt {m N : ℕ} (D : SemScheme m) (hm : m < N) (d : Cell D.scheme) :
    D.scheme.grade d < N :=
  ((D.scheme.grade_le_card_scope d).trans
    (by simpa only [Finset.card_univ, Fintype.card_fin] using
      Finset.card_le_univ (D.scheme.scope d))).trans_lt hm

theorem donor_active_absent (hsmall : n + 1 < X.req.N) {j : ℕ} (hj : X.req.N ≤ j)
    (d : Cell P.scheme) : P.scheme.grade d ≠ j :=
  ((donor_grade_lt P hsmall d).trans_le hj).ne

theorem donor_index_before {m N j : ℕ} (D : SemScheme m) (hm : m < N)
    {B : Finset (Fin m)} (hB : (B, j) ∈ Plan.gradedPlan D.scheme.plan) : j < N :=
  ((Plan.mem_gradedPlan.mp hB).2.2.trans
    (by simpa only [Finset.card_univ, Fintype.card_fin] using Finset.card_le_univ B)).trans_lt hm

include R in
/-- Exhausts the actual graded donor indices, without demanding an active
donor fibre at a nonexistent donor owner. -/
theorem donor_at_index (hsmall : n + 1 < X.req.N) {j : ℕ}
    (hindex : (Finset.univ, j) ∈ Plan.gradedPlan P.scheme.plan)
    {S : State C.scheme P.scheme} (hS : Admitted X j S)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (v d) γ = min (S.donorValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d :=
  R.donor_before (donor_index_before P hsmall hindex) hS hv hγ hag

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_003
