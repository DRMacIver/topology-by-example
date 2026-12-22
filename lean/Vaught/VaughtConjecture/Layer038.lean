/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer032

/-!
# `VaughtConjecture.Layer038`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.SourceOnlyCompositionRepair
section _Consolidated_001

/-! # Source-only tests for faithful interpolation

For a bounded-commuting monotone map, a faithful interpolant on a finite source
inventory exists exactly when the forced bounded replacement table has a constant
bottom flag on each source block. Unforced floor readings are not constraints.
This is a normalized-witness interpolation theorem, not unrestricted transitivity.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

open Classical in
/-- Original sources and their replacements at the maximal bounded threshold. -/
noncomputable def forcedSources (m : ℕ) (s : Finset ExtOrd) : Finset ExtOrd :=
  s ∪ (Finset.range (m + 1)).biUnion (fun i => s.image (fun x => extVisibilityReplace x m i))

theorem subset_forcedSources (m : ℕ) (s : Finset ExtOrd) : s ⊆ forcedSources m s :=
  Finset.subset_union_left

theorem replace_mem_forcedSources {m : ℕ} {s : Finset ExtOrd} {x : ExtOrd}
    (hx : x ∈ s) {i : ℕ} (hi : i ≤ m) :
    extVisibilityReplace x m i ∈ forcedSources m s := by
  classical
  exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
    ⟨i, Finset.mem_range.mpr (by omega), Finset.mem_image.mpr ⟨x, hx, rfl⟩⟩)

/-- A lower-threshold replacement of an original source is already in the table. -/
theorem bounded_replace_mem {m : ℕ} {s : Finset ExtOrd} {x : ExtOrd}
    (hx : x ∈ s) {k i : ℕ} (hk : k ≤ m) (hi : i ≤ k) :
    extVisibilityReplace x k i ∈ forcedSources m s := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact subset_forcedSources m s hx
  · exact subset_forcedSources m s hx
  · by_cases ha : finitePart a < k
    · rw [extVisibilityReplace_of_finitePart_lt ha]
      have h := replace_mem_forcedSources hx (hi.trans hk)
      rwa [extVisibilityReplace_of_finitePart_lt (ha.trans_le hk)] at h
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha)]
      exact subset_forcedSources m s hx

/-- No further iterations of replacement add points. -/
theorem forcedSources_closed (m : ℕ) (s : Finset ExtOrd) :
    ∀ x ∈ forcedSources m s, ∀ k i : ℕ, k ≤ m → i ≤ k →
      extVisibilityReplace x k i ∈ forcedSources m s := by
  classical
  intro x hx k i hk hi
  rcases Finset.mem_union.mp hx with hx | hx
  · exact bounded_replace_mem hx hk hi
  · obtain ⟨j, hj, hjx⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hjx
    rcases ExtOrd.cases y with rfl | rfl | ⟨a, rfl⟩
    · exact subset_forcedSources m s hy
    · exact subset_forcedSources m s hy
    · by_cases ha : finitePart a < m
      · rw [extVisibilityReplace_of_finitePart_lt ha]
        by_cases hjk : j < k
        · rw [extVisibilityReplace_of_finitePart_lt (by
            rw [finitePart_limitPart_add_nat]; exact hjk), limitPart_limitPart_add_nat]
          have h := replace_mem_forcedSources hy (hi.trans hk)
          rwa [extVisibilityReplace_of_finitePart_lt ha] at h
        · rw [extVisibilityReplace_of_le_finitePart (by
            rw [finitePart_limitPart_add_nat]; exact not_lt.mp hjk)]
          have h := replace_mem_forcedSources (m := m) (i := j) hy
            (by have := Finset.mem_range.mp hj; omega)
          rwa [extVisibilityReplace_of_finitePart_lt ha] at h
      · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha)]
        exact bounded_replace_mem hy hk hi

/-- A bottom reading and a positive reading may not share a represented source block. -/
def BlockBottom (s : Finset ExtOrd) (f : ExtOrd → ExtOrd) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, blockFloor x = blockFloor y → f x = ⊥ → f y = ⊥

/-- A normalized witness has a globally block-constant bottom flag. -/
theorem witness_blockBottom {m : ℕ} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop m) τ)
    (s : Finset ExtOrd) : BlockBottom s τ := by
  intro x _ y _ hb hx
  apply bot_of_same_block (f := τ) _ hb hx
  intro z hz k i hi
  have h := hτ.clause5 z k (by rw [hz]; exact bot_le) i hi
  rwa [hz, extVisibilityReplace_bot] at h

/-- The finite source reads force all the bounded replacement reads. -/
theorem forcedSources_read {m : ℕ} {s : Finset ExtOrd} {f τ : ExtOrd → ExtOrd}
    (hf : BoundedMap m f) (hτ : Witness (gTop m) τ)
    (hr : ∀ x ∈ s, τ x = f x) : ∀ x ∈ forcedSources m s, τ x = f x := by
  classical
  intro x hx
  rcases Finset.mem_union.mp hx with hx | hx
  · exact hr x hx
  · obtain ⟨i, hi, hix⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hix
    have hi' : i ≤ m := by have := Finset.mem_range.mp hi; omega
    rw [hf.comm y m i le_rfl hi', hτ.clause5 y m
      (by rw [gTop_of_le le_rfl]; exact le_top) i hi', hr y hy]

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- Raise only unrepresented low source inputs; all represented reads stay fixed. -/
theorem roundUp_bounded (s : Finset ExtOrd)
    (hclosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ m → i ≤ k → extVisibilityReplace x k i ∈ s) :
    BoundedMap m (f ∘ roundUp s) where
  bot := by simp only [Function.comp_apply, roundUp_bot, hf.bot]
  mono := hf.mono.comp (roundUp_mono s)
  comm x k i hk hi := by
    simp only [Function.comp_apply]
    rw [roundUp_commutes s m hclosed x k i hk hi, hf.comm _ k i hk hi]

/-- On a closed source inventory, blockwise bottom agreement repairs the unused floors. -/
theorem interpolate_closed (s : Finset ExtOrd)
    (hclosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ m → i ≤ k → extVisibilityReplace x k i ∈ s)
    (hb : BlockBottom s f) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = f x := by
  let hg := hf.roundUp_bounded s hclosed
  have hfloor : ∀ x ∈ s,
      (f ∘ roundUp s) (blockFloor x) = ⊥ → (f ∘ roundUp s) x = ⊥ := by
    intro x hx h
    change f (roundUp s x) = ⊥
    rw [roundUp_of_mem hx]
    exact hb _ (roundUp_floor_mem hx) x hx
      (by rw [blockFloor_roundUp, blockFloor_idem]) h
  refine ⟨finiteLowerEnvelope (stripDomain m s) (f ∘ roundUp s),
    hg.finite_witness s (hg.floor_check_on_strip s hfloor), ?_⟩
  intro x hx
  rw [hg.finite_read s hx]
  simp only [Function.comp_apply, roundUp_of_mem hx]

/-- Exact criterion: only original sources and the replacements they force are tested. -/
theorem interpolate_iff (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = f x) ↔
      BlockBottom (forcedSources m s) f := by
  constructor
  · rintro ⟨τ, hτ, hr⟩
    have he := forcedSources_read hf hτ hr
    intro x hx y hy hb hbot
    rw [← he y hy]
    exact witness_blockBottom hτ _ x hx y hy hb (by rw [he x hx]; exact hbot)
  · intro hb
    obtain ⟨τ, hτ, hr⟩ := hf.interpolate_closed (forcedSources m s)
      (forcedSources_closed m s) hb
    exact ⟨τ, hτ, fun x hx => hr x (subset_forcedSources m s hx)⟩

end BoundedMap

/-- Visibility replacement does not change a bottom flag. -/
theorem replace_eq_bot_iff (x : ExtOrd) (k i : ℕ) :
    extVisibilityReplace x k i = ⊥ ↔ x = ⊥ := by
  constructor
  · intro h
    by_contra hx
    exact extVisibilityReplace_ne_bot hx k i h
  · intro h
    rw [h, extVisibilityReplace_bot]

namespace BoundedMap

variable {m : ℕ} {f : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- Every forced reading has the source block and bottom flag of an original reading. -/
theorem forcedSources_origin {s : Finset ExtOrd} {z : ExtOrd} (hz : z ∈ forcedSources m s) :
    ∃ x ∈ s, blockFloor z = blockFloor x ∧ (f z = ⊥ ↔ f x = ⊥) := by
  classical
  rcases Finset.mem_union.mp hz with hz | hz
  · exact ⟨z, hz, rfl, Iff.rfl⟩
  · obtain ⟨i, hi, hiz⟩ := Finset.mem_biUnion.mp hz
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hiz
    have hi' : i ≤ m := by have := Finset.mem_range.mp hi; omega
    refine ⟨x, hx, blockFloor_evr x m i, ?_⟩
    rw [hf.comm x m i le_rfl hi']
    exact replace_eq_bot_iff (f x) m i

/-- The forced table adds no new bottom-pattern tests. -/
theorem forcedSources_blockBottom_iff (s : Finset ExtOrd) :
    BlockBottom (forcedSources m s) f ↔ BlockBottom s f := by
  constructor
  · intro h x hx y hy hb hz
    exact h x (subset_forcedSources m s hx) y (subset_forcedSources m s hy) hb hz
  · intro h x hx y hy hb hz
    obtain ⟨u, hu, hux, huf⟩ := hf.forcedSources_origin hx
    obtain ⟨v, hv, hvy, hvf⟩ := hf.forcedSources_origin hy
    exact hvf.mpr (h u hu v hv (hux.symm.trans (hb.trans hvy)) (huf.mp hz))

/-- The exact test uses only the original source reads, not even their forced replacements. -/
theorem interpolate_iff_source_blocks (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = f x) ↔
      BlockBottom s f :=
  (hf.interpolate_iff s).trans (hf.forcedSources_blockBottom_iff s)

end BoundedMap

/-- The exact interpolation criterion also applies to a composite of normalized witnesses. -/
theorem comp_read_iff {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K)
    (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = ν (σ x)) ↔
      BlockBottom (forcedSources m s) (ν ∘ σ) :=
  (bounded_comp hσ hν hmK).interpolate_iff s

/-- Faithful composition on a finite source row is equivalent to a source-block bottom test. -/
theorem comp_read_iff_source_blocks {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hν : Witness (gTop K) ν) (hmK : m ≤ K)
    (s : Finset ExtOrd) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧ ∀ x ∈ s, τ x = ν (σ x)) ↔
      BlockBottom s (ν ∘ σ) :=
  (bounded_comp hσ hν hmK).interpolate_iff_source_blocks s

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PrefixFaithfulInterpolation
section _Consolidated_002

/-! # Finite interpolation preserving an entire faithful prefix

Two normalized witnesses agreeing at a grade-visible source cut can be joined,
keeping the first witness on the entire closed prefix. No extra visibility grade
is required: the cut itself belongs to the retained side. Combining this with
source-only interpolation gives an exact finite test for retaining an old prefix
while satisfying new literal source reads. It constructs witnesses, not rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- The bottom fibre of any faithful witness is constant on source blocks. -/
theorem witness_bot_of_same_block {g : ℕ → ExtOrd} {τ : ExtOrd → ExtOrd}
    (hτ : Witness g τ) {x y : ExtOrd} (hb : blockFloor x = blockFloor y)
    (hx : τ x = ⊥) : τ y = ⊥ := by
  apply bot_of_same_block (f := τ) _ hb hx
  intro z hz k i hi
  have h := hτ.clause5 z k (by rw [hz]; exact bot_le) i hi
  rwa [hz, extVisibilityReplace_bot] at h

/-- Bounded replacements do not bring an input above a visible cut back to the prefix. -/
theorem replace_gt_visible_cut {m k i : ℕ} {a x : ExtOrd}
    (ha : SelfVis m a) (hk : k ≤ m) (hx : a < x) :
    a < extVisibilityReplace x k i := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨b, rfl⟩
  · exact bot_lt_iff_ne_bot.mpr (extVisibilityReplace_ne_bot (ne_of_gt hx) k i)
  · exact False.elim (not_lt_of_ge le_top hx)
  · rcases ExtOrd.cases x with rfl | rfl | ⟨c, rfl⟩
    · exact False.elim (not_lt_of_ge bot_le hx)
    · exact hx
    · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
      exact visReplace_gt_of_gt (hk.trans (selfVis_ofOrd_iff.mp ha)) (ofOrd_lt_ofOrd.mp hx)

/-- The entire closed prefix is invariant under bounded replacements. -/
theorem replace_le_visible_cut_iff {m k i : ℕ} {a x : ExtOrd}
    (ha : SelfVis m a) (hk : k ≤ m) (hi : i ≤ k) :
    extVisibilityReplace x k i ≤ a ↔ x ≤ a := by
  constructor
  · intro h
    by_contra hx
    exact not_lt_of_ge h (replace_gt_visible_cut ha hk (not_le.mp hx))
  · intro h
    exact (extVisibilityReplace_mono k i hi h).trans_eq
      (evr_eq_self_of_selfVis (selfVis_mono ha hk) i)

open Classical in
/-- Keep the old shifter through the cut, and the new one strictly above it. -/
noncomputable def prefixSplice (a : ExtOrd) (σ τ : ExtOrd → ExtOrd) (x : ExtOrd) : ExtOrd :=
  if x ≤ a then σ x else τ x

theorem prefixSplice_of_le {a x : ExtOrd} {σ τ : ExtOrd → ExtOrd} (hx : x ≤ a) :
    prefixSplice a σ τ x = σ x := ite_eq_left hx

theorem prefixSplice_of_gt {a x : ExtOrd} {σ τ : ExtOrd → ExtOrd} (hx : a < x) :
    prefixSplice a σ τ x = τ x := ite_eq_right (not_le.mpr hx)

theorem prefixSplice_mono {a : ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hσ : Monotone σ) (hτ : Monotone τ) (he : σ a = τ a) :
    Monotone (prefixSplice a σ τ) := by
  intro x y hxy
  by_cases hx : x ≤ a <;> by_cases hy : y ≤ a
  · rw [prefixSplice_of_le hx, prefixSplice_of_le hy]
    exact hσ hxy
  · rw [prefixSplice_of_le hx, prefixSplice_of_gt (not_le.mp hy)]
    exact (hσ hx).trans (he ▸ hτ (not_le.mp hy).le)
  · exact False.elim (hx (hxy.trans hy))
  · rw [prefixSplice_of_gt (not_le.mp hx), prefixSplice_of_gt (not_le.mp hy)]
    exact hτ hxy

/-- Agreement at the cut also controls a bottom fibre crossing that cut. -/
theorem prefixSplice_bot_block {m : ℕ} {a : ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hτ : Witness (gTop m) τ) (he : σ a = τ a)
    {x y : ExtOrd} (hb : blockFloor x = blockFloor y)
    (hz : prefixSplice a σ τ x = ⊥) : prefixSplice a σ τ y = ⊥ := by
  by_cases hx : x ≤ a <;> by_cases hy : y ≤ a
  · rw [prefixSplice_of_le hx] at hz
    rw [prefixSplice_of_le hy]
    exact witness_bot_of_same_block hσ hb hz
  · rw [prefixSplice_of_le hx] at hz
    rw [prefixSplice_of_gt (not_le.mp hy)]
    have hba : blockFloor a = blockFloor x :=
      blockFloor_eq_of_between hx (not_le.mp hy).le hb
    have hza : σ a = ⊥ := witness_bot_of_same_block hσ hba.symm hz
    exact witness_bot_of_same_block hτ (hba.trans hb) (he ▸ hza)
  · rw [prefixSplice_of_gt (not_le.mp hx)] at hz
    rw [prefixSplice_of_le hy]
    exact le_bot_iff.mp ((hσ.mono hy).trans ((he.symm ▸ hτ.mono (not_le.mp hx).le).trans_eq hz))
  · rw [prefixSplice_of_gt (not_le.mp hx)] at hz
    rw [prefixSplice_of_gt (not_le.mp hy)]
    exact witness_bot_of_same_block hτ hb hz

/-- Witnesses splice at their own-grade-visible source cut; the whole old prefix stays literal. -/
theorem prefixSplice_witness {m : ℕ} {a : ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop m) σ) (hτ : Witness (gTop m) τ)
    (ha : SelfVis m a) (he : σ a = τ a) : Witness (gTop m) (prefixSplice a σ τ) where
  anti := hσ.anti
  vis := hσ.vis
  bot := by rw [prefixSplice_of_le bot_le]; exact hσ.bot
  mono := prefixSplice_mono hσ.mono hτ.mono he
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ m
    · by_cases hx : x ≤ a
      · rw [prefixSplice_of_le hx,
          prefixSplice_of_le ((replace_le_visible_cut_iff ha hk hi).mpr hx)]
        exact hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi
      · rw [prefixSplice_of_gt (not_le.mp hx),
          prefixSplice_of_gt (replace_gt_visible_cut ha hk (not_le.mp hx))]
        exact hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi
    · have hz : prefixSplice a σ τ x = ⊥ := by
        rwa [gTop_of_gt (not_le.mp hk), le_bot_iff] at hact
      rw [hz, extVisibilityReplace_bot]
      exact prefixSplice_bot_block hσ hτ he (blockFloor_evr x k i).symm hz

namespace BoundedMap

variable {m : ℕ} {f σ : ExtOrd → ExtOrd} (hf : BoundedMap m f)

include hf

/-- Exact finite interpolation with an infinite prescribed prefix. The only new source
anchor is the cut; no samples of the rest of the old prefix are needed. -/
theorem interpolate_prefix_iff (hσ : Witness (gTop m) σ) (s : Finset ExtOrd)
    {a : ExtOrd} (ha : SelfVis m a) (hae : f a = σ a)
    (hleft : ∀ x ∈ s, x ≤ a → f x = σ x) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      (∀ x, x ≤ a → τ x = σ x) ∧ (∀ x ∈ s, τ x = f x)) ↔
      BlockBottom (forcedSources m (insert a s)) f := by
  classical
  constructor
  · rintro ⟨τ, hτ, hpre, hr⟩
    apply (hf.interpolate_iff (insert a s)).mp
    refine ⟨τ, hτ, ?_⟩
    intro x hx
    rcases Finset.mem_insert.mp hx with hxa | hx
    · rw [hxa]
      exact (hpre a le_rfl).trans hae.symm
    · exact hr x hx
  · intro hb
    obtain ⟨τ, hτ, hr⟩ := (hf.interpolate_iff (insert a s)).mpr hb
    have he : σ a = τ a := hae.symm.trans (hr a (Finset.mem_insert_self _ _)).symm
    refine ⟨prefixSplice a σ τ, prefixSplice_witness hσ hτ ha he,
      fun x hx => prefixSplice_of_le hx, ?_⟩
    intro x hx
    by_cases hxa : x ≤ a
    · rw [prefixSplice_of_le hxa]
      exact (hleft x hx hxa).symm
    · rw [prefixSplice_of_gt (not_le.mp hxa)]
      exact hr x (Finset.mem_insert_of_mem hx)

/-- Only the original sources and the cut anchor are tested, while every old prefix value
is preserved. The off-row floors and the bounded replacement slots need no separate checks. -/
theorem interpolate_prefix_iff_source_blocks (hσ : Witness (gTop m) σ) (s : Finset ExtOrd)
    {a : ExtOrd} (ha : SelfVis m a) (hae : f a = σ a)
    (hleft : ∀ x ∈ s, x ≤ a → f x = σ x) :
    (∃ τ : ExtOrd → ExtOrd, Witness (gTop m) τ ∧
      (∀ x, x ≤ a → τ x = σ x) ∧ (∀ x ∈ s, τ x = f x)) ↔
      BlockBottom (insert a s) f :=
  (hf.interpolate_prefix_iff hσ s ha hae hleft).trans
    (hf.forcedSources_blockBottom_iff (insert a s))

end BoundedMap

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.SourceBlockLocalityTransport
section _Consolidated_003

/-! # Positive-cap agreement repairs locality composition

For a bounded-commuting scalar image of a respecting labelling, the only remaining
locality condition is the capped bottom pattern on each actual source block.
This is necessary and sufficient, independent of off-row witness choices.
Agreement below any nonbottom cap with a respecting ambient supplies that pattern.
No global faithful outer shifter, bottom reflection, or extra visibility grade is
needed. This does not construct the scalar map or the replacement base labelling.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SharpWitnessComposition

open Transform Value ExtOrd

/-- A normalized witness supplies bounded commutation at its own grade. -/
theorem boundedMap_of_witness {m : ℕ} {τ : ExtOrd → ExtOrd}
    (hτ : Witness (gTop m) τ) : BoundedMap m τ where
  bot := hτ.bot
  mono := hτ.mono
  comm x k i hk hi := hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi

/-- The outer scalar map needs bounded commutation, not a global faithful witness. -/
theorem BoundedMap.comp_witness {m K : ℕ} {σ ν : ExtOrd → ExtOrd}
    (hν : BoundedMap K ν) (hσ : Witness (gTop m) σ) (hmK : m ≤ K) :
    BoundedMap m (ν ∘ σ) where
  bot := by simp only [Function.comp_apply, hσ.bot, hν.bot]
  mono := hν.mono.comp hσ.mono
  comm x k i hk hi := by
    simp only [Function.comp_apply]
    rw [(boundedMap_of_witness hσ).comm x k i hk hi, hν.comm _ k i (hk.trans hmK) hi]

section Scheme

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- One implication per actual pair of source occurrences. No auxiliary floor values occur. -/
def RowBlockBottom (sem : Semantics D) (BJ : Finset ι × ℕ)
    (r : D.below BJ → ExtOrd) : Prop :=
  ∀ (c : D.below BJ) (d e : D.below (D.cell c.1)),
    blockFloor (sem.E c.1 d) = blockFloor (sem.E c.1 e) →
    min (r (CellScheme.below.incl c d)) (r c) = ⊥ →
    min (r (CellScheme.below.incl c e)) (r c) = ⊥

/-- Actual respect forces the source-block bottom law, using normalized local witnesses. -/
theorem rowBlockBottom_of_respects {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) : RowBlockBottom sem BJ q := by
  obtain ⟨C⟩ := exists_localCharts hq
  intro c d e hb hz
  rw [← C.read c d] at hz
  rw [← C.read c e]
  exact witness_bot_of_same_block (C.witness c) hb hz

/-- For a scalar image of a respecting labelling, the source-block bottom law is exact.
The test is stated entirely in terms of semantic sources and actual capped target labels. -/
theorem map_respects_iff_rowBlockBottom {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : BoundedMap K ν) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) ↔
      RowBlockBottom sem BJ (fun d => ν (r d)) := by
  constructor
  · exact rowBlockBottom_of_respects
  · intro hb
    obtain ⟨C⟩ := exists_localCharts hr
    refine ⟨?_, ?_, ?_⟩
    · intro d
      have h := hν.comm (r d) (D.grade d.1) (D.grade d.1) (hK d) le_rfl
      rwa [← hr.orderly d] at h
    · intro c
      classical
      let _ := Fintype.ofFinite (D.below (D.cell c.1))
      let s := Finset.univ.image (sem.E c.1)
      let hf := hν.comp_witness (C.witness c) (hK c)
      have hbs : BlockBottom s (ν ∘ C.shift c) := by
        intro x hx y hy hxy hz
        obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hx
        obtain ⟨e, _, rfl⟩ := Finset.mem_image.mp hy
        change ν (C.shift c (sem.E c.1 e)) = ⊥
        change ν (C.shift c (sem.E c.1 d)) = ⊥ at hz
        rw [C.read c d, hν.mono.map_min] at hz
        rw [C.read c e, hν.mono.map_min]
        exact hb c d e hxy hz
      obtain ⟨τ, hτ, hread⟩ := (hf.interpolate_iff_source_blocks s).mpr hbs
      apply hτ.transformsTo
      intro d
      have hd : D.grade d.1 ≤ D.grade c.1 := d.2.2
      rw [gTop_of_le hd, min_top_right,
        hread _ (Finset.mem_image.mpr ⟨d, Finset.mem_univ _, rfl⟩)]
      change min (ν (r (CellScheme.below.incl c d))) (ν (r c)) =
        ν (C.shift c (sem.E c.1 d))
      rw [C.read c d, hν.mono.map_min]
    · intro d c hs hg
      obtain ⟨e, he, hde⟩ := hr.availability d c hs hg
      exact ⟨e, he, hν.mono hde⟩

/-- Equal cellwise bottom flags give equal capped bottom flags at every controller. -/
theorem rowBlockBottom_of_same_pattern {q r : D.below BJ → ExtOrd}
    (hq : RowBlockBottom sem BJ q) (hpattern : ∀ d, r d = ⊥ ↔ q d = ⊥) :
    RowBlockBottom sem BJ r := by
  have he (c : D.below BJ) (d : D.below (D.cell c.1)) :
      min (r (CellScheme.below.incl c d)) (r c) = ⊥ ↔
        min (q (CellScheme.below.incl c d)) (q c) = ⊥ := by
    simp only [min_eq_bot, hpattern]
  intro c d e hb hz
  exact (he c e).mpr (hq c d e hb ((he c d).mp hz))

/-- Capped agreement at a nonbottom cap preserves the cellwise bottom flag. -/
theorem bottom_pattern_of_cap_agreement {X : Type*} {q r : X → ExtOrd} {γ : ExtOrd}
    (hγ : γ ≠ ⊥) (hag : ∀ d, min (r d) γ = min (q d) γ) :
    ∀ d, r d = ⊥ ↔ q d = ⊥ := by
  intro d
  have h := hag d
  have hr : min (r d) γ = ⊥ ↔ r d = ⊥ := by simp only [min_eq_bot, hγ, or_false]
  have hq : min (q d) γ = ⊥ ↔ q d = ⊥ := by simp only [min_eq_bot, hγ, or_false]
  rw [← hr, ← hq, h]

/-- Positive-cap agreement supplies all the source-block checks. The transformed labelling's
respect is a conclusion, not an assumption. The cap need not satisfy a visibility hypothesis. -/
theorem map_respects_of_positive_cap_agreement {q r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q)
    {K : ℕ} {ν : ExtOrd → ExtOrd} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hν : BoundedMap K ν) {γ : ExtOrd} (hγ : γ ≠ ⊥)
    (hag : ∀ d, min (ν (r d)) γ = min (q d) γ) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) := by
  apply (map_respects_iff_rowBlockBottom hr hK hν).mpr
  exact rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hq)
    (bottom_pattern_of_cap_agreement hγ hag)

end Scheme

end VaughtConjecture.Knight.SharpWitnessComposition

end

end _Consolidated_003
