/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extensions with no new short sequences

Let `M ⊆ N` be transitive models such that every sequence in `N` of length less than `κ` of members
of a set of `M` belongs to `M`. Then `N` has no new functions from a small set of `M` into a set of
`M` and no new small subsets of a set of `M`, and the cardinals and regular cardinals of `M` up to
`κ` and the successors of the ordinals below `κ` remain the same in `N`.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet

/-- An extension adding no sequences of ground elements indexed below κ. -/
structure ShortSequences (M N : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop where
  /-- The cutoff belongs to the ground. -/
  bound : κ ∈ M
  /-- The extension contains the ground. -/
  subset : M ⊆ N
  /-- The graph of each such sequence already belongs to the ground. -/
  mem : ∀ {δ Z f}, δ ∈ κ → Z ∈ M → f ∈ N → IsFunc δ Z f → f ∈ M

namespace ShortSequences

variable {M N W : Set ZFSet.{u}} {κ μ δ A B D Y f : ZFSet.{u}}

theorem trans (h : ShortSequences M N κ) (k : ShortSequences N W κ) :
    ShortSequences M W κ :=
  ⟨h.bound, h.subset.trans k.subset, fun hd hz hf he =>
    h.mem hd hz (k.mem hd (h.subset hz) hf he) he⟩

theorem lower (h : ShortSequences M N κ) (hm : μ ∈ M) (hle : μ ⊆ κ) :
    ShortSequences M N μ :=
  ⟨hm, h.subset, fun hd => h.mem (hle hd)⟩

theorem up (h : ShortSequences M N κ) (hi : HasInjectionIn M A B) : HasInjectionIn N A B := by
  obtain ⟨f, hf, he⟩ := hi
  exact ⟨f, h.subset hf, he⟩

variable [TransitiveModel M] [TransitiveModel N]

/-- Enumerate a nonempty subset by the short ordinal, then use the old
enumeration to recover both the set and the bound on its size. -/
theorem small (h : ShortSequences M N κ) (hd : δ ∈ κ) (ha : A ∈ N)
    (hb : B ∈ M) (hs : A ⊆ B) (hi : HasInjectionIn N A δ) :
    A ∈ M ∧ HasInjectionIn M A δ := by
  have hδ := TransitiveModel.trans h.bound hd
  rcases eq_empty_or_nonempty A with rfl | ⟨a, ha'⟩
  · exact ⟨TransitiveModel.empty_mem _,
      hasInjectionIn_of_subset (TransitiveModel.empty_mem _) (empty_subset _)⟩
  obtain ⟨f, hf, hu, he⟩ := hasSurjectionIn_of_hasInjectionIn ha (h.subset hδ) ha' hi
  have hm : f ∈ M := by
    refine h.mem hd hb hf ⟨fun _ hz => ?_, hu.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp (hu.1 hz)
    exact pair_mem_prod.mpr ⟨hx, hs hy⟩
  have heq : A = ran f := by
    ext y
    constructor
    · intro hy
      obtain ⟨x, _, hx⟩ := he y hy
      exact mem_ran.mpr ⟨x, hx⟩
    · intro hy
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact (pair_mem_prod.mp (hu.1 hx)).2
  have haM : A ∈ M := heq.symm ▸ ran_mem hm
  exact ⟨haM, hasInjectionIn_of_hasSurjectionIn haM hδ ⟨f, hm, hu, he⟩⟩

theorem injection_iff (h : ShortSequences M N κ) (ha : A ∈ M) (hd : δ ∈ κ) :
    HasInjectionIn N A δ ↔ HasInjectionIn M A δ :=
  ⟨fun hi => (h.small hd (h.subset ha) ha (fun _ hx => hx) hi).2, h.up⟩

theorem cardinal (h : ShortSequences M N κ) (ha : A ∈ M) (hs : A ⊆ κ)
    (hc : IsCardinalIn M A) : IsCardinalIn N A :=
  ⟨hc.1, fun _ hδ hi => hc.2 _ hδ ((h.injection_iff ha (hs hδ)).mp hi)⟩

theorem regular (h : ShortSequences M N κ) (ha : A ∈ M) (hs : A ⊆ κ)
    (hr : IsRegularCardinalIn M A) : IsRegularCardinalIn N A :=
  ⟨h.cardinal ha hs hr.1, hr.2.1, fun δ hd f hf he => hr.2.2 δ hd f (h.mem (hs hd) ha hf he) he⟩

theorem successor (h : ShortSequences M N κ) (hd : δ ∈ κ) :
    cardSuccIn N δ = cardSuccIn M δ := by
  have hm := TransitiveModel.trans h.bound hd
  exact (eq_cardSuccIn_of_char (h.subset hm) (isOrdinal_cardSuccIn hm)
    (fun hi => not_hasInjectionIn_cardSuccIn hm ((h.injection_iff (cardSuccIn_mem hm) hd).mp hi))
    fun _ ha => h.up (hasInjectionIn_of_mem_cardSuccIn hm ha)).symm

theorem aleph1 (h : ShortSequences M N κ) (hw : omega ∈ κ) :
    aleph1In N = aleph1In M :=
  h.successor hw

/-- A small set of the ground model has the same subsets in both models. -/
theorem powersetIn_eq (h : ShortSequences M N κ) (hd : δ ∈ κ) (hA : A ∈ M)
    (hi : HasInjectionIn M A δ) :
    TransitiveModel.powersetIn N A = TransitiveModel.powersetIn M A := by
  have hδ := h.subset (TransitiveModel.trans h.bound hd)
  ext X
  rw [TransitiveModel.mem_powersetIn hA, TransitiveModel.mem_powersetIn (h.subset hA)]
  refine ⟨fun ⟨hX, hs⟩ => ⟨(h.small hd hX hA hs ?_).1, hs⟩, fun ⟨hX, hs⟩ => ⟨h.subset hX, hs⟩⟩
  exact hasInjectionIn_trans hX (h.subset hA) hδ (hasInjectionIn_of_subset hX hs) (h.up hi)

/-- Functions on small ground domains into old sets were present in the ground. -/
theorem function (h : ShortSequences M N κ) (hd : δ ∈ κ) (hD : D ∈ M)
    (hi : HasInjectionIn M D δ) (hY : Y ∈ M) (hf : f ∈ N) (hu : IsFunc D Y f) :
    f ∈ M := by
  have hDY := TransitiveModel.prod_mem hD hY
  have hD' := h.subset hD
  -- the function is a small subset of `D × Y`
  refine (h.small hd hf hDY hu.1 (hasInjectionIn_trans hf hD' (h.subset
    (TransitiveModel.trans h.bound hd)) (hasInjectionIn_of_selector
      (P := fun z x => ∃ y ∈ Y, z = pair x y) hf hD' ?_ ?_ ?_) (h.up hi))).1
  · have hY' := h.subset hY
    zfdef
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp (hu.1 hz)
    exact ⟨x, hx, y, hy, rfl⟩
  · rintro _ hz _ hz' x hx ⟨y, _, rfl⟩ ⟨y', _, rfl⟩
    rw [(hu.2 x hx).unique hz hz']

/-- If `N` has no new functions from the ordinal `κ` into sets of `M`, then it has no new sequences
of length less than `κ⁺`. -/
theorem of_functions (hκ : κ ∈ M) (ho : κ.IsOrdinal) (hMN : M ⊆ N)
    (h : ∀ Z ∈ M, ∀ f ∈ N, IsFunc κ Z f → f ∈ M) : ShortSequences M N (cardSuccIn M κ) := by
  suffices hs : ShortSequences M N (insert κ κ) from
    ⟨cardSuccIn_mem hκ, hMN, fun hδ hZ hf hu => hs.function (mem_insert κ κ)
      (TransitiveModel.trans (cardSuccIn_mem hκ) hδ) (hasInjectionIn_of_mem_cardSuccIn hκ hδ) hZ
      hf hu⟩
  refine ⟨TransitiveModel.insert_mem hκ hκ, hMN, fun {δ Z f} hδ hZ hf hu => ?_⟩
  have hδκ : δ ⊆ κ := (mem_insert_iff.mp hδ).elim (fun h => h ▸ subset_rfl) (ho.isTransitive _)
  have hδM := TransitiveModel.trans (TransitiveModel.insert_mem hκ hκ) hδ
  -- extend `f` to `κ` by the value `∅`
  obtain ⟨g, hg, hgn, hgd, hgv⟩ := mkFuncIn_mem (M := N) (F := apply f) (hMN hκ)
    (fun x hx => apply_mem hf (TransitiveModel.trans (hMN hκ) hx)) (by zfdef)
  have hgf : IsFunc κ (insert ∅ Z) g := isFunc_of_apply_mem hgn hgd fun x hx => by
    rw [hgv x hx]
    by_cases hx : x ∈ δ
    · exact mem_insert_of_mem _ (apply_mem_codomain hu hx)
    · exact mem_insert_iff.mpr (.inl (apply_eq_empty_of_notMem_dom (dom_eq_of_isFunc hu ▸ hx)))
  have he : f = restrict g δ := isFunc_ext hu (isFunc_restrict_of_subset hgf hδκ) fun x hx => by
    rw [apply_restrict hgn (hgd ▸ hδκ hx) hx, hgv x (hδκ hx)]
  exact he ▸ restrict_mem (h _ (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hZ) g hg
    hgf) hδM

end ShortSequences

end TopologyByExample.Forcing
