/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Free
public import TopologyByExample.Forcing.MeasuredQSet.Tagged
public import TopologyByExample.Forcing.MeasuredTrees.Rates.OneStep
public import TopologyByExample.Forcing.MeasuredTrees.Rates.Prefixes
import Mathlib.Data.List.Infix

/-!
# Measured trees preserve value tests with sparse tags

A test predicts all tags carried by values in the fibre over the current
prefix. The tags of high probability form a narrow list which eventually
lies inside the prescribed slalom. The forbidden tag is therefore rare.
This gives a geometric bound on the probability of any late failure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.MeasuredQSet Forcing.RandomKept Forcing.CreatureQSet Filter Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p δ : ZFSet.{u}}
  {M W : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool} {e : ℕ} {S : ℕ → Set ℕ}

namespace Rows

private def tags (A : ℕ → ℕ → ℕ → Prop) (p : ℕ × ℕ × ℕ × Str × ℕ) : Prop :=
  ∃ a : Test, encode a = p.2.1 ∧ ∃ v ∈ fib a p.2.2.1 p.2.2.2.1, A p.2.2.1 v p.2.2.2.2

variable (K : Rows N (measured hV) (AtRate.{u} e))

private theorem heavy_tags_mono (A : ℕ → ℕ → ℕ → Prop)
    (hp : IsCond p) {q : ℕ} {w w' : Str}
    (h : ∀ m ≤ q, ∀ t ∈ tree p, ∀ a : Test, K.Decides p t 0 m (encode a) →
      ∀ s v, (q,s,v) ∈ a.2 → s <+: w → s <+: w') :
    K.heavy (tags A) p q w ⊆ K.heavy (tags A) p q w' := by
  intro u hu hl
  apply hu
  refine hl.reduce hp ?_ le_rfl
  rintro t ht ⟨m, hm, b, hd, a, he, v, ⟨s, hs, hsw⟩, ha⟩
  change encode a = b at he
  subst b
  exact ⟨m, hm, _, hd, a, rfl, v, ⟨s, hs, h m hm t ht a hd s v hs hsw⟩, ha⟩

private theorem value_light (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hy : Free (reals N) y S) (ht : Tagged S) :
    K.LightTail (nums (valueTests V y S δ).bad) := by
  intro f hf hr ε hε
  obtain ⟨A, d, tag, hA, hd, htag, hs⟩ := ht
  have ha := h.arithClosed
  have hT : Ar (reals N) (tags A) := by
    obtain ⟨Z, hZ, eZ⟩ : ∃ Z, Ar (reals N) Z ∧ ∀ q v t, A q v t ↔ Z (q,v,t) :=
      ⟨_, hA _ ha, fun _ _ _ ↦ Iff.rfl⟩
    unfold tags
    simp only [fib, Set.mem_ofPred_eq, eZ]
    arith ha [hZ]
  have hc (i) := ((mem_measured hV).mp (hf.1 i)).2
  have hsub : ∀ᶠ i in atTop, ∀ q ≥ i, ∀ n, K.heavy (tags A) (f i) q (seg y n) ⊆ S q := by
    refine hy.eventually_subset ha (H := fun i ↦ K.heavy (tags A) (f i))
      (K.ar_heavy _ h hp hf hT) ?_ ?_ ?_
      ((narrow_succ.mul ((narrow_width e).mul hd)).mul narrow_exp) ?_
    · intro i q w u hu
      obtain ⟨m, b, hb, a, ha, v, ⟨s, hv, -⟩, hA⟩ := K.heavy_occurs (tags A) (hc i) hu
      change encode a = b at ha
      obtain ⟨a', ha', ht⟩ := small_atRate hb
      obtain rfl := encode_injective (ha.trans ha'.symm)
      exact (hs q v (ht.level _ _ _ hv).2).1 u hA
    · exact fun i _ _ _ hw ↦ K.heavy_tags_mono A (hc i) fun _ _ _ _ _ _ _ _ _ h ↦ h.trans hw
    · intro i q
      obtain ⟨L, hL⟩ := (hr i).prefix_bound (hf.1 i) q
      refine ⟨L, fun w ↦ K.heavy_tags_mono A (hc i) ?_⟩
      exact fun m hm t ht a h s v hv hw ↦
        List.prefix_take_iff.mpr ⟨hw, hL m hm t ht a h s v hv⟩
    filter_upwards [eventually_ge_atTop e] with q hq i w
    refine K.heavy_width (tags A) (hf.1 i) ?_
    intro m b hb
    obtain ⟨a, rfl, ht⟩ := small_atRate hb
    refine (Set.encard_le_encard ?_).trans (encard_biUnion_le_mul (f := fun v ↦ {u | A q v u})
      (ht.width q hq w) fun v hv ↦ ?_)
    · rintro u ⟨a', ha', v, hv, hu⟩
      obtain rfl := encode_injective (show encode a' = encode a from ha')
      exact Set.mem_biUnion hv hu
    obtain ⟨_, h, -⟩ := hv
    exact (hs q v (ht.level _ _ _ h).2).2.1
  filter_upwards [hsub, K.light_prefixes h hp hf (hy.passes ha) _ (half_pos hε),
    eventually_small _ (half_pos hε)] with i hi hpref hε'
  let C q := {t | ∃ n, t ∈ K.predicts (tags A) (f i) q (seg y n) (tag q)}
  have hl (q) (hq : i ≤ q) : Low (f i) (C q) (2⁻¹ ^ q) := by
    refine low_of_eventually (C := fun n ↦ K.predicts (tags A) (f i) q (seg y n) (tag q))
      (hc i) ?_ (fun n ↦ not_not.mp fun h ↦ htag q (hi q hq n h))
    rintro t _ ⟨n, m, hm, b, hd, a, he, v, ⟨s, hs, hsw⟩, ha⟩
    refine (eventually_ge_atTop n).mono fun j hj u hu _ ↦ ?_
    exact ⟨m, hm, b, hd.mono (Set.Subset.refl _) hu, a, he, v, ⟨s, hs, hsw.trans
      (seg_prefix y hj)⟩, ha⟩
  have hg := low_geometric (C := C) (hc i)
    (fun _ _ ⟨n, h⟩ _ ht ↦ ⟨n, K.predicts_mono _ h ht⟩) hl
  conv_rhs => rw [← add_halves ε]
  refine hpref.union (hg.reduce (hc i) (fun _ _ h ↦ h) hε') (hc i) ?_
  rintro t ⟨m, hm, b, hb, hbad⟩
  obtain ⟨_, _, h, _⟩ := id hb
  obtain ⟨a, rfl, ht⟩ := small_atRate (K.small h)
  rcases mem_valueTests_bad.mp hbad with h | ⟨q, s, v, hv, he, hin⟩
  · exact .inl ⟨m, hm, a, hb, h⟩
  obtain ⟨hmq, hlt⟩ := ht.level _ _ _ hv
  exact .inr ⟨q, hm.trans hmq, s.length, m, hmq, _, hb, a, rfl, v, ⟨s, hv,
    he ▸ List.prefix_rfl⟩, (hs q v hlt).2.2.mp hin⟩

end Rows

/-- Preservation of the test system by a measured tree iterand. -/
theorem oneStepR_measured_values {O J z : ZFSet.{u}} (hw : M.carrier ⊆ W.carrier)
    (he : aleph1In V = aleph1In W.carrier)
    (hi : (valueTests V y S δ).IsIn W.carrier) (ht : Tagged S)
    (hJ : MergesR (valueTests V y S δ) rates O J)
    (hz : ∀ θ N, PPointLimit.Model W.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N) :
    OneStepR W (valueTests V y S δ) rates (measured hw) z := by
  refine oneStepR_of_light hi (natSet_subset _) rfl hJ.eventually hz ?_
  intro θ N h hp _ hg ρ hρ K
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  have h' : valueTests V y S δ = valueTests W.carrier y S δ := by unfold valueTests; rw [he]
  rw [h'] at hg
  exact K.value_light (δ := δ) h hp (free_of_goodR h hg) ht

end TopologyByExample.MeasuredTrees
