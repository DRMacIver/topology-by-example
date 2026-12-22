/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer009

/-!
# `VaughtConjecture.Layer023`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.SharpWitnessComposition
section _Consolidated_001

/-! # Faithful composition on grade-short source rows

A monotone, bottom-preserving map commuting with replacements through grade `m`
can fail the bottom guard at higher grades. Flattening each source block after
offset `m` repairs that guard. It leaves every source of finite part at most `m`
literal. Consequently normalized witnesses compose on such source rows without
bottom reflection, although their literal function composite need not be faithful.

The source condition is stronger than `IsCodedLabel m`, which permits offset
`m + 1`. No unrestricted transitivity or closure for arbitrary coded rows is
asserted. Bottom and top are fixed by the source flattening.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- Flatten the unused finite tail, without moving a source to another block. -/
noncomputable def trim (m : ℕ) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some a) => ofOrd (limitPart a + (min (finitePart a) m : ℕ))

@[simp] theorem trim_bot (m : ℕ) : trim m ⊥ = ⊥ := rfl
@[simp] theorem trim_top (m : ℕ) : trim m ⊤ = ⊤ := rfl
@[simp] theorem trim_ofOrd (m : ℕ) (a : Ordinal.{0}) :
    trim m (ofOrd a) = ofOrd (limitPart a + (min (finitePart a) m : ℕ)) := rfl

theorem trim_eq {m : ℕ} {a : Ordinal.{0}} (ha : finitePart a ≤ m) :
    trim m (ofOrd a) = ofOrd a := by
  rw [trim_ofOrd, min_eq_left ha, decomposition]

theorem trim_mono (m : ℕ) : Monotone (trim m) := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact False.elim (not_ofOrd_le_bot _ hxy)
    · exact le_top
    · rw [trim_ofOrd, trim_ofOrd, ofOrd_le_ofOrd]
      have hab := ofOrd_le_ofOrd.mp hxy
      rcases (limitPart_mono hab).eq_or_lt with he | hl
      · rw [he]
        exact add_le_add_right (Nat.cast_le.mpr
          (min_le_min_right m (finitePart_le_of_le he hab))) _
      · exact ((add_lt_add_right (Ordinal.natCast_lt_omega0 _) _).le.trans
          (limitPart_add_omega0_le hl)).trans le_self_add

/-- Bounded replacements commute with source flattening. -/
theorem trim_evr (m : ℕ) (x : ExtOrd) {k i : ℕ} (hk : k ≤ m) (hi : i ≤ k) :
    trim m (extVisibilityReplace x k i) = extVisibilityReplace (trim m x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rfl
  · rfl
  · by_cases ha : finitePart a < k
    · rw [extVisibilityReplace_of_finitePart_lt ha, trim_ofOrd,
        finitePart_limitPart_add_nat, limitPart_limitPart_add_nat,
        min_eq_left (hi.trans hk), trim_ofOrd,
        extVisibilityReplace_of_finitePart_lt (by
          rw [finitePart_limitPart_add_nat]; exact (min_le_left _ _).trans_lt ha),
        limitPart_limitPart_add_nat]
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha), trim_ofOrd,
        extVisibilityReplace_of_le_finitePart (by
          rw [finitePart_limitPart_add_nat]; exact le_min (not_lt.mp ha) hk)]

/-- The weak data needed before repairing the higher-grade bottom guard. -/
structure BoundedMap (m : ℕ) (f : ExtOrd → ExtOrd) : Prop where
  bot : f ⊥ = ⊥
  mono : Monotone f
  comm : ∀ x k i, k ≤ m → i ≤ k →
    f (extVisibilityReplace x k i) = extVisibilityReplace (f x) k i

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- If the repaired map kills one point of a block, it kills the entire block. -/
theorem trim_bot_block {a b : Ordinal.{0}} (hab : limitPart a = limitPart b)
    (ha : f (trim m (ofOrd a)) = ⊥) : f (trim m (ofOrd b)) = ⊥ := by
  have hfloor : f (ofOrd (limitPart a)) = ⊥ := by
    apply le_bot_iff.mp
    exact (hf.mono (ofOrd_le_ofOrd.mpr le_self_add)).trans_eq ha
  by_cases hm : m = 0
  · simpa [trim_ofOrd, hm, ← hab] using hfloor
  have he : extVisibilityReplace (ofOrd (limitPart a)) m (min (finitePart b) m) =
      trim m (ofOrd b) := by
    rw [extVisibilityReplace_of_finitePart_lt (by
      rw [finitePart_limitPart]; exact Nat.pos_of_ne_zero hm), limitPart_idem,
      trim_ofOrd, hab]
  rw [← he, hf.comm _ _ _ le_rfl (min_le_right _ _), hfloor,
    extVisibilityReplace_bot]

/-- The repaired function is a full faithful witness at every threshold. -/
theorem witness : Witness (gTop m) (f ∘ trim m) where
  anti := (witness_id m).anti
  vis := (witness_id m).vis
  bot := hf.bot
  mono := hf.mono.comp (trim_mono m)
  clause5 := by
    intro x k hact i hi
    change f (trim m (extVisibilityReplace x k i)) =
      extVisibilityReplace (f (trim m x)) k i
    by_cases hk : k ≤ m
    · rw [trim_evr m x hk hi, hf.comm _ _ _ hk hi]
    · have hz : f (trim m x) = ⊥ := by
        simpa only [Function.comp_apply, gTop_of_gt (not_le.mp hk), le_bot_iff] using hact
      rw [hz, extVisibilityReplace_bot]
      rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
      · exact hf.bot
      · exact hz
      · rw [extVisibilityReplace_ofOrd]
        apply hf.trim_bot_block _ hz
        unfold visibilityReplace
        split_ifs
        · exact (limitPart_limitPart_add_nat _ _).symm
        · rfl

end BoundedMap

/-- Only the low source offsets are used; literal top is also harmless. -/
def Short (m : ℕ) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ x = ⊤ ∨ ∃ a : Ordinal.{0}, x = ofOrd a ∧ finitePart a ≤ m

theorem trim_of_short {m : ℕ} {x : ExtOrd} (hx : Short m x) : trim m x = x := by
  rcases hx with rfl | rfl | ⟨a, rfl, ha⟩
  · rfl
  · rfl
  · exact trim_eq ha

/-- The function composite has bounded commutation, even without bottom reflection. -/
theorem bounded_comp {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K) :
    BoundedMap m (ν ∘ σ) where
  bot := by simp only [Function.comp_apply, hσ.bot, hν.bot]
  mono := hν.mono.comp hσ.mono
  comm := by
    intro x k i hk hi
    simp only [Function.comp_apply]
    rw [hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hν.clause5 (σ x) k (by rw [gTop_of_le (hk.trans hmK)]; exact le_top) i hi]

/-- Repair the composite off the row. Every grade-short source is unchanged. -/
theorem comp_read {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      ∀ x, Short m x → τ x = ν (σ x) := by
  refine ⟨(ν ∘ σ) ∘ trim m, (bounded_comp hσ hν hmK).witness, ?_⟩
  intro x hx
  simp only [Function.comp_apply, trim_of_short hx]

/-- A source-short controller locality survives any normalized outer shifter of
at least its grade. The witness is repaired, not the semantic source row. -/
theorem map_capped_locality
    {X : Type*} {grade : X → ℕ} {E p : X → ExtOrd} {c : X}
    {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hmax : ∀ d, grade d ≤ grade c) (hcK : grade c ≤ K)
    (hshort : ∀ d, Short (grade c) (E d))
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hν : Witness (gTop K) ν) :
    TransformsTo grade E (fun d => min (ν (p d)) (ν (p c))) := by
  obtain ⟨σ, hσ, _, hread⟩ := exists_bounded_exact_capped_witness hmax hvis hloc
  obtain ⟨τ, hτ, hτread⟩ := comp_read hσ hν hcK
  apply hτ.transformsTo
  intro d
  rw [gTop_of_le (hmax d), min_top_right, hτread _ (hshort d), hread,
    hν.mono.map_min]

/-- On a source-short scheme, bottom reflection is unnecessary for transport of
respect. This is a structural source hypothesis, not ordinary codedness. -/
theorem map_respects_of_short
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hshort : ∀ c : D.below BJ, ∀ d : D.below (D.cell c.1),
      Short (D.grade c.1) (sem.E c.1 d))
    (hν : Witness (gTop K) ν) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) where
  orderly d := by
    have h := hν.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := map_capped_locality
    (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
    (p := fun d => r (CellScheme.below.incl c d))
    (fun d => d.2.2) (hK c) (hshort c)
    (hr.orderly c).symm (hr.locality c) hν
  availability d c hs hg := by
    obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
    exact ⟨e, he, hν.mono hde⟩

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OwnerwiseDecoding
section _Consolidated_002

/-! # Decoding with exceptional owner localities

Orderliness and availability transport uniformly through a bounded witness.
At each owner, a short row admits repaired composition; an exceptional long
row instead supplies its own mapped locality. This does not assume lawfulness
of the whole decoded section, bottom reflection, or a particular catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- Decode uniformly at short owners; consume a separately proved decoded
locality only at exceptional owners. No full decoded lawfulness, global bottom
reflection, or shortness of the inherited long rows is assumed. -/
theorem map_respects_of_short_or_local
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : Witness (gTop K) ν)
    (hc : ∀ c : D.below BJ,
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (sem.E c.1 d)) ∨
      TransformsTo (fun d : D.below (D.cell c.1) => D.grade d.1)
        (sem.E c.1)
        (fun d => min (ν (r (CellScheme.below.incl c d))) (ν (r c)))) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) where
  orderly d := by
    have h := hν.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := by
    rcases hc c with hs | hl
    · exact map_capped_locality
        (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
        (p := fun d => r (CellScheme.below.incl c d))
        (fun d => d.2.2) (hK c) hs (hr.orderly c).symm (hr.locality c) hν
    · exact hl
  availability d c hs hg := by
    obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
    exact ⟨e, he, hν.mono hde⟩

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.SourcePrefixRows
section _Consolidated_003

/-! # Common-grid rows with all lower-controller occurrences retained

The row-layer step of the coupled source-prefix construction. A finite grid
and boundary profiles determine every same-grade cross-reading. Previously
constructed lower sections are used once, as whole sections. Their grid
agreement is the grade-induction hypothesis, not assumed future locality.

This module constructs the new/new faithful incidences and full-index
availability. It does not claim the lower-section induction, geometric
installation, bountifulness, or maximal coatom supply.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SourcePrefixRows

open Transform Value ExtOrd

variable {X Y Q : Type*}

def Agree (a b : X → ExtOrd) (h : ExtOrd) : Prop :=
  ∀ x, min (a x) h = min (b x) h

theorem Agree.mono {a b : X → ExtOrd} {h c : ExtOrd}
    (hab : Agree a b h) (hc : c ≤ h) : Agree a b c := by
  intro x
  have hh := congrArg (fun z => min z c) (hab x)
  simpa only [min_assoc, min_eq_right hc] using hh

/-- Lift a scalar decoder comparison to all occurrences of two sections.
The comparison is needed only at actual common source values strictly below
their agreement cut. Values at or above the cut are handled by monotonicity.
This consumes, but does not assert existence of, the right-filled decoder
comparison required by the coupled construction. -/
theorem Agree.decode {a b : X → ExtOrd} {s h : ExtOrd} {ν μ : ExtOrd → ExtOrd}
    (hab : Agree a b s) (hν : Monotone ν) (hμ : Monotone μ)
    (hsν : h ≤ ν s) (hsμ : h ≤ μ s)
    (hcompare : ∀ d, a d < s → min (ν (a d)) h = min (μ (a d)) h) :
    Agree (fun d => ν (a d)) (fun d => μ (b d)) h := by
  intro d
  change min (ν (a d)) h = min (μ (b d)) h
  by_cases hd : a d < s
  · have hb : b d < s := by
      by_contra hn
      have he := hab d
      rw [min_eq_left hd.le, min_eq_right (le_of_not_gt hn)] at he
      exact (ne_of_lt hd) he
    have he := hab d
    rw [min_eq_left hd.le, min_eq_left hb.le] at he
    rw [← he]
    exact hcompare d hd
  · have ha : s ≤ a d := le_of_not_gt hd
    have hb : s ≤ b d := by
      have he := hab d
      rw [min_eq_right ha] at he
      exact he.trans_le (min_le_left _ _)
    rw [min_eq_right (hsν.trans (hν ha)), min_eq_right (hsμ.trans (hμ hb))]

open Classical in
noncomputable def cut (G : Finset ExtOrd) (a b : X → ExtOrd) : ExtOrd :=
  (G.filter (Agree a b)).sup id

theorem cut_le {G : Finset ExtOrd} {H : ExtOrd}
    (hG : ∀ h ∈ G, h ≤ H) (a b : X → ExtOrd) : cut G a b ≤ H := by
  classical
  apply Finset.sup_le
  intro h hh
  exact hG h (Finset.mem_filter.mp hh).1

theorem le_cut {G : Finset ExtOrd} {a b : X → ExtOrd} {h : ExtOrd}
    (hh : h ∈ G) (ha : Agree a b h) : h ≤ cut G a b := by
  classical
  exact Finset.le_sup (f := id) (Finset.mem_filter.mpr ⟨hh, ha⟩)

theorem cut_mem {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b : X → ExtOrd) :
    cut G a b ∈ G := by
  classical
  have hn : (G.filter (Agree a b)).Nonempty :=
    ⟨⊥, Finset.mem_filter.mpr ⟨hbot, fun _ => by simp⟩⟩
  obtain ⟨h, hh, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
  change h = cut G a b at he
  exact he ▸ (Finset.mem_filter.mp hh).1

theorem agree_cut {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b : X → ExtOrd) :
    Agree a b (cut G a b) := by
  classical
  have hn : (G.filter (Agree a b)).Nonempty :=
    ⟨⊥, Finset.mem_filter.mpr ⟨hbot, fun _ => by simp⟩⟩
  obtain ⟨h, hh, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
  change h = cut G a b at he
  exact he ▸ (Finset.mem_filter.mp hh).2

theorem cut_symm {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b : X → ExtOrd) :
    cut G a b = cut G b a := by
  apply le_antisymm
  · exact le_cut (cut_mem hbot a b) (fun x => (agree_cut hbot a b x).symm)
  · exact le_cut (cut_mem hbot b a) (fun x => (agree_cut hbot b a x).symm)

theorem cut_refl {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H) (a : X → ExtOrd) :
    cut G a a = H :=
  le_antisymm (cut_le hG a a) (le_cut hH (fun _ => rfl))

theorem cut_triangle {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b c : X → ExtOrd) :
    min (cut G a b) (cut G b c) ≤ cut G a c := by
  have hm : min (cut G a b) (cut G b c) ∈ G := by
    rcases le_total (cut G a b) (cut G b c) with h | h
    · simpa only [min_eq_left h] using cut_mem hbot a b
    · simpa only [min_eq_right h] using cut_mem hbot b c
  apply le_cut hm
  intro x
  exact ((agree_cut hbot a b).mono (min_le_left _ _) x).trans
    ((agree_cut hbot b c).mono (min_le_right _ _) x)

theorem cross_agreement {G : Finset ExtOrd} (hbot : ⊥ ∈ G) (a b c : X → ExtOrd) :
    min (cut G a c) (cut G a b) = min (cut G b c) (cut G a b) := by
  apply le_antisymm
  · apply le_min _ (min_le_right _ _)
    have hh := cut_triangle hbot b a c
    rw [cut_symm hbot b a, min_comm] at hh
    exact hh
  · apply le_min _ (min_le_right _ _)
    simpa only [min_comm] using cut_triangle hbot a b c

/-- Proper cells, existing full lower controllers, and the new controllers
remain distinct occurrences. -/
abbrev Occ (X Y Q : Type*) := (X ⊕ Y) ⊕ Q

def grade (gx : X → ℕ) (gy : Y → ℕ) (k : ℕ) : Occ X Y Q → ℕ :=
  Sum.elim (Sum.elim gx gy) (fun _ => k)

noncomputable def row (G : Finset ExtOrd) (a : Q → X → ExtOrd)
    (lower : Q → Y → ExtOrd) (q : Q) : Occ X Y Q → ExtOrd
  | .inl (.inl x) => a q x
  | .inl (.inr y) => lower q y
  | .inr p => cut G (a q) (a p)

/-- This is precisely the lower-grade induction hypothesis consumed by
the row formula. No faithful incidence is included in it. -/
def GridCompatible (G : Finset ExtOrd) (a : Q → X → ExtOrd)
    (lower : Q → Y → ExtOrd) : Prop :=
  ∀ p q h, h ∈ G → Agree (a p) (a q) h → Agree (lower p) (lower q) h

theorem whole_agreement {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower) (p q : Q) :
    Agree (row G a lower p) (row G a lower q) (cut G (a p) (a q)) := by
  intro d
  rcases d with (x | y) | r
  · exact agree_cut hbot (a p) (a q) x
  · exact hlower p q _ (cut_mem hbot _ _) (agree_cut hbot _ _) y
  · exact cross_agreement hbot (a p) (a q) (a r)

theorem whole_prefix {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower) {p q : Q} {h : ExtOrd}
    (hh : h ∈ G) (ha : Agree (a p) (a q) h) :
    Agree (row G a lower p) (row G a lower q) h :=
  (whole_agreement hbot hlower p q).mono (le_cut hh ha)

theorem diagonal {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    (a : Q → X → ExtOrd) (lower : Q → Y → ExtOrd) (q : Q) :
    row G a lower q (.inr q) = H := cut_refl hH hG _

theorem row_bound {G : Finset ExtOrd} {H : ExtOrd}
    (hG : ∀ h ∈ G, h ≤ H) {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, a q x ≤ H) (hl : ∀ q y, lower q y ≤ H)
    (q : Q) (d : Occ X Y Q) : row G a lower q d ≤ H := by
  rcases d with (x | y) | p
  · exact ha q x
  · exact hl q y
  · exact cut_le hG _ _

/-- Every requester is dominated by this row's own full-index controller.
The witness is an actual occurrence of the constructed row layer. -/
theorem full_availability {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, a q x ≤ H) (hl : ∀ q y, lower q y ≤ H)
    (q : Q) (d : Occ X Y Q) :
    ∃ p : Q, row G a lower q d ≤ row G a lower q (.inr p) := by
  refine ⟨q, ?_⟩
  rw [diagonal hH hG]
  exact row_bound hG ha hl q d

theorem grade_le {gx : X → ℕ} {gy : Y → ℕ} {k : ℕ}
    (hx : ∀ x, gx x ≤ k) (hy : ∀ y, gy y ≤ k) (d : Occ X Y Q) :
    grade gx gy k d ≤ k := by
  rcases d with (x | y) | q
  · exact hx x
  · exact hy y
  · exact le_rfl

theorem row_orderly {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {gx : X → ℕ} {gy : Y → ℕ} {k : ℕ}
    (hG : ∀ h ∈ G, SelfVis k h)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, SelfVis (gx x) (a q x))
    (hl : ∀ q y, SelfVis (gy y) (lower q y)) (q : Q) :
    ∀ d, SelfVis (grade gx gy k d) (row G a lower q d) := by
  intro d
  rcases d with (x | y) | p
  · exact ha q x
  · exact hl q y
  · exact hG _ (cut_mem hbot _ _)

/-- A direct identity-and-cap witness handles every new controller. The
target cap is its actual reading in the owning row, not the row ceiling. -/
theorem controller_locality {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {gx : X → ℕ} {gy : Y → ℕ} {k : ℕ}
    (hx : ∀ x, gx x ≤ k) (hy : ∀ y, gy y ≤ k)
    (hG : ∀ h ∈ G, SelfVis k h)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower) (p q : Q) :
    TransformsTo (grade gx gy k) (row G a lower p)
      (fun d => min (row G a lower q d) (row G a lower q (.inr p))) := by
  have he : (fun d => min (row G a lower p d) (cut G (a q) (a p))) =
      (fun d => min (row G a lower q d) (cut G (a q) (a p))) :=
    funext fun d => (whole_agreement hbot hlower q p d).symm
  have ht := (TransformsTo.refl (grade := grade gx gy k) (row G a lower p)).cap
    (grade_le hx hy) (hG _ (cut_mem hbot (a q) (a p)))
  rw [he] at ht
  exact ht

/-- All new-controller incidences still hold after an arbitrary normalized
decoder. Shortness is needed only of the new source rows. The repaired
witness has clause 5 at all thresholds, not merely on observed sources. -/
theorem decoded_controller_locality {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {gx : X → ℕ} {gy : Y → ℕ} {k K : ℕ}
    (hx : ∀ x, gx x ≤ k) (hy : ∀ y, gy y ≤ k) (hkK : k ≤ K)
    (hG : ∀ h ∈ G, SelfVis k h)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower)
    (hshort : ∀ p d, SharpWitnessComposition.Short k (row G a lower p d))
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop K) ν) (p q : Q) :
    TransformsTo (grade gx gy k) (row G a lower p)
      (fun d => min (ν (row G a lower q d)) (ν (row G a lower q (.inr p)))) := by
  exact SharpWitnessComposition.map_capped_locality
    (c := (.inr p : Occ X Y Q)) (grade_le hx hy) hkK (hshort p)
    (hG _ (cut_mem hbot (a q) (a p)))
    (controller_locality hbot hx hy hG hlower p q) hν

theorem decoded_full_availability {G : Finset ExtOrd} {H : ExtOrd}
    (hH : H ∈ G) (hG : ∀ h ∈ G, h ≤ H)
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (ha : ∀ q x, a q x ≤ H) (hl : ∀ q y, lower q y ≤ H)
    {ν : ExtOrd → ExtOrd} (hν : Monotone ν) (q : Q) (d : Occ X Y Q) :
    ∃ p : Q, ν (row G a lower q d) ≤ ν (row G a lower q (.inr p)) := by
  obtain ⟨p, hp⟩ := full_availability hH hG ha hl q d
  exact ⟨p, hν hp⟩

/-! ## Boundary-orbit support and hidden prefixes

The support predicate records actual boundary occurrences, not merely a set
of numerical blocks. The lower section's support is an induction hypothesis;
the support of every new-controller reading follows from the row formula.
-/

/-- Values permitted in a supported section. In particular an invisible
auxiliary must be a boundary value or a replacement of one, unless it is
itself a designated grid point. -/
def Supported (G : Finset ExtOrd) (k : ℕ) (b : X → ExtOrd) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ x ∈ G ∨ (∃ d, x = b d) ∨
    ∃ d i, i ≤ k ∧ x = extVisibilityReplace (b d) k i

theorem row_supported {G : Finset ExtOrd} (hbot : ⊥ ∈ G) {k : ℕ}
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hl : ∀ q y, Supported G k (a q) (lower q y)) (q : Q) :
    ∀ d, Supported G k (a q) (row G a lower q d) := by
  intro d
  rcases d with (x | y) | p
  · exact Or.inr (Or.inr (Or.inl ⟨x, rfl⟩))
  · exact hl q y
  · exact Or.inr (Or.inl (cut_mem hbot _ _))

/-- A replacement strictly below a visible cut has its actual boundary
anchor strictly below that cut too. No order reflection of a decoder is
used here. -/
theorem anchor_lt_of_replace_lt {b h : ExtOrd} {k i : ℕ}
    (hh : SelfVis k h) (hb : extVisibilityReplace b k i < h) : b < h := by
  by_contra hn
  exact (not_le_of_gt hb) (le_extVisibilityReplace_of_selfVis_le hh (le_of_not_gt hn))

/-- Fixing the grid and the literal proper prefix fixes all supported
auxiliaries below the cut, even those invisible at the controller grade.
The orbit case uses clause 5, not an assumed action on hidden values. -/
theorem fixes_supported_prefix {G : Finset ExtOrd} {k : ℕ}
    {b : X → ExtOrd} {h x : ExtOrd} {ν : ExtOrd → ExtOrd}
    (hν : Witness (gTop k) ν) (hh : SelfVis k h)
    (hgrid : ∀ t ∈ G, t < h → ν t = t)
    (hboundary : ∀ d, b d < h → ν (b d) = b d)
    (hs : Supported G k b x) (hx : x < h) : ν x = x := by
  rcases hs with rfl | hxG | ⟨d, rfl⟩ | ⟨d, i, hi, rfl⟩
  · exact hν.bot
  · exact hgrid x hxG hx
  · exact hboundary d hx
  · rw [hν.clause5 (b d) k (by rw [gTop_of_le le_rfl]; exact le_top) i hi,
      hboundary d (anchor_lt_of_replace_lt hh hx)]

/-- A monotone decoder fixing supported values below the cut and not lowering
the cut preserves all capped readings of a supported section. This includes
bottom and literal top cuts, with no strict-positive-cap assumption. -/
theorem decode_supported_prefix {G : Finset ExtOrd} {k : ℕ}
    {b : X → ExtOrd} {s : Y → ExtOrd} {h : ExtOrd} {ν : ExtOrd → ExtOrd}
    (hν : Witness (gTop k) ν) (hh : SelfVis k h)
    (hgrid : ∀ t ∈ G, t < h → ν t = t)
    (hboundary : ∀ d, b d < h → ν (b d) = b d)
    (hcut : h ≤ ν h) (hs : ∀ d, Supported G k b (s d)) :
    Agree (fun d => ν (s d)) s h := by
  intro d
  change min (ν (s d)) h = min (s d) h
  by_cases hd : s d < h
  · rw [fixes_supported_prefix hν hh hgrid hboundary (hs d) hd]
  · have hle : h ≤ s d := le_of_not_gt hd
    rw [min_eq_right (hcut.trans (hν.mono hle)), min_eq_right hle]

/-- The precise source-prefix conclusion for the constructed row layer.
Literal boundary readback and agreement at every auxiliary follow from the
decoder's boundary equations and lower-grade support/grid compatibility.
Whole-domain lawfulness still needs the proper/lower incoming incidences;
this theorem does not assume or assert those unconstructed incidences. -/
theorem decoded_source_prefix {G : Finset ExtOrd} (hbot : ⊥ ∈ G) {k : ℕ}
    {a : Q → X → ExtOrd} {lower : Q → Y → ExtOrd}
    (hlower : GridCompatible G a lower)
    (hsupport : ∀ q y, Supported G k (a q) (lower q y))
    {p q : Q} {h : ExtOrd} (hhG : h ∈ G) (hh : SelfVis k h)
    (hpq : Agree (a p) (a q) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop k) ν)
    (hgrid : ∀ t ∈ G, t < h → ν t = t)
    (hboundary : ∀ d, a q d < h → ν (a q d) = a q d)
    (hcut : h ≤ ν h) {r : X → ExtOrd} (hread : ∀ d, ν (a q d) = r d) :
    (∀ d, ν (row G a lower q (.inl (.inl d))) = r d) ∧
      Agree (fun d => ν (row G a lower q d)) (row G a lower p) h := by
  refine ⟨hread, ?_⟩
  have hfix := decode_supported_prefix hν hh hgrid hboundary hcut
    (row_supported hbot hsupport q)
  intro d
  exact (hfix d).trans ((whole_prefix hbot hlower hhG hpq d).symm)

end VaughtConjecture.Knight.SourcePrefixRows

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.SourcePrefixLayer
section _Consolidated_004

/-! # Installing one common-prefix controller layer

On an actual finite cell scheme, replace the rows at one maximal full-scope
grade by common-prefix rows. All other rows stay literal. The input profiles
are lawful only on the already constructed lower domains. The new-controller
incidences and their availability are constructed here, not input assumptions.

This is the row-installation half of the coupled grade induction. Existence
of the supported, grid-compatible selected lower profiles is still separate;
no full source-prefix extension or bountifulness theorem is claimed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SourcePrefixLayer

open Transform Value ExtOrd SourcePrefixRows

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}

abbrev Controller (D : CellScheme A) (k : ℕ) := {c : Cell D // D.cell c = (A, k)}

/-- An old owner's entire lower domain is old. In particular no full-scope
controller at grade `k` has been smuggled into a proper face. -/
theorem below_old (hmax : ∀ d : Cell D, D.grade d ≤ k)
    {c : Cell D} (hc : D.cell c ≠ (A, k)) (d : D.below (D.cell c)) :
    D.cell d.1 ≠ (A, k) := by
  intro hd
  apply hc
  apply Prod.ext
  · apply Finset.Subset.antisymm (D.isPlan.subset_of_mem (D.scope_mem_plan c))
    change A ⊆ (D.cell c).1
    simpa only [hd] using d.2.1
  · apply le_antisymm (hmax c)
    change k ≤ (D.cell c).2
    simpa only [hd] using d.2.2

/-- The actual lower-domain input to one grade step. `lower_lawful` concerns
only old owners. `grid_agreement` is the grid-agreement invariant of the already
constructed whole lower sections, not new-row locality or future completion.
The new-controller source readings are not fields: `profile` constructs them.
-/
structure Data (D : CellScheme A) (k : ℕ) (X : Type*) where
  base : Semantics D
  max_grade : ∀ d : Cell D, D.grade d ≤ k
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis k h
  boundary : Controller D k → X → ExtOrd
  lower : Controller D k → Cell D → ExtOrd
  lower_bound : ∀ q d, D.cell d ≠ (A, k) → lower q d ≤ ceiling
  lower_lawful : ∀ q c, D.cell c ≠ (A, k) →
    RespectsSemanticsBelow base (D.cell c) (fun d => lower q d.1)
  grid_agreement : ∀ p q h, h ∈ grid → Agree (boundary p) (boundary q) h →
    ∀ d, D.cell d ≠ (A, k) → min (lower p d) h = min (lower q d) h

namespace Data

variable (F : Data D k X)

noncomputable def profile (q : Controller D k) (d : Cell D) : ExtOrd :=
  if hd : D.cell d = (A, k) then cut F.grid (F.boundary q) (F.boundary ⟨d, hd⟩)
  else F.lower q d

theorem profile_old (q : Controller D k) {d : Cell D} (hd : D.cell d ≠ (A, k)) :
    F.profile q d = F.lower q d := by simp only [profile, hd, ↓reduceDIte]

theorem profile_new (q p : Controller D k) :
    F.profile q p.1 = cut F.grid (F.boundary q) (F.boundary p) := by
  simp only [profile, p.2, ↓reduceDIte]

theorem profile_diagonal (q : Controller D k) : F.profile q q.1 = F.ceiling := by
  rw [F.profile_new]
  exact cut_refl F.ceiling_mem F.grid_bound _

theorem profile_bound (q : Controller D k) (d : Cell D) : F.profile q d ≤ F.ceiling := by
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact cut_le F.grid_bound _ _
  · rw [F.profile_old q hd]
    exact F.lower_bound q d hd

theorem profile_visible (q : Controller D k) (d : Cell D) :
    SelfVis (D.grade d) (F.profile q d) := by
  by_cases hd : D.cell d = (A, k)
  · have hg : D.grade d = k := congrArg Prod.snd hd
    rw [hg, show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact F.grid_visible _ (cut_mem F.bot_mem _ _)
  · rw [F.profile_old q hd]
    exact ((F.lower_lawful q d hd).orderly ⟨d, GradedLe.refl _⟩).symm

theorem profile_agreement (q p : Controller D k) :
    Agree (F.profile q) (F.profile p) (cut F.grid (F.boundary q) (F.boundary p)) := by
  intro d
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new, F.profile_new]
    exact cross_agreement F.bot_mem _ _ _
  · rw [F.profile_old q hd, F.profile_old p hd]
    exact F.grid_agreement q p _ (cut_mem F.bot_mem _ _) (agree_cut F.bot_mem _ _) d hd

theorem profile_prefix {p q : Controller D k} {h : ExtOrd}
    (hh : h ∈ F.grid) (hpq : Agree (F.boundary p) (F.boundary q) h) :
    Agree (F.profile p) (F.profile q) h :=
  (F.profile_agreement p q).mono (le_cut hh hpq)

/-- Shortness of new rows is proved entry by entry, not imposed as a new-row
locality assumption. Only the selected old part and source grid are inputs. -/
theorem profile_short
    (hgrid : ∀ h ∈ F.grid, SharpWitnessComposition.Short k h)
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      SharpWitnessComposition.Short k (F.lower q d)) (q : Controller D k) :
    ∀ d, SharpWitnessComposition.Short k (F.profile q d) := by
  intro d
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact hgrid _ (cut_mem F.bot_mem _ _)
  · rw [F.profile_old q hd]
    exact hlower q d hd

theorem profile_supported
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      Supported F.grid k (F.boundary q) (F.lower q d)) (q : Controller D k) :
    ∀ d, Supported F.grid k (F.boundary q) (F.profile q d) := by
  intro d
  by_cases hd : D.cell d = (A, k)
  · rw [show d = (⟨d, hd⟩ : Controller D k).1 from rfl, F.profile_new]
    exact Or.inr (Or.inl (cut_mem F.bot_mem _ _))
  · rw [F.profile_old q hd]
    exact hlower q d hd

/-- The scalar comparison gives whole-section grid compatibility, including
every lower and new controller. This is the implication used to close the
next grade's invariant once the right-filled decoders have been constructed.
-/
theorem decoded_profiles_agree
    (hgrid : ∀ h ∈ F.grid, SharpWitnessComposition.Short k h)
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      SharpWitnessComposition.Short k (F.lower q d))
    (p q : Controller D k) {ν μ : ExtOrd → ExtOrd} {h : ExtOrd}
    (hν : Monotone ν) (hμ : Monotone μ)
    (hp : h ≤ ν (cut F.grid (F.boundary p) (F.boundary q)))
    (hq : h ≤ μ (cut F.grid (F.boundary p) (F.boundary q)))
    (hcompare : ∀ x, SharpWitnessComposition.Short k x →
      x < cut F.grid (F.boundary p) (F.boundary q) → min (ν x) h = min (μ x) h) :
    Agree (fun d => ν (F.profile p d)) (fun d => μ (F.profile q d)) h :=
  (F.profile_agreement p q).decode hν hμ hp hq
    (fun d hd => hcompare _ (F.profile_short hgrid hlower p d) hd)

noncomputable def rows : Semantics D where
  E c d := if hc : D.cell c = (A, k) then F.profile ⟨c, hc⟩ d.1 else F.base.E c d
  orderly c d := by
    dsimp only
    split_ifs with hc
    · exact (F.profile_visible ⟨c, hc⟩ d.1).symm
    · exact F.base.orderly c d

theorem row_old {c : Cell D} (hc : D.cell c ≠ (A, k)) : F.rows.E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceDIte]

theorem row_new (q : Controller D k) (d : D.below (D.cell q.1)) :
    F.rows.E q.1 d = F.profile q d.1 := by
  simp only [rows, q.2, ↓reduceDIte]

/-- Full-source shortness propagates from the preceding layers. -/
theorem full_source_short
    (hgrid : ∀ h ∈ F.grid, SharpWitnessComposition.Short k h)
    (hlower : ∀ q d, D.cell d ≠ (A, k) →
      SharpWitnessComposition.Short k (F.lower q d))
    (hbase : ∀ c : Cell D, D.scope c = A → D.cell c ≠ (A, k) →
      ∀ d : D.below (D.cell c), SharpWitnessComposition.Short (D.grade c) (F.base.E c d)) :
    ∀ c : Cell D, D.scope c = A → ∀ d : D.below (D.cell c),
      SharpWitnessComposition.Short (D.grade c) (F.rows.E c d) := by
  intro c hs d
  by_cases hc : D.cell c = (A, k)
  · have he : F.rows.E c d = F.profile ⟨c, hc⟩ d.1 := F.row_new ⟨c, hc⟩ d
    rw [he, show D.grade c = k from congrArg Prod.snd hc]
    exact F.profile_short hgrid hlower ⟨c, hc⟩ d.1
  · rw [F.row_old hc]
    exact hbase c hs hc d

/-- Respect on each old lower domain is literally unchanged. -/
theorem old_respects_iff {c : Cell D} (hc : D.cell c ≠ (A, k))
    {r : D.below (D.cell c) → ExtOrd} :
    RespectsSemanticsBelow F.rows (D.cell c) r ↔
      RespectsSemanticsBelow F.base (D.cell c) r := by
  constructor <;> intro hr <;> refine ⟨hr.orderly, ?_, hr.availability⟩
  · intro d
    simpa only [F.row_old (below_old F.max_grade hc d)] using hr.locality d
  · intro d
    rw [F.row_old (below_old F.max_grade hc d)]
    exact hr.locality d

/-- Locality at every newly installed controller, using its actual
cross-reading as cap. The identity-and-cap witness covers the whole lower
domain, including every previously installed auxiliary. -/
theorem new_locality (q p : Controller D k) :
    TransformsTo (fun d : D.below (D.cell p.1) => D.grade d.1)
      (F.rows.E p.1) (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
  have ht := (TransformsTo.refl
    (grade := fun d : D.below (D.cell p.1) => D.grade d.1) (F.rows.E p.1)).cap
    (fun d => F.max_grade d.1)
    (F.grid_visible _ (cut_mem F.bot_mem (F.boundary q) (F.boundary p)))
  have he : (fun d : D.below (D.cell p.1) =>
      min (F.rows.E p.1 d) (cut F.grid (F.boundary q) (F.boundary p))) =
      (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
    funext d
    rw [F.row_new, F.profile_new]
    exact (F.profile_agreement q p d.1).symm
  rwa [he] at ht

/-- A constructed whole row is lawful on the actual carrier. Old-target
availability is taken from that target's lawful lower section; new-target
availability uses the row's own diagonal controller inside the target.
No whole-section lawfulness is assumed. -/
theorem profile_respects (q : Controller D k) : RespectsSemantics F.rows (F.profile q) where
  orderly d := (F.profile_visible q d).symm
  locality c := by
    by_cases hc : D.cell c = (A, k)
    · exact F.new_locality q ⟨c, hc⟩
    · have ht := (F.lower_lawful q c hc).locality ⟨c, GradedLe.refl _⟩
      simpa only [F.row_old hc, F.profile_old q hc,
        F.profile_old q (below_old F.max_grade hc _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    by_cases ht : D.cell t = (A, k)
    · refine ⟨q.1, q.2.trans ht.symm, ?_⟩
      rw [F.profile_diagonal]
      exact F.profile_bound q c
    · have hc : GradedLe (D.cell c) (D.cell t) := ⟨hs, hg.le⟩
      obtain ⟨w, hw, hle⟩ := (F.lower_lawful q t ht).availability
        ⟨c, hc⟩ ⟨t, GradedLe.refl _⟩ hs hg
      refine ⟨w.1, hw, ?_⟩
      simpa only [F.profile_old q (below_old F.max_grade ht ⟨c, hc⟩),
        F.profile_old q (below_old F.max_grade ht w)] using hle

/-- The actual one-layer consistency constructor. It consumes consistency
only at old owners, never a consistency assumption for the rows it creates. -/
theorem consistent
    (hbase : ∀ c : Cell D, D.cell c ≠ (A, k) →
      RespectsSemanticsBelow F.base (D.cell c) (F.base.E c)) : F.rows.IsConsistent := by
  intro c
  by_cases hc : D.cell c = (A, k)
  · let q : Controller D k := ⟨c, hc⟩
    have hp := F.profile_respects q
    have he : F.rows.E q.1 = fun d => F.profile q d.1 := funext (F.row_new q)
    change RespectsSemanticsBelow F.rows (D.cell q.1) (F.rows.E q.1)
    refine ⟨F.rows.orderly c, ?_, ?_⟩
    · intro d
      simpa only [he, CellScheme.below.incl] using hp.locality d.1
    · intro d t hs hg
      obtain ⟨w, hw, hle⟩ := hp.availability d.1 t.1 hs hg
      refine ⟨⟨w, ?_⟩, hw, ?_⟩
      · rw [hw]
        exact t.2
      · simpa only [he] using hle
  · rw [F.row_old hc]
    exact (F.old_respects_iff hc).mpr (hbase c hc)

/-- Decode a constructed row without assuming that protected proper rows
are short. Proper-owner locality comes from the literal decoded boundary.
All full-scope source rows are grade-short by the coupled construction, so
the repaired composition theorem supplies their faithful witnesses, including
clause 5 at every threshold. Availability is transported on actual indices.
-/
theorem decoded_respects (q : Controller D k) {K : ℕ} (hkK : k ≤ K)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop K) ν)
    (hproper : ∀ c : Cell D, D.scope c ≠ A →
      RespectsSemanticsBelow F.base (D.cell c) (fun d => ν (F.lower q d.1)))
    (hshort : ∀ c : Cell D, D.scope c = A → ∀ d : D.below (D.cell c),
      SharpWitnessComposition.Short (D.grade c) (F.rows.E c d)) :
    RespectsSemantics F.rows (fun d => ν (F.profile q d)) where
  orderly d := by
    have h := hν.clause5 (F.profile q d) (D.grade d)
      (by rw [gTop_of_le ((F.max_grade d).trans hkK)]; exact le_top) (D.grade d) le_rfl
    rwa [F.profile_visible q d] at h
  locality c := by
    by_cases hc : D.scope c = A
    · exact SharpWitnessComposition.map_capped_locality
        (grade := fun d : D.below (D.cell c) => D.grade d.1)
        (c := (⟨c, GradedLe.refl _⟩ : D.below (D.cell c)))
        (p := fun d : D.below (D.cell c) => F.profile q d.1) (fun d => d.2.2)
        ((F.max_grade c).trans hkK) (hshort c hc) (F.profile_visible q c)
        ((F.profile_respects q).locality c) hν
    · have hc' : D.cell c ≠ (A, k) := fun he => hc (congrArg Prod.fst he)
      have ht := (hproper c hc).locality ⟨c, GradedLe.refl _⟩
      simpa only [F.row_old hc', F.profile_old q hc',
        F.profile_old q (below_old F.max_grade hc' _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := (F.profile_respects q).availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

/-- The hidden-prefix conclusion on actual occurrences. Lower support is
used only to fix hidden sub-cut values; all cross-controller values are
already supported by their membership in the constructed source grid. -/
theorem decoded_prefix
    (hsupport : ∀ q d, D.cell d ≠ (A, k) →
      Supported F.grid k (F.boundary q) (F.lower q d))
    {p q : Controller D k} {h : ExtOrd} (hh : h ∈ F.grid)
    (hpq : Agree (F.boundary p) (F.boundary q) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop k) ν)
    (hgrid : ∀ t ∈ F.grid, t < h → ν t = t)
    (hboundary : ∀ d, F.boundary q d < h → ν (F.boundary q d) = F.boundary q d)
    (hcut : h ≤ ν h) :
    Agree (fun d => ν (F.profile q d)) (F.profile p) h := by
  have hfix := decode_supported_prefix hν (F.grid_visible h hh) hgrid hboundary hcut
    (F.profile_supported hsupport q)
  intro d
  exact (hfix d).trans ((F.profile_prefix hh hpq d).symm)

end Data

end VaughtConjecture.Knight.SourcePrefixLayer

end

end _Consolidated_004
