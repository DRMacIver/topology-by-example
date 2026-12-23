/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Twist
public import TopologyByExample.Wip.EightModels.Iteration.Concrete
public import TopologyByExample.Wip.EightModels.Iteration.Permute
import TopologyByExample.Forcing.Proper.Laver
import TopologyByExample.Wip.EightModels.Trees.PatternChain

/-!
# The iteration over the model with generic patterns

Let `W` be the extension of a countable transitive model `M` by a generic coherent family of
patterns from `κ` to the finite sequences of natural numbers. For every definable relation `R` in
`W`, and every poset `Z` in `M` with the countable chain condition, there is an iteration of tree
posets in `W` whose ultrafilters are chosen by `R`. It is trivial below `b`, except for `Z` at the
stage `0` if `b = 1`.

A permutation of `κ` in `M` which fixes the stages below `i` gives a second generic family with
the same model `W`. The iterations for the two families agree below `i`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

/-- The patterns with domains contained in a set of stages form a family of patterns. -/
theorem IsPatternsIn.restrict {N : Set ZFSet.{u}} [TransitiveModel N] {κ I T : ZFSet.{u}}
    (h : IsPatternsIn N κ T) (hI : I ∈ N) (hIκ : I ⊆ κ) :
    IsPatternsIn N I (ZFSet.sep (fun t ↦ dom t ⊆ I) T) where
  mem := sep_mem_of_definable (by zfdef) h.mem
  isFunction t ht := h.isFunction t (ZFSet.mem_sep.mp ht).1
  dom_subset _ ht := (ZFSet.mem_sep.mp ht).2
  countable t ht := h.countable t (ZFSet.mem_sep.mp ht).1
  nonempty := by
    obtain ⟨t, ht⟩ := h.nonempty
    refine ⟨∅, ZFSet.mem_sep.mpr ⟨h.subset t ht ∅ (empty_mem N) (ZFSet.empty_subset _),
      fun a ha ↦ ?_⟩⟩
    obtain ⟨x, hx⟩ := mem_dom.mp ha
    exact (ZFSet.notMem_empty _ hx).elim
  subset t ht s hs hst := by
    obtain ⟨ht, hd⟩ := ZFSet.mem_sep.mp ht
    exact ZFSet.mem_sep.mpr ⟨h.subset t ht s hs hst, (dom_mono hst).trans hd⟩
  union s hs t ht hf := by
    obtain ⟨hs, hd⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨ht, hd'⟩ := ZFSet.mem_sep.mp ht
    refine ZFSet.mem_sep.mpr ⟨h.union s hs t ht hf, ?_⟩
    rw [dom_union]
    exact fun a ha ↦ (ZFSet.mem_union.mp ha).elim (fun h ↦ hd h) fun h ↦ hd' h
  cover t ht C hC hCI hc := by
    obtain ⟨ht, hd⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨s, hs, hts, hCs⟩ := h.cover t ht C hC (hCI.trans hIκ) hc
    have hsN := trans h.mem hs
    refine ⟨Forcing.restrict s I, ZFSet.mem_sep.mpr ⟨h.subset s hs _ (restrict_mem hsN hI)
      restrict_subset, fun a ha ↦ ?_⟩, fun z hz ↦ ?_, fun a ha ↦ ?_⟩
    · obtain ⟨x, hx⟩ := mem_dom.mp ha
      exact (pair_mem_restrict.mp hx).2
    · obtain ⟨a, x, rfl⟩ := (h.isFunction t ht).1 z hz
      exact pair_mem_restrict.mpr ⟨hts hz, hd (GuideData.dom_of_mem hz)⟩
    · obtain ⟨x, hx⟩ := mem_dom.mp (hCs ha)
      exact mem_dom.mpr ⟨x, pair_mem_restrict.mpr ⟨hx, hCI ha⟩⟩
  coherent s hs t ht := h.coherent s (ZFSet.mem_sep.mp hs).1 t (ZFSet.mem_sep.mp ht).1

section Generic

variable {M N : CTM.{u}} {κ b σ i : ZFSet.{u}} {hκ : κ ∈ M.carrier} {H : Set ZFSet.{u}}

/-- The set `H` is a generic filter for the patterns of finite sequences, and `N` is the
extension by `H`. -/
structure IsPatternModel (M N : CTM.{u}) (κ : ZFSet.{u}) (hκ : κ ∈ M.carrier) (H : Set ZFSet.{u}) :
    Prop where
  generic : IsGeneric (patternForcing M.carrier κ FS hκ FS_mem) H
  eq : N = M.extend _ generic

theorem IsPatternModel.sub (h : IsPatternModel M N κ hκ H) : M.carrier ⊆ N.carrier := by
  obtain ⟨hH, rfl⟩ := h
  exact subset_genericExtension _ hH.one_mem

private theorem FS_nonempty : (FS.{u}).Nonempty := ⟨_, empty_mem_finSeqs_omega⟩

/-- The product of a ccc poset of the ground model with the patterns satisfies the countable chain
condition. -/
theorem IsPatternModel.isCountableIn (h : IsPatternModel M N κ hκ H) {Z : ForcingPoset M.carrier}
    (hZ : HasCCC M.carrier Z) {X : ZFSet.{u}} (hX : X ∈ N.carrier) (hXs : ∀ x ∈ X, ∃ z ∈ Z.P,
      ∃ t ∈ H, x = ZFSet.pair z t) (hXa : ∀ z t z' t', ZFSet.pair z t ∈ X → ZFSet.pair z' t' ∈ X →
        Z.Compat z z' → IsFunction (t ∪ t') → ZFSet.pair z t = ZFSet.pair z' t') :
    IsCountableIn N.carrier X := by
  obtain ⟨hH, rfl⟩ := h
  refine isCountableIn_of_patterns isCountableIn_finSeqs_omega FS_nonempty hH hZ hX
    (fun x hx ↦ ?_) hXa
  obtain ⟨z, hz, t, ht, rfl⟩ := hXs x hx
  exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_genericSet hH.subset).mpr ht⟩

/-- The data of the iteration for a generic family of patterns: the cut is `b`, and the poset at
the stage in the base is `Z`. -/
@[expose] noncomputable def genericFrame (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ)
    (hb : b ∈ insert κ κ) (Z : ForcingPoset M.carrier) : Frame N.carrier where
  κ := κ
  b := b
  T := ZFSet.sep (fun t ↦ dom t ⊆ κ \ b) (genericSet (patternForcing M.carrier κ FS hκ FS_mem) H)
  Z := Z.lift h.sub
  κ_mem := h.sub hκ
  κ_ord := hκo
  b_mem := h.sub ((ZFSet.mem_insert_iff.mp hb).elim (· ▸ hκ) (trans hκ))
  b_ord := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ hκo) hκo.mem
  patterns := by
    have hbM := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ hκ) (trans hκ)
    obtain ⟨hH, rfl⟩ := h
    exact (isPatternsIn_genericSet hH FS_nonempty).restrict
      (IsPatternModel.sub ⟨hH, rfl⟩ (sdiff_mem hκ hbM)) fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
  value t ht j g hjg := by
    have ht := (mem_genericSet h.generic.subset).mp (ZFSet.mem_sep.mp ht).1
    exact (ZFSet.pair_mem_prod.mp (((mem_partials hκ FS_mem).mp
      (mem_partials_of_mem h.generic ht)).2.1 hjg)).2
  single j hj hjb g hg := by
    refine ZFSet.mem_sep.mpr ⟨singleton_mem_genericSet h.generic hj hg, fun a ha ↦ ?_⟩
    obtain ⟨x, hx⟩ := mem_dom.mp ha
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hx)).1 ▸ ZFSet.mem_sdiff.mpr ⟨hj, hjb⟩

theorem mem_genericFrame_T (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ)
    (hb : b ∈ insert κ κ) (Z : ForcingPoset M.carrier) {t : ZFSet.{u}} :
    t ∈ (genericFrame h hκo hb Z).T ↔ t ∈ H ∧ dom t ⊆ κ \ b := by
  rw [genericFrame, ZFSet.mem_sep, mem_genericSet h.generic.subset]

/-- **The iteration of tree posets exists over the generic patterns.** The base is trivial, or it
consists of one stage with a ccc poset of the ground model. -/
theorem exists_iteration (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ)
    (hb : b ∈ insert κ κ) (hb1 : b ⊆ {∅}) {Z : ForcingPoset M.carrier} (hZ : HasCCC M.carrier Z)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 N.carrier R) :
    ∃ D : GuideData N.carrier, Follows D (genericFrame h hκo hb Z) R ∧ D.IsIteration := by
  have hbκ : b ⊆ κ := (ZFSet.mem_insert_iff.mp hb).elim (fun h ↦ h ▸ fun _ h ↦ h)
    (hκo.isTransitive _ ·)
  refine (genericFrame h hκo hb Z).exists_iteration hb1 hbκ hR fun X hX hXs hXa ↦ ?_
  refine h.isCountableIn hZ hX (fun x hx ↦ ?_) hXa
  obtain ⟨z, hz, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hXs hx)
  exact ⟨z, hz, t, ((mem_genericFrame_T h hκo hb Z).mp ht).1, rfl⟩

/-- The image of the generic filter under a permutation gives the same model. -/
theorem IsPatternModel.permute (h : IsPatternModel M N κ hκ H) (hσ : IsPerm κ σ)
    (hσM : σ ∈ M.carrier) : IsPatternModel M N κ hκ (permute σ '' H) :=
  ⟨hσ.isGeneric hσM h.generic, h.eq.trans (hσ.extend_eq hσM h.generic).symm⟩

/-- **Locality.** Let `σ` be a permutation in `M` of the stages which fixes the stages below `i`.
Then every iteration for the generic filter `H` and every iteration for its image agree below `i`,
if the relations which choose the names agree and determine the names below `i`. -/
theorem agree_permute (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ)
    (hb : b ∈ insert κ κ) {Z : ForcingPoset M.carrier} (hσ : IsPerm κ σ) (hσM : σ ∈ M.carrier)
    (hi : i ∈ insert κ κ) (hσi : ∀ a ∈ i, ZFSet.pair a a ∈ σ)
    {R R' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : ∀ j ∈ i, ∀ X K, R j X K ↔ R' j X K) {D D' : GuideData N.carrier}
    (hu : ∀ j ∈ i, ∀ Q : ForcingPoset N.carrier, D.IsStage j Q → ∀ K K', IsTreeName R j Q K →
      IsTreeName R j Q K' → K = K')
    (hD : Follows D (genericFrame h hκo hb Z) R) (hDi : D.IsIteration)
    (hD' : Follows D' (genericFrame (h.permute hσ hσM) hκo hb Z) R') : GuideData.Agree D D' i := by
  have hiκ : i ⊆ κ := (ZFSet.mem_insert_iff.mp hi).elim (fun h ↦ h ▸ fun _ h ↦ h)
    (hκo.isTransitive _ ·)
  have hio : ZFSet.IsOrdinal i := (ZFSet.mem_insert_iff.mp hi).elim (· ▸ hκo) hκo.mem
  refine hD.agree hD' hDi hio (hD.length ▸ hiκ) (hD'.length ▸ hiκ) rfl rfl (fun t ht ↦ ?_) hR hu
  rw [mem_genericFrame_T, mem_genericFrame_T, hσ.mem_image_iff h.generic hσi ht]

end Generic

end TopologyByExample.Forcing.EightModels

end
