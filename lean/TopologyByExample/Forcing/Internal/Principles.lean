/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.AlphaFormula
public import TopologyByExample.Forcing.Internal.AlternativesFormula
public import TopologyByExample.Forcing.Internal.ParacompactFormula
public import TopologyByExample.Forcing.Internal.SeparationFormula
public import TopologyByExample.Forcing.Internal.Reals.Mp
public import TopologyByExample.Forcing.Internal.Reals.Correspondence
public import TopologyByExample.Forcing.Logic.ConnectStatements
public import TopologyByExample.Forcing.Logic.Principles

/-!
# Signed statements of the fourteen topological principles

Use the same statements for a single implication, an arbitrary finite
row, a question of consistency or a forcing assertion. All entries in
a row are interpreted in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

namespace Principle

/-- Read the assertion directly in the model, with its own covers,
subsets, maps and sequences. -/
def holds : Principle → ZFProperty.{u}
  | .L => Internal.L
  | .N => Internal.N
  | .K => Internal.K
  | .T => Internal.T
  | .A => Internal.A
  | .B => Internal.B
  | .J => Internal.J
  | .V => Internal.V
  | .I => Internal.I
  | .Hp => Internal.Hp
  | .F => Internal.F
  | .Mp => Internal.Mp
  | .Al => Internal.Al
  | .Tr => Internal.Tr

theorem language (c : Principle) (M : Set ZFSet.{u}) [TransitiveZF M] :
    c.read (Language.view M) ↔ c.holds M := by
  cases c with
  | L => exact Language.l_iff
  | N => exact Language.n_iff
  | K => exact Language.k_iff
  | T => exact Language.t_iff
  | A => exact Language.a_iff
  | B => exact Language.b_iff
  | J => exact Language.j_iff
  | V => exact Language.v_iff
  | I => exact Language.i_iff
  | Hp => exact Language.hp_iff
  | F => exact Language.f_iff
  | Mp => exact Internal.Mp.language
  | Al => exact Language.al_iff
  | Tr => exact Internal.Tr.language

/-- The same sentence used by the individual property. -/
def statement (c : Principle) : Statement.{u} c.holds :=
  ⟨c.formula, c.closed, fun M _ ↦
    (MembershipModel.holds_ofClass TransitiveZF.nonempty c.closed).symm.trans
    ((c.meaning _).trans (c.language M))⟩

end Principle

namespace Test

/-- Interpret the signed entry in a transitive model. -/
def holds (t : Test) : ZFProperty.{u} := fun M _ ↦ t.matchesAt fun c ↦ c.holds M

theorem language (t : Test) (M : Set ZFSet.{u}) [TransitiveZF M] :
    t.read (Language.view M) ↔ t.holds M := by
  cases t with
  | yes c => exact c.language M
  | no c => exact not_congr (c.language M)

/-- A negative entry negates the positive entry's actual sentence. -/
def statement (t : Test) : Statement.{u} t.holds :=
  ⟨t.formula, t.closed, fun M _ ↦
    (MembershipModel.holds_ofClass TransitiveZF.nonempty t.closed).symm.trans
      ((t.meaning _).trans (t.language M))⟩

end Test

namespace Row

/-- Interpret every signed entry in a common transitive model. -/
def holds (r : Row) : ZFProperty.{u} := fun M _ ↦ ∀ t ∈ r, t.holds M

theorem language (r : Row) (M : Set ZFSet.{u}) [TransitiveZF M] :
    read r (Language.view M) ↔ holds r M :=
  forall_congr' fun t ↦ forall_congr' fun _ ↦ t.language M

/-- A single first-order conjunction, including the empty conjunction. -/
def statement (r : Row) : Statement.{u} (holds r) :=
  ⟨formula r, closed r, fun M _ ↦
    (MembershipModel.holds_ofClass TransitiveZF.nonempty (closed r)).symm.trans
      ((meaning r _).trans (language r M))⟩

theorem holds_nil (M : Set ZFSet.{u}) [TransitiveZF M] : holds [] M := by simp [holds]

theorem holds_cons {M : Set ZFSet.{u}} [TransitiveZF M] {t : Test} {r : Row} :
    holds (t :: r) M ↔ t.holds M ∧ holds r M := by simp [holds]

theorem incompatible {M : Set ZFSet.{u}} [TransitiveZF M] {r : Row} {c : Principle}
    (hp : .yes c ∈ r) (hn : .no c ∈ r) : ¬ holds r M :=
  fun h ↦ h _ hn (h _ hp)

end Row

end TopologyByExample.Forcing.Internal
