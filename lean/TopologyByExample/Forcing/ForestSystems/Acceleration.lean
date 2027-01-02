/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.FusionOperations
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Accelerating systems to retain domain points at fusion limits

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

open FilterMiller

variable {k n : ℕ}

/-- Reindex the stronger system along a cofinal subsequence. Require that a point
present in every node of an old level stays present in every node of the new level.
This prevents a point from being postponed indefinitely during fusion. -/
theorem exists_acceleration (hT : T ∈ V) (hpV : p ∈ V) (hqV : q ∈ V)
    (hp : IsSys T R p) (hq : IsSys T R q) (hb : Below q p)
    (ha : ∀ j ≤ k, ∀ E a, Nd q j E a ↔ Nd p j E a) (hn : NormFrom T R q n k) :
    ∃ r ∈ V, IsSys T R r ∧ Below r q ∧ (∀ j ≤ k, ∀ E a, Nd r j E a ↔ Nd p j E a) ∧
      (∀ j x, (∀ E a, Nd p j E a → x ∈ E) → ∀ E a, Nd r j E a → x ∈ E) ∧
      NormFrom T R r n k := by
  classical
  let C (j i : ℕ) := j ≤ i ∧ ∀ x ∈ T, (∀ E ∈ V, ∀ a ∈ V, Nd p j E a → x ∈ E) →
    ∀ E ∈ V, ∀ a ∈ V, Nd q i E a → x ∈ E
  have hex (j) : ∃ i, C j i := by
    obtain ⟨E, a, h⟩ := hp.exists_nd j
    obtain ⟨i, hi⟩ := hq.exists_full_finite (hp.fin h) fun _ hx ↦ hb.1 _ (h.inDom hx)
    obtain ⟨hE, hA⟩ := h.mem_model hpV
    exact ⟨max i j, le_max_right _ _, fun x _ hall F _ b _ hd ↦
      hi _ (le_max_left _ _) F b hd x (hall E hE a hA h)⟩
  let f (j : ℕ) := Nat.find (hex j)
  have hc (j) : C j (f j) := Nat.find_spec (hex j)
  have he (j) (hj : j ≤ k) : f j = j := by
    refine le_antisymm (Nat.find_min' (hex j) ⟨le_rfl, ?_⟩) (hc j).1
    exact fun _ _ hall E hE a hA hd ↦ hall E hE a hA ((ha j hj E a).mp hd)
  have hm : Monotone f := by
    intro i j hij
    refine Nat.find_min' (hex i) ⟨hij.trans (hc j).1, fun x hx hall ↦ (hc j).2 x hx ?_⟩
    intro F _ b _ hd
    obtain ⟨E, a, h, hh⟩ := hp.exists_pred hij hd
    obtain ⟨hE, hA⟩ := h.mem_model hpV
    exact hh.1 (hall E hE a hA h)
  let φ (j : ℕ) (E a : ZFSet.{u}) := ∃ i, C j i ∧ (∀ l : ℕ, C j l → i ≤ l) ∧ Nd q i E a
  have hφ (j E a) : φ j E a ↔ Nd q (f j) E a := by
    refine ⟨?_, fun hd ↦ ⟨_, hc j, fun _ ↦ Nat.find_min' (hex j), hd⟩⟩
    rintro ⟨i, hi, hmin, hd⟩
    exact (le_antisymm (hmin _ (hc j)) (Nat.find_min' (hex j) hi)) ▸ hd
  obtain ⟨r, hrV, hs, hd⟩ := exists_sys hT (φ := φ) (by unfold φ C; nddef)
    fun j E a h ↦ by
      have hh := (hφ j E a).mp h
      exact ⟨⟨hq.sub hh, hq.fin hh⟩, hq.mem hh⟩
  have nd {j E a} : Nd r j E a ↔ Nd q (f j) E a := (hd j E a).trans (hφ j E a)
  have hag (j) (hj : j ≤ k) (E a) : Nd r j E a ↔ Nd p j E a := by
    rw [nd, he j hj, ha j hj]
  have dom {x} : InDom r x ↔ InDom q x := by
    refine ⟨fun ⟨_, _, _, h, hx⟩ ↦ (nd.mp h).inDom hx, fun hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := hq.exists_full hx
    obtain ⟨E, a, h⟩ := hq.exists_nd (f i)
    exact (nd.mpr h).inDom (hi _ (hc i).1 E a h)
  have norm {m i : ℕ} (h : NormFrom T R q m i) : NormFrom T R r m i := by
    intro j hj E a hh Y hY hy
    obtain ⟨F, b, hn, hF⟩ := hq.exists_off h (hj.trans (hc j).1)
      (hm (Nat.le_succ j)) (nd.mp hh) hY hy
    exact ⟨F, b, nd.mpr hn, hF⟩
  refine ⟨r, hrV, ?_, ⟨fun _ ↦ dom.mpr, fun j E a h ↦ ⟨f j, E, a, nd.mp h, .self⟩⟩,
    hag, ?_, norm hn⟩
  · refine {
      shape := hs
      sub := fun h ↦ hq.sub (nd.mp h)
      fin := fun h ↦ hq.fin (nd.mp h)
      mem := fun h ↦ hq.mem (nd.mp h)
      anti := fun h ↦ hq.anti (nd.mp h)
      root := ?_
      level := fun j ↦ (hq.level (f j)).subset fun _ ⟨E, a, he, h⟩ ↦ ⟨E, a, he, nd.mp h⟩
      pred := ?_
      sep := fun h h' ↦ hq.sep (nd.mp h) (nd.mp h')
      norm := ?_
      succ := fun {j E a} h ↦ norm (i := 0) (fun _ _ _ _ ↦ hq.succ) j (Nat.zero_le j) E a h
      full := ?_
      down := fun hx hy hxy ↦ dom.mpr (hq.down (dom.mp hx) hy hxy) }
    · obtain ⟨E, a, h, hu⟩ := hp.root
      exact ⟨E, a, (hag 0 (Nat.zero_le k) E a).mpr h, fun F b h ↦
        hu F b ((hag 0 (Nat.zero_le k) F b).mp h)⟩
    · intro j E a h
      obtain ⟨F, b, hh, ha⟩ := hq.exists_pred (hm (Nat.le_succ j)) (nd.mp h)
      exact ⟨F, b, nd.mpr hh, ha⟩
    · intro m
      obtain ⟨i, -, hi⟩ := hq.exists_normFrom m 0
      exact ⟨i, fun j hj E a ↦ norm hi j hj E a⟩
    · intro x hx
      obtain ⟨i, hi⟩ := hq.exists_full (dom.mp hx)
      exact ⟨i, fun {E a} h ↦ hi _ (hc i).1 E a (nd.mp h)⟩
  · intro j x hall E a h
    obtain ⟨F, b, hF⟩ := hp.exists_nd j
    obtain ⟨hE, ha⟩ := (nd.mp h).mem_model hqV
    exact (hc j).2 x (hp.sub hF (hall _ _ hF)) (fun _ _ _ _ ↦ hall _ _) E hE a ha (nd.mp h)

assert_standard_axioms exists_acceleration

end TopologyByExample.Forcing.CompactLSpaces
