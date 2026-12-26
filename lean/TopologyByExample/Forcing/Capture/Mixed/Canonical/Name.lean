/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Selection

/-!
# Canonical names from uniform four-place definitions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCanonical

open TransitiveModel TreePoset CaptureFormula CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {R : Requirement.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- A name which the top condition forces to satisfy the given test. -/
def Candidate (R : Requirement.{u}) (V : Set ZFSet.{u}) (A L o b c d x : ZFSet.{u}) : Prop :=
  IsName A x ∧ R.Forced V A L o x b c d

/-- The canonical choice, usable also for inputs that are not forcing orders. -/
def Canonical (R : Requirement.{u}) (V : Set ZFSet.{u}) (A L o b c d a : ZFSet.{u}) : Prop :=
  Select V (Candidate R V A L o b c d) a

/-- Uniform formula for a canonical name. -/
theorem canonical (R : Requirement.{u}) (A L o b c d a : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Canonical R V (ρ A) (ρ L) (ρ o) (ρ b) (ρ c) (ρ d) (ρ a) := by
  have h : Uniform.{u} fun V _ ρ ↦
      Canonical R V (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) := by
    refine selection (S := fun V _ ρ ↦ Candidate R V (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)) ?_
    exact (TreePoset.Uniform.isName.reindex (fun | 0 => 2 | _ => 0)).and (forced R 2 3 4 0 5 6 7)
  exact h.reindex (fun | 0 => a | 1 => A | 2 => L | 3 => o | 4 => b | 5 => c | _ => d)

/-- The defining relation has a unique output in the universe. -/
theorem unique (ha : a ∈ V) (hz : z ∈ V) (h : Canonical R V A L t b c d a)
    (g : Canonical R V A L t b c d z) : a = z := Select.unique ha hz h g

/-- The defining relation has an output for any inputs in the model. -/
theorem exists_canonical (R : Requirement.{u}) (ha : A ∈ V) (hl : L ∈ V) (ht : t ∈ V)
    (hb : b ∈ V) (hc : c ∈ V) (hd : d ∈ V) :
    ∃ a ∈ V, Canonical R V A L t b c d a := by
  have hn := definable1_isName ha
  exact select (hn.and (R.forced_term (.const ha) (.const hl) (.const ht)
    (.var 0) (.const hb) (.const hc) (.const hd)))

/-- Names specified by selecting the minimum-rank witnesses are names
even when a test has no solutions. -/
theorem Canonical.name (h : Canonical R V A L t b c d a) (ha : a ∈ V) : IsName A a :=
  Select.name ha h (fun _ _ hv ↦ hv.1)

section Interpretation

variable {P : ForcingPoset M.carrier}

/-- An object selected by its defining property, in any prefix extension. -/
theorem Canonical.value (h : Canonical R M.carrier P.P P.le P.one b c d a)
    (ha : a ∈ M.carrier) (hb : Name P b) (hc : Name P c) (hd : Name P d)
    (he : ∀ G, ∀ hg : IsGeneric P G, ∃ x ∈ (M.extend P hg).carrier,
      R.test (M.extend P hg).carrier x (val G b) (val G c) (val G d))
    (hg : IsGeneric P G)
    (hv : ∀ x ∈ (M.extend P hg).carrier,
      R.test (M.extend P hg).carrier x (val G b) (val G c) (val G d) → x = y) :
    val G a = y := by
  obtain ⟨z, hz, hw⟩ := R.maximum hb hc hd he
  have ht := (R.forced_iff hz hb hc hd P.one_mem_P).mpr fun _ hg _ ↦ hw _ hg
  refine Select.value ha h ⟨_, hz.mem, hz.isName, ht⟩ ?_
  intro x hx hv'
  have hn : Name P x := ⟨hx, hv'.1⟩
  exact hv _ (hn.value hg) ((R.forced_iff hn hb hc hd P.one_mem_P).mp hv'.2 _ hg hg.one_mem)

/-- For uniquely specified values in all extensions, the canonical name
is forced to meet its own specification. -/
theorem Canonical.satisfies (h : Canonical R M.carrier P.P P.le P.one b c d a)
    (ha : a ∈ M.carrier) (hb : Name P b) (hc : Name P c) (hd : Name P d)
    (he : ∀ G, ∀ hg : IsGeneric P G, ∃! x, x ∈ (M.extend P hg).carrier ∧
      R.test (M.extend P hg).carrier x (val G b) (val G c) (val G d))
    (hg : IsGeneric P G) :
    R.test (M.extend P hg).carrier (val G a) (val G b) (val G c) (val G d) := by
  obtain ⟨x, hx, hu⟩ := he _ hg
  have hv := h.value ha hb hc hd (fun G hg ↦ (he G hg).exists)
    hg (fun _ hy hh ↦ hu _ ⟨hy, hh⟩)
  exact hv.symm ▸ hx.2

end Interpretation

end TopologyByExample.Forcing.CaptureCanonical
