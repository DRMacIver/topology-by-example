/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Pool

/-!
# Uniformly presented second iterands

A recipe supplies a formula each for the carrier, relation, and
largest element. Its parameters can themselves be names.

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

/-- Three formulas for the components of a poset. -/
structure Recipe where
  /-- The underlying set. -/
  points : Requirement.{u}
  /-- The preorder relation. -/
  order : Requirement.{u}
  /-- The greatest element. -/
  top : Requirement.{u}

/-- A formula defines the indicated set with the three given parameters. -/
def Defines (R : Requirement.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (b c d y : ZFSet.{u}) : Prop :=
  ∀ x ∈ V, R.test V x b c d ↔ x = y

/-- A recipe applies to an order in the indicated universe. -/
structure Describes (F : Recipe.{u}) (Q : ForcingPoset V) (b c d : ZFSet.{u}) : Prop where
  /-- The set of conditions. -/
  points : Defines F.points V b c d Q.P
  /-- The set of ordered pairs. -/
  order : Defines F.order V b c d Q.le
  /-- The top element. -/
  top : Defines F.top V b c d Q.one

/-- Equality of forcing orders with identical data. -/
theorem poset_ext {Q : ForcingPoset V} (hp : P.P = Q.P) (hl : P.le = Q.le)
    (ht : P.one = Q.one) : P = Q := by
  cases P
  cases Q
  congr

variable {F : Recipe.{u}}

/-- If a recipe specifies an order then the order is unique. -/
theorem Describes.unique {Q : ForcingPoset V} (h : Describes F P b c d) (g : Describes F Q b c d) :
    P = Q :=
  poset_ext ((g.points _ P.P_mem).mp ((h.points _ P.P_mem).mpr rfl))
    ((g.order _ P.le_mem).mp ((h.order _ P.le_mem).mpr rfl))
    ((g.top _ P.one_mem).mp ((h.top _ P.one_mem).mpr rfl))

variable {P : ForcingPoset M.carrier}

/-- The canonical name for a component has the specified interpretation. -/
theorem interpret (hb : Name P b) (hc : Name P c) (hd : Name P d)
    (ha : a ∈ M.carrier) (h : Canonical R M.carrier P.P P.le P.one b c d a)
    (he : ∀ G, ∀ hg : IsGeneric P G, ∃ y ∈ (M.extend P hg).carrier,
      Defines R (M.extend P hg).carrier (val G b) (val G c) (val G d) y)
    (hg : IsGeneric P G)
    (hv : Defines R (M.extend P hg).carrier (val G b) (val G c) (val G d) y) :
    val G a = y := by
  refine h.value ha hb hc hd (fun G hg ↦ ?_) hg fun _ hx ↦ (hv _ hx).mp
  obtain ⟨x, hx, hu⟩ := he _ hg
  exact ⟨_, hx, (hu _ hx).mpr rfl⟩

/-- The required order exists in every intermediate model. -/
def Ready (F : Recipe.{u}) (P : ForcingPoset M.carrier) (b c d : ZFSet.{u}) : Prop :=
  ∀ G, ∀ hg : IsGeneric P G, ∃ Q : ForcingPoset (M.extend P hg).carrier,
    Describes F Q (val G b) (val G c) (val G d)

/-- Names and reservoir for a single step. -/
structure Data (F : Recipe.{u}) (P : ForcingPoset M.carrier) (b c d : ZFSet.{u})
    (R : ForcedPosetData M P) : Prop where
  /-- Canonical name of the points. -/
  points : Canonical F.points M.carrier P.P P.le P.one b c d R.qP
  /-- Canonical name of the preorder. -/
  order : Canonical F.order M.carrier P.P P.le P.one b c d R.qLe
  /-- Canonical name of the top. -/
  top : Canonical F.top M.carrier P.P P.le P.one b c d R.qOne
  /-- Canonical reservoir. -/
  pool : R.B = reservoir M.carrier P.P R.qP R.qOne
  /-- Interpretation in each extension. -/
  eval : ∀ G, ∀ hg : IsGeneric P G, Describes F (R.eval hg) (val G b) (val G c) (val G d)

/-- Realize a prescribed recipe by actual forced-poset data. -/
theorem Ready.data (he : Ready F P b c d) (hb : Name P b) (hc : Name P c) (hd : Name P d) :
    ∃ R, Data F P b c d R := by
  obtain ⟨a, ha, h₁⟩ := exists_canonical F.points P.P_mem P.le_mem P.one_mem hb.mem hc.mem hd.mem
  obtain ⟨l, hl, h₂⟩ := exists_canonical F.order P.P_mem P.le_mem P.one_mem hb.mem hc.mem hd.mem
  obtain ⟨o, ho, h₃⟩ := exists_canonical F.top P.P_mem P.le_mem P.one_mem hb.mem hc.mem hd.mem
  have hv (G) (hg : IsGeneric P G) :
      ∃ Q : ForcingPoset (M.extend P hg).carrier,
        Q.P = val G a ∧ Q.le = val G l ∧ Q.one = val G o ∧
        Describes F Q (val G b) (val G c) (val G d) := by
    obtain ⟨Q, hq⟩ := he _ hg
    refine ⟨Q, (interpret hb hc hd ha h₁ ?_ hg hq.points).symm,
      (interpret hb hc hd hl h₂ ?_ hg hq.order).symm,
      (interpret hb hc hd ho h₃ ?_ hg hq.top).symm, hq⟩
    · intro G hg
      obtain ⟨Q, hq⟩ := he _ hg
      exact ⟨_, Q.P_mem, hq.points⟩
    · intro G hg
      obtain ⟨Q, hq⟩ := he _ hg
      exact ⟨_, Q.le_mem, hq.order⟩
    · intro G hg
      obtain ⟨Q, hq⟩ := he _ hg
      exact ⟨_, Q.one_mem, hq.top⟩
  have hn := h₁.name ha
  have ht := h₃.name ho
  let R : ForcedPosetData M P :=
    { B := reservoir M.carrier P.P a o, qP := a, qLe := l, qOne := o
      B_mem := reservoir_mem P.P_mem ha ho, Q_P_mem := ha, Q_le_mem := hl, Q_one_mem := ho
      B_names := fun _ hx ↦ reservoir_names P.P_mem ha hn ht hx
      Q_P_name := hn, Q_le_name := h₂.name hl, Q_one_name := ht
      Q_one_mem_B := ZFSet.mem_insert _ _
      evalPoset := fun {G} hg ↦ by
        obtain ⟨Q, hp, hl, ht, -⟩ := hv G hg
        exact ⟨_, hp, hl, ht⟩
      B_full := fun _ hp _ hx hn' hf ↦ full ⟨ha, hn⟩ ⟨ho, ht⟩ hp hx hn' hf }
  refine ⟨R, h₁, h₂, h₃, rfl, fun G hg ↦ ?_⟩
  obtain ⟨Q, hp, hl, ht, hq⟩ := hv _ hg
  have eq : R.eval hg = Q := poset_ext ((R.eval_P hg).trans hp.symm)
    ((R.eval_le hg).trans hl.symm) ((R.eval_one hg).trans ht.symm)
  rwa [eq]

end TopologyByExample.Forcing.CaptureCanonical
