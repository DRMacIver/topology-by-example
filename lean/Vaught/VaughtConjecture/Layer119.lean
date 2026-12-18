/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer095
public import VaughtConjecture.Layer111
public import VaughtConjecture.Layer115

/-!
# `VaughtConjecture.Layer119`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReceivingBottomCatalogue
section _Consolidated_001

/-! # Independent bottom-cap catalogue supply on both original faces

At bottom cap no source prefix is protected. Use the proved bottom fibres,
resynchronize the source state, and construct terminal-block decoding into the
same canonical catalogue. This does not use positive-cap transport and does
not assert lawfulness of decoding a still-unconstructed physical renderer.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingBottomCatalogue
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingSupportedRepair
noncomputable section
variable {I : Type*} [Fintype I] {nP N J K j : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- Constructed exact decoding of an entire source state. Unlike active repair,
there is no preserved grid cut or owner clipping in this bottom-cap output. -/
structure Insertion (T : R.TState j) where
  encoded : R.TState j
  admitted : L.TAdmissible encoded
  synchronized : Synchronized encoded.st
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ f, decoder (encoded.profile f) = T.profile f

/-- Literal-top handling moves tops into a fresh terminal block before
normalization and collapses the whole block afterward. No protected extra grid
is needed here: the external cap is bottom. -/
theorem exists_insertion (hj : 1 ≤ j) {T : R.TState j}
    (hT : L.TAdmissible T) (hs : Synchronized T.st) : Nonempty (Insertion (L := L) T) := by
  obtain ⟨l, β, _, hβdef, hβ, hcap, hproper, _, δ, hδ, hread⟩ :=
    L.exists_terminal_decoding hj hT 0
  let V := mapT (fun x => min x β) T
  have hbot : β ≠ ⊥ := by rw [hβdef]; exact ofOrd_ne_bot _
  have hsV : Synchronized V.st := hs.map (capWitness hβ hbot) hj
  refine ⟨{
    encoded := normalizeT V
    admitted := L.normalizeT_tadmissible hj hcap
    synchronized := normalizeT_synchronized hj hsV
    canonical := ?_
    decoder := δ
    witness := hδ
    readback := hread }⟩
  have he : (normalizeT V).profile = PairedSlotEncoding.normalize j V.profile :=
    funext (profile_normalizeT V)
  rw [he]
  exact CanonicalPairedProfiles.normalize_mem_inventory _ _ hproper

namespace Insertion
variable {T : R.TState j} (r : Insertion (L := L) T)

theorem catalogue : r.encoded.profile ∈ Catalogue (j := j) L :=
  ⟨r.canonical, r.encoded, r.admitted, r.synchronized, rfl⟩

theorem private_readback (d : C.scheme.below (effC J j)) :
    r.decoder (r.encoded.st.v d) = T.st.v d := by
  rw [← PrivateCatalogueRepair.profile_private r.encoded d, r.readback,
    PrivateCatalogueRepair.profile_private]

theorem request_readback (d : P.scheme.below (effP nP j)) :
    r.decoder (r.encoded.st.u d) = T.st.u d := by
  rw [← RequestCatalogueRepair.profile_request r.encoded d, r.readback,
    RequestCatalogueRepair.profile_request]

/-- Persistent observations are recovered on source states, not identified
with the numerical labels of arbitrary physical sections. -/
theorem persistent_readback (hj : 1 ≤ j) (hs : Synchronized T.st) (f : Field P C) :
    r.decoder (r.encoded.st.persistent f) = T.st.persistent f := by
  rw [r.synchronized f, hs f,
    r.witness.clause5 _ 1 (by rw [gTop_of_le hj]; exact le_top) 1 le_rfl]
  exact congrArg (fun x => extVisibilityReplace x 1 1) (r.readback (.field f))

end Insertion

/-- Independent private-face section supply, including active owner values and
literal top. No canonical old source or source-placement premise is needed. -/
theorem exists_private_section (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {p : C.scheme.below (effC J j) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC J j) p) :
    ∃ T : R.TState j, T.st.v = p ∧ L.TAdmissible T ∧ Synchronized T.st ∧
      Nonempty (Insertion (L := L) T) := by
  obtain ⟨T, hT, hread, _⟩ := L.exists_private_lift_bot hS hp
  let U : R.TState j := ⟨resync T.st, T.b⟩
  have hU : L.TAdmissible U := hT.resync
  have hsU : Synchronized U.st := resync_synchronized hT.adm
  exact ⟨U, hread, hU, hsU, exists_insertion hj hU hsU⟩

/-- The request direction consumes its own proved bottom fibre, not a face
exchange. The complete encoded inventory remains `TField P C`. -/
theorem exists_request_section (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {p : P.scheme.below (effP nP j) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effP nP j) p) :
    ∃ T : R.TState j, T.st.u = p ∧ L.TAdmissible T ∧ Synchronized T.st ∧
      Nonempty (Insertion (L := L) T) := by
  obtain ⟨T, hT, hread, _⟩ := L.exists_request_lift_bot hS hp
  let U : R.TState j := ⟨resync T.st, T.b⟩
  have hU : L.TAdmissible U := hT.resync
  have hsU : Synchronized U.st := resync_synchronized hT.adm
  exact ⟨U, hread, hU, hsU, exists_insertion hj hU hsU⟩

end
end VaughtConjecture.Knight.ReceivingBottomCatalogue

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ReceivingCatalogueSources
section _Consolidated_002

/-! # Admitted receiving catalogues on the fixed mixed carrier

The complete field inventory, finite controllers, rank anchors, grid and reserved
ceiling are constructed from the LOW/HIGH catalogue. Admission supplies the
lawful private restriction; no source-lawfulness field is assumed. This module
specializes the committed physical rows without claiming probe bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueSources
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open ReceivingLadderCarrier
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- Controllers are precisely admitted canonical profiles, not added repairs. -/
abbrev Controller := ↥(ReceivingSupportedRepair.Catalogue (j := 2) L)

instance : Fintype (Controller L) := (ReceivingSupportedRepair.catalogue_finite L).fintype

/-- Even literal tops in the actual receiving state supply a proper catalogue
controller, through the already constructed terminal-block insertion. -/
instance : Nonempty (Controller L) := by
  have h := (L.actual_tadmissible 2).resync
  obtain ⟨r⟩ := ReceivingBottomCatalogue.exists_insertion (by omega : 1 ≤ 2) h
    (resync_synchronized (L.actual_tadmissible 2).adm)
  exact ⟨⟨r.encoded.profile, r.catalogue⟩⟩

def fields (a : Controller L) : TField P C → ExtOrd := a.val

def state (a : Controller L) : R.TState 2 := a.property.2.choose

theorem state_admitted (a : Controller L) : L.TAdmissible (state L a) :=
  a.property.2.choose_spec.1

theorem state_synchronized (a : Controller L) : Synchronized (state L a).st :=
  a.property.2.choose_spec.2.1

theorem state_profile (a : Controller L) : (state L a).profile = fields L a :=
  a.property.2.choose_spec.2.2

def ranks (a : Controller L) (f : TField P C) : ℕ :=
  LadderScalarRendering.fieldRank (fields L a) f

def rungs : ℕ := Fintype.card (TField P C) + 1

def grid : Finset ExtOrd := PairedSlotComparison.sourceGrid 2 (Fintype.card (TField P C))

def ceiling : ExtOrd :=
  ofOrd (Ordinal.omega0 * (2 * Fintype.card (TField P C) + 1 : ℕ) + 2)

theorem rank_bound (a : Controller L) (f : TField P C) : ranks L a f < rungs (P := P) (C := C) :=
  Nat.lt_succ_of_le (LadderScalarRendering.fieldRank_le _ _)

theorem grid_bot : ⊥ ∈ grid (P := P) (C := C) := PairedSlotComparison.sourceGrid_bot _ _

theorem ceiling_mem : ceiling (P := P) (C := C) ∈ grid (P := P) (C := C) :=
  PairedSlotComparison.sourceGrid_endpoint le_rfl

theorem grid_visible {x : ExtOrd} (hx : x ∈ grid (P := P) (C := C)) : SelfVis 2 x :=
  PairedSlotComparison.sourceGrid_visible hx

theorem ceiling_visible : SelfVis 2 (ceiling (P := P) (C := C)) := grid_visible ceiling_mem

theorem grid_bound {x : ExtOrd} (hx : x ∈ grid (P := P) (C := C)) :
    x ≤ ceiling (P := P) (C := C) := by
  classical
  rcases Finset.mem_insert.mp hx with rfl | hx
  · exact bot_le
  · obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hx
    have hb' : b ≤ 2 * Fintype.card (TField P C) + 1 := by
      have := Finset.mem_range.mp hb
      omega
    apply ofOrd_le_ofOrd.mpr
    exact add_le_add (by gcongr) le_rfl

theorem grid_coded {x : ExtOrd} (hx : x ∈ grid (P := P) (C := C)) : IsCodedLabel 2 x := by
  classical
  rcases Finset.mem_insert.mp hx with rfl | hx
  · exact Or.inl rfl
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
    exact Or.inr ⟨b, 2, by omega, rfl⟩

theorem fields_bound (a : Controller L) (f : TField P C) :
    fields L a f ≤ ceiling (P := P) (C := C) := by
  refine (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 f).trans ?_
  apply ofOrd_le_ofOrd.mpr
  exact add_le_add (by gcongr; omega) le_rfl

theorem fields_coded (a : Controller L) (f : TField P C) : IsCodedLabel 2 (fields L a f) := by
  rcases PrivateRowFactorization.code_spec
    (CanonicalPairedProfiles.inventory_coded _ _ a.property.1 f)
    (CanonicalPairedProfiles.inventory_short _ _ a.property.1 f) with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, by omega, he⟩

theorem field_grade_pos (f : Field P C) : 1 ≤ f.grade := by
  cases f with
  | req d => exact P.scheme.grade_pos d
  | priv d => exact C.scheme.grade_pos d
  | gate => exact le_rfl

theorem fields_visible (a : Controller L) (f : TField P C) : SelfVis 1 (fields L a f) := by
  rw [← state_profile L a]
  cases f with
  | cutoff => exact (state_admitted L a).b_vis
  | field f =>
      change SelfVis 1 ((state L a).st.sourceProfile f)
      by_cases hf : f.grade ≤ 2
      · rw [State.sourceProfile_of_present _ hf]
        exact ((state_admitted L a).adm.numeric_selfVis f hf).mono (field_grade_pos f)
      · rw [State.sourceProfile_of_future _ hf]
        exact (state_admitted L a).adm.persistent_selfVis f

/-- The map uses actual private occurrences, not a recoded private display. -/
def privateField (c : Cell C.scheme) : TField P C := .field (.priv c)

theorem private_read (a : Controller L) (c : Cell C.scheme) (hc : C.scheme.grade c ≤ 2) :
    fields L a (privateField c) = (state L a).st.v (privCell c hc) := by
  rw [← state_profile L a]
  exact PrivateCatalogueRepair.profile_private (state L a) (privCell c hc)

theorem private_visible (a : Controller L) (c : Cell C.scheme) (hc : C.scheme.grade c ≤ 2) :
    SelfVis (C.scheme.grade c) (fields L a (privateField c)) := by
  rw [private_read L a c hc]
  exact ((state_admitted L a).adm.v_respects.orderly (privCell c hc)).symm

section FixedCarrier
variable {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

def high : TField P C := privateField R.cap

theorem high_visible (a : Controller L) : SelfVis 2 (fields L a (high (R := R))) := by
  have h := private_visible L a R.cap (by rw [R.grade_cap])
  simpa only [high, R.grade_cap] using h

theorem private_lawful (a : Controller L) :
    RespectsSemantics C.rows (fun c => fields L a (privateField c)) := by
  have h := (state_admitted L a).adm.v_respects.toRespects
    (fun c => (present_priv_iff 2 c).mpr (gradeC_le c))
  convert h using 1
  funext c
  exact private_read L a c (gradeC_le c)

/-- The existing physical plan, with actual admitted controllers and their
rank anchors. Repeated anchors are not quotiented. -/
abbrev carrier := scheme (L := rungs (P := P) (C := C))
  (X := TField P C) (Q := Controller L) (U := Controller L) C.scheme hC

theorem complete : (carrier L hC).IsComplete :=
  ReceivingLadderCarrier.complete C.scheme hC (Nat.succ_pos _) C.complete

local notation "G" => grid (P := P) (C := C)
local notation "H" => ceiling (P := P) (C := C)

def source (a : Controller L) : Cell (carrier L hC) → ExtOrd :=
  ReceivingLadderSources.source C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H a

/-- Every physical auxiliary, including unused rungs and both mixed copies,
inherits its prefix equation from the complete field vector. -/
theorem source_prefix {a b : Controller L} {δ : ExtOrd} (hδ : δ ∈ grid (P := P) (C := C))
    (he : ∀ f, min (fields L a f) δ = min (fields L b f) δ)
    (d : Cell (carrier L hC)) :
    min (source L hC request a d) δ = min (source L hC request b d) δ :=
  ReceivingLadderSources.source_prefix C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H grid_bot le_rfl
    (fun _ _ => rfl) (fields_bound L) (fun _ => grid_bound) hδ he d

theorem source_supported (a : Controller L) (d : Cell (carrier L hC)) :
    SourcePrefixRows.Supported G 2 (fields L a) (source L hC request a d) :=
  ReceivingLadderSources.source_supported C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H grid_bot ceiling_mem 2 a d

def semantics : Semantics (carrier L hC) :=
  ReceivingLadderSemantics.semantics C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H C.rows grid_bot
    (fun _ => grid_visible) ceiling_visible (fields_visible L)
    (fun a c => private_visible L a c (gradeC_le c)) (high_visible L)

theorem coded : (semantics L hC request).IsCoded :=
  ReceivingLadderSemantics.coded C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H C.rows grid_bot
    (fun _ => grid_visible) ceiling_visible (fields_visible L)
    (fun a c => private_visible L a c (gradeC_le c)) (high_visible L)
    C.rows_coded (fun _ => grid_coded) (grid_coded ceiling_mem) (fields_coded L)

/-- Every original-private incidence follows from admission, including long
original rows; private lawfulness is no longer a premise of this theorem. -/
theorem private_incidence (a : Controller L) (node : Bool) (c : Cell C.scheme) :
    TransformsTo
      (fun d : (carrier L hC).below ((carrier L hC).cell (old C.scheme hC c)) =>
        (carrier L hC).grade d.1)
      ((semantics L hC request).E (old C.scheme hC c))
      (fun d => min
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node d.1)
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node (old C.scheme hC c))) :=
  ReceivingLadderSemantics.private_incidence C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H C.rows grid_bot
    (fun _ => grid_visible) ceiling_visible (fields_visible L)
    (fun b d => private_visible L b d (gradeC_le d)) (high_visible L)
    (private_lawful L) a node c

end FixedCarrier
end
end VaughtConjecture.Knight.ReceivingCatalogueSources

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ReceivingCatalogueAdmission
section _Consolidated_003

/-! # Admission and the actual canonical receiving catalogue

V-C's scalar `SourceAdmitted` and KVC's catalogue use the same complete field
inventory, including the stored cutoff. Catalogue membership is exactly scalar
admission plus a proper canonical fixed point. Restriction and normalization
produce lower-grade catalogue members, not upper-grade replacements.

The admission module is ported unchanged from V-C's `cf78464`. These adapters
change neither the fixed catalogue nor any physical row.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueAdmission
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- The two lane definitions coincide, with canonicality and properness explicit. -/
theorem mem_catalogue_iff {j : ℕ} {a : TField P C → ExtOrd} :
    a ∈ Catalogue (j := j) L ↔
      a ∈ CanonicalPairedProfiles.inventory (TField P C) j ∧ L.SourceAdmitted j a := Iff.rfl

/-- Scalar normalization is a catalogue member only when literal tops are
excluded; terminal properization remains a separate producer. -/
theorem normalize_mem {j : ℕ} (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) (hp : ∀ f, a f ≠ ⊤) :
    PairedSlotEncoding.normalize j a ∈ Catalogue (j := j) L :=
  (mem_catalogue_iff L).mpr
    ⟨CanonicalPairedProfiles.normalize_mem_inventory _ _ hp, ha.normalize L hj⟩

/-- A higher catalogue supplies a lower admitted profile with every field
retained before normalization. This implication has no upward converse here. -/
theorem restrict_admitted {i j : ℕ} (hij : i ≤ j) {a : TField P C → ExtOrd}
    (ha : a ∈ Catalogue (j := j) L) : L.SourceAdmitted i a :=
  ((mem_catalogue_iff L).mp ha).2.restrict L hij

/-- Downward normalization lands in the actual lower canonical catalogue.
Properness is derived from the original catalogue rather than added as a premise. -/
theorem restrict_normalize_mem {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    {a : TField P C → ExtOrd} (ha : a ∈ Catalogue (j := j) L) :
    PairedSlotEncoding.normalize i a ∈ Catalogue (j := i) L :=
  normalize_mem L hi (restrict_admitted L hij ha) ha.1.2

/-- The frozen carrier's grade-two controller has a constructed grade-one
catalogue image. No grade-one repair is promoted back to a grade-two controller. -/
theorem controller_predecessor (a : ReceivingCatalogueSources.Controller L) :
    PairedSlotEncoding.normalize 1 a.val ∈ Catalogue (j := 1) L :=
  restrict_normalize_mem L le_rfl (by omega) a.property

end
end VaughtConjecture.Knight.ReceivingCatalogueAdmission

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ReceivingCatalogueIncidences
section _Consolidated_004

/-! # Rank-row incidences with retained private owners

Rank compression preserves the source-block bottom condition at grade one.
Consequently the admitted private section supplies faithful locality for the
long lower ladder rows against original owners, not just upper-row locality.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueIncidences
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources LadderScalarRendering
noncomputable section

/-- Visible postprocessing needs bottom reflection only on the actual target
table. This is a constructed faithful witness, not transformation transitivity. -/
theorem postprocess {Y : Type*} [Finite Y] {E t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) E t) (hE : ∀ d, SelfVis 1 (E d))
    {f : ExtOrd → ExtOrd} (hm : Monotone f) (h0 : f ⊥ = ⊥)
    (hv : ∀ d, SelfVis 1 (f (t d))) (hb : ∀ d, f (t d) = ⊥ ↔ t d = ⊥) :
    TransformsTo (fun _ : Y => 1) E (fun d => f (t d)) := by
  apply LongGuardRows.transforms_of_visible_table hE hv
  · intro d e he
    obtain ⟨g, σ, _, _, _, hσ, _, hr⟩ := h
    apply hm
    rw [hr d, hr e]
    exact min_le_min (hσ he) le_rfl
  · intro d hd
    obtain ⟨g, σ, _, _, hσ, _, _, hr⟩ := h
    rw [hr d, hd, hσ, min_bot_left, h0]
  · intro d e he hd
    exact (hb e).mpr (LongGuardRows.bottom_of_same_block h he ((hb d).mp hd))

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)

theorem rank_zero_iff (a : Controller L) (f : TField P C) :
    ranks L a f = 0 ↔ fields L a f = ⊥ := by
  constructor
  · intro hz
    by_contra hn
    have hp := rank_pos (mem_values.mpr ⟨hn, f, rfl⟩)
    change 0 < ranks L a f at hp
    omega
  · intro hz
    change rank (values (fields L a)) (fields L a f) = 0
    rw [hz]
    exact rank_bot (bot_not_values (fields L a))

/-- All original grade-one rows, including long rows, admit the lower
rank-coded source restriction of every catalogue controller. -/
theorem private_rank_locality (a : Controller L) (t : ℕ) (c : Cell C.scheme)
    (hc : C.scheme.grade c = 1) :
    TransformsTo (fun d : C.scheme.below (C.scheme.cell c) => C.scheme.grade d.1)
      (C.rows.E c)
      (fun d => min (SupportLadderRows.source t (ranks L a (privateField d.1)))
        (SupportLadderRows.source t (ranks L a (privateField c)))) := by
  have hg (d : C.scheme.below (C.scheme.cell c)) : C.scheme.grade d.1 = 1 :=
    le_antisymm (d.2.2.trans_eq hc) (C.scheme.grade_pos d.1)
  have hgrade : (fun d : C.scheme.below (C.scheme.cell c) => C.scheme.grade d.1) =
      (fun _ => 1) := funext hg
  rw [hgrade]
  by_cases ht : t = 0
  · subst t
    have hz (i : ℕ) : SupportLadderRows.source 0 i = ⊥ :=
      (SupportLadderRows.source_bot_iff _ _).mpr (Nat.min_zero i)
    simp only [hz, min_self]
    exact TransformsTo.to_bot _
  let f : ExtOrd → ExtOrd := fun x => SupportLadderRows.source t (rank (values (fields L a)) x)
  have hm : Monotone f := (SupportLadderRows.source_mono t).comp (rank_mono _)
  have h0 : f ⊥ = ⊥ := by simp only [f, rank_bot (bot_not_values _), SupportLadderRows.source_zero]
  have hz (d : TField P C) : f (fields L a d) = ⊥ ↔ fields L a d = ⊥ := by
    change SupportLadderRows.source t (ranks L a d) = ⊥ ↔ _
    rw [SupportLadderRows.source_bot_iff, Nat.min_eq_zero_iff, or_iff_left ht]
    exact rank_zero_iff L a d
  have hp := (private_lawful L a).locality c
  rw [hgrade] at hp
  have he (d : C.scheme.below (C.scheme.cell c)) :
      f (min (fields L a (privateField d.1)) (fields L a (privateField c))) =
        min (SupportLadderRows.source t (ranks L a (privateField d.1)))
          (SupportLadderRows.source t (ranks L a (privateField c))) := hm.map_min
  have hout := postprocess hp
    (fun d => by simpa only [hg d] using (C.rows.orderly c d).symm) hm h0
    (fun _ => SupportLadderRows.source_visible _ _)
    (fun d => by rw [hm.map_min, min_eq_bot, hz, hz, min_eq_bot])
  simpa only [he] using hout

variable (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

/-- The rank-coded locality transported to the literal physical lower domain
of an inherited owner. Both mixed copies use this same incidence. -/
theorem ladder_private_incidence
    (v : SupportLadderRows.Point (rungs (P := P) (C := C)) (TField P C) (Controller L))
    (c : Cell C.scheme) (hc : C.scheme.grade c = 1) :
    TransformsTo
      (fun d : (carrier L hC).below ((carrier L hC).cell (old C.scheme hC c)) =>
        (carrier L hC).grade d.1)
      ((semantics L hC request).E (old C.scheme hC c))
      (fun d => min
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) v d.1)
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) v (old C.scheme hC c))) := by
  have ht := (private_rank_locality L (SupportLadderRows.parent v)
    (SupportLadderRows.ceiling (ranks L) v) c hc).reindex
      (oldArg (L := rungs (P := P) (C := C)) (X := TField P C)
        (Q := Controller L) (U := Controller L) C.scheme hC c)
  have hg : (fun d : (carrier L hC).below ((carrier L hC).cell (old C.scheme hC c)) =>
      C.scheme.grade (oldArg C.scheme hC c d).1) = (fun d => (carrier L hC).grade d.1) :=
    funext (oldArg_grade C.scheme hC c)
  simp only [Function.comp_def] at ht
  rw [hg] at ht
  convert ht using 1
  · funext d
    exact ReceivingLadderSemantics.inherited C.scheme hC privateField (.field (.req request))
      (high (R := R)) (ranks L) (fields L) id (grid (P := P) (C := C))
      (ReceivingCatalogueSources.ceiling (P := P) (C := C)) C.rows grid_bot
      (fun _ => grid_visible) ceiling_visible (fields_visible L)
      (fun a e => private_visible L a e (gradeC_le e)) (high_visible L) c d
  · funext d
    obtain ⟨e, rfl⟩ := below_old C.scheme hC c d
    rw [ReceivingLadderCarrier.oldArg_oldBelow]
    simp only [ReceivingLadderCarrier.oldBelow, ladderRow_old]

/-- A positive monotone rank table gives faithful locality on the entire
physical grade-one lower domain, including original cells and both copies. -/
theorem lowerImage_locality (a : Controller L) (f : ℕ → ExtOrd)
    (hf : Monotone f) (h0 : f 0 = ⊥) (hv : ∀ i, SelfVis 1 (f i))
    (hp : ∀ i, 0 < i → i ≤ rungs (P := P) (C := C) → f i ≠ ⊥)
    (b : Bool)
    (v : SupportLadderRows.Point (rungs (P := P) (C := C)) (TField P C) (Controller L)) :
    TransformsTo
      (fun d : (carrier L hC).below ((carrier L hC).cell (added C.scheme hC (.ladder b v))) =>
        (carrier L hC).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.ladder b v)))
      (fun d => min
        (lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a f d.1)
        (f (SupportLadderRows.index (ranks L) a v))) := by
  let e := SupportLadderRows.index (ranks L) a v
  have hec : e ≤ SupportLadderRows.ceiling (ranks L) v := min_le_right _ _
  have hel : e ≤ rungs (P := P) (C := C) := SupportLadderRows.index_le a v
  have he (d : Cell (carrier L hC)) :
      min (lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a f d)
        (f e) = f (min (lowerIndex C.scheme hC privateField (.field (.req request))
          (ranks L) (SupportLadderRows.parent v) d) e) := by
    change min (f _) (f e) = _
    rw [← hf.map_min]
    apply congrArg f
    have hag := lowerIndex_agreement C.scheme hC privateField (.field (.req request))
      (ranks L) a (SupportLadderRows.parent v) d
    dsimp only [e, SupportLadderRows.index]
    grind
  have hgrade : (fun d : (carrier L hC).below
      ((carrier L hC).cell (added C.scheme hC (.ladder b v))) => (carrier L hC).grade d.1) =
      (fun _ => 1) := funext (below_ladder_grade C.scheme hC b v)
  rw [hgrade]
  have htarget : (fun d : (carrier L hC).below
      ((carrier L hC).cell (added C.scheme hC (.ladder b v))) =>
      min (lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a f d.1)
        (f (SupportLadderRows.index (ranks L) a v))) =
      (fun d => f (min (lowerIndex C.scheme hC privateField (.field (.req request))
        (ranks L) (SupportLadderRows.parent v) d.1) e)) := funext (fun d => he d.1)
  rw [htarget]
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]
  by_cases hz : e = 0
  · simp only [hz, Nat.min_zero, h0]
    exact TransformsTo.to_bot _
  · have ht := SupportLadderRows.transforms_positive
      (fun d : (carrier L hC).below
        ((carrier L hC).cell (added C.scheme hC (.ladder b v))) =>
        lowerIndex C.scheme hC privateField (.field (.req request)) (ranks L)
          (SupportLadderRows.parent v) d.1)
      (SupportLadderRows.ceiling (ranks L) v) (fun i => f (min i e))
      (fun _ _ h => hf (min_le_min_right _ h)) (by simpa using h0) (fun _ => hv _)
      (fun i hi _ => hp _ (by omega) ((min_le_right _ _).trans hel))
    simpa only [ladderRow, min_assoc, min_eq_right hec] using ht

local notation "H" => ReceivingCatalogueSources.ceiling (P := P) (C := C)
local notation "G" => grid (P := P) (C := C)
local notation "D" => carrier L hC
local notation "T" => SupportLadderRows.Point (rungs (P := P) (C := C))
  (TField P C) (Controller L)

/-- The rendered upper source and rank table coincide on every actual
grade-one occurrence, not merely on the abstract ladder table. -/
theorem source_lower (a : Controller L) (d : Cell D) (hd : (D).grade d = 1) :
    source L hC request a d =
      lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a
        (LadderScalarRendering.level (values (fields L a)) H) d := by
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC d with ⟨c, rfl⟩ | ⟨z, rfl⟩
  · simp only [source, ReceivingLadderSources.source_old, lowerImage, lowerIndex, view_old]
    exact (field_readback _ _ _).symm
  · cases z with
    | request =>
        simp only [source, ReceivingLadderSources.source_request, lowerImage, lowerIndex,
          view_added]
        exact (field_readback _ _ _).symm
    | ladder b v =>
        simp only [source, ReceivingLadderSources.source_ladder, lowerImage, lowerIndex,
          view_added, render, SupportLadderRows.image, id_eq]
    | upper b c node =>
        change (scheme C.scheme hC).grade (added C.scheme hC (.upper b c node)) = 1 at hd
        rw [ReceivingLadderCarrier.upper_grade] at hd
        exact (by decide : (2 : ℕ) ≠ 1) hd |>.elim
    | apex =>
        have hg : (D).grade (added C.scheme hC .apex) = 3 :=
          congrArg Prod.snd (added_index C.scheme hC .apex)
        omega

/-- Every weighted upper source has a faithful incidence with every lower
ladder owner on its complete actual lower domain. -/
theorem upper_ladder_incidence (a : Controller L) (node b : Bool) (v : T) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC (.ladder b v))) => (D).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.ladder b v)))
      (fun d => min
        (ReceivingLadderUpperRows.row C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node d.1)
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node
            (added C.scheme hC (.ladder b v)))) := by
  have hb := values_bound (fields_bound L a)
  have ht := lowerImage_locality L hC request a
    (LadderScalarRendering.level (values (fields L a)) H)
    (level_mono hb) (level_zero _ _) (level_visible (fields_visible L a)
      (ceiling_visible.mono (by omega : 1 ≤ 2)))
    (fun _ hi _ => level_pos (bot_not_values _) hb (ofOrd_ne_bot _) hi) b v
  have hw := ReceivingLadderUpperRows.weight_visible (high (R := R)) (fields L) H
    (high_visible L) ceiling_visible a node
  have hcap := ht.cap (K := 2)
    (fun d => (below_ladder_grade C.scheme hC b v d).le.trans (by omega : 1 ≤ 2)) hw
  convert hcap using 1
  funext d
  have he := source_lower L hC request a d.1 (below_ladder_grade C.scheme hC b v d)
  have hv : source L hC request a (added C.scheme hC (.ladder b v)) =
      LadderScalarRendering.level (values (fields L a)) H
        (SupportLadderRows.index (ranks L) a v) := by
    simp only [source, ReceivingLadderSources.source_ladder, render, SupportLadderRows.image,
      id_eq]
  change min (min (source L hC request a d.1) _)
    (min (source L hC request a (added C.scheme hC (.ladder b v))) _) = _
  rw [he, hv]
  grind

/-- Incidences between lower ladder rows also hold on original occurrences,
not just between their auxiliary columns. -/
theorem ladder_ladder_incidence (w v : T) (b : Bool) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC (.ladder b v))) => (D).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.ladder b v)))
      (fun d => min
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) w d.1)
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) w (added C.scheme hC (.ladder b v)))) := by
  by_cases hz : SupportLadderRows.ceiling (ranks L) w = 0
  · have he (d : Cell D) : ladderRow C.scheme hC privateField (.field (.req request))
        (ranks L) w d = ⊥ := by
      apply (SupportLadderRows.source_bot_iff _ _).mpr
      simp only [hz, Nat.min_zero]
    simp only [he, min_self]
    exact TransformsTo.to_bot _
  · have ht := lowerImage_locality L hC request (SupportLadderRows.parent w)
      (SupportLadderRows.source (SupportLadderRows.ceiling (ranks L) w))
      (SupportLadderRows.source_mono _) (SupportLadderRows.source_zero _)
      (SupportLadderRows.source_visible _)
      (fun i hi _ hb => by have := (SupportLadderRows.source_bot_iff _ _).mp hb; omega) b v
    simpa only [lowerImage, ladderRow, lowerIndex, view_added] using ht

/-- The catalogue-derived grid and rank hypotheses also discharge every
incidence between weighted upper owners on the actual physical domains. -/
theorem upper_upper_incidence (a c : Controller L) (node full other : Bool) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC (.upper full c other))) =>
        (D).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.upper full c other)))
      (fun d => min
        (ReceivingLadderUpperRows.row C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node d.1)
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node
            (added C.scheme hC (.upper full c other)))) := by
  simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added] using
    ReceivingLadderUpperRows.upper_locality (L := rungs (P := P) (C := C))
      C.scheme hC privateField (.field (.req request))
      (high (R := R)) (ranks L) (fields L) id G H grid_bot (fun _ => grid_visible)
      ceiling_visible (high_visible L) le_rfl (fun _ _ => rfl) (fields_bound L)
      (fun _ => grid_bound) a c node full other

end
end VaughtConjecture.Knight.ReceivingCatalogueIncidences

end

end _Consolidated_004
