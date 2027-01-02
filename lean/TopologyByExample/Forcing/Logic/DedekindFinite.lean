/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Frechet
public import TopologyByExample.Forcing.Logic.CofinalInjection

/-!
# Dedekind finite subsets in sequential spaces

In a T₁ space, every Dedekind finite subset is sequentially
closed. The only enumerations used are first occurrences of
values and increasing sequences of natural numbers. The result
also gives a direct obstruction to countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w X τ A B x : M.Domain}

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] in
theorem Hausdorff.t1 (h : Hausdorff M X τ) : T1 M X τ := by
  intro x hx y hy hne
  obtain ⟨U, hu, hxu, _, _, hyv, e⟩ := h x hx y hy hne
  exact ⟨U, hu, hxu, fun h => e _ h hyv⟩

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] in
theorem Closed.mem (h : Closed M X τ A) (hx : x ∈ X) (ha : Adherent M τ A x) : x ∈ A := by
  obtain ⟨U, hu, e⟩ := h
  apply Classical.byContradiction
  intro hn
  obtain ⟨y, hy, hyu⟩ := ha U hu ((e x).mpr ⟨hx, hn⟩)
  exact ((e y).mp hyu).2 hy

theorem Finite.closed (h : Finite M w A) (hw : M.Naturals w) (ht : IsTopology M X τ)
    (h1 : T1 M X τ) (ha : A ⊆ X) : Closed M X τ A := by
  apply closed_of_adherent ht
  intro x hx he
  apply Classical.byContradiction
  intro hx'
  have avoid : ∃ U ∈ τ, x ∈ U ∧ ∀ y ∈ A, y ∉ U := by
    refine h.induction hw (P := fun C => ∃ U ∈ τ, x ∈ U ∧ ∀ y ∈ C, y ∉ U) ?_ ?_
    · exact fun _ hz => ⟨X, ht.2.1, hx, fun y hy => (hz y hy).elim⟩
    rintro _ _ _ ⟨U, hu, hxu, hu'⟩ y hy _
    obtain ⟨V, hv, hxv, hyv⟩ := h1 x hx y (ha _ hy) (fun e => hx' (e.symm ▸ hy))
    obtain ⟨W, hw, e⟩ := ht.2.2.1 U hu V hv
    refine ⟨W, hw, (e x).mpr ⟨hxu, hxv⟩, fun z hz hzw => ?_⟩
    obtain ⟨hzu, hzv⟩ := (e z).mp hzw
    rcases mem_insert.mp hz with rfl | hza
    · exact hyv hzv
    exact hu' z hza hzu
  obtain ⟨U, hu, hxu, hu'⟩ := avoid
  obtain ⟨y, hy, hyu⟩ := he U hu hxu
  exact hu' y hy hyu

theorem finite_of_no_injection (hw : M.Naturals w) (h : ¬M.BoundedBy w A)
    (hb : B ⊆ A) (hc : M.BoundedBy B w) : Finite M w B := by
  obtain ⟨f, hf⟩ := hc.witness
  have hs : M.range w f ⊆ w := range_subset _ _
  have hn : ¬Cofinal M w (M.range w f) := fun e =>
    h (((e.embeds hw hs).trans hf.reverse).trans (BoundedBy.of_subset hb))
  obtain ⟨n, hn, hk⟩ := Classical.byContradiction
    (fun k => hn ((cofinal_iff hw hs).mpr k))
  exact ⟨n, hn, hf.into_range.trans hk⟩

theorem Sequential.closed_of_no_injection (h : Sequential M w X τ)
    (hw : M.Naturals w) (ht : IsTopology M X τ) (h1 : T1 M X τ)
    (ha : A ⊆ X) (hn : ¬M.BoundedBy w A) : Closed M X τ A := by
  refine h A ha fun f hf _ hx hc => ?_
  have hr := range_subset A f
  have hk := finite_of_no_injection hw hn hr
    (hf.countable_range hw (BoundedBy.of_subset (subset_refl w)))
  exact hr _ ((hk.closed hw ht h1 (subset_trans hr ha)).mem hx (hc.adherent_range hw hf))

theorem CountablyTight.closed_of_no_injection (h : CountablyTight M w X τ)
    (hw : M.Naturals w) (ht : IsTopology M X τ) (h1 : T1 M X τ)
    (ha : A ⊆ X) (hn : ¬M.BoundedBy w A) : Closed M X τ A := by
  refine closed_of_adherent ht fun x hx he => ?_
  obtain ⟨_, hb, hc, hy⟩ := h A ha x hx he
  have hk := finite_of_no_injection hw hn hb hc
  exact hb _ ((hk.closed hw ht h1 (subset_trans hb ha)).mem hx hy)

end Topology

end TopologyByExample.Forcing.MembershipModel
