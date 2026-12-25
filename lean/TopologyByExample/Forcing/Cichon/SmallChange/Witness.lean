/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Arithmetic
public import TopologyByExample.Forcing.Cichon.Category.Simple

/-!
# Finite witnesses and first choices

The finite positive witnesses of a test give a countable table of
markers and finite partial graphs. Its entries are hereditarily fixed.
The first natural passing an arithmetic test is also arithmetic, with
zero used if no such natural exists.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Arithmetic.Test

open Filter ZFSet

variable {A : Type} {p : A → (ℕ → ℕ) → Prop}

theorem of_finite (h : ∀ a x, p a x → ∃ s : Finset ℕ, ∀ y : ℕ → ℕ,
    (∀ i ∈ s, x i = y i) → p a y) : Test.{u} p := by
  intro I _ f e hi hf
  let E := {q : I × Finset (ℕ × ℕ) // ∀ x, Chart.Fits q.2 x → p (f q.1) x}
  let c := range fun q : E => pair (e q.val.1) (Chart.graph q.val.2)
  have hc : Fixed c := Fixed.range fun _ => (hf _).pair (Chart.graph_fixed _)
  filter_upwards [hc.in_ground] with s hs N _ hm x hx
  obtain ⟨g, hg, he⟩ := inside_iff.mp hx
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hd : Definable1 N (fun b => ∃ a ∈ ran c, pair b a ∈ c ∧ a ⊆ g) :=
    ((Delta0Pred.bex_const ht (ran_mem (hm hs)) ((Delta0Pred.pair_mem_const ht hn (hm hs) 2 0).and
      (Delta0Pred.subset ht hn 0 1))).spec (mem_omegaFunsIn.mp hg).1).toDefinable
  refine ⟨_, TransitiveModel.sep_mem_of_definable hd (dom_mem (hm hs)), fun i => ?_⟩
  constructor
  · intro hv
    obtain ⟨_, a, _, ha, hu⟩ := mem_sep.mp hv
    obtain ⟨q, hq⟩ := mem_range.mp ha
    obtain ⟨hj, rfl⟩ := pair_inj.mp hq
    rw [← hi hj]
    exact q.property _ ((Chart.graph_subset he _).mp hu)
  · intro hp
    obtain ⟨t, ht⟩ := h _ _ hp
    let b := t.image fun n => (n, x n)
    have hb (y) (hy : Chart.Fits b y) : p (f i) y :=
      ht y fun n hn => (hy (n, x n) (Finset.mem_image_of_mem _ hn)).symm
    have hfit : Chart.Fits b x := by
      intro q hq
      obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hq
      rfl
    have hem : pair (e i) (Chart.graph b) ∈ c := mem_range.mpr ⟨⟨(i, b), hb⟩, rfl⟩
    exact mem_sep.mpr ⟨mem_dom.mpr ⟨_, hem⟩, _, mem_ran.mpr ⟨_, hem⟩, hem,
      (Chart.graph_subset he b).mpr hfit⟩

theorem const (r : A → Prop) : Test.{u} fun a _ => r a :=
  of_finite fun _ _ h => ⟨∅, fun _ _ => h⟩

theorem first {r : A → ℕ → (ℕ → ℕ) → Prop}
    (h : Test.{u} fun a : A × ℕ => r a.1 a.2) :
    Test.{u} fun a : A × ℕ => fun x => Point.first (fun n => r a.1 n x) = a.2 := by
  classical
  have hn := ((ex h).neg.reindex (fun a : A × ℕ => a.1)).conj (const fun a => 0 = a.2)
  have hl : Test.{u} fun a : A × ℕ => fun x => ∀ i, i < a.2 → ¬ r a.1 i x := by
    refine all (r := fun (a : A × ℕ) i x => i < a.2 → ¬ r a.1 i x) ?_
    exact ((const (fun a : (A × ℕ) × ℕ => a.2 < a.1.2)).conj
      (h.reindex fun a : (A × ℕ) × ℕ => (a.1.1, a.2))).neg.congr fun _ _ => by simp
  refine ((h.conj hl).disj hn).congr ?_
  rintro ⟨a, k⟩ x
  change (r a k x ∧ (∀ i, i < k → ¬ r a i x) ∨ ¬ (∃ n, r a n x) ∧ 0 = k) ↔
    Point.first (fun n => r a n x) = k
  rw [Point.first]
  split
  next he => simp only [Nat.find_eq_iff, he, not_true_eq_false, false_and, or_false]
  next he =>
    have hk : ¬ r a k x := fun h => he ⟨k, h⟩
    simp only [hk, he, false_and, not_false_eq_true, true_and, false_or]

theorem select {F : A → (ℕ → ℕ) → ℕ} {r : A → ℕ → (ℕ → ℕ) → Prop}
    (h : Test.{u} fun a : A × ℕ => fun x => F a.1 x = a.2)
    (hr : Test.{u} fun a : A × ℕ => r a.1 a.2) :
    Test.{u} fun a x => r a (F a x) x :=
  (ex (r := fun a n x => F a x = n ∧ r a n x) (h.conj hr)).congr fun _ _ => by simp

end TopologyByExample.Forcing.Reflection.Arithmetic.Test
