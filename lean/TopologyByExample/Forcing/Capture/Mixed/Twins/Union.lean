/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Single
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Agreement

/-!
# Uniting the two master conditions

No tree sees two different sets of marks. Hence there are no new
comparabilities, and all protected promises from both sides remain
valid at a common witness height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

/-- A promise of a series in the model belongs to the model. -/
theorem Series.model_pledges (hq : Series P A Q) (ha : A ∈ V) (hk : Model V θ K)
    (hs : Q ⊆ K) : pledges Q ⊆ K := by
  intro Z hz
  obtain ⟨a, F, hp, hz⟩ := hq.pledge hz
  have hf := (hk.unpair (hk.unpair (hs hp)).2).2
  exact hk.countable_subset hf ((pack_mem ha).mp (hq.sub hp)).countable hz

/-- An old mark remains incomparable with all distinct new marks. -/
theorem Shared.single (h : Shared K a b) (hk : Model V θ K)
    (hs : a ⊆ K) (ha : Apart a) (hc : c ∈ a) (hd : d ∈ a ∪ b) (he : NodeLe c d) : c = d := by
  rcases ZFSet.mem_union.mp hd with hd | hd
  · exact ha _ hc _ hd he
  obtain ⟨_, _, rfl, _, _, rfl, rfl, hxy⟩ := he
  exact ha _ hc _ (h _ _ hd (hk.unpair (hs hc)).1) (nodeLe_pair.mpr ⟨rfl, hxy⟩)

/-- The union of a pair of conditions with matching marks on shared labels. -/
theorem merge (hk : Model V θ K₁) (hl : Model V θ K₂)
    (hp : Parameters P A K₁) (hp' : Parameters P A K₂)
    (ha : Condition P A a F) (hb : Condition P A b E)
    (hak : a ⊆ K₁) (hbl : b ⊆ K₂) (hfk : F ⊆ K₁) (hel : E ⊆ K₂)
    (hs : Shared K₁ a b) (hs' : Shared K₂ b a) : Condition P A (a ∪ b) (F ∪ E) := by
  have heq : a ∪ b = b ∪ a := by ext; rw [ZFSet.mem_union, ZFSet.mem_union, or_comm]
  refine ⟨⟨?_, ?_, ?_, ?_⟩, union_mem ha.marks hb.marks, ?_,
    isCountableIn_union ha.marks hb.marks ha.small hb.small,
    union_mem ha.family hb.family, ?_,
    isCountableIn_union ha.family hb.family ha.countable hb.countable⟩
  · intro c hc
    exact (ZFSet.mem_union.mp hc).elim (ha.within c) (hb.within c)
  · intro c hc d hd he
    rcases ZFSet.mem_union.mp hc with hc | hc
    · exact hs.single hk hak ha.apart hc hd he
    exact hs'.single hl hbl hb.apart hc (heq ▸ hd) he
  · intro c hc
    rcases ZFSet.mem_union.mp hc with hc | hc
    · obtain ⟨Z, hz, hh⟩ := ha.watches _ hc
      exact ⟨_, ZFSet.mem_union.mpr (.inl hz), hh⟩
    obtain ⟨Z, hz, hh⟩ := hb.watches _ hc
    exact ⟨_, ZFSet.mem_union.mpr (.inr hz), hh⟩
  · obtain ⟨α, hα, hba, hra⟩ := ha.room
    obtain ⟨β, hβ, hbb, hrb⟩ := hb.room
    obtain ⟨γ, hγ, hαγ, hβγ⟩ := TreePoset.exists_max hα hβ
    refine ⟨_, hγ, fun c hc ↦
      (ZFSet.mem_union.mp hc).elim ((hba.raise hαγ) c) ((hbb.raise hβγ) c), ?_⟩
    intro Z hz
    rcases ZFSet.mem_union.mp hz with hz | hz
    · exact hs.room hk hp (hfk hz) (ha.promise hz)
        ((hra _ hz).raise (ha.promise hz) hba hγ hαγ)
    rw [heq]
    exact hs'.room hl hp' (hel hz) (hb.promise hz)
      ((hrb _ hz).raise (hb.promise hz) hbb hγ hβγ)
  · exact fun _ hc ↦ (ZFSet.mem_union.mp hc).elim (fun h ↦ ha.nodes h) (fun h ↦ hb.nodes h)
  exact fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ ha.promises h) (fun h ↦ hb.promises h)

/-- A common lower bound of the two realized series. -/
theorem Twin.both {ha : A ∈ V} (J₀ : Twin P A θ K₁ K₂ h) (hm : Mirrors h Q₁ Q₂)
    (h₁ : Single P ha K₁ p ∅ Q₁) (h₂ : Single P ha K₂ q ∅ Q₂) :
    ∃ r, (poset P ha).Le r (limit P A Q₁) ∧ (poset P ha).Le r (limit P A Q₂) := by
  obtain ⟨i, I, hi⟩ := J₀.inverse
  have hmi := hm.inverse h₁.model hi
  have hk := J₀.model₁
  have hl := J₀.model₂
  have hs := J₀.shared hm h₁.toRealized h₂.toRealized h₁.model
  have hs' := I.shared hmi h₂.toRealized h₁.toRealized h₂.model
  have hc := merge hk hl
    (parameters hk (h₁.sub h₁.start) (h₁.model h₁.start))
    (parameters hl (h₂.sub h₂.start) (h₂.model h₂.start)) h₁.condition h₂.condition
    (h₁.model_marks ha hk h₁.model) (h₂.model_marks ha hl h₂.model)
    (h₁.model_pledges ha hk h₁.model) (h₂.model_pledges ha hl h₂.model) hs hs'
  exact ⟨_, pack_le.mpr ⟨hc, h₁.condition, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    pack_le.mpr ⟨hc, h₂.condition, fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end TopologyByExample.Forcing.CaptureMarks
