/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer042
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer106
public import VaughtConjecture.Layer111
public import VaughtConjecture.Layer113
public import VaughtConjecture.Layer115

/-!
# `VaughtConjecture.Layer120`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.OrdinaryFinalReadback
section _Consolidated_001

/-! # Capped readback from arbitrary lawful final-layer sections

Availability at the retained private cap chooses an actual installed ceiling
leaf. Its locality gives the whole-coordinate chart; one positive marked node
forces the chosen source's gate positive. Literal private retention then supplies
every cap and representative receipt in V-C's one-chart readback theorem.

Only the **chosen catalogue member** is admitted. The arbitrary physical section
is not assumed synchronized, decoded, or admitted. No LOW clause, anchor,
protected flexibility, or literal-top readback is used. The predecessor's
original occurrence maps and literal source equations remain explicit inputs;
this file does not build the predecessor or prove final-layer bountifulness.

`CappedDonorCappedReadback` is ported unchanged from V-C's `04276e9`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalReadback
open Transform Value ExtOrd CappedDonor CappedDonor.Ref OrdinaryFinalCatalogue
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- An inherited occurrence in the final active lower set. -/
abbrev oldAt (d : Cell D) (hd : D.grade d ≤ N) : F.carrier.below (A, N) :=
  ⟨F.old d, by
    rw [F.old_index]
    exact ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩⟩

variable (req : Cell P.scheme ↪ Cell D) (priv : Cell C.scheme ↪ Cell D)
variable (hreqGrade : ∀ d, D.grade (req d) = P.scheme.grade d)
variable (hprivGrade : ∀ d, D.grade (priv d) = C.scheme.grade d)

abbrev reqAt (d : Cell P.scheme) : F.carrier.below (A, N) :=
  oldAt R F (req d) ((hreqGrade d).trans_le (req_grade_le R d))

abbrev privAt (d : Cell C.scheme) : F.carrier.below (A, N) :=
  oldAt R F (priv d) ((hprivGrade d).trans_le (gradeC_le d))

/-- Capped correctness on **all** donor occurrences follows from the installed
rows, literal private retention, and a single positive physical gate occurrence. -/
theorem capped_readback
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hreq : ∀ a d, F.lower a (req d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    {v : F.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow F.rows (A, N) v)
    (hretain : ∀ d, v (privAt R F priv hprivGrade d) = R.vact d)
    (b : OrdinaryFinalCatalogue.Member R) (hpositive : v (F.addedAt b true) ≠ ⊥)
    (d : Cell P.scheme) :
    min (v (reqAt R F req hreqGrade d)) (R.cut R.vactL) =
      min (R.p d) (R.cut R.vactL) := by
  let c := privAt R F priv hprivGrade R.cap
  have hc : F.carrier.grade c.1 = N :=
    (congrArg Prod.snd (F.old_index (priv R.cap))).trans
      ((hprivGrade R.cap).trans (congrArg Prod.snd R.cap_cell))
  have hpos : v c ≠ ⊥ := by
    rw [hretain]
    exact ne_bot_of_gt R.cap_pos
  obtain ⟨a, hca, hga, τ, hτ, -, hr⟩ := F.exists_active_chart hv c hc hpos b hpositive
  have hm : R.vact R.cap ≤ v (F.addedAt a false) := by
    simpa only [c, hretain] using hca
  obtain ⟨st, hst, -, -, hp⟩ := a.property.2
  have hsu (e : P.scheme.below (effP nP N)) : a.val (.req e.1) = st.u e :=
    (congrFun hp (.req e.1)).symm.trans (profile_present R st (.req e.1))
  have hsv (e : C.scheme.below (effC N N)) : a.val (.priv e.1) = st.v e :=
    (congrFun hp (.priv e.1)).symm.trans (profile_present R st (.priv e.1))
  have hg : st.gate ≠ ⊥ := by
    rw [hgate, hfields] at hga
    have he : a.val .gate = st.gate :=
      (congrFun hp .gate).symm.trans (profile_present R st .gate)
    exact he ▸ hga
  have hu (e : P.scheme.below (effP nP N)) :
      τ (st.u e) = min (v (reqAt R F req hreqGrade e.1)) (v (F.addedAt a false)) := by
    have he := hr (reqAt R F req hreqGrade e.1)
    simpa only [reqAt, oldAt, F.source_old, hreq, hsu] using he
  have hread (e : C.scheme.below (effC N N)) (he : R.vact e.1 ≤ R.vact R.cap) :
      τ (st.v e) = R.vact e.1 := by
    have hr' := hr (privAt R F priv hprivGrade e.1)
    simpa only [privAt, oldAt, F.source_old, hpriv, hsv, hretain,
      min_eq_left (he.trans hm)] using hr'
  exact Ref.capped_readback le_rfl hst le_rfl hτ hm hu
    (hread (R.capC le_rfl) le_rfl)
    (fun i => hread (CellScheme.below.mono (R.capLe le_rfl) (R.lowRef i))
      (R.ref_lt_cap i).le) hg (CappedDonor.Ref.reqCell d (req_grade_le R d))

end
end VaughtConjecture.Knight.OrdinaryFinalReadback

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OrdinaryFinalRepair
section _Consolidated_002

/-! # Ordinary catalogue repair on every installed final-layer coordinate

V-C's scalar package (`414cb17`, ported unchanged) constructs the repaired
catalogue member and supported inverse. The actual source-prefix theorem then
gives a lawful physical image preserving every source-cut coordinate, including
all fixed marked columns and unused predecessor auxiliaries. The proper private
prescription is read literally. No physical completion or decoder is an input.

The source cut is not the original external cap. Owner alignment and outgoing
decoding are connected separately; this result alone is not arbitrary-input
lifting. The explicit predecessor support/section contract is unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SourcePrefixRows
open OrdinaryFinalCatalogue CanonicalPairedInverse
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- A proper private repair is installed in the fixed physical inventory with
lawfulness and the entire source-cut vector constructed. -/
theorem exists_source_repair
    (hfields : ∀ a f, F.fields a f = a.val f)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (priv : Cell C.scheme ↪ Cell D)
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    (a : OrdinaryFinalCatalogue.Member R)
    {v : C.scheme.below (effC N N) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC N N) v) (hproper : ∀ d, v d ≠ ⊤)
    {B : ℕ} (hB : grid N B ∈ F.grid)
    (hag : ∀ d, min (v d) (grid N B) = min (a.val (.priv d.1)) (grid N B)) :
    ∃ (b : OrdinaryFinalCatalogue.Member R) (κ : ExtOrd → ExtOrd),
      Witness (gTop N) κ ∧
      RespectsSemanticsBelow F.rows (A, N) (fun d => κ (F.source b d.1)) ∧
      (∀ d : F.carrier.below (A, N),
        min (κ (F.source b d.1)) (grid N B) = min (F.source a d.1) (grid N B)) ∧
      (∀ d : C.scheme.below (effC N N), κ (F.source b (F.old (priv d.1))) = v d) := by
  obtain ⟨b₀, -, -, hprivate, hprefix, hcat, hnorm, κ, hκ, hread, hfix, hreach, -⟩ :=
    positive_cap_repair a.property hv hproper hag
  let b : OrdinaryFinalCatalogue.Member R := ⟨PairedSlotEncoding.normalize N b₀, hcat⟩
  have hfixFields : ∀ f, F.fields a f < grid N B → κ (F.fields a f) = F.fields a f := by
    intro f hf
    rw [hfields] at hf ⊢
    calc
      κ (a.val f) = κ (PairedSlotEncoding.normalize N b₀ f) :=
        congrArg κ (PairedSlotEncoding.eq_of_cap_eq_lt (hnorm f).symm hf)
      _ = b₀ f := hread f
      _ = a.val f := (PairedSlotEncoding.eq_of_cap_eq_lt (hprefix f).symm hf).symm
  have hfixGrid : ∀ z ∈ F.grid, z < grid N B → κ z = z := by
    rw [hgrid]
    exact fix_sourceGrid hκ.bot hfix _
  have hag' : Agree (F.fields b) (F.fields a) (grid N B) := by
    intro f
    simpa only [hfields] using hnorm f
  obtain ⟨hlaw, hcaps⟩ := F.decode_source_prefix hsupport a b hB (ofOrd_ne_bot _)
    hag' hκ hreach hfixGrid hfixFields
  refine ⟨b, κ, hκ, hlaw, hcaps, ?_⟩
  intro d
  rw [F.source_old, hpriv]
  exact (hread (.priv d.1)).trans (hprivate d)

end
end VaughtConjecture.Knight.OrdinaryFinalRepair

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.OrdinaryFinalBottom
section _Consolidated_003

/-! # Independent private bottom-cap supply on the ordinary final layer

The ordinary private fibre supplies a gate-off admitted vector for an arbitrary
lawful private prescription. Terminal insertion gives a catalogue member and
decoder with finite original-field bottom reflection. Mixed-row decoding proves
lawfulness on the actual physical carrier; no positive external cap, ambient
completion, or output bountifulness is used. Literal tops are allowed.

The scope predecessor's short-new/original-long classification is explicit,
as in the actual-display construction. Every marked gate, not just the selected
one, is bottom in the constructed section.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalBottom
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

/-- Arbitrary private data, including literal top, has a lawful physical
extension with every marked gate off. No ambient or positive cap is required. -/
theorem exists_private_display
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : ∀ z ∈ F.grid, Short N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (A, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (priv : Cell C.scheme ↪ Cell D)
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    {p : C.scheme.below (effC N N) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC N N) p) :
    ∃ (b : OrdinaryFinalCatalogue.Member R) (δ : ExtOrd → ExtOrd),
      Witness (gTop N) δ ∧
      RespectsSemanticsBelow F.rows (A, N) (fun d => δ (F.source b d.1)) ∧
      (∀ d : C.scheme.below (effC N N), δ (F.source b (F.old (priv d.1))) = p d) ∧
      ∀ a : OrdinaryFinalCatalogue.Member R, δ (F.source b (F.added a true)) = ⊥ := by
  obtain ⟨a, ha, hprivate, hgateOff, -⟩ := bottom_supply (R := R) hp
  obtain ⟨b₀, _, _, hprefix, _, hadm, hcan, δ, hδ, hread⟩ := ha.exists_terminal 0
  let b : OrdinaryFinalCatalogue.Member R := ⟨PairedSlotEncoding.normalize N b₀, hcan, hadm⟩
  have hreflect (f : Field P C) : δ (b.val f) = ⊥ ↔ b.val f = ⊥ := by
    change δ (PairedSlotEncoding.normalize N b₀ f) = ⊥ ↔ _
    rw [hread, PairedSlotEncoding.normalize_bot_iff]
    exact (bottom_pattern_of_cap_agreement (ofOrd_ne_bot 0) hprefix f).symm
  have hlower : RespectsSemanticsBelow F.sem (A, N) (fun d => δ (F.lower b d.1)) := by
    apply map_respects_of_short_or_reflecting (F.lower_lawful b) (fun d => d.2.2) hδ
    intro c
    rcases howners b c with hs | ho
    · exact Or.inl hs
    · refine Or.inr ?_
      intro d
      obtain ⟨f, hf⟩ := ho d
      change δ (F.lower b d.1) = ⊥ ↔ F.lower b d.1 = ⊥
      rw [hf]
      exact hreflect f
  have hshort : ∀ a f, Short N (F.fields a f) := by
    intro a f
    rw [hfields]
    exact member_short R a f
  refine ⟨b, δ, hδ, F.decoded_respects hsupport hshort hgrid b hδ hlower, ?_, ?_⟩
  · intro d
    rw [F.source_old, hpriv]
    exact (hread (.priv d.1)).trans (hprivate d)
  · intro a'
    apply le_bot_iff.mp
    have hh := hδ.mono (F.source_marked_le b a')
    rw [hgate, hfields, hread, hgateOff] at hh
    exact hh

end
end VaughtConjecture.Knight.OrdinaryFinalBottom

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OrdinaryOwnerFactorization
section _Consolidated_004

/-! # Actual private-owner factorization for the ordinary catalogue

Restrict a canonical admitted source to the original private scheme. At any
active grade-N private owner, its full scope is derived from the private arity.
KVC's owner-local factorization then constructs the reaching cut, a lawful
proper replacement, and an outgoing witness reading the prescription capped
at that owner. All N-short source readings retain their original external cap,
including unused grid/orbit values. No alignment or completion is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryOwnerFactorization
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue CanonicalPairedInverse
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

abbrev privateCell (c : Cell C.scheme) : C.scheme.below (effC N N) :=
  CappedDonor.Ref.privCell c (gradeC_le c)

theorem owner_index (c : Cell C.scheme) (hc : C.scheme.grade c = N) :
    C.scheme.cell c = effC N N := by
  have hs : C.scheme.scope c = Finset.univ := by
    apply Finset.eq_univ_of_card
    have hh := C.scheme.grade_le_card_scope c
    rw [hc] at hh
    exact le_antisymm (Finset.card_le_univ _) (by simpa using hh)
  exact Prod.ext hs (hc.trans (min_self N).symm)

/-- The source-grid cut and private factorization are constructed from actual
lawful inputs. The prescribed owner may be proper or literal top. -/
theorem exists_factorization (c : Cell C.scheme) (hc : C.scheme.grade c = N)
    (a : OrdinaryFinalCatalogue.Member R)
    {p : C.scheme.below (effC N N) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC N N) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd} (hσ : Witness (gTop N) σ)
    (hγ : SelfVis N γ) (hpos : ⊥ < γ) (hpc : γ < p (privateCell c))
    (hag : ∀ d, min (σ (a.val (.priv d.1))) γ = min (p d) γ) :
    ∃ B : ℕ, grid N B ∈ PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)) ∧
      ∃ (f : C.scheme.below (effC N N) → ExtOrd) (ν : ExtOrd → ExtOrd),
        RespectsSemanticsBelow C.rows (effC N N) f ∧ (∀ d, f d ≠ ⊤) ∧
        (∀ d, min (f d) (grid N B) = min (a.val (.priv d.1)) (grid N B)) ∧
        Witness (gTop N) ν ∧ (∀ x, ν x ≤ p (privateCell c)) ∧
        (∀ d, ν (f d) = min (p d) (p (privateCell c))) ∧
        γ ≤ ν (grid N B) ∧
        ∀ x, Short N x → min (ν x) γ = min (σ x) γ := by
  classical
  have hi := owner_index c hc
  let toEff := CellScheme.below.mono (D := C.scheme)
    (show GradedLe (C.scheme.cell c) (effC N N) from hi ▸ GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := C.scheme)
    (show GradedLe (effC N N) (C.scheme.cell c) from hi ▸ GradedLe.refl _)
  obtain ⟨st, hst, -, -, hprofile⟩ := a.property.2
  let s := st.v ∘ toEff
  let p' := p ∘ toEff
  have hs : RespectsSemanticsBelow C.rows (C.scheme.cell c) s := hst.v_respects.mono _
  have hp' : RespectsSemanticsBelow C.rows (C.scheme.cell c) p' := hp.mono _
  have hsource (e : C.scheme.below (C.scheme.cell c)) : s e = a.val (.priv e.1) :=
    (profile_present R st (.priv e.1)).symm.trans (congrFun hprofile (.priv e.1))
  obtain ⟨δ, hδ, hδpos, -, -, ⟨fac⟩⟩ :=
    PrivateRowFactorization.exists_factorization c (Fintype.card (Field P C)) hs hp'
      (fun e => by
        rw [hsource, hc]
        exact CanonicalPairedProfiles.inventory_coded _ _ a.property.1 _)
      (fun e => by rw [hsource, hc]; exact member_short R a _)
      (by simpa only [hc] using hσ) (by simpa only [hc] using hγ) hpos hpc
      (fun e => by rw [hsource]; exact hag (toEff e))
  rw [hc] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hm
  · exact (not_lt_of_ge (le_of_eq hz) hδpos).elim
  obtain ⟨B, hB, he⟩ := Finset.mem_image.mp hm
  change grid N B = δ at he
  subst δ
  refine ⟨B, Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨B, hB, rfl⟩),
    fac.source ∘ fromEff, fac.outgoing, fac.lawful.mono _,
    (fun d => fac.proper (fromEff d)), ?_, ?_, fac.bounded, ?_, fac.reaches, ?_⟩
  · intro d
    exact (fac.prefix_eq (fromEff d)).trans (congrArg (fun x => min x (grid N B)) (hsource _))
  · simpa only [hc] using fac.witness
  · intro d
    exact fac.readback (fromEff d)
  · simpa only [hc] using fac.caps

end
end VaughtConjecture.Knight.OrdinaryOwnerFactorization

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.OrdinaryFinalOwnerLift
section _Consolidated_005

/-! # Original-cap owner lifting on the ordinary final physical layer

From arbitrary lawful private prescriptions and target-local ambients, actual
availability/locality select the serving chart. Private-owner factorization,
ordinary catalogue repair, and supported inversion construct a new physical
section. Every installed coordinate retains the original external cap, and the
private prescription is read back capped at its active owner.

The cap identity is proved before lawfulness of the composite image. Only
bounded commutation is used for the composite; unrestricted faithful witness
composition is not asserted. Literal restoration above a proper owner remains
a separate predecessor-lifting step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalOwnerLift
open Transform Value ExtOrd CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue OrdinaryFinalReadback OrdinaryOwnerFactorization
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))
variable (priv : Cell C.scheme ↪ Cell D)
variable (hprivGrade : ∀ d, D.grade (priv d) = C.scheme.grade d)

private theorem cap_of_prefix {ν : ExtOrd → ExtOrd} (hν : Monotone ν)
    {δ γ x y : ExtOrd} (hr : γ ≤ ν δ) (he : min y δ = min x δ) :
    min (ν y) γ = min (ν x) γ := by
  have h (z) : min (ν (min z δ)) γ = min (ν z) γ := by
    rw [hν.map_min, min_assoc, min_eq_right hr]
  exact (h y).symm.trans ((congrArg (fun z => min (ν z) γ) he).trans (h x))

/-- All original auxiliary caps are retained against an arbitrary lawful
ambient. The output reads the prescription capped at the chosen active owner. -/
theorem exists_owner_capped_lift
    (hfields : ∀ a f, F.fields a f = a.val f)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    (c : Cell C.scheme) (hc : C.scheme.grade c = N)
    {p : C.scheme.below (effC N N) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC N N) p)
    {q : F.carrier.below (A, N) → ExtOrd}
    (hq : RespectsSemanticsBelow F.rows (A, N) q)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hpos : ⊥ < γ)
    (hpc : γ < p (privateCell c))
    (hag : ∀ d, min (q (privAt R F priv hprivGrade d.1)) γ = min (p d) γ) :
    ∃ w : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) w ∧
      (∀ d : C.scheme.below (effC N N),
        w (privAt R F priv hprivGrade d.1) = min (p d) (p (privateCell c))) ∧
      (∀ d, min (w d) γ = min (q d) γ) ∧
      ∀ d, w d ≤ p (privateCell c) := by
  let c' := privAt R F priv hprivGrade c
  have hc' : F.carrier.grade c'.1 = N :=
    (congrArg Prod.snd (F.old_index (priv c))).trans ((hprivGrade c).trans hc)
  have hreach : γ ≤ q c' := min_eq_right_iff.mp
    ((hag (privateCell c)).trans (min_eq_right hpc.le))
  let seed : OrdinaryFinalCatalogue.Member R := ⟨PairedSlotEncoding.normalize N (fun _ => ⊥),
    (CappedDonor.Ref.Admitted.zero R).normalize_mem_catalogue (fun _ => bot_ne_top)⟩
  obtain ⟨a, σ, hσ, hb, hchart⟩ := F.exists_cap_chart hq c' hc' seed hγ hreach
  have hread (d : C.scheme.below (effC N N)) :
      σ (a.val (.priv d.1)) = min (q (privAt R F priv hprivGrade d.1)) γ := by
    simpa only [privAt, oldAt, F.source_old, hpriv] using
      hchart (privAt R F priv hprivGrade d.1)
  obtain ⟨B, hB, f, ν, hf, hproper, hprefix, hν, hbound, hprivate, hνreach, hνcaps⟩ :=
    OrdinaryOwnerFactorization.exists_factorization R c hc a hp hσ hγ hpos hpc
      (fun d => by rw [min_eq_left (hb _), hread d]; exact hag d)
  have hBF : CanonicalPairedInverse.grid N B ∈ F.grid := hgrid ▸ hB
  obtain ⟨b, κ, hκ, -, hsource, hfread⟩ :=
    OrdinaryFinalRepair.exists_source_repair R F hfields hgrid hsupport priv hpriv
      a hf hproper hBF hprefix
  have hfieldShort : ∀ b f, Short N (F.fields b f) := by
    intro b f
    rw [hfields]
    exact member_short R b f
  have hgridShort : ∀ z ∈ F.grid, Short N z := by
    rw [hgrid]
    exact fun _ hz => CanonicalFieldLayer.grid_short N (Field P C) hz
  let w := fun d : F.carrier.below (A, N) => ν (κ (F.source b d.1))
  have hcaps (d : F.carrier.below (A, N)) : min (w d) γ = min (q d) γ := by
    exact (cap_of_prefix hν.mono hνreach (hsource d)).trans
      ((hνcaps _ (F.source_short hsupport hfieldShort hgridShort a d.1 d.2.2)).trans
        (by rw [hchart d, min_assoc, min_self]))
  refine ⟨w, ?_, ?_, hcaps, fun _ => hbound _⟩
  · exact map_respects_of_positive_cap_agreement (F.source_lawful b) hq
      (fun d => d.2.2) (bounded_comp hκ hν le_rfl) hpos.ne' hcaps
  · intro d
    change ν (κ (F.source b (F.old (priv d.1)))) = _
    rw [hfread]
    exact hprivate d

end
end VaughtConjecture.Knight.OrdinaryFinalOwnerLift

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.OrdinaryFinalPrivateLift
section _Consolidated_006

/-! # Literal private-face lifting on the ordinary final physical layer

The private original face is identified occurrence by occurrence. An active
maximal prescribed owner supplies the capped physical repair; the predecessor's
lower-grade lift restores every remaining private value literally, including
distinct invisible values and top. Inactive owners and bottom caps are handled
separately. Every auxiliary retains the original external cap.

This proves the one private-face lifting clause under explicit predecessor
source, face, and lower-lifting hypotheses. It does not construct the global
scope predecessor or assert bountifulness for the whole request plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalPrivateLift
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CoatomBoundaryExtension
open OrdinaryFinalCatalogue OrdinaryFinalReadback OrdinaryOwnerFactorization
open SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {ι : Type*} [DecidableEq ι] {A S : Finset ι} {D : CellScheme A}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))
variable (place : Fin N ↪ ι) (hS : Finset.univ.image place = S)
variable (hSA : S ⊆ A) (hne : S ≠ A)
variable (E : ExactSemanticFace (PointImageSemantics.rows C.scheme place hS C.rows) F.sem)

abbrev privateGrade (d : Cell C.scheme) : D.grade (E.map d) = C.scheme.grade d :=
  congrArg Prod.snd (E.index d)

abbrev privateEquiv : C.scheme.below (effC N N) ≃ F.carrier.below (S, N) :=
  NativePrivateFace.fullEquiv C place hS (F.inheritedFace hSA hne E)

theorem privateEquiv_mono (d : C.scheme.below (effC N N)) :
    CellScheme.below.mono (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩)
      (privateEquiv R F place hS hSA hne E d) =
      privAt R F E.map (privateGrade R F place hS E) d.1 := rfl

include hne

/-- Positive-cap lifting on the actual private lower set. The maximal owner
and the lower literal restoration are constructed, not extra assumptions. -/
theorem exists_positive_lift
    (hfields : ∀ a f, F.fields a f = a.val f)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (hpriv : ∀ a d, F.lower a (E.map d) = a.val (.priv d))
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hSA, le_rfl⟩))
    {p : F.carrier.below (S, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (S, N) p)
    {q : F.carrier.below (A, N) → ExtOrd}
    (hq : RespectsSemanticsBelow F.rows (A, N) q)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hpos : ⊥ < γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) e)) γ = min (p e) γ) :
    ∃ r : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) e) = p e := by
  classical
  by_cases hhigh : ∀ e : F.carrier.below (S, N), F.carrier.grade e.1 = N → p e ≤ γ
  · exact F.lift_inactive hSA hlift hp hq hγ hag hhigh
  push Not at hhigh
  obtain ⟨e₀, he₀, hpe₀⟩ := hhigh
  let e := privateEquiv R F place hS hSA hne E
  let pn := p ∘ e
  have hpn : RespectsSemanticsBelow C.rows (effC N N) pn :=
    (NativePrivateFace.respects_iff C place hS (F.inheritedFace hSA hne E) p).mp hp
  have hg (d : C.scheme.below (effC N N)) :
      F.carrier.grade (e d).1 = C.scheme.grade d.1 :=
    NativePrivateFace.fullEquiv_grade C place hS (F.inheritedFace hSA hne E) d
  let : Fintype (Cell C.scheme) := Fintype.ofFinite _
  let s := Finset.univ.filter (fun c : Cell C.scheme => C.scheme.grade c = N)
  have hs : (e.symm e₀).1 ∈ s := Finset.mem_filter.mpr ⟨Finset.mem_univ _, by
    rw [← hg, e.apply_symm_apply, he₀]⟩
  obtain ⟨c, hc, hm⟩ := Finset.exists_max_image s (fun c => pn (privateCell c))
    ⟨(e.symm e₀).1, hs⟩
  have hpc : γ < pn (privateCell c) := by
    have he : pn (privateCell (e.symm e₀).1) = p e₀ := by
      change p (e (e.symm e₀)) = p e₀
      rw [e.apply_symm_apply]
    exact hpe₀.trans_le (he ▸ hm (e.symm e₀).1 hs)
  have hcn : C.scheme.grade c = N := (Finset.mem_filter.mp hc).2
  have hmax (d : C.scheme.below (effC N N)) (hd : C.scheme.grade d.1 = N) :
      pn d ≤ pn (privateCell c) :=
    hm d.1 (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)
  obtain ⟨u, hu, hread, hcaps, -⟩ := OrdinaryFinalOwnerLift.exists_owner_capped_lift
    R F E.map (privateGrade R F place hS E) hfields hgrid hsupport hpriv c hcn
    hpn hq hγ hpos hpc (fun d => hag (e d))
  have hread' (d : F.carrier.below (S, N)) :
      u (CellScheme.below.mono (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) d) =
        min (p d) (pn (privateCell c)) := by
    obtain ⟨b, rfl⟩ := e.surjective d
    exact hread b
  have hhigh' (d : F.carrier.below (S, N)) (hd : F.carrier.grade d.1 = N) :
      p d ≤ pn (privateCell c) := by
    obtain ⟨b, rfl⟩ := e.surjective d
    exact hmax b ((hg b).symm.trans hd)
  have hM : SelfVis N (pn (privateCell c)) := by
    have hh : SelfVis (C.scheme.grade c) (pn (privateCell c)) :=
      (hpn.orderly (privateCell c)).symm
    rwa [hcn] at hh
  obtain ⟨r, hr, hprivate, hcap, -⟩ := F.restore hSA hlift hp hu hM hread' hhigh'
  exact ⟨r, hr, fun d => (GradeTailRestoration.cap_below (hcap d) hpc.le).trans
    (hcaps d), hprivate⟩

/-- All-cap private-face lifting, including independent bottom supply and
literal top. The only lifting premise belongs to the predecessor below N. -/
theorem private_lift
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (A, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (hpriv : ∀ a d, F.lower a (E.map d) = a.val (.priv d))
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hSA, le_rfl⟩)) :
    CappedLift F.rows (show GradedLe (S, N) (A, N) from ⟨hSA, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  by_cases hbot : γ = ⊥
  · let e := privateEquiv R F place hS hSA hne E
    have hpn := (NativePrivateFace.respects_iff C place hS
      (F.inheritedFace hSA hne E) p).mp hp
    have hgridShort : ∀ z ∈ F.grid, Short N z := by
      rw [hgrid]
      exact fun _ hz => CanonicalFieldLayer.grid_short N (Field P C) hz
    obtain ⟨b, δ, -, hv, hread, -⟩ := OrdinaryFinalBottom.exists_private_display R F
      hfields hgate hgridShort hsupport howners E.map hpriv hpn
    refine ⟨fun d => δ (F.source b d.1), hv, ?_, ?_⟩
    · intro d
      simp only [hbot, min_eq_right bot_le]
    · intro d
      obtain ⟨x, rfl⟩ := e.surjective d
      exact hread x
  · exact exists_positive_lift R F place hS hSA hne E hfields hgrid hsupport hpriv
      hlift hp hq hγ (bot_lt_iff_ne_bot.mpr hbot) hag

end
end VaughtConjecture.Knight.OrdinaryFinalPrivateLift

end

end _Consolidated_006
