/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Compare

/-!
# Defining the tagged presentation by a uniform formula

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- An interpretation of the earlier conditions, specified by one
parameter and a formula. -/
structure MapRule where
  /-- The graph of the map. -/
  test : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- The same formula works at every cut. -/
  uniform : Uniform.{u} fun V _ ρ ↦ test V (ρ 0) (ρ 1) (ρ 2)

/-- Given the codes of the old and target orders, an interpretation
parameter and a tag, form the enlarged presentation. -/
def Attach (f : MapRule.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (U T F i Z : ZFSet.{u}) :=
  Read V U fun A _ o ↦ Read V T fun B L _ ↦ ∃ X ∈ V, ∃ Y ∈ V,
    Z = triple X Y o ∧
    (Lists V X fun p ↦ p ∈ A ∨ ∃ a ∈ B, p = ZFSet.pair i a) ∧
    Lists V Y fun z ↦ ∃ p ∈ X, ∃ q ∈ X, z = ZFSet.pair p q ∧
      ∃ a ∈ B, ∃ b ∈ B,
        ((p ∈ A ∧ f.test V F p a) ∨ p = ZFSet.pair i a) ∧
        ((q ∈ A ∧ f.test V F q b) ∨ q = ZFSet.pair i b) ∧ ZFSet.pair a b ∈ L

/-- The formula is independent of the construction universe. -/
theorem attach (f : MapRule.{u}) (U T F i Z : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Attach f V (ρ U) (ρ T) (ρ F) (ρ i) (ρ Z) := by
  unfold Attach Read triple Lists
  uform [f.uniform]

/-- The parameters interpret a given map. -/
def Maps (f : MapRule.{u}) (P Q : ForcingPoset V) (F : ZFSet.{u})
    (π : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ p ∈ P.P, ∀ a ∈ Q.P, f.test V F p a ↔ a = π p

/-- Exactness of the defining relation. -/
theorem attach_iff {π : ZFSet.{u} → ZFSet.{u}} {f : MapRule.{u}}
    (h : Tags P Q i π) (hm : Maps f P Q F π) :
    Attach f V (record P) (record Q) F i Z ↔ Z = record h.poset := by
  rw [Attach, read_record, read_record]
  have hx (X) (hx : X ∈ V) :
      (Lists V X fun p ↦ p ∈ P.P ∨ ∃ a ∈ Q.P, p = ZFSet.pair i a) ↔ X = h.poset.P :=
    lists_iff hx h.poset.P_mem fun _ _ ↦ Tags.mem_adjoin
  have hv (p a) (ha : a ∈ Q.P) :
      ((p ∈ P.P ∧ f.test V F p a) ∨ p = ZFSet.pair i a) ↔ Link P.P i π p a :=
    or_congr_left (and_congr_right fun hp ↦ hm _ hp _ ha)
  have hy (Y) (hy : Y ∈ V) :
      (Lists V Y fun z ↦ ∃ p ∈ h.poset.P, ∃ q ∈ h.poset.P, z = ZFSet.pair p q ∧
        ∃ a ∈ Q.P, ∃ b ∈ Q.P,
          ((p ∈ P.P ∧ f.test V F p a) ∨ p = ZFSet.pair i a) ∧
          ((q ∈ P.P ∧ f.test V F q b) ∨ q = ZFSet.pair i b) ∧ ZFSet.pair a b ∈ Q.le) ↔
      Y = h.poset.le := by
    refine lists_iff hy h.poset.le_mem fun z _ ↦ ?_
    refine ZFSet.mem_pairSep.trans (exists_congr fun p ↦ and_congr_right fun _ ↦
      exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun a ↦ and_congr_right fun ha ↦ exists_congr fun b ↦
          and_congr_right fun hb ↦ ?_)
    rw [hv p a ha, hv q b hb]
    rfl
  refine ⟨?_, fun ht ↦ ⟨_, h.poset.P_mem, _, h.poset.le_mem, ht,
    (hx _ h.poset.P_mem).mpr rfl, (hy _ h.poset.le_mem).mpr rfl⟩⟩
  rintro ⟨X, hx', Y, hy', rfl, hx'', hy''⟩
  obtain rfl := (hx _ hx').mp hx''
  rw [(hy _ hy').mp hy'']
  rfl

/-- In a successor step send each old condition to the pair consisting
of that condition and the chosen name of the largest element. -/
def padding : MapRule.{u} where
  test V _ F p a := Read V F fun _ _ t ↦ a = ZFSet.pair p t
  uniform := by unfold Read triple; uform

/-- This is the canonical first embedding. -/
theorem padding_maps {P : ForcingPoset M.carrier} (R : ForcedPosetData M P) :
    Maps padding P (target R) (named R) (first R) :=
  fun _ _ _ _ ↦ read_iff R.Q_P_mem R.Q_le_mem R.Q_one_mem

/-- The complete successor construction. -/
def Next (Φ : Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (Z U T i : ZFSet.{u}) :=
  ∃ A ∈ V, ∃ Y ∈ V, Prepared Φ V U T A Y ∧ Attach padding V U Y A i Z

/-- The defining formula of the next order as a reusable forcing test. -/
def next (Φ : Recipe.{u}) : Requirement.{u} where
  test := Next Φ
  uniform := by unfold Next; uform [prepared Φ, attach padding]

/-- Correctness of the successor formula in the construction universe. -/
theorem next_iff {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P}
    (h : Uses Φ Q R) (hi : i ∈ M.carrier) (hf : Fresh P.P i) :
    Next Φ M.carrier Z (record P) (record Q) i ↔ Z = record (present R hi hf).poset := by
  refine ⟨?_, fun hv ↦ ⟨_, named_mem R, _, record_mem (target R),
    (prepared_iff h).mpr ⟨rfl, rfl⟩, (attach_iff (present R hi hf) (padding_maps R)).mpr hv⟩⟩
  rintro ⟨A, -, Y, -, he, ht⟩
  obtain ⟨rfl, rfl⟩ := (prepared_iff h).mp he
  exact (attach_iff (present R hi hf) (padding_maps R)).mp ht

end TopologyByExample.Forcing.CaptureStages
