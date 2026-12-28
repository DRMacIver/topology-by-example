/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Charts

/-!
# Uniform tests on internal reals

A test is represented on a countable system of markers if the model
can form a set selecting precisely the successful markers. We need this
for all reindexings of a test and all transitive models containing a
sufficiently closed ground. The closure rules are finite Boolean
operations and quantification over a natural parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Arithmetic

open Filter ZFSet

variable {A C : Type}

/-- Sufficiently closed grounds ensure that every transitive supermodel can separate
the true cases for every internal real, on any fixed countable system of markers. -/
def Test (p : A → (ℕ → ℕ) → Prop) : Prop :=
  ∀ (I : Type) [Countable I] (f : I → A) (e : I → ZFSet.{u}), Function.Injective e →
    (∀ i, Fixed (e i)) → ∀ᶠ s in hulls, ∀ N [TransitiveModel N], s.model.carrier ⊆ N →
      ∀ x, Inside N x → ∃ t ∈ N, ∀ i, e i ∈ t ↔ p (f i) x

namespace Test

variable {p q : A → (ℕ → ℕ) → Prop}

theorem reindex (h : Test.{u} p) (g : C → A) : Test.{u} fun a => p (g a) :=
  fun I _ f => h I (g ∘ f)

theorem congr (h : Test.{u} p) (he : ∀ a x, p a x ↔ q a x) : Test.{u} q := by
  rwa [show q = p from funext fun a => funext fun x => propext (he a x).symm]

theorem neg (h : Test.{u} p) : Test.{u} fun a x => ¬ p a x := by
  intro I _ f e hi hf
  filter_upwards [h I f e hi hf, (Fixed.range hf).in_ground] with s hs hr N _ hm x hx
  obtain ⟨t, ht, he⟩ := hs N hm x hx
  refine ⟨_, TransitiveModel.sdiff_mem (hm hr) ht, fun i => ?_⟩
  rw [ZFSet.mem_sdiff, he, and_iff_right (mem_range_self (f := e) i)]

theorem conj (h : Test.{u} p) (k : Test.{u} q) : Test.{u} fun a x => p a x ∧ q a x := by
  intro I _ f e hi hf
  filter_upwards [h I f e hi hf, k I f e hi hf] with s hs ks N _ hm x hx
  obtain ⟨a, ha, he⟩ := hs N hm x hx
  obtain ⟨b, hb, hu⟩ := ks N hm x hx
  exact ⟨_, TransitiveModel.inter_mem ha hb, fun i => mem_inter.trans (and_congr (he i) (hu i))⟩

theorem disj (h : Test.{u} p) (k : Test.{u} q) : Test.{u} fun a x => p a x ∨ q a x :=
  (h.neg.conj k.neg).neg.congr fun _ _ => by tauto

theorem ex {r : A → ℕ → (ℕ → ℕ) → Prop}
    (h : Test.{u} fun a : A × ℕ => r a.1 a.2) : Test.{u} fun a x => ∃ n, r a n x := by
  intro I _ f e hi hf
  let d (a : I × ℕ) := pair (e a.1) (zfNat a.2)
  have hd : Function.Injective d := fun _ _ he =>
    Prod.ext (hi (pair_inj.mp he).1) (zfNat_injective (pair_inj.mp he).2)
  have ht (a) : Fixed (d a) := (hf _).pair (Fixed.nat _)
  filter_upwards [h _ (fun a : I × ℕ => (f a.1, a.2)) d hd ht, (Fixed.range ht).in_ground]
    with s hs hr N _ hm x hx
  obtain ⟨t, ht, he⟩ := hs N hm x hx
  refine ⟨_, dom_mem (TransitiveModel.inter_mem (hm hr) ht), fun i => ?_⟩
  constructor
  · intro hz
    obtain ⟨z, hz⟩ := mem_dom.mp hz
    obtain ⟨⟨j, n⟩, hd⟩ := mem_range.mp (mem_inter.mp hz).1
    obtain rfl := hi (pair_inj.mp hd).1
    exact ⟨n, (he (j, n)).mp (hd.symm ▸ (mem_inter.mp hz).2)⟩
  · rintro ⟨n, hn⟩
    exact mem_dom.mpr ⟨zfNat n, mem_inter.mpr
      ⟨mem_range_self (f := d) (i, n), (he (i, n)).mpr hn⟩⟩

theorem all {r : A → ℕ → (ℕ → ℕ) → Prop}
    (h : Test.{u} fun a : A × ℕ => r a.1 a.2) : Test.{u} fun a x => ∀ n, r a n x :=
  (ex (r := fun a n x => ¬ r a n x) h.neg).neg.congr fun _ _ => by simp

/-- An operation whose graph passes the tests preserves internal reals. -/
theorem real {F : (ℕ → ℕ) → ℕ → ℕ} (h : Test.{u} fun a : ℕ × ℕ => fun x => F x a.1 = a.2) :
    ∀ᶠ s in hulls.{u}, ∀ N [TransitiveModel N], s.model.carrier ⊆ N →
      ∀ x, Inside N x → Inside N (F x) := by
  let d (a : ℕ × ℕ) := pair (zfNat.{u} a.1) (zfNat a.2)
  have hd : Function.Injective d := fun _ _ he =>
    Prod.ext (zfNat_injective (pair_inj.mp he).1) (zfNat_injective (pair_inj.mp he).2)
  filter_upwards [h _ id d hd (fun _ => (Fixed.nat _).pair (Fixed.nat _))] with s hs N _ hm x hx
  obtain ⟨t, ht, he⟩ := hs N hm x hx
  exact singleton_of_real ht fun i j => he (i, j)

end Test

end TopologyByExample.Forcing.Reflection.Arithmetic
