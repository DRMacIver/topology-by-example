/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Lifts
public import TopologyByExample.Forcing.Boolean.Elementary.Components

/-!
# Names from the earlier forcing for elements of old sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- The immediate constituents of a name are names. -/
theorem component (hn : IsName A a) (x) (hx : x ∈ dom a) : IsName A x := by
  obtain ⟨p, hp⟩ := mem_dom.mp hx
  exact (hn.of_pair_mem hp).1

/-- Forget the countability requirement when using the general forcing lemmas. -/
theorem Knows.elemModel (hk : Knows P θ K) : Elementary.ElemModel V θ K :=
  ⟨⟨hk.mem, hk.regular, hk.large⟩, hk.elem.1, hk.elem.2.2, _, hk.top⟩

/-- Intersecting the generic with the model preserves genericity over the model. -/
theorem Knows.restrictGeneric (hk : Knows P θ K) (hc : HasCCC V P) (hg : IsGeneric P G) :
    Elementary.IsElemGeneric P K {p | p ∈ G ∧ p ∈ K} :=
  Elementary.isElemGeneric_inter_of_ccc hc hk.elemModel hk.points hk.order hk.top hg

/-- Reading a value of a name in the lifted model gives a name in
the ground model of parameters. The set of candidates may be fixed in advance. -/
theorem Knows.origin {P : ForcingPoset M.carrier} (hk : Knows P θ K)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G)
    (ha : A ∈ K) (hn : ∀ x ∈ A, IsName P.P x)
    (hy : y ∈ genericSubmodel P K G) (hs : ∃ x ∈ A, val G x = y) :
    ∃ x ∈ K, x ∈ A ∧ val G x = y := by
  exact (hk.restrictGeneric hc hg).origin hk.elemModel hk.points hk.order hk.pow hg
    (fun _ h ↦ h.1) ha hn hy hs

/-- A constituent of a name suffices to read an element of its value. -/
theorem Knows.constituent {P : ForcingPoset M.carrier} (hk : Knows P θ K)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G) (ha : a ∈ K) (hn : IsName P.P a)
    (hy : y ∈ genericSubmodel P K G) (hs : y ∈ val G a) :
    ∃ x ∈ K, x ∈ dom a ∧ val G x = y := by
  exact (hk.restrictGeneric hc hg).constituent hk.elemModel hk.points hk.order hk.pow hg
    (fun _ h ↦ h.1) ha hn hy hs

/-- Retrieve a name for the set of conditions from the name for the record. -/
theorem Knows.first {P : ForcingPoset M.carrier} {Q : ForcingPoset W} (hk : Knows P θ K)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G) (ha : a ∈ K) (hn : IsName P.P a)
    (he : val G a = record Q) :
    ∃ b ∈ K, IsName P.P b ∧ val G b = Q.P ∧ b.rank < a.rank := by
  have hm := hk.lift hc hg
  have hr : record Q ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, ha, hn, he⟩
  have hd : Q.P ∈ genericSubmodel P K G := (hm.unpair hr).1
  have hs : ({Q.P} : ZFSet) ∈ genericSubmodel P K G :=
    hm.finite_mem hd (by simp) (by simpa using hd)
  obtain ⟨c, hc', hd', hv⟩ := hk.constituent hc hg ha hn hs
    (by rw [he]; exact ZFSet.mem_insert _ _)
  have hm' := component hn _ hd'
  obtain ⟨b, hb, hb', hw⟩ := hk.constituent hc hg hc' hm' hd
    (by rw [hv]; exact ZFSet.mem_singleton.mpr rfl)
  exact ⟨_, hb, component hm' _ hb', hw,
    (rank_lt_of_mem_dom hb').trans (rank_lt_of_mem_dom hd')⟩

/-- The later lift adds no elements of any set in the earlier lift. -/
theorem old_values {P Q : ForcingPoset M.carrier} (c : Cut P Q)
    (hk : Knows Q θ K) (hc : HasCCC M.carrier Q) (hg : IsGeneric Q G)
    (ha : A ∈ genericSubmodel P K (part P G)) (hx : x ∈ genericSubmodel Q K G)
    (hxa : x ∈ A) : x ∈ genericSubmodel P K (part P G) := by
  obtain ⟨a, hb, hn, rfl⟩ := (mem_genericSubmodel_iff _ (c.generic hg).one_mem).mp ha
  obtain ⟨hn', hv⟩ := CaptureStages.lift (G := G) c hn
  obtain ⟨t, ht, ht', he⟩ := hk.constituent hc hg hb hn' hx (hv ▸ hxa)
  have hm := component hn _ ht'
  exact (mem_genericSubmodel_iff _ (c.generic hg).one_mem).mpr
    ⟨_, ht, hm, (CaptureStages.lift c hm).2.trans he⟩

end TopologyByExample.Forcing.CaptureMixed
