/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CopyJoin

/-!
# Finite list masters for the product with a tree

A single reflection test on pairs of a condition and a node
suffices for both ordinary properness and the bounded marking
criterion for a Souslin tree.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

namespace Copies

variable (A : Copies D)

open PartitionForcing PPointLimit

variable {A} {T E s t : ZFSet.{u}}

/-- Requests by a set in the model, either on lists alone or on pairs. -/
def Local (K T : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  (∃ E ∈ K, R = fun x _ ↦ x ∈ E) ∨
  ∃ E ∈ K, R = (fun x y ↦ ZFSet.pair x y ∈ E) ∧
    ∀ x y, ∀ z ∈ T, ZFSet.pair x y ∈ E → y ⊆ z → ZFSet.pair x z ∈ E

/-- The reflection problem after the lower entries have been projected.
The node t may be anywhere above s. The neighbourhood implications
for the new block are tested at the distinguished entry e of q. -/
def Reflects (A : Copies D) (K m T : ZFSet.{u}) : Prop :=
  ∀ R, Local K T R → ∀ s ∈ T, D.ht m ⊆ dom s → ∀ t ∈ T, s ⊆ t →
    ∀ q ∈ D.lists, R q t → D.Fits m q →
    ∀ e ∈ q, D.label e = D.label m →
    ∀ r, A.Projection K m q r →
    ∃ α ∈ D.ht m, D.Gap q e α ∧ ∃ p ∈ D.lists,
      p ∈ K ∧ Pattern D r α p ∧ R p s ∧ ∀ i ∈ p, ¬ D.ht i ⊆ α → D.Accepts q e i

namespace Represents

variable (H : A.Represents K m) (M : Model V θ K) (hl : D.lists ∈ K)
    (hr : A.Reflects K m T)
include H M hl hr

/-- Project, reflect, then put the two lists together. -/
theorem meet {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : Local K T R)
    (hs : s ∈ T) (hδ : D.ht m ⊆ dom s) (ht : t ∈ T) (hst : s ⊆ t)
    (hq : D.poset.Le q (insert m p)) (hd : R q t) :
    ∃ u ∈ D.lists, u ∈ K ∧ R u s ∧ D.poset.Le (u ∪ q) u ∧ D.poset.Le (u ∪ q) q := by
  have hi : m ∈ insert m p := ZFSet.mem_insert_iff.mpr (.inl rfl)
  have hm : D.Fits m q := fun _ hx ↦ D.flip (D.fits_of_le hq hx _ hi)
  obtain ⟨hc, -, hstrong⟩ := D.le_iff.mp hq
  obtain ⟨e, he, heq⟩ := hstrong.1 m hi
  obtain ⟨r, hpr⟩ := H.projection M hl hc hm
  obtain ⟨α, hα, hg, u, hu, hk, hpat, hR, ha⟩ := hr R h s hs hδ t ht hst q hc hd
    hm e he heq r hpr
  exact ⟨u, hu, hk, hR, hpr.join H hc hm he heq hα hg hu (subset_model M hu hk) hpat ha⟩

/-- Ordinary genericity at a token. -/
theorem master (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T)
    (hp : p ∈ D.lists) (hk : p ∈ K) : IsNGenericIn V D.poset K (insert m p) := by
  obtain ⟨s, hs⟩ := TreePromises.level_nonempty hT ht (D.countable _ H.valid)
  obtain ⟨hS, he⟩ := ZFSet.mem_sep.mp hs
  refine ⟨(H.append hp (subset_model M hp hk)).mem_left, ?_⟩
  intro E hE _ hd v hv
  obtain ⟨q, hq, hle⟩ := hd v hv.mem_left
  obtain ⟨u, _, hu, he', h₁, h₂⟩ := H.meet M hl hr
    (.inl ⟨E, hE, rfl⟩ : Local K T (fun x _ ↦ x ∈ E)) hS (by rw [he]; exact fun _ h ↦ h) hS
      (fun _ h ↦ h) (D.poset.le_trans hle hv) hq
  exact ⟨u, ZFSet.mem_inter.mpr ⟨he', hu⟩, _, h₁.mem_left, D.poset.le_trans h₂ hle, h₁⟩

/-- The same master bounds any given open dense marking from K. -/
theorem bounded (hp : p ∈ D.lists) (hk : p ∈ K)
    (hE : E ∈ K) (hm : Marks D.poset p T E) :
    Bounded D.poset T E (insert m p) (D.ht m) := by
  intro s hs hδ v hv
  obtain ⟨q, hle, t, ht, hst, hq⟩ :=
    hm.dense v (D.poset.le_trans hv (H.append hp (subset_model M hp hk))) s hs
  obtain ⟨_, _, _, he, h₁, h₂⟩ := H.meet M hl hr
    (.inr ⟨E, hE, rfl, hm.up⟩ : Local K T (fun x y ↦ ZFSet.pair x y ∈ E))
      hs hδ ht hst (D.poset.le_trans hle hv) hq
  exact ⟨_, D.poset.le_trans h₂ hle, hm.down _ _ _ he h₁⟩

end Represents

end Copies

end TopologyByExample.Forcing.LevelSelection
