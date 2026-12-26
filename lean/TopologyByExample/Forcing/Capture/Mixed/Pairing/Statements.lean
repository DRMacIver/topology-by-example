/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Crossing

/-!
# The two assertions forced on the last horizontal order

A condition forces the alleged separation of the sequence. An
extension locates one term in an earlier order and names a reduction
of that term at a smaller cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

open CaptureFormula

/-- The statement that the named sequence consists of pairwise incompatible conditions. -/
def separation : Requirement.{u} where
  test V _ f U κ _ := Read V U fun B L _ ↦ Separated B L κ f
  uniform := by
    unfold Read triple Separated CaptureNoNew.Compatible
    uform [Term.value]

/-- The statement that the term at the indicated index has a reduction
which belongs to a prescribed earlier order. -/
def location : Requirement.{u} where
  test V _ f Z v I := ∃ U ∈ V, ∃ E ∈ V, Z = ZFSet.pair U E ∧
    Read V I fun ξ α β ↦ Read V U fun B L _ ↦
      Read V (apply E ξ) fun A J _ ↦ Read V (apply E α) fun D _ _ ↦
        Read V (apply E β) fun C _ _ ↦
          v ∈ D ∧ apply f ξ ∈ C ∧ CaptureNoNew.Reduction A J B L v (apply f ξ)
  uniform := by
    unfold Read triple CaptureNoNew.Reduction CaptureNoNew.Compatible
    uform [Term.value]

/-- The current order together with all its predecessors. -/
def orders (Λ : Layout M) (κ : ZFSet.{u}) :=
  opairName ∅ (Λ.code κ) (Λ.previousNames κ)

/-- Both kinds of orders are named over the terminal cut. -/
theorem orders_name (hκ : κ ∈ Λ.δ) : Name (Λ.hor hκ) (orders Λ κ) :=
  ⟨opairName_mem (empty_mem _) (Λ.code_mem hκ) (Λ.previous_name hκ).mem,
    isName_opairName (Λ.top hκ ▸ (Λ.hor hκ).one_mem_P)
      (Λ.name hκ).isName (Λ.previous_name hκ).isName⟩

/-- A useful abbreviation for an earlier order in the final universe. -/
abbrev earlier {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G) (ha : a ∈ κ) :=
  Λ.old hg (Λ.ord.mem_trans ha hκ) ((Λ.ord.mem hκ).subset_of_mem ha)

/-- Recover the code of a predecessor. -/
theorem earlier_record {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G) (ha : a ∈ κ) :
    apply (val G (Λ.previousNames κ)) a = record (earlier hg ha) :=
  (Λ.previous_value (Λ.empty hg) ha).trans (Λ.old_live hg _ _).code

/-- Semantic interpretation of the location requirement. -/
theorem location_iff {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G)
    (hi : i ∈ κ) (ha : a ∈ κ) (hb : b ∈ κ) :
    location.test (Λ.world hg).carrier (val G f) (val G (orders Λ κ)) (val G τ)
      (val G (check ∅ (triple i a b))) ↔
    val G τ ∈ (earlier hg ha).P ∧ apply (val G f) i ∈ (earlier hg hb).P ∧
      Reduces (earlier hg hi) (Λ.order hg) (val G τ) (apply (val G f) i) := by
  have hu := (Λ.name hκ).value hg
  have he := (Λ.previous_name hκ).value hg
  have h (x) (hx : x ∈ κ) : x ∈ (Λ.world hg).carrier := trans (Layout.cut_mem hg) hx
  have hv (A B : ZFSet.{u}) (hA : A ∈ (Λ.world hg).carrier)
      (hB : B ∈ (Λ.world hg).carrier) (R : ZFSet.{u} → ZFSet.{u} → Prop) :
      (∃ x ∈ (Λ.world hg).carrier, ∃ y ∈ (Λ.world hg).carrier,
        ZFSet.pair A B = ZFSet.pair x y ∧ R x y) ↔ R A B := by
    refine ⟨?_, fun hr ↦ ⟨_, hA, _, hB, rfl, hr⟩⟩
    rintro ⟨_, -, _, -, h, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hr
  simp only [location, orders, val_opairName (Λ.empty hg), val_check (Λ.empty hg)]
  rw [hv _ _ hu he, read_iff (h _ hi) (h _ ha) (h _ hb), (Λ.live hg).code, read_record,
    earlier_record hg hi, read_record, earlier_record hg ha, read_record,
    earlier_record hg hb, read_record]
  rfl

/-- A common condition suffices to force separation of the whole sequence. -/
theorem force_separation {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G)
    (hf : Name (Λ.hor hκ) f)
    (hs : Separated (Λ.order hg).P (Λ.order hg).le κ (val G f)) :
    ∃ p ∈ G, ∀ J, ∀ hj : IsGeneric (Λ.hor hκ) J, p ∈ J →
      Separated (Λ.order hj).P (Λ.order hj).le κ (val J f) := by
  have hn := check_name (Λ.top hκ) (trans Λ.mem hκ)
  have hh (J) (hj : IsGeneric (Λ.hor hκ) J) :
      separation.test (Λ.world hj).carrier (val J f) (val J (Λ.code κ))
        (val J (check ∅ κ)) (val J (check ∅ κ)) ↔
        Separated (Λ.order hj).P (Λ.order hj).le κ (val J f) := by
    rw [val_check (Λ.empty hj), (Λ.live hj).code]
    exact read_record _
  obtain ⟨p, hp, hu⟩ := (separation.truth hf (Λ.name hκ) hn hn hg).mp ((hh _ hg).mpr hs)
  exact ⟨_, hp, fun _ hj hx ↦ (hh _ hj).mp
    ((separation.forced_iff hf (Λ.name hκ) hn hn (hg.subset hp)).mp hu _ hj hx)⟩

end TopologyByExample.Forcing.CapturePairing
