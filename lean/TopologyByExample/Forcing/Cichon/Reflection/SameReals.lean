/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cichon.Families.Covers
public import TopologyByExample.Forcing.Cichon.Families.IdealDefs
public import TopologyByExample.Forcing.Cichon.Families.Internal
public import TopologyByExample.Forcing.Cichon.Families.Power
public import TopologyByExample.Forcing.Collapse.ShortSequences
public import TopologyByExample.Forcing.Preservation.CountablyClosed

/-!
# Countable covers when no real is added

A real records every entry of a family of reals indexed by the natural
numbers. More generally, composing with an old enumeration of a countable
domain reduces an arbitrary graph on that domain to a single real. Thus
no extension with the same reals can turn an uncountable covering number
into a countable one. Under CH it must become the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- An extension of transitive models which adds no Baire functions. -/
structure SameReals (M N : Set ZFSet.{u}) [TransitiveModel N] : Prop where
  /-- All ground sets remain available. -/
  subset : M ⊆ N
  /-- Every Baire function of the extension was already present. -/
  old : ∀ f ∈ omegaFunsIn N, f ∈ M

namespace SameReals

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
variable {r s : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {K : ZFSet.{u}}

theorem of_sigma_closed (M : CTM.{u}) {P : ForcingPoset M.carrier}
    (hp : IsSigmaClosed M.carrier P) {G : Set ZFSet.{u}} (hg : IsGeneric P G) :
    SameReals M.carrier (M.extend P hg).carrier :=
  ⟨subset_genericExtension P hg.one_mem, fun _ hf =>
    sigmaClosed_no_new_omega_seq M P hp hg TransitiveModel.omega_mem
      (mem_omegaFunsIn.mp hf).1 (mem_omegaFunsIn.mp hf).2⟩

/-- An extension with no new sequences of length `ω` has the same reals. -/
theorem _root_.TopologyByExample.Forcing.ShortSequences.reals {κ : ZFSet.{u}}
    (h : ShortSequences M N κ) (hw : omega ∈ κ) : SameReals M N :=
  ⟨h.subset, fun _ hf => h.mem hw TransitiveModel.omega_mem
    (mem_omegaFunsIn.mp hf).1 (mem_omegaFunsIn.mp hf).2⟩

theorem space (h : SameReals M N) : omegaFunsIn M = omegaFunsIn N :=
  ZFSet.ext fun f =>
    ⟨fun hf => mem_omegaFunsIn.mpr
      ⟨h.subset (mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf).2⟩,
     fun hf => mem_omegaFunsIn.mpr ⟨h.old f hf, (mem_omegaFunsIn.mp hf).2⟩⟩

theorem inside (h : SameReals M N) {x : ℕ → ℕ} : Inside M x ↔ Inside N x := by
  rw [inside_iff, inside_iff, h.space]

theorem internal (h : SameReals M N) (hr : Internal M r) : Internal N r := by
  obtain ⟨G, hg, he⟩ := hr
  refine ⟨G, h.subset hg, ?_⟩
  rwa [← h.space]

/-- Any function from a nonempty old countable set to the naturals was present
in the old model. The domain can for instance be the square of the naturals. -/
theorem graph (h : SameReals M N) {D a T : ZFSet.{u}} (hd : D ∈ M)
    (ha : a ∈ D) (hc : IsCountableIn M D) (ht : T ∈ N) (hf : IsFunc D omega T) :
    T ∈ M := by
  have hw : omega ∈ M := TransitiveModel.omega_mem
  obtain ⟨p, hp, hu, hs⟩ := hasSurjectionIn_of_hasInjectionIn hd hw ha hc
  let g := compFunc omega D omega p T
  have hg : g ∈ M := h.old _ (mem_omegaFunsIn.mpr
    ⟨compFunc_mem (h.subset hw) (h.subset hd) (h.subset hw) (h.subset hp) ht,
      isFunc_compFunc hu hf⟩)
  let Q (x y : ZFSet.{u}) := ∃ i ∈ omega, pair i x ∈ p ∧ pair i y ∈ g
  have hm := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hq : Definable2 M Q := (Delta0Pred.bex_const hm hw
    ((Delta0Pred.pair_mem_const hm hn hp 0 1).and
      (Delta0Pred.pair_mem_const hm hn hg 0 2))).toDefinable
  have he : T = pairSep Q D omega := by
    ext z
    constructor
    · intro hz
      obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp (hf.1 hz)
      obtain ⟨i, hi, he⟩ := hs x hx
      exact mem_pairSep.mpr ⟨_, hx, _, hy, rfl, i, hi, he,
        pair_mem_compFunc.mpr ⟨hi, hy, x, hx, he, hz⟩⟩
    · intro hz
      obtain ⟨x, _, y, _, rfl, i, hi, hix, hiy⟩ := mem_pairSep.mp hz
      obtain ⟨_, _, x', _, hix', hx'y⟩ := pair_mem_compFunc.mp hiy
      exact (hu.2 _ hi).unique hix' hix ▸ hx'y
  exact he.symm ▸ TransitiveModel.pairSep_mem hq hd hw

theorem family (h : SameReals M N) {T : ZFSet.{u}} (ht : Family N omega T) :
    Family M omega T := by
  have hw : omega ∈ M := TransitiveModel.omega_mem
  exact ⟨h.graph (TransitiveModel.prod_mem hw hw)
    (pair_mem_prod.mpr ⟨omega_zero, omega_zero⟩) hasInjectionIn_omega_prod_omega ht.1 ht.2, ht.2⟩

theorem countable_cover (h : SameReals M N) (he : ∀ x y, r x y ↔ s x y)
    (hc : CoversIn N s omega) : CoversIn M r omega := by
  obtain ⟨T, ht, ha⟩ := hc
  refine ⟨T, h.family ht, fun x hx => ?_⟩
  obtain ⟨i, hi, y, hy, hxy⟩ := ha x (h.inside.mp hx)
  exact ⟨i, hi, y, hy, (he x y).mpr hxy⟩

end SameReals

/-- Under CH, a total relation on internal reals with no countable cover
has covering number ℵ₁. -/
theorem minimum_under_CH {N : Set ZFSet.{u}} [TransitiveModel N]
    {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} (hc : CHIn N)
    (ht : ∀ x, Inside N x → ∃ y, Inside N y ∧ r x y) (hl : ¬ CoversIn N r omega) :
    MinimumIn N r (aleph1In N) := by
  have hw : omega ∈ N := TransitiveModel.omega_mem
  refine ⟨aleph1In_mem, isCardinalIn_aleph1In, (covers_iff aleph1In_mem).mpr ?_, ?_⟩
  · have hi : HasInjectionIn N (omegaFunsIn N) (aleph1In N) :=
      hasInjectionIn_trans omegaFunsIn_mem (TransitiveModel.powersetIn_mem hw)
        aleph1In_mem rnd_hasInjectionIn_omegaFunsIn_powerset hc
    refine ⟨_, omegaFunsIn_mem, hi, fun _ h => h, fun x hx => ?_⟩
    obtain ⟨y, hy, hxy⟩ := ht x hx
    obtain ⟨g, hg, he⟩ := inside_iff.mp hy
    exact ⟨g, hg, y, he, hxy⟩
  · intro a ha ha'
    have haN := TransitiveModel.trans aleph1In_mem ha
    obtain ⟨D, hd, hi, hs, he⟩ := (covers_iff haN).mp ha'
    exact hl ((covers_iff hw).mpr ⟨D, hd, hasInjectionIn_trans hd haN hw hi
      (isCountableIn_of_mem_aleph1In ha), hs, he⟩)

namespace SameReals

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
variable {r s : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {K : ZFSet.{u}}

/-- An uncountable relational minimum in the old model becomes ℵ₁ in the new
model if the acting relations agree on reals and the new model satisfies CH. -/
theorem minimum (h : SameReals M N) (hc : CHIn N)
    (he : ∀ x y, r x y ↔ s x y) (hk : omega ∈ K) (hm : MinimumIn M r K) :
    MinimumIn N s (aleph1In N) := by
  refine minimum_under_CH hc (fun x hx => ?_) (fun ha => hm.2.2.2 _ hk (h.countable_cover he ha))
  obtain ⟨D, _, _, hs, hd⟩ := (covers_iff hm.1).mp hm.2.2.1
  obtain ⟨g, hg, y, hy, hxy⟩ := hd x (h.inside.mpr hx)
  exact ⟨y, h.inside.mp (inside_iff.mpr ⟨g, hs hg, hy⟩), (he x y).mp hxy⟩

theorem minimum_same (h : SameReals M N) (hc : CHIn N) (hk : omega ∈ K) (hm : MinimumIn M r K) :
    MinimumIn N r (aleph1In N) :=
  h.minimum hc (fun _ _ => Iff.rfl) hk hm

theorem inclusion (h : SameReals M N) (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop) (x y : ℕ → ℕ) :
    InclusionIn M r x y ↔ InclusionIn N r x y :=
  forall_congr' fun _ => imp_congr h.inside Iff.rfl

/-- A covering family of the smaller model for `r` covers for `s` in the larger model. -/
theorem covers (h : SameReals M N) (he : ∀ x y, r x y ↔ s x y) (hc : CoversIn M r K) :
    CoversIn N s K := by
  obtain ⟨T, ht, hv⟩ := hc
  refine ⟨T, ⟨h.subset ht.1, ht.2⟩, fun x hx => ?_⟩
  obtain ⟨i, hi, y, hy, hr⟩ := hv x (h.inside.mpr hx)
  exact ⟨i, hi, y, hy, (he x y).mp hr⟩

end SameReals

end TopologyByExample.Forcing.Reflection
