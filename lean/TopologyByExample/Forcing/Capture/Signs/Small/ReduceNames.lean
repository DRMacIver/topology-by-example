/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Admissible

/-!
# Removing repeated germs

When two variables agree on the filter, their equality may be added
to the earlier requirements and we need to prescribe only one sign.
This reduction leaves variables which are pairwise distinct on the
filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Diagram

open Germ Walsh Program CaptureGuides CaptureVertices Filter

variable {E W Y U Z f v g u x y t l : ZFSet.{u}} {R T : ZFSet.{u} → Prop}

variable {F F' : Name.{u}} {G : Field.{u}} {σ : Name.{u} → Prop}
  {A : Set (Name.{u})} {H : Set (Field.{u})} {d n : ℕ}

/-- Agreement on variable names takes account of the filter. -/
def Compatible (U : ZFSet.{u}) (σ : Name.{u} → Prop) :=
  ∀ F F', Large U (fun l ↦ F l = F' l) → (σ F ↔ σ F')

/-- The finite collection gives distinct germs. -/
def Separated (U : ZFSet.{u}) (A : Set (Name.{u})) :=
  ∀ F ∈ A, ∀ F' ∈ A, F ≠ F' → Large U fun l ↦ F l ≠ F' l

theorem Old.decide (hs : Stored V S B) (k : Ops S B E) (hu : Ultra V U)
    (h : Tracked S (Old E R)) : Large U R ∨ Large U (fun l ↦ ¬ R l) := by
  obtain ⟨t, ht, g, hg, he⟩ := h.point
  have ht' := trans hs.domain ht
  have hg' := trans hs.tests (k.sub hg)
  have hm : ZFSet.sep (row g t) ZFSet.omega ∈ V :=
    sep_mem_of_definable (by unfold row; zfdef) omega_mem
  rcases decides hu hm ZFSet.sep_subset with h | h
  · exact .inl (h.mono fun l hh ↦ (he l (ZFSet.mem_sep.mp hh).1).mp (ZFSet.mem_sep.mp hh).2)
  exact .inr (hu.mono h fun l hl hh hr ↦ hh (ZFSet.mem_sep.mpr ⟨hl, (he l hl).mpr hr⟩))

theorem Names.equal (a : Domain S) (k : Ops S B E)
    (h : Tracked S (Names S B E F)) (h' : Tracked S (Names S B E F')) :
    Tracked S (Old E fun l ↦ F l = F' l) := by
  obtain ⟨t, ht, f, hf, hf', he⟩ := h.point
  obtain ⟨x, hx, g, hg, hg', he'⟩ := h'.point
  obtain ⟨c, hc, hh⟩ := k.equal _ hf hf' _ hg hg'
  have ho : Old E (fun l ↦ F l = F' l) (ZFSet.pair t x) :=
    ⟨_, hc, fun l hl ↦ by rw [hh _ ht _ hx _ hl, he _ hl, he' _ hl]⟩
  exact ho.track a k (a.pair ht hx)

theorem reduce_names (a : Domain S) (hs : Stored V S B) (k : Ops S B E)
    (hu : Ultra V U) (hc : Compatible U σ) (Z : ZFSet.{u}) (ha : A.Finite)
    (hm : ∀ F ∈ A, Moves S B E W U F) :
    ∃ T, Tracked S (Old E T) ∧ Large U T ∧ ∃ C ⊆ A, Separated U C ∧
      ∀ l, T l → (∀ F ∈ C, Matches σ Z F l) → ∀ F ∈ A, Matches σ Z F l := by
  classical
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    exact ⟨_, Old.top a k, ⟨_, hu.top, fun _ _ ↦ trivial⟩, ∅, Set.Subset.rfl,
      by simp [Separated], by simp⟩
  | @insert F A _ _ ih =>
    simp only [Set.forall_mem_insert] at hm
    obtain ⟨T, ht, ht', C, hC, hsep, he⟩ := ih hm.2
    have hold (G) (hg : G ∈ C) := Names.equal a k hm.1.code (hm.2 _ (hC hg)).code
    by_cases hex : ∃ G ∈ C, Large U (fun l ↦ F l = G l)
    · obtain ⟨G, hg, hh⟩ := hex
      refine ⟨_, Old.and a k ht (hold G hg), Eventually.and (f := letters hu) ht' hh, C,
        hC.trans (Set.subset_insert _ _), hsep, ?_⟩
      rintro l h he' H (rfl | hH)
      · exact (iff_of_eq (congrArg (fun x ↦ x ∈ Z) h.2)).trans
          ((he' _ hg).trans (hc _ _ hh).symm)
      exact he _ h.1 he' _ hH
    have hne (G) (hg : G ∈ C) : Large U fun l ↦ F l ≠ G l :=
      (Old.decide hs k hu (hold G hg)).resolve_left fun h ↦ hex ⟨G, hg, h⟩
    refine ⟨_, ht, ht', insert F C, Set.insert_subset_insert hC, ?_, ?_⟩
    · rintro G (rfl | hg) G' (rfl | hg') hn
      · exact (hn rfl).elim
      · exact hne G' hg'
      · exact hu.mono (hne _ hg) fun _ _ e ↦ e.symm
      exact hsep _ hg _ hg' hn
    intro l h he'
    simp only [Set.forall_mem_insert] at he' ⊢
    exact ⟨he'.1, he _ h he'.2⟩

theorem Admissible.reduce (h : Admissible S B E W U Z σ R) (a : Domain S)
    (hs : Stored V S B) (k : Ops S B E) (hu : Ultra V U) (hc : Compatible U σ) :
    ∃ T, Tracked S (Old E T) ∧ Large U T ∧
      ∃ A : Set (Name.{u}), A.Finite ∧ Separated U A ∧ (∀ F ∈ A, Moves S B E W U F) ∧
      ∃ H : Set (Field.{u}), H.Finite ∧ ∃ d n, (∀ G ∈ H, Light S B E W U d G) ∧
      ∀ l ∈ ZFSet.omega, T l → (∀ F ∈ A, Matches σ Z F l) → (∀ G ∈ H, Near Z n G l) → R l := by
  obtain ⟨t, ht, hh, A, ha, hm, H, hf, d, n, hb, h⟩ := h
  obtain ⟨s, hs, hs', C, hC, hsep, he⟩ := reduce_names a hs k hu hc Z ha hm
  exact ⟨_, Old.and a k ht hs, Eventually.and (f := letters hu) hh hs', C, ha.subset hC, hsep,
    fun _ hx ↦ hm _ (hC hx), _, hf, d, n, hb, fun l hl ho hm' ↦ h l hl ho.1 (he l ho.2 hm')⟩

end Diagram

end TopologyByExample.Forcing.CaptureSmall
