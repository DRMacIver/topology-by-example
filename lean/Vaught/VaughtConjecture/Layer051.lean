/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer008
public import VaughtConjecture.Layer019
public import VaughtConjecture.Layer032

/-!
# `VaughtConjecture.Layer051`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.SourceCode
section _Consolidated_001

/-! # A shared finite source code at arbitrary bounded grades

Every lawful finite profile has a coded profile respecting the unchanged
semantics, with exact decoding and a direct outgoing faithful witness.
The codebook may contain additional values, so different profiles and
their restrictions can share it. Literal top receives a proper cap code.

Incoming locality uses `coded_locality_S` and the Cap Lemma, never general
transitivity. This constructs source profiles over existing lower domains,
not new controllers or the cross-localities between added rows. Decoding
an arbitrary lawful coded labelling is not asserted to preserve respect.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SourceCode

open AmalgamationPlan Transform Value ExtOrd

/-- All proper values that must decode exactly are listed in the codebook. -/
def Supported (S : Finset Ordinal.{0}) (x : ExtOrd) : Prop :=
  ∀ v, x = ofOrd v → v ∈ S

theorem supported_bot (S : Finset Ordinal.{0}) : Supported S ⊥ := by
  intro v h
  exact False.elim ((ofOrd_ne_bot v) h.symm)

theorem supported_top (S : Finset Ordinal.{0}) : Supported S ⊤ := by
  intro v h
  exact False.elim ((ofOrd_ne_top v) h.symm)

theorem Supported.min {S : Finset Ordinal.{0}} {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) : Supported S (min x y) := by
  rcases le_total x y with h | h
  · rwa [min_eq_left h]
  · rwa [min_eq_right h]

theorem Supported.keyed {S : Finset Ordinal.{0}} {x : ExtOrd}
    (h : Supported S x) (K : ℕ) : Keyed K S x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact keyed_bot _ _
  · exact keyed_top _ _
  · exact keyed_of_mem _ _ (h v rfl)

theorem supported_primRange {X : Type*} [Fintype X] (p : X → ExtOrd) (d : X) :
    Supported (primRange p) (p d) := fun _ hv => mem_primRange_of_eq hv

/-- One common codebook and grade bound; top is coded in the fresh cap block. -/
noncomputable def encode (K : ℕ) (S : Finset Ordinal.{0}) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ofOrd (capCode K S)
  | some (some v) => ofOrd (code K S v)

theorem encode_eq_cap (K : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) :
    encode K S x = min (encT K S x) (ofOrd (capCode K S)) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact (min_eq_left bot_le).symm
  · exact (min_eq_right le_top).symm
  · exact (min_eq_left (ofOrd_le_ofOrd.mpr (code_le_capCode K S v))).symm

theorem encode_coded (K : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) :
    IsCodedLabel K (encode K S x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact Or.inl rfl
  · exact capCode_isCoded _ _
  · exact code_isCoded _ _ _

theorem encode_selfVis (K : ℕ) (S : Finset Ordinal.{0}) {k : ℕ} (hk : k ≤ K)
    {x : ExtOrd} (hx : SelfVis k x) : SelfVis k (encode K S x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact selfVis_bot _
  · exact (capCode_selfVis _ _).mono hk
  · exact code_selfVis _ _ (selfVis_ofOrd_iff.mp hx) hk

theorem encode_le (K : ℕ) (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) (hxy : x ≤ y) :
    encode K S x ≤ encode K S y := by
  rw [encode_eq_cap, encode_eq_cap]
  exact min_le_min (encT_le_keyed _ _ (hx.keyed K) (hy.keyed K) hxy) le_rfl

theorem encode_min (K : ℕ) (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) :
    encode K S (min x y) = min (encode K S x) (encode K S y) := by
  rw [encode_eq_cap, encode_eq_cap, encode_eq_cap,
    encT_min_keyed _ _ (hx.keyed K) (hy.keyed K), min_min_min_comm, min_self]

/-- The decoder reads every supported label literally, including top. -/
theorem decode_encode (K : ℕ) (S : Finset Ordinal.{0}) {x : ExtOrd}
    (hx : Supported S x) : shift K S ⊤ (encode K S x) = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact shift_bot _ _ _
  · exact shift_capCode _ _ _
  · exact shift_code _ _ _ (hx v rfl)

theorem encode_eq_iff (K : ℕ) (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) : encode K S x = encode K S y ↔ x = y := by
  constructor
  · intro h
    have he := congrArg (shift K S ⊤) h
    rwa [decode_encode K S hx, decode_encode K S hy] at he
  · exact congrArg (encode K S)

/-- Cap agreement is transported in both directions when the same codebook
contains the input values and the cap; no cap visibility is needed here. -/
theorem cap_agreement_iff (K : ℕ) (S : Finset Ordinal.{0}) {x y γ : ExtOrd}
    (hx : Supported S x) (hy : Supported S y) (hγ : Supported S γ) :
    min (encode K S x) (encode K S γ) = min (encode K S y) (encode K S γ) ↔
      min x γ = min y γ := by
  rw [← encode_min K S hx hγ, ← encode_min K S hy hγ]
  exact encode_eq_iff K S (hx.min hγ) (hy.min hγ)

/-- A direct outgoing witness for the whole coded profile. This does not
compose an incoming witness with a decoder. -/
theorem outgoing {X : Type*} (grade : X → ℕ) (p : X → ExtOrd) (K : ℕ)
    (S : Finset Ordinal.{0}) (hK : ∀ d, grade d ≤ K) (hS : ∀ d, Supported S (p d))
    {ρ : ExtOrd} (hρ : SelfVis K ρ) :
    TransformsTo grade (fun d => encode K S (p d)) (fun d => min (p d) ρ) := by
  have h := transformsTo_of_shift K S ⊤ grade (extVisibilityReplace_top _ _)
    (fun _ _ => le_top) (fun d => encode K S (p d)) hρ
  convert h using 1
  funext d
  rw [ite_eq_left (hK d), decode_encode K S (hS d)]

section Semantics

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ} {p : D.below BJ → ExtOrd}

/-- The coded profile respects every unchanged inherited row. The codebook
may contain other profiles' values; only inclusion of this one's is required. -/
theorem respectsBelow (K : ℕ) (S : Finset Ordinal.{0}) (hK : BJ.2 ≤ K)
    (hp : RespectsSemanticsBelow sem BJ p) (hS : ∀ d, Supported S (p d)) :
    RespectsSemanticsBelow sem BJ (fun d => encode K S (p d)) where
  orderly d := (encode_selfVis K S (d.2.2.trans hK) (hp.orderly d).symm).symm
  locality c := by
    let _ : Fintype (D.below (D.cell c.1)) := Fintype.ofFinite _
    have he := coded_locality_S (fun d : D.below (D.cell c.1) => D.grade d.1)
      (sem.E c.1) (fun d => p (CellScheme.below.incl c d)) ⟨c.1, GradedLe.refl _⟩
      (fun d => d.2.2) (fun d => (hp.orderly _).symm) (hp.locality c)
      (c.2.2.trans hK) S
      (fun d => keyed_min _ _ ((hS (CellScheme.below.incl c d)).keyed K) ((hS c).keyed K))
    rw [show CellScheme.below.incl c ⟨c.1, GradedLe.refl _⟩ = c from rfl] at he
    have ht := he.cap (fun d => (d.2.2.trans c.2.2).trans hK) (capCode_selfVis K S)
    convert ht using 1
    funext d
    rw [encode_eq_cap, encode_eq_cap,
      encT_min_keyed _ _ ((hS (CellScheme.below.incl c d)).keyed K) ((hS c).keyed K),
      min_min_min_comm, min_self]
  availability d e hs hg := by
    obtain ⟨f, hf, hle⟩ := hp.availability d e hs hg
    exact ⟨f, hf, encode_le K S (hS d) (hS f) hle⟩

/-- Restriction uses the same global codebook, not a renumbered local one.
The actual lower-domain inclusion keeps every occurrence. -/
theorem restrict_respects (K : ℕ) (S : Finset Ordinal.{0}) (hK : BJ.2 ≤ K)
    (hp : RespectsSemanticsBelow sem BJ p) (hS : ∀ d, Supported S (p d))
    (h : GradedLe CI BJ) :
    RespectsSemanticsBelow sem CI (fun d => encode K S (p (CellScheme.below.mono h d))) :=
  (respectsBelow K S hK hp hS).mono h

/-- A finite source profile exists over every lawful lower-domain labelling.
Incoming respect, finite coding and literal outgoing decoding are
constructed, not fields assumed of a prospective enlargement. -/
theorem exists_source [Fintype (D.below BJ)] (K : ℕ) (hK : BJ.2 ≤ K)
    (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ q : D.below BJ → ExtOrd,
      RespectsSemanticsBelow sem BJ q ∧ (∀ d, IsCodedLabel K (q d)) ∧
      (∀ d, shift K (primRange p) ⊤ (q d) = p d) ∧
      ∀ ρ, SelfVis K ρ →
        TransformsTo (fun d : D.below BJ => D.grade d.1) q (fun d => min (p d) ρ) := by
  refine ⟨fun d => encode K (primRange p) (p d),
    respectsBelow K _ hK hp (supported_primRange p), fun d => encode_coded K _ _,
    fun d => decode_encode K _ (supported_primRange p d), ?_⟩
  intro ρ hρ
  exact outgoing _ p K _ (fun d => d.2.2.trans hK) (supported_primRange p) hρ

end Semantics

end VaughtConjecture.Knight.SourceCode

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.HighGradeExtension
section _Consolidated_002

/-! # A full-scope row above an arbitrary retained grade bound

Rows through grade `k` are retained literally. One full-scope cell of a
strictly higher grade receives a lawful source profile on the retained
part and a visible diagonal; every other higher row is mute. The retained
semantics may already contain non-mute higher-grade controllers.

The construction changes rows on an existing carrier. It neither adds a
point nor supplies the missing proper mixed scopes of a point extension.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.HighGradeExtension

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}

structure Data (D : CellScheme A) (k : ℕ) where
  base : Semantics D
  high : Cell D
  above : k < D.grade high
  full : D.scope high = A
  profile : D.below (A, k) → ExtOrd
  lawful : RespectsSemanticsBelow base (A, k) profile
  diagonal : ExtOrd
  visible : SelfVis (D.grade high) diagonal

namespace Data

variable (F : Data D k) {BJ : Finset ι × ℕ}

def oldCell (d : Cell D) (hd : D.grade d ≤ k) : D.below (A, k) :=
  ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩

def display (d : Cell D) : ExtOrd :=
  if hd : D.grade d ≤ k then F.profile (oldCell d hd) else
    if d = F.high then F.diagonal else ⊥

theorem display_old (d : Cell D) (hd : D.grade d ≤ k) :
    F.display d = F.profile (oldCell d hd) := by simp only [display, hd, ↓reduceDIte]

theorem display_high : F.display F.high = F.diagonal := by
  simp only [display, not_le_of_gt F.above, ↓reduceDIte, ↓reduceIte]

theorem display_other (d : Cell D) (hd : ¬D.grade d ≤ k) (hne : d ≠ F.high) :
    F.display d = ⊥ := by simp only [display, hd, hne, ↓reduceDIte, ↓reduceIte]

theorem display_visible (d : Cell D) : SelfVis (D.grade d) (F.display d) := by
  by_cases hd : D.grade d ≤ k
  · rw [F.display_old d hd]
    exact (F.lawful.orderly _).symm
  · by_cases he : d = F.high
    · subst d
      rw [F.display_high]
      exact F.visible
    · rw [F.display_other d hd he]
      exact selfVis_bot _

def rows : Semantics D where
  E c d := if D.grade c ≤ k then F.base.E c d else
    if c = F.high then F.display d.1 else ⊥
  orderly c d := by
    split_ifs with hc he
    · exact F.base.orderly c d
    · exact (F.display_visible d.1).symm
    · exact (selfVis_bot _).symm

theorem row_old {c : Cell D} (hc : D.grade c ≤ k) : F.rows.E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceIte]

theorem row_high (d : D.below (D.cell F.high)) : F.rows.E F.high d = F.display d.1 := by
  simp only [rows, not_le_of_gt F.above, ↓reduceIte]

theorem rows_high : F.rows.E F.high = fun d => F.display d.1 := funext F.row_high

theorem row_mute {c : Cell D} (hc : ¬D.grade c ≤ k) (he : c ≠ F.high)
    (d : D.below (D.cell c)) : F.rows.E c d = ⊥ := by
  simp only [rows, hc, he, ↓reduceIte]

theorem old_respects_iff (hJ : BJ.2 ≤ k) {p : D.below BJ → ExtOrd} :
    RespectsSemanticsBelow F.rows BJ p ↔ RespectsSemanticsBelow F.base BJ p := by
  constructor <;> intro hp <;> refine ⟨hp.orderly, ?_, hp.availability⟩
  · intro c
    simpa only [F.row_old (c.2.2.trans hJ)] using hp.locality c
  · intro c
    rw [F.row_old (c.2.2.trans hJ)]
    exact hp.locality c

theorem high_index {e : Cell D} (hs : D.scope F.high ⊆ D.scope e)
    (hg : D.grade F.high = D.grade e) : D.cell F.high = D.cell e := by
  apply Prod.ext
  · apply Finset.Subset.antisymm hs
    rw [F.full]
    exact D.isPlan.subset_of_mem (D.scope_mem_plan e)
  · exact hg

/-- Every locality and availability of the constructed rows follows from
old consistency and the lawful old profile, including its higher grades. -/
theorem consistent (hb : F.base.IsConsistent) : F.rows.IsConsistent := by
  intro c
  by_cases hc : D.grade c ≤ k
  · apply (F.old_respects_iff hc).mpr
    simpa only [F.row_old hc] using hb c
  refine ⟨F.rows.orderly c, ?_, ?_⟩
  · intro d
    by_cases he : c = F.high
    · subst c
      by_cases hd : D.grade d.1 ≤ k
      · have ht := F.lawful.locality (oldCell d.1 hd)
        have hlow (e : D.below (D.cell d.1)) : D.grade e.1 ≤ k := e.2.2.trans hd
        simpa only [F.row_old hd, F.rows_high, F.display_old d.1 hd,
          F.display_old _ (hlow _),
          CellScheme.below.incl, oldCell] using ht
      · by_cases hdhi : d.1 = F.high
        · rcases d with ⟨d, hdle⟩
          dsimp only at hdhi
          subst d
          have ht := (TransformsTo.refl
            (grade := fun e : D.below (D.cell F.high) => D.grade e.1)
            (F.rows.E F.high)).cap (fun e => e.2.2) F.visible
          simpa only [F.rows_high, F.display_high, CellScheme.below.incl] using ht
        · simpa only [F.rows_high, F.display_other d.1 hd hdhi, min_bot_right] using
            (TransformsTo.to_bot (grade := fun e : D.below (D.cell d.1) => D.grade e.1)
              (F.rows.E d.1))
    · simpa only [rows, hc, he, ↓reduceIte, min_bot_right] using
        (TransformsTo.to_bot (grade := fun e : D.below (D.cell d.1) => D.grade e.1)
          (F.rows.E d.1))
  · intro d e hs hg
    by_cases he : c = F.high
    · subst c
      by_cases hd : D.grade d.1 ≤ k
      · have he : D.grade e.1 ≤ k := hg ▸ hd
        obtain ⟨f, hf, hv⟩ := F.lawful.availability
          (oldCell d.1 hd) (oldCell e.1 he) hs hg
        have hfb : GradedLe (D.cell f.1) (D.cell F.high) := by rw [hf]; exact e.2
        refine ⟨⟨f.1, hfb⟩, hf, ?_⟩
        simpa only [F.rows_high, F.display_old d.1 hd, F.display_old f.1 f.2.2,
          show oldCell f.1 f.2.2 = f from Subtype.ext rfl] using hv
      · by_cases hdhi : d.1 = F.high
        · refine ⟨d, ?_, le_rfl⟩
          rw [hdhi]
          exact F.high_index (by simpa only [hdhi] using hs) (by simpa only [hdhi] using hg)
        · refine ⟨e, rfl, ?_⟩
          rw [F.row_high, F.display_other d.1 hd hdhi]
          exact bot_le
    · exact ⟨e, rfl, by simp only [F.row_mute hc he, le_refl]⟩

theorem mute_label {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows BJ p) (c : D.below BJ)
    (hc : ¬D.grade c.1 ≤ k) (hne : c.1 ≠ F.high) : p c = ⊥ := by
  rcases c with ⟨c, hcBJ⟩
  obtain ⟨g, σ, _, _, hbot, _, _, he⟩ := hp.locality ⟨c, hcBJ⟩
  have hh := he ⟨c, GradedLe.refl _⟩
  change min (p ⟨c, hcBJ⟩) (p ⟨c, hcBJ⟩) =
    min (σ (F.rows.E c ⟨c, GradedLe.refl _⟩)) (g (D.grade c)) at hh
  simpa only [rows, hc, hne, ↓reduceIte, hbot, min_bot_left, min_self] using hh

end Data

end VaughtConjecture.Knight.HighGradeExtension

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.HighGradeLifting
section _Consolidated_003

/-! # Unrestricted lifting across a fresh higher grade

Lift the retained part by its bountifulness. At the new controller keep
the prescribed value if present, and otherwise cap its actual ambient
value at the original cap. Its locality follows by the Cap Lemma. No
separated-source, uniqueness, selected-label, or whole-ambient hypothesis
is imposed on the lower-grade semantics.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.HighGradeExtension.Data

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
  (F : Data D k) {BJ CI : Finset ι × ℕ}

def cut (BJ : Finset ι × ℕ) (k : ℕ) : Finset ι × ℕ := (BJ.1, min BJ.2 k)

omit [DecidableEq ι] in
theorem cut_le : GradedLe (cut BJ k) BJ := ⟨Finset.Subset.refl _, min_le_left _ _⟩

omit [DecidableEq ι] in
theorem cut_mono (h : GradedLe CI BJ) : GradedLe (cut CI k) (cut BJ k) :=
  ⟨h.1, min_le_min h.2 le_rfl⟩

theorem cut_mem (hk : 1 ≤ k) (h : BJ ∈ Plan.gradedPlan D.plan) :
    cut BJ k ∈ Plan.gradedPlan D.plan := by
  obtain ⟨hB, hJ, hcard⟩ := Plan.mem_gradedPlan.mp h
  exact Plan.mem_gradedPlan.mpr ⟨hB, lt_min hJ (Nat.lt_of_lt_of_le (by decide) hk),
    (min_le_left _ _).trans hcard⟩

theorem respects_of {r : D.below (cut BJ k) → ExtOrd} {q : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow F.base (cut BJ k) r)
    (hread : ∀ d : D.below BJ, ∀ hd : D.grade d.1 ≤ k,
      q d = r ⟨d.1, d.2.1, le_min d.2.2 hd⟩)
    (hvis : ∀ d, SelfVis (D.grade d.1) (q d))
    (hmute : ∀ d, ¬D.grade d.1 ≤ k → d.1 ≠ F.high → q d = ⊥)
    (hhigh : ∀ c : D.below BJ, c.1 = F.high →
      TransformsTo (fun d : D.below (D.cell c.1) => D.grade d.1) (F.rows.E c.1)
        (fun d => min (q (CellScheme.below.incl c d)) (q c))) :
    RespectsSemanticsBelow F.rows BJ q where
  orderly d := (hvis d).symm
  locality c := by
    by_cases hc : D.grade c.1 ≤ k
    · rw [F.row_old hc]
      have ht := hr.locality ⟨c.1, c.2.1, le_min c.2.2 hc⟩
      convert ht using 1
      funext d
      rw [hread c hc, hread (CellScheme.below.incl c d) (d.2.2.trans hc)]
      rfl
    · by_cases he : c.1 = F.high
      · exact hhigh c he
      · simpa only [hmute c hc he, min_bot_right] using
          (TransformsTo.to_bot (grade := fun d : D.below (D.cell c.1) => D.grade d.1)
            (F.rows.E c.1))
  availability d e hs hg := by
    by_cases hd : D.grade d.1 ≤ k
    · have he : D.grade e.1 ≤ k := hg ▸ hd
      obtain ⟨f, hf, hv⟩ := hr.availability
        ⟨d.1, d.2.1, le_min d.2.2 hd⟩ ⟨e.1, e.2.1, le_min e.2.2 he⟩ hs hg
      have hfb : GradedLe (D.cell f.1) BJ := f.2.trans cut_le
      have hfk : D.grade f.1 ≤ k := f.2.2.trans (min_le_right _ _)
      refine ⟨⟨f.1, hfb⟩, hf, ?_⟩
      rw [hread d hd, hread ⟨f.1, hfb⟩ hfk]
      exact hv
    · by_cases he : d.1 = F.high
      · refine ⟨d, ?_, le_rfl⟩
        rw [he]
        exact F.high_index (by simpa only [he] using hs) (by simpa only [he] using hg)
      · exact ⟨e, rfl, by rw [hmute d hd he]; exact bot_le⟩

def fill (r : D.below (cut BJ k) → ExtOrd) (η : ExtOrd) (d : D.below BJ) : ExtOrd :=
  if hd : D.grade d.1 ≤ k then r ⟨d.1, d.2.1, le_min d.2.2 hd⟩ else
    if d.1 = F.high then η else ⊥

theorem fill_old {r : D.below (cut BJ k) → ExtOrd} {η : ExtOrd}
    (d : D.below BJ) (hd : D.grade d.1 ≤ k) :
    F.fill r η d = r ⟨d.1, d.2.1, le_min d.2.2 hd⟩ := by
  simp only [fill, hd, ↓reduceDIte]

theorem fill_high {r : D.below (cut BJ k) → ExtOrd} {η : ExtOrd}
    (hc : GradedLe (D.cell F.high) BJ) : F.fill r η ⟨F.high, hc⟩ = η := by
  simp only [fill, not_le_of_gt F.above, ↓reduceDIte, ↓reduceIte]

theorem fill_mute {r : D.below (cut BJ k) → ExtOrd} {η : ExtOrd}
    (d : D.below BJ) (hd : ¬D.grade d.1 ≤ k) (he : d.1 ≠ F.high) :
    F.fill r η d = ⊥ := by simp only [fill, hd, he, ↓reduceDIte, ↓reduceIte]

private theorem base_lift (hb : F.base.IsBountiful)
    (hCI : CI ∈ Plan.gradedPlan D.plan) (hBJ : BJ ∈ Plan.gradedPlan D.plan)
    (h : GradedLe CI BJ) (p : D.below CI → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow F.base CI p) (hq : RespectsSemanticsBelow F.base BJ q)
    (hγ : SelfVis BJ.2 γ)
    (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ out, RespectsSemanticsBelow F.base BJ out ∧
      (∀ d, min (out d) γ = min (q d) γ) ∧
      ∀ d, out (CellScheme.below.mono h d) = p d := by
  by_cases he : CI = BJ
  · subst BJ
    exact ⟨p, hp, fun d => (hag d).symm, fun _ => rfl⟩
  · exact hb CI BJ hCI hBJ h he p q γ hp hq hγ hag

private theorem below_eta (d : D.below BJ) (hd : GradedLe (D.cell d.1) BJ) :
    (⟨d.1, hd⟩ : D.below BJ) = d := Subtype.ext rfl

/-- Whole-scheme bountifulness follows from the old bountifulness. The
new grade is above the retained bound, while its scope is the whole carrier. -/
theorem bountiful (hk : 1 ≤ k) (hb : F.base.IsBountiful) : F.rows.IsBountiful := by
  classical
  intro CI BJ hCI hBJ hle _ p q γ hp hq hγ hag
  let i : GradedLe (cut CI k) CI := cut_le
  let j : GradedLe (cut BJ k) BJ := cut_le
  let ij : GradedLe (cut CI k) (cut BJ k) := cut_mono hle
  have hp1 := (F.old_respects_iff (min_le_right _ _)).mp (hp.mono i)
  have hq1 := (F.old_respects_iff (min_le_right _ _)).mp (hq.mono j)
  have hγJ : SelfVis BJ.2 γ := hγ
  obtain ⟨r, hr, hcap, hpres⟩ := F.base_lift hb (cut_mem hk hCI) (cut_mem hk hBJ) ij
    _ _ γ hp1 hq1 (hγJ.mono (min_le_left _ _))
      (fun d => hag (CellScheme.below.mono i d))
  let η : ExtOrd := if hi : GradedLe (D.cell F.high) CI then p ⟨F.high, hi⟩
    else if hj : GradedLe (D.cell F.high) BJ then min (q ⟨F.high, hj⟩) γ else ⊥
  let out := F.fill r η
  have ηvis : SelfVis (D.grade F.high) η := by
    dsimp only [η]
    split_ifs with hi hj
    · exact (hp.orderly ⟨F.high, hi⟩).symm
    · exact selfVis_min (hq.orderly ⟨F.high, hj⟩).symm (hγJ.mono hj.2)
    · exact selfVis_bot _
  have outcap (d : D.below BJ) : min (out d) γ = min (q d) γ := by
    by_cases hd : D.grade d.1 ≤ k
    · have ht := hcap ⟨d.1, d.2.1, le_min d.2.2 hd⟩
      simpa only [out, fill, hd, ↓reduceDIte, CellScheme.below.mono, below_eta] using ht
    · by_cases he : d.1 = F.high
      · rcases d with ⟨d, hdBJ⟩
        dsimp only at he
        subst d
        rw [show out ⟨F.high, hdBJ⟩ = η from F.fill_high hdBJ]
        dsimp only [η]
        by_cases hi : GradedLe (D.cell F.high) CI
        · rw [dite_eq_left hi]
          simpa only [CellScheme.below.mono, below_eta] using (hag ⟨F.high, hi⟩).symm
        · rw [dite_eq_right hi, dite_eq_left hdBJ]
          simp only [min_assoc, min_self]
      · simp only [out, F.fill_mute d hd he, F.mute_label hq d hd he]
  have outpres (d : D.below CI) : out (CellScheme.below.mono hle d) = p d := by
    by_cases hd : D.grade d.1 ≤ k
    · have ht := hpres ⟨d.1, d.2.1, le_min d.2.2 hd⟩
      simpa only [out, fill, hd, ↓reduceDIte, CellScheme.below.mono, below_eta] using ht
    · by_cases he : d.1 = F.high
      · rcases d with ⟨d, hdCI⟩
        dsimp only at he
        subst d
        change F.fill r η ⟨F.high, hdCI.trans hle⟩ = _
        rw [F.fill_high]
        exact dite_eq_left hdCI
      · simp only [out, fill, CellScheme.below.mono, hd, he, ↓reduceDIte, ↓reduceIte,
          F.mute_label hp d hd he]
  refine ⟨out, ?_, outcap, outpres⟩
  apply F.respects_of hr (fun d hd => F.fill_old d hd)
  · intro d
    by_cases hd : D.grade d.1 ≤ k
    · simpa only [fill, hd, ↓reduceDIte] using
        (hr.orderly ⟨d.1, d.2.1, le_min d.2.2 hd⟩).symm
    · by_cases he : d.1 = F.high
      · rcases d with ⟨d, hdBJ⟩
        dsimp only at he
        subst d
        simpa only [fill, not_le_of_gt F.above, ↓reduceDIte, ↓reduceIte] using ηvis
      · simpa only [fill, hd, he, ↓reduceDIte, ↓reduceIte] using selfVis_bot (D.grade d.1)
  · exact fun d hd he => F.fill_mute d hd he
  · rintro ⟨c, hcBJ⟩ he
    dsimp only at he
    subst c
    by_cases hi : GradedLe (D.cell F.high) CI
    · have read (e : D.below (D.cell F.high)) :
          out ⟨e.1, e.2.trans hcBJ⟩ = p ⟨e.1, e.2.trans hi⟩ := outpres ⟨e.1, e.2.trans hi⟩
      have readc : out ⟨F.high, hcBJ⟩ = p ⟨F.high, hi⟩ := outpres ⟨F.high, hi⟩
      convert hp.locality ⟨F.high, hi⟩ using 1
      funext e
      change min (out ⟨e.1, e.2.trans hcBJ⟩) (out ⟨F.high, hcBJ⟩) = _
      rw [read e, readc]
      rfl
    · have readc : out ⟨F.high, hcBJ⟩ = min (q ⟨F.high, hcBJ⟩) γ := by
        rw [show out ⟨F.high, hcBJ⟩ = η from F.fill_high hcBJ]
        simp only [η, dite_eq_right hi, dite_eq_left hcBJ]
      have ht := (hq.locality ⟨F.high, hcBJ⟩).cap (fun e => e.2.2) (hγJ.mono hcBJ.2)
      convert ht using 1
      funext e
      change min (out ⟨e.1, e.2.trans hcBJ⟩) (out ⟨F.high, hcBJ⟩) = _
      rw [readc]
      calc
        _ = min (min (out ⟨e.1, e.2.trans hcBJ⟩) γ) (q ⟨F.high, hcBJ⟩) := by ac_rfl
        _ = min (min (q ⟨e.1, e.2.trans hcBJ⟩) γ) (q ⟨F.high, hcBJ⟩) :=
          congrArg (fun x => min x (q ⟨F.high, hcBJ⟩)) (outcap ⟨e.1, e.2.trans hcBJ⟩)
        _ = _ := by dsimp only [CellScheme.below.incl]; ac_rfl

end VaughtConjecture.Knight.HighGradeExtension.Data

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.HighGradeSource
section _Consolidated_004

/-! # Choosing a coded higher row for an arbitrary lawful retained labelling

The source is constructed from the retained labels and a separately chosen
self-visible high label. It respects the old rows by fixed-key recoding,
and a direct decoder witnesses the selected section. No general faithful
composition, domination, or equality among the prescribed labels is used.

Together with `Data.bountiful`, this supplies both a selected positive
section and unrestricted bountifulness on the resulting fixed rows. It
does not require arbitrary later capped lifts to keep that positive demand.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.HighGradeExtension

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
  (base : Semantics D) (h : Cell D) (hh : k < D.grade h) (hfull : D.scope h = A)
  (p : D.below (A, k) → ExtOrd) (hp : RespectsSemanticsBelow base (A, k) p)
  (N : ExtOrd) (hN : SelfVis (D.grade h) N)

noncomputable def sourceValues : Finset Ordinal := by
  let _ : Fintype (D.below (A, k)) := Fintype.ofFinite _
  exact primRange p ∪ primRange (fun _ : Unit => N)

theorem supported_old (d : D.below (A, k)) : SourceCode.Supported (sourceValues p N) (p d) := by
  let _ : Fintype (D.below (A, k)) := Fintype.ofFinite _
  intro v hv
  exact Finset.mem_union_left _ (mem_primRange_of_eq hv)

theorem supported_new : SourceCode.Supported (sourceValues p N) N := by
  intro v hv
  apply Finset.mem_union_right
  exact mem_primRange_of_eq (target := fun _ : Unit => N) (d := ()) hv

/-- The new high row is selected jointly with its selected labelling. -/
noncomputable def adapted : Data D k where
  base := base
  high := h
  above := hh
  full := hfull
  profile d := SourceCode.encode (D.grade h) (sourceValues p N) (p d)
  lawful := SourceCode.respectsBelow (D.grade h) (sourceValues p N) hh.le hp
    (supported_old p N)
  diagonal := SourceCode.encode (D.grade h) (sourceValues p N) N
  visible := SourceCode.encode_selfVis _ _ le_rfl hN

def selected (d : Cell D) : ExtOrd :=
  if hd : D.grade d ≤ k then p (Data.oldCell d hd) else if d = h then N else ⊥

theorem selected_old (d : Cell D) (hd : D.grade d ≤ k) :
    selected h p N d = p (Data.oldCell d hd) := by simp only [selected, hd, ↓reduceDIte]

include hh in
theorem selected_high : selected h p N h = N := by
  simp only [selected, not_le_of_gt hh, ↓reduceDIte, ↓reduceIte]

theorem selected_other (d : Cell D) (hd : ¬D.grade d ≤ k) (he : d ≠ h) :
    selected h p N d = ⊥ := by simp only [selected, hd, he, ↓reduceDIte, ↓reduceIte]

include hh in
theorem selected_supported (d : Cell D) :
    SourceCode.Supported (sourceValues p N) (selected h p N d) := by
  by_cases hd : D.grade d ≤ k
  · rw [selected_old h p N d hd]
    exact supported_old p N _
  · by_cases he : d = h
    · subst d
      rw [selected_high h hh p N]
      exact supported_new p N
    · rw [selected_other h p N d hd he]
      exact SourceCode.supported_bot _

include hh hp hN in
theorem selected_visible (d : Cell D) : SelfVis (D.grade d) (selected h p N d) := by
  by_cases hd : D.grade d ≤ k
  · rw [selected_old h p N d hd]
    exact (hp.orderly _).symm
  · by_cases he : d = h
    · subst d
      rw [selected_high h hh p N]
      exact hN
    · rw [selected_other h p N d hd he]
      exact selfVis_bot _

theorem source_read (d : D.below (D.cell h)) :
    (adapted base h hh hfull p hp N hN).rows.E h d =
      SourceCode.encode (D.grade h) (sourceValues p N) (selected h p N d.1) := by
  simp only [Data.rows, adapted, not_le_of_gt hh, ↓reduceIte]
  by_cases hd : D.grade d.1 ≤ k
  · simp only [Data.display, selected, hd, ↓reduceDIte]
  · by_cases he : d.1 = h
    · simp only [Data.display, selected, he, not_le_of_gt hh, ↓reduceDIte, ↓reduceIte]
    · simp only [Data.display, selected, hd, he, ↓reduceDIte, ↓reduceIte,
        SourceCode.encode]

/-- The new row has exactly the equalities of the selected labels on its
actual occurrences. In particular, retained positive highs are not muted. -/
theorem source_eq_iff (d e : D.below (D.cell h)) :
    (adapted base h hh hfull p hp N hN).rows.E h d =
        (adapted base h hh hfull p hp N hN).rows.E h e ↔
      selected h p N d.1 = selected h p N e.1 := by
  rw [source_read base h hh hfull p hp N hN d, source_read base h hh hfull p hp N hN e]
  exact SourceCode.encode_eq_iff _ _ (selected_supported h hh p N d.1)
    (selected_supported h hh p N e.1)

theorem source_bot_iff (d : D.below (D.cell h)) :
    (adapted base h hh hfull p hp N hN).rows.E h d = ⊥ ↔ selected h p N d.1 = ⊥ := by
  rw [source_read base h hh hfull p hp N hN d]
  change SourceCode.encode _ _ _ = SourceCode.encode (D.grade h) (sourceValues p N) ⊥ ↔ _
  exact SourceCode.encode_eq_iff _ _ (selected_supported h hh p N d.1)
    (SourceCode.supported_bot _)

/-- All retained labels, including previously active high controllers, are
literal. The new label is any self-visible value, including bottom or top. -/
theorem selected_respects :
    RespectsSemantics (adapted base h hh hfull p hp N hN).rows (selected h p N) where
  orderly d := (selected_visible base h hh p hp N hN d).symm
  locality c := by
    let F := adapted base h hh hfull p hp N hN
    change TransformsTo _ (F.rows.E c) (fun d => min (selected h p N d.1) (selected h p N c))
    by_cases hc : D.grade c ≤ k
    · rw [F.row_old hc]
      have ht := hp.locality (Data.oldCell c hc)
      dsimp only [Data.oldCell, CellScheme.below.incl] at ht
      dsimp only [F, adapted]
      convert ht using 1
      funext d
      rw [selected_old h p N c hc, selected_old h p N d.1 (d.2.2.trans hc)]
      rfl
    · by_cases he : c = h
      · subst c
        have ht := SourceCode.outgoing (fun d : D.below (D.cell h) => D.grade d.1)
          (fun d => selected h p N d.1) (D.grade h) (sourceValues p N)
          (fun d => d.2.2) (fun d => selected_supported h hh p N d.1) hN
        have hs : F.rows.E h = fun d =>
            SourceCode.encode (D.grade h) (sourceValues p N) (selected h p N d.1) :=
          funext (source_read base h hh hfull p hp N hN)
        rw [hs, selected_high h hh p N]
        exact ht
      · simpa only [selected_other h p N c hc he, min_bot_right] using
          (TransformsTo.to_bot (grade := fun d : D.below (D.cell c) => D.grade d.1) (F.rows.E c))
  availability d e hs hg := by
    by_cases hd : D.grade d ≤ k
    · have he : D.grade e ≤ k := hg ▸ hd
      obtain ⟨f, hf, hv⟩ := hp.availability (Data.oldCell d hd) (Data.oldCell e he) hs hg
      refine ⟨f.1, hf, ?_⟩
      simpa only [selected_old h p N d hd, selected_old h p N f.1 f.2.2,
        show Data.oldCell f.1 f.2.2 = f from Subtype.ext rfl] using hv
    · by_cases he : d = h
      · refine ⟨d, ?_, le_rfl⟩
        rw [he]
        exact (adapted base h hh hfull p hp N hN).high_index
          (by simpa only [adapted, he] using hs) (by simpa only [adapted, he] using hg)
      · exact ⟨e, rfl, by rw [selected_other h p N d hd he]; exact bot_le⟩

theorem coded (hb : base.IsCoded) : (adapted base h hh hfull p hp N hN).rows.IsCoded := by
  intro c d
  let F := adapted base h hh hfull p hp N hN
  change IsCodedLabel (D.grade c) (F.rows.E c d)
  by_cases hc : D.grade c ≤ k
  · rw [F.row_old hc]
    exact hb c d
  · by_cases he : c = h
    · subst c
      rw [source_read base h hh hfull p hp N hN]
      exact SourceCode.encode_coded _ _ _
    · exact Or.inl (F.row_mute hc he d)

include hh hfull hp hN in
/-- A genuine existence theorem: the codebook, source row, selected
section, consistency, and all unrestricted lifts are constructed. -/
theorem exists_extension (hk : 1 ≤ k) (hc : base.IsConsistent)
    (hb : base.IsBountiful) (hcode : base.IsCoded) :
    ∃ (rows : Semantics D) (q : Cell D → ExtOrd),
      rows.IsConsistent ∧ rows.IsBountiful ∧ rows.IsCoded ∧ RespectsSemantics rows q ∧
      (∀ c, D.grade c ≤ k → rows.E c = base.E c) ∧
      (∀ d : D.below (A, k), q d.1 = p d) ∧ q h = N := by
  let F := adapted base h hh hfull p hp N hN
  refine ⟨F.rows, selected h p N, F.consistent hc, F.bountiful hk hb,
    coded base h hh hfull p hp N hN hcode, selected_respects base h hh hfull p hp N hN,
    fun c hc => F.row_old hc, ?_, selected_high h hh p N⟩
  intro d
  rw [selected_old h p N d.1 d.2.2]
  exact congrArg p (Subtype.ext rfl)

variable {n : ℕ} {D : CellScheme (ι := Fin n) Finset.univ} {k : ℕ}

/-- Complete carrier packaging. Completeness belongs to the unchanged carrier. -/
noncomputable def domain (base : SemScheme n) (h : Cell base.scheme)
    (hh : k < base.scheme.grade h) (hfull : base.scheme.scope h = Finset.univ)
    (hk : 1 ≤ k) (p : base.scheme.below (Finset.univ, k) → ExtOrd)
    (hp : RespectsSemanticsBelow base.rows (Finset.univ, k) p)
    (N : ExtOrd) (hN : SelfVis (base.scheme.grade h) N) : SemScheme n where
  scheme := base.scheme
  rows := (adapted base.rows h hh hfull p hp N hN).rows
  consistent := (adapted base.rows h hh hfull p hp N hN).consistent base.consistent
  bountiful := (adapted base.rows h hh hfull p hp N hN).bountiful hk base.bountiful
  rows_coded := coded base.rows h hh hfull p hp N hN base.rows_coded
  complete := base.complete

end VaughtConjecture.Knight.HighGradeExtension

end

end _Consolidated_004
