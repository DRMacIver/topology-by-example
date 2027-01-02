/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Equivalence
public import TopologyByExample.Theorems.ScottGames.PacketScott.TokenSpace
public import TopologyByExample.Theorems.ScottGames.ScottGame.Profile
public import TopologyByExample.Theorems.ScottGames.ScottGame.Transfer

/-!
# The single combinatorial hypothesis for the tree counterexamples

Any failure of universal sobriety supplies what we need. Ranks have size
ℵ₁. Only countably many are reserved for the two colour tests, the
rest receive distinct indices in the closed families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

open PacketScott ScottGame SetTheory

/-- The same families as for the unmarked example. -/
class Resources where
  /-- The decreasing system with the infinite union property. -/
  system : CoverFamilies

/-- A failure of any of the equivalent universal assertions suffices. -/
@[instance_reducible] def ofFailure (h : ¬Sobriety) : Resources :=
  ⟨Classical.choice (by_contra fun hn ↦ h (equivalences.2.2.2.2.2.2.2.mpr hn))⟩

/-- No bound on the dominating number is needed. -/
@[instance_reducible] def ofLuzin (hl : ExistsLuzinSet) : Resources :=
  ofFailure (Luzin.negative_of_luzin hl).1

/-- In particular CH suffices. -/
@[instance_reducible] def ofCH (h : Cardinal.continuum.{0} = ℵ₁) : Resources :=
  ofLuzin (existsLuzinSet_of_ch h)

/-- The ranks used to witness finite colour requirements. -/
def exceptions : Set Level := ⋃ k, range (representative k)

theorem exceptions_countable : exceptions.Countable :=
  countable_iUnion fun _ ↦ countable_range _

theorem rep_mem {k} (x : He.Letter k) : representative k x ∈ exceptions :=
  mem_iUnion.mpr ⟨k, mem_range_self x⟩

/-- Rename ranks by countable ordinals. -/
def codes : Level ≃ OmegaOne :=
  Classical.choice (Cardinal.eq.mp (level_card.trans (by simp [OmegaOne])))

open scoped Classical in
/-- Send all the representatives to the same index. -/
def code (z : Entry Level) : OmegaOne := if z.1 ∈ exceptions then ⊥ else codes z.1

/-- A finite colour test in one of the first two channels. -/
def requiredMask (z : Entry Level) : Masks := by
  classical
  exact fun j k ↦ if j < 2 then (if z.2 = (j, k) then {colour k z.1} else ∅) else ∅

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources] {s t : ℚ} {r : ℝ} {c : Cell} {D : Set (Entry Level)}

/-- Both the colour requirements and the cover of the ordinals must fit. -/
def fits (t : ℚ) (r : ℝ) (c : Cell) (D : Set (Entry Level)) :=
  Rows.Fits requiredMask r c D ∧ Resources.system.fits t r c (code '' D)

theorem thin (h : fits t r c D) : D.Countable := by
  have hc := exceptions_countable.union (h.2.small.image codes.symm)
  apply (hc.prod (Set.to_countable (univ : Set Bit))).mono
  intro z hz
  refine ⟨or_iff_not_imp_left.mpr fun hn ↦ ⟨code z, mem_image_of_mem _ hz, ?_⟩, trivial⟩
  simp [code, hn]

theorem fits_weaken {v : ℝ} (h : fits t r c D) (hs : s ≤ t) (hv : r ≤ v) : fits s v c D :=
  ⟨h.1.mono hv, h.2.weaken hs hv Subset.rfl⟩

theorem countable_board {E : Board Level} (h : ∀ c, fits t r c (row E c)) : E.Countable := by
  let F (c : Cell) := (Prod.mk c) '' row E c
  have hi : (⋃ c, F c).Countable := countable_iUnion fun c ↦ (thin (h c)).image _
  apply hi.mono
  rintro ⟨c, a⟩ ha
  exact mem_iUnion.mpr ⟨c, show (c, a) ∈ F c from ⟨a, ha, rfl⟩⟩

theorem limit {ι : Type} (f : Ultrafilter ι) (E : ι → Set (Entry Level))
    (h : ∀ i, fits t r c (E i)) : fits t r c (limSet f E) := by
  refine ⟨Rows.limit f E fun i ↦ (h i).1,
    (CoverFamilies.limit_fits f (fun i ↦ code '' E i) fun i ↦ (h i).2).weaken le_rfl le_rfl ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact (show ∀ᶠ i in (f : Filter ι), x ∈ E i from hx).mono fun _ hi ↦ mem_image_of_mem _ hi

theorem one_packet (s r c a) : fits s r c (packet a) := by
  classical
  let g : Masks := fun _ k ↦ {colour k a}
  refine ⟨⟨g, ?_, ?_⟩,
    (Resources.system.singleton _ _ _ (code (a, 0, 0))).weaken le_rfl le_rfl ?_⟩
  · intro j k
    rw [show (g j k).card = 1 from Finset.card_singleton _]
    exact Nat.one_le_two_pow
  · intro z hz j k
    change z.1 = a at hz
    unfold requiredMask
    split <;> [split; skip] <;> simp [hz, g]
  rintro _ ⟨x, hx, rfl⟩
  change x.1 = a at hx
  simp [code, hx]

theorem few :
    #{D | ∃ s c, fits (CoverFamilies.low s) (He.u s) c D} ≤ 𝔠 := by
  have hc : #(Entry Level) ≤ 𝔠 :=
    prod_small level_small (mk_le_aleph0.trans aleph0_le_continuum)
  have h : #(Option (Entry Level)) ≤ 𝔠 := by
    rw [mk_option]
    exact (add_le_add_left hc _).trans_eq (add_eq_left aleph0_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum))
  let d (f : ℕ → Option (Entry Level)) := some ⁻¹' range f
  apply le_trans _ (mk_range_le (f := d) |>.trans (seq_small h))
  apply mk_le_mk_of_subset
  rintro D ⟨s, c, hD⟩
  obtain ⟨f, hf⟩ := ((((thin hD).image some).insert none).exists_eq_range (insert_nonempty _ _))
  exact ⟨f, by ext a; simp [d, ← hf]⟩

end TopologyByExample.WAnchors
