/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Order
public import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Isomorphic models of the marking order

The fixed order and a condition in the first model recover the target
family and show that it is fixed. Each series of marks is transported
by moving just its tree labels.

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

/-- Two isomorphic submodels with the marking order and its targets identified. -/
structure Twin (P : ForcingPoset V) (A θ K₁ K₂ h : ZFSet.{u}) : Prop
    extends IsoPair V θ K₁ K₂ h where
  family : A ∈ V
  trees : A ⊆ TreePoset.trees V
  cond : conditions P A ∈ K₁
  fixed : apply h (conditions P A) = conditions P A
  labels : A ∈ K₁
  fixed_labels : apply h A = A

/-- The fixed tag of a condition identifies the target family. -/
theorem twin (ha : A ∈ V) (ht : A ⊆ trees V) (H : IsoPair V θ K₁ K₂ h)
    (hc : conditions P A ∈ K₁) (hh : apply h (conditions P A) = conditions P A)
    (hp : p ∈ conditions P A) (hpk : p ∈ K₁) : Twin P A θ K₁ K₂ h := by
  have hp' := (H.mem_iff hpk hc).mp hp
  rw [hh] at hp'
  obtain ⟨a, F, rfl⟩ := unpack hp
  obtain ⟨b, G, he⟩ := unpack hp'
  obtain ⟨htag, hu⟩ := H.model₁.unpair hpk
  have ht' : apply h (tag P A) = tag P A :=
    (ZFSet.pair_inj.mp ((H.map_pair htag hu).symm.trans he)).1
  obtain ⟨hx, hy⟩ := H.model₁.unpair htag
  have he' := (ZFSet.pair_inj.mp ((H.map_pair hx hy).symm.trans ht')).2
  obtain ⟨ha', hf⟩ := H.model₁.unpair hy
  exact ⟨H, ha, ht, hc, hh, ha', (ZFSet.pair_inj.mp ((H.map_pair ha' hf).symm.trans he')).1⟩

namespace Twin

variable (J₀ : Twin P A θ K₁ K₂ h)
include J₀

/-- The order belongs to both models. -/
theorem cond_right : conditions P A ∈ K₂ := J₀.fixed ▸ J₀.image J₀.cond

/-- Target membership is preserved and reflected. -/
theorem target (hk : T ∈ K₁) : apply h T ∈ A ↔ T ∈ A := by
  have h' := J₀.mem_iff hk J₀.labels
  rwa [J₀.fixed_labels, iff_comm] at h'

/-- Membership in the marking order is preserved and reflected. -/
theorem condition (hk : p ∈ K₁) : apply h p ∈ conditions P A ↔ p ∈ conditions P A := by
  have h' := J₀.mem_iff hk J₀.cond
  rwa [J₀.fixed, iff_comm] at h'

/-- The marked parts and the promises move componentwise. -/
theorem map_pack (hp : pack P A a F ∈ conditions P A) (hk : pack P A a F ∈ K₁) :
    apply h (pack P A a F) = pack P A (apply h a) (apply h F) := by
  obtain ⟨b, H, he⟩ := unpack ((J₀.condition hk).mpr hp)
  obtain ⟨ht, hu⟩ := J₀.model₁.unpair hk
  obtain ⟨ha, hf⟩ := J₀.model₁.unpair hu
  have ht' := (ZFSet.pair_inj.mp ((J₀.map_pair ht hu).symm.trans he)).1
  unfold pack
  rw [J₀.map_pair ht hu, ht', J₀.map_pair ha hf]

/-- The image of a marked node changes only its tree label. -/
theorem node (hn : ZFSet.pair T x ∈ nodes V) (hk : ZFSet.pair T x ∈ K₁) :
    apply h (ZFSet.pair T x) = ZFSet.pair (apply h T) x := by
  obtain ⟨htk, hxk⟩ := J₀.model₁.unpair hk
  obtain ⟨ht, hx⟩ := pair_mem_nodes.mp hn
  rw [J₀.map_pair htk hxk, J₀.fix hxk (node_hered ht hx)]

/-- The order on model conditions is transported. -/
theorem further (hp : p ∈ K₁) (hq : q ∈ K₁) : Further p q ↔ Further (apply h p) (apply h q) :=
  J₀.transfer_list (pure_further 0 1) [p, q] (by simp [hp, hq]) hp

/-- The inverse is also an isomorphism with identified targets. -/
theorem inverse : ∃ i, Twin P A θ K₂ K₁ i ∧ ∀ x ∈ K₁, apply i (apply h x) = x := by
  obtain ⟨i, I, hi⟩ := J₀.symm
  refine ⟨i, ⟨I, J₀.family, J₀.trees, J₀.cond_right, ?_, J₀.fixed_labels ▸ J₀.image J₀.labels,
    ?_⟩, hi⟩
  · simpa only [J₀.fixed] using hi _ J₀.cond
  · simpa only [J₀.fixed_labels] using hi _ J₀.labels

end Twin

end TopologyByExample.Forcing.CaptureMarks
