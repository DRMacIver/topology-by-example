/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaDyadicQuotient
public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaRegularFiltration
public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaKillingEmbedding
import TopologyByExample.Spaces.StoneCechNaturals

/-!
# Absolute retracts of the Čech–Stone compactification of the naturals

Hart and van Mill asked whether there is a nonempty closed subspace of `βℕ` whose copies in `βℕ`
are all retracts of `βℕ`, but which is not the absolute of a dyadic compactum. Under the continuum
hypothesis the answer is negative.

Let `X` be such a subspace. It is extremally disconnected with at most `𝔠` clopen subsets, so there
is a killing embedding `e` of `X` in the space of ultrafilters. Let `r` be a retraction for `e`, and
let `i U` be the trace on `ℕ` of the preimage of a clopen set `U`. The countable algebras `B α` of
the clopen sets which are represented in the `α`th algebra of the embedding form a filtration of the
algebra of clopen subsets of `X`. If `i` maps `B α` into the `α`th algebra, then `B α` is regular:
otherwise there is a nonempty clopen set `c` such that the members of `B α` disjoint from `c` are
dense in `B α`, and the complement `N` of the union of their images under `i` belongs to no `e x`,
although it contains `i c`. A regular filtration gives a well-ordered family of clopen sets which
maps `X` irreducibly onto a dyadic space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DyadicAbsolute

/-- A clopen set of ultrafilters contains `u` exactly if its trace on `ℕ` belongs to `u`. -/
theorem mem_iff_trace_mem {W : Set (Ultrafilter ℕ)} (hW : IsClopen W) (u : Ultrafilter ℕ) :
    u ∈ W ↔ {n | (pure n : Ultrafilter ℕ) ∈ W} ∈ u := by
  have key {W : Set (Ultrafilter ℕ)} (hW : IsOpen W) (hu : u ∈ W) :
      {n | (pure n : Ultrafilter ℕ) ∈ W} ∈ u := by
    obtain ⟨_, ⟨S, rfl⟩, hS, hSW⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hu hW
    exact mem_of_superset hS fun n hn ↦ hSW hn
  refine ⟨key hW.isOpen, fun h ↦ ?_⟩
  by_contra hu
  exact Ultrafilter.compl_mem_iff_notMem.1 (key hW.compl.isOpen hu) h

variable {X : Type} [TopologicalSpace X]

/-- The trace on `ℕ` of the preimage of a clopen set. -/
@[expose] def trace (r : Ultrafilter ℕ → X) (U : Clopens X) : Set ℕ := {n | r (pure n) ∈ U}

theorem trace_mem_iff {r : Ultrafilter ℕ → X} (hr : Continuous r) (U : Clopens X)
    (u : Ultrafilter ℕ) : trace r U ∈ u ↔ r u ∈ U :=
  (mem_iff_trace_mem (U.isClopen.preimage hr) u).symm

/-- A retract of the space of ultrafilters on `ℕ` has at most continuum many clopen subsets. -/
theorem mk_clopens_le {r : Ultrafilter ℕ → X} (hr : Continuous r) (hs : Function.Surjective r) :
    #(Clopens X) ≤ 𝔠 := by
  have : Function.Injective (trace r) := fun U V h ↦ by
    ext x
    obtain ⟨u, rfl⟩ := hs x
    exact (trace_mem_iff hr U u).symm.trans (h ▸ trace_mem_iff hr V u)
  refine (mk_le_of_injective this).trans_eq ?_
  rw [mk_set, mk_nat, two_power_aleph0]

/-- A retract of an extremally disconnected space is extremally disconnected. -/
theorem extremallyDisconnected_of_retract {Z : Type} [TopologicalSpace Z] [ExtremallyDisconnected Z]
    {i : X → Z} {r : Z → X} (hi : Continuous i) (hr : Continuous r) (h : ∀ x, r (i x) = x) :
    ExtremallyDisconnected X := by
  refine ⟨fun O hO ↦ ?_⟩
  have : closure O = i ⁻¹' closure (r ⁻¹' O) := by
    refine Subset.antisymm (closure_minimal (fun x hx ↦ subset_closure ?_)
      (isClosed_closure.preimage hi)) fun x hx ↦ ?_
    · rwa [mem_preimage, h]
    · have := hr.closure_preimage_subset O hx
      rwa [mem_preimage, h] at this
  rw [this]
  exact (ExtremallyDisconnected.open_closure _ (hO.preimage hr)).preimage hi

namespace KillingEmbedding

variable (E : KillingEmbedding X)

/-- The clopen sets which are represented in the algebra with index `α`. -/
def clopens (α : OmegaOne) : BooleanSubalgebra (Clopens X) where
  carrier := {U | ∃ S ∈ E.P α, ∀ x, S ∈ E.e x ↔ x ∈ U}
  supClosed' := by
    rintro U ⟨S, hS, h1⟩ V ⟨T, hT, h2⟩
    exact ⟨S ∪ T, BooleanSubalgebra.sup_mem hS hT, fun x ↦
      Ultrafilter.union_mem_iff.trans (or_congr (h1 x) (h2 x))⟩
  infClosed' := by
    rintro U ⟨S, hS, h1⟩ V ⟨T, hT, h2⟩
    exact ⟨S ∩ T, BooleanSubalgebra.inf_mem hS hT, fun x ↦
      inter_mem_iff.trans (and_congr (h1 x) (h2 x))⟩
  compl_mem' := by
    rintro U ⟨S, hS, h1⟩
    exact ⟨Sᶜ, BooleanSubalgebra.compl_mem hS, fun x ↦
      Ultrafilter.compl_mem_iff_notMem.trans (not_congr (h1 x))⟩
  bot_mem' := ⟨∅, BooleanSubalgebra.bot_mem, fun x ↦
    iff_of_false (E.e x).empty_notMem fun h ↦ h⟩

theorem mem_clopens {α : OmegaOne} {U : Clopens X} :
    U ∈ E.clopens α ↔ ∃ S ∈ E.P α, ∀ x, S ∈ E.e x ↔ x ∈ U := Iff.rfl

theorem countable_clopens (α : OmegaOne) : (E.clopens α : Set (Clopens X)).Countable := by
  refine ((E.countable α).image fun S ↦ (⟨_, E.isClopen S⟩ : Clopens X)).mono ?_
  rintro U ⟨S, hS, h⟩
  exact ⟨S, hS, SetLike.ext h⟩

variable {r : Ultrafilter ℕ → X}

/-- The algebra with index `α` is regular if it contains the traces of the clopen sets which it
represents. -/
theorem regular_clopens (hr : Continuous r) (he : ∀ x, r (E.e x) = x) {α : OmegaOne}
    (hα : ∀ U ∈ E.clopens α, trace r U ∈ E.P α) : Regular (E.clopens α) := by
  have hmem (U : Clopens X) (x : X) : trace r U ∈ E.e x ↔ x ∈ U := by
    rw [trace_mem_iff hr, he]
  have hne {U : Clopens X} (hU : U ≠ ⊥) : ∃ x, x ∈ U := by
    by_contra! h
    exact hU (SetLike.ext fun x ↦ iff_of_false (h x) fun h ↦ h)
  intro c hc
  by_contra! hno
  obtain ⟨x, hx⟩ := hne hc
  -- the complement of `N` is the union of the traces of the represented sets disjoint from `c`
  have hN := E.kill α (⋃ b ∈ {b | b ∈ E.clopens α ∧ Disjoint b c}, trace r b)ᶜ
    (fun R hR ⟨y, hy⟩ ↦ by
      obtain ⟨b, hb, hb0, hbR, hbc⟩ := hno ⟨_, E.isClopen R⟩ ⟨R, hR, fun _ ↦ Iff.rfl⟩
        fun h ↦ (h.le hy : y ∈ (⊥ : Clopens X))
      obtain ⟨z, hz⟩ := hne hb0
      refine ⟨R ∩ trace r b, BooleanSubalgebra.inf_mem hR (hα b hb), inter_subset_left,
        ⟨z, inter_mem (hbR hz) ((hmem b z).2 hz)⟩, ?_⟩
      exact disjoint_compl_right.mono_left
        (inter_subset_right.trans fun n hn ↦ mem_iUnion₂.2 ⟨b, ⟨hb, hbc⟩, hn⟩)) x
  rw [compl_compl] at hN
  obtain ⟨n, hn, hnc⟩ := (E.e x).nonempty_of_mem (inter_mem hN ((hmem c x).2 hx))
  obtain ⟨b, ⟨-, hbc⟩, hnb⟩ := mem_iUnion₂.1 hn
  exact (disjoint_iff.1 hbc).le ⟨hnb, hnc⟩

/-- A space with a killing embedding whose image is a retract is the absolute of a dyadic
compactum. -/
theorem exists_dyadic [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] [Nonempty X]
    (hr : Continuous r) (he : ∀ x, r (E.e x) = x) : ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ DyadicSpace Y ∧ IsAbsoluteOf X Y := by
  have hh (β : OmegaOne) : ∃ γ, β < γ ∧ ∀ U ∈ E.clopens β, trace r U ∈ E.P γ := by
    choose a ha using E.exhaust
    obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable
      ((E.countable_clopens β).image fun U ↦ a (trace r U))
    obtain ⟨γ, hγ⟩ := exists_gt (max β δ)
    exact ⟨γ, (le_max_left _ _).trans_lt hγ, fun U hU ↦ E.mono
      ((hδ (mem_image_of_mem _ hU)).trans ((le_max_right _ _).trans hγ.le)) (ha _)⟩
  choose h h1 h2 using hh
  have hcont (α : OmegaOne) (hα : IsClosurePoint h α) (U : Clopens X) (hU : U ∈ E.clopens α) :
      ∃ β < α, U ∈ E.clopens β := by
    obtain ⟨S, hS, hSU⟩ := hU
    obtain ⟨β, hβ, hSβ⟩ := E.cont α hα.1 (fun β hβ ↦ ⟨h β, hα.2 β hβ, h1 β⟩) S hS
    exact ⟨β, hβ, S, hSβ, hSU⟩
  have : Nontrivial (Clopens X) := by
    obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨⊥, ⊤, fun h ↦ (h.ge (trivial : x ∈ (⊤ : Clopens X)) : x ∈ (⊥ : Clopens X))⟩
  obtain ⟨J, _, _, d, lo, up, hd, hπ, hb⟩ := exists_brackets_of_filtration E.clopens
    (fun β α hβ U ⟨S, hS, hSU⟩ ↦ ⟨S, E.mono hβ hS, hSU⟩) E.countable_clopens h
    (fun α hα ↦ E.regular_clopens hr he fun U hU ↦ by
      obtain ⟨β, hβ, hUβ⟩ := hcont α hα U hU
      exact E.mono (hα.2 β hβ).le (h2 β U hUβ)) hcont fun U ↦ by
        obtain ⟨S, hS⟩ := E.represent U
        obtain ⟨α, hα⟩ := E.exhaust S
        exact ⟨α, S, hα, hS⟩
  exact exists_dyadic_of_brackets hd hπ hb

end KillingEmbedding

/-- **TBE-OP-2961, consistency of a negative answer.** Under the continuum hypothesis every nonempty
closed subspace of `βℕ` whose copies in `βℕ` are all retracts of `βℕ` is the absolute of a dyadic
compactum. -/
theorem op2961_of_ch : (𝔠 : Cardinal.{0}) = ℵ₁ →
    ¬Opit1SetTheoretic.HartVanMillAbsoluteRetractBetaNatNotAbsoluteDyadic := by
  rintro hCH ⟨X, hX, hne, hret, hno⟩
  have : CompactSpace X := isCompact_iff_compactSpace.1 hX.isCompact
  have : Nonempty X := hne.to_subtype
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  obtain ⟨r₀, hr₀, h₀⟩ := hret _ Topology.IsEmbedding.subtypeVal
  have : ExtremallyDisconnected X := extremallyDisconnected_of_retract continuous_subtypeVal hr₀ h₀
  obtain ⟨E⟩ := nonempty_killingEmbedding hCH (mk_clopens_le hr₀ fun x ↦ ⟨x, h₀ x⟩)
  obtain ⟨r, hr, he⟩ := hret _ E.isEmbedding
  exact hno (E.exists_dyadic hr he)

end TopologyByExample.OpenProblems.Resolved.DyadicAbsolute
