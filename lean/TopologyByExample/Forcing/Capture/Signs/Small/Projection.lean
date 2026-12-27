/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Pack
public import TopologyByExample.Forcing.Capture.Signs.Small.Syntax

/-!
# Projecting a closed set of function values

A forbidden configuration is a pair of finite lists of function values.
One list tests the input and one tests an auxiliary function witnessing
membership. Encoding several witnesses in one function uses disjoint
sections, indexed by a finite object.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

/-- Relations between three sets, such as a parameter, a finite object and a finite set of
configurations. -/
abbrev Op := ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

variable {m : Language.{u}} {R Q : Predicate.{u}}
  {T U : Op.{u}} {x y k t : ZFSet.{u}} {f g : Oracle.{u}}

/-- Agreement with a finite collection of requirements. -/
def Meets (m : Language.{u}) (f : Oracle.{u}) (a : ZFSet.{u}) :=
  ∀ x ∈ m.objects, ∀ y ∈ m.objects, ZFSet.pair x y ∈ a → f x = y

/-- No finite obstruction compatible with the two functions. -/
def Safe (m : Language.{u}) (T : Op.{u}) (t x : ZFSet.{u}) (f g : Oracle.{u}) :=
  ∀ a ∈ m.objects, ∀ b ∈ m.objects, m.Meets f a → m.Meets g b → ¬ T t x (ZFSet.pair a b)

/-- There is a second function witnessing avoidance of all obstructions. -/
def Projected (m : Language.{u}) (R : Predicate.{u}) : Prop :=
  ∃ T : Op.{u}, Ternary m.space m.tests T ∧
    ∀ t ∈ m.space, ∀ f, m.Total f → ∀ x ∈ m.objects,
      R t f x ↔ ∃ g, m.Total g ∧ m.Safe T t x f g

/-- One section of a function on pairs. -/
def sectionAt (g : Oracle.{u}) (k : ZFSet.{u}) : Oracle.{u} :=
  fun x ↦ g (ZFSet.pair k x)

theorem Total.sectionAt (h : m.Total g) (hk : k ∈ m.objects) :
    m.Total (Language.sectionAt g k) := fun _ hx ↦ h _ (m.domain.pair hk hx)

theorem Meets.empty (m : Language.{u}) (f : Oracle.{u}) : m.Meets f ∅ :=
  fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim

theorem Meets.singleton (m : Language.{u}) (f : Oracle.{u}) (x : ZFSet.{u}) :
    m.Meets f {ZFSet.pair x (f x)} := by
  intro a _ b _ h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
  rfl

theorem single {x : ZFSet.{u}} (hx : x ∈ m.objects) : ({x} : ZFSet.{u}) ∈ m.objects :=
  m.domain.finite (by simp) (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx)

theorem Meets.union {a b : ZFSet.{u}} (ha : m.Meets f a) (hb : m.Meets f b) :
    m.Meets f (a ∪ b) :=
  fun x hx y hy h ↦ (ZFSet.mem_union.mp h).elim (ha x hx y hy) (hb x hx y hy)

theorem union {a b : ZFSet.{u}} (ha : a ∈ m.objects) (hb : b ∈ m.objects) :
    a ∪ b ∈ m.objects := by
  apply m.domain.finite
  · exact ((m.finite _ ha).union (m.finite _ hb)).subset fun _ h ↦ ZFSet.mem_union.mp h
  exact fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ m.domain.trans ha h)
    (fun h ↦ m.domain.trans hb h)

/-- The demands in one finite collection are all imposed at the given section. -/
def Contains (m : Language.{u}) (k b c : ZFSet.{u}) :=
  ∀ x ∈ m.objects, ∀ y ∈ m.objects, ZFSet.pair x y ∈ c → ZFSet.pair (ZFSet.pair k x) y ∈ b

theorem contains_test (m : Language.{u}) : Ternary m.space m.tests m.Contains := by
  have h := m.alg
  have hk := m.known
  unfold Contains
  trace_def h

theorem Contains.meets {b c : ZFSet.{u}} (h : m.Contains k b c)
    (hk : k ∈ m.objects) (hb : m.Meets g b) : m.Meets (sectionAt g k) c :=
  fun _ hx _ hy hp ↦ hb _ (m.domain.pair hk hx) _ hy (h _ hx _ hy hp)

theorem Meets.lift {c : ZFSet.{u}} (hk : k ∈ m.objects) (hc : c ∈ m.objects)
    (h : m.Meets (sectionAt g k) c) :
    ∃ b ∈ m.objects, m.Meets g b ∧ m.Contains k b c := by
  let r (a : ZFSet.{u}) := ZFSet.pair (ZFSet.pair k (unpack a).1) (unpack a).2
  classical
  let D := (m.finite _ hc).toFinset.filter fun a ↦ a = ZFSet.pair (unpack a).1 (unpack a).2
  have hd (i) : i ∈ D ↔ i ∈ c ∧ i = ZFSet.pair (unpack i).1 (unpack i).2 := by
    simp [D]
  refine ⟨pack r D, pack_mem m.domain ?_, ?_, ?_⟩
  · intro i hi
    have h' := m.domain.projections (m.domain.trans hc ((hd i).mp hi).1)
    exact m.domain.pair (m.domain.pair hk h'.1) h'.2
  · intro x hx y hy hp
    obtain ⟨i, hi, hxy⟩ := mem_pack.mp hp
    obtain ⟨hi, hi'⟩ := (hd i).mp hi
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
    have h' := m.domain.projections (m.domain.trans hc hi)
    exact h _ h'.1 _ h'.2 (hi' ▸ hi)
  intro x hx y hy hp
  exact mem_pack.mpr ⟨_, (hd _).mpr ⟨hp, by simp⟩, by simp [r]⟩

/-- Pull back a forbidden pattern to a chosen section of the second function. -/
def pull (m : Language.{u}) (T : Op.{u}) (k : ZFSet.{u}) : Op.{u} :=
  fun t x p ↦ ∃ c ∈ m.objects, m.Contains k (unpack p).2 c ∧ T t x (ZFSet.pair (unpack p).1 c)

theorem safe_pull (hk : k ∈ m.objects) :
    m.Safe (m.pull T k) t x f g ↔ m.Safe T t x f (sectionAt g k) := by
  constructor
  · intro h a ha c hc hf hg ht
    obtain ⟨b, hb, hm, he⟩ := Meets.lift hk hc hg
    exact h a ha b hb hf hm (by simpa [pull] using
      (show ∃ d ∈ m.objects, m.Contains k b d ∧ T t x (ZFSet.pair a d) from ⟨_, hc, he, ht⟩))
  intro h a ha b hb hf hg hp
  simp only [pull, unpack_pair] at hp
  obtain ⟨c, hc, he, ht⟩ := hp
  exact h _ ha _ hc hf (he.meets hk hg) ht

end Language

end TopologyByExample.Forcing.CaptureSmall
