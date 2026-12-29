/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Tasks
public import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# A countable run for both sides

Visit the members of the first submodel cofinally often. First refine the
control on each side and then meet a dense set, putting each new entry at a
centre for the refined control. The range of the run is countable inside
the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L g h θ a b t x y p q w : ZFSet.{u}}

/-- The set of states consists of a condition in the first model and a control. -/
def states (V : Set ZFSet.{u}) [TransitiveModel V] (I J K : ZFSet.{u}) :=
  ZFSet.prod (K ∩ conds V I J) (controls V I J K)

/-- A step always extends the condition. When the task is a dense set,
the new condition must belong to that set. -/
def Step (H : Ideal V I J) (K g h w x y : ZFSet.{u}) :=
  H.poset.Le (fst y) (fst x) ∧ (H.poset.IsDense w → fst y ∈ w) ∧
    Refines V I J (snd y) (snd x) ∧
    (∀ α ∈ len (fst y), α ∉ len (fst x) →
      apply (seq (fst y)) α ∈ centres V I J K (fst (snd y)) (snd (snd y))) ∧
    Secured V I J K g (apply g w) (apply g (fst x)) (snd y) ∧
    Secured V I J K h (apply h w) (apply h (fst x)) (snd y)

/-- A run with internally countable range. -/
structure Run (H : Ideal V I J) (K g h : ZFSet.{u}) (r d : ℕ → ZFSet.{u}) : Prop where
  /-- The range is small. -/
  range : ∃ A ∈ V, IsCountableIn V A ∧ ∀ x, x ∈ A ↔ ∃ n, x = r n
  /-- Each state is a condition and a control. -/
  valid : ∀ n, r n ∈ states V I J K
  /-- Each step secures two tasks and respects the control. -/
  step : ∀ n, Step H K g h (d n) (r n) (r (n + 1))
  /-- Each member of the submodel is visited cofinally often. -/
  cofinal : ∀ w ∈ K, ∀ N, ∃ n > N, d n = w

theorem state_pair (H : Ideal V I J) (hk : p ∈ K) (hp : Cond V I J p)
    (ht : t ∈ controls V I J K) : ZFSet.pair p t ∈ states V I J K :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hk, H.cond_iff.mpr hp⟩, ht⟩

theorem unpack_state (H : Ideal V I J) (hx : x ∈ states V I J K) :
    fst x ∈ K ∧ Cond V I J (fst x) ∧ snd x ∈ controls V I J K := by
  obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
  rw [fst_pair, snd_pair]
  exact ⟨(ZFSet.mem_inter.mp hp).1, H.cond_iff.mp (ZFSet.mem_inter.mp hp).2, ht⟩

namespace Side

variable (S : Side V I J θ K L h) (E : Side V I J θ K K g)
include S E

theorem def_step (H : Ideal V I J) : Definable3 V (Step H K g h) := by
  have hd : Definable1 V H.poset.IsDense :=
    .ball' (.const H.poset.P_mem) (.bex' (.var 1)
      (.mem' (.pair (.var 0) (.var 1)) (.const H.poset.le_mem)))
  have hc := def_centres H.mem H.memJ S.left.1
  have hl (n : ℕ) : DefTerm V fun ρ ↦ len (fst (ρ n)) :=
    .app1 def_len (fun _ ↦ len_mem) (defTerm_fst (.var n))
  have hs (n : ℕ) : DefTerm V fun ρ ↦ seq (fst (ρ n)) :=
    .app1 def_seq (fun _ ↦ seq_mem) (defTerm_fst (.var n))
  exact .and (.mem' (.pair (defTerm_fst (.var 2)) (defTerm_fst (.var 1)))
    (.const H.poset.le_mem)) (.and (.imp (hd.app (.var 0)) (.mem' (defTerm_fst (.var 2)) (.var 0)))
    (.and ((def_refines H.mem H.memJ).app (defTerm_snd (.var 2)) (defTerm_snd (.var 1)))
      (.and (.ball' (hl 2) (.imp (.not (.mem' (.var 0) (hl 2)))
        (hc.app (defTerm_fst (defTerm_snd (.var 3))) (defTerm_snd (defTerm_snd (.var 3)))
          (.apply (hs 3) (.var 0)))))
        (.and (E.def_secured.app (.apply (.const E.map_mem) (.var 0))
          (.apply (.const E.map_mem) (defTerm_fst (.var 1))) (defTerm_snd (.var 2)))
          (S.def_secured.app (.apply (.const S.map_mem) (.var 0))
            (.apply (.const S.map_mem) (defTerm_fst (.var 1))) (defTerm_snd (.var 2)))))))

theorem step (H : Ideal V I J) (hw : w ∈ K) (hx : x ∈ states V I J K) :
    ∃ y ∈ states V I J K, Step H K g h w x y := by
  obtain ⟨hk, hp, ht⟩ := unpack_state H hx
  obtain ⟨a, ha, hr, he⟩ := E.prepare H (E.image hw) (E.condition H hp hk) (E.image hk) ht
  obtain ⟨b, hb, hs, hh⟩ := S.prepare H (S.image hw) (S.condition H hp hk) (S.image hk) ha
  have he := he.mono hs
  obtain ⟨q, hq, hqp, hqw, hq'⟩ : ∃ q ∈ K, H.poset.Le q (fst x) ∧ (H.poset.IsDense w → q ∈ w) ∧
      ∀ α ∈ len q, α ∉ len (fst x) →
        apply (seq q) α ∈ centres V I J K (fst b) (snd b) := by
    by_cases hd : H.poset.IsDense w
    · obtain ⟨-, -, ht, hr⟩ := S.source.unpack hb
      obtain ⟨q, hq, hqw, hqp, h⟩ := S.source.meet_dense H ht hr hp hk hd hw
      exact ⟨q, hq, hqp, fun _ ↦ hqw, h⟩
    exact ⟨_, hk, .refl (H.cond_iff.mpr hp), fun h ↦ (hd h).elim, fun _ h hn ↦ (hn h).elim⟩
  refine ⟨_, state_pair H hq (H.le_iff.mp hqp).1 hb, ?_⟩
  simp only [Step, fst_pair, snd_pair]
  exact ⟨hqp, hqw, hs.trans hr, hq', he, hh⟩

theorem run (H : Ideal V I J) (hp : Cond V I J p) (hk : p ∈ K) :
    ∃ r d, Run H K g h r d ∧ fst (r 0) = p := by
  obtain ⟨t, ht⟩ := S.source.initial_control H
  have hA := prod_mem (inter_mem S.left.1 H.conds_mem) S.source.controls_mem
  obtain ⟨f, hf, hff, r, d, he, hv, h₀, hs, hc⟩ := TreePoset.exists_run hA
    (state_pair H hk hp ht) S.left.1 S.left.2.1 hk (S.def_step E H)
    fun _ hw _ hx ↦ S.step E H hw hx
  exact ⟨r, d, ⟨⟨ran f, ran_mem hf, isCountableIn_ran_of_isFunc_omega hf hff, he⟩, hv, hs, hc⟩,
    by rw [h₀, fst_pair]⟩

end Side

end TopologyByExample.Forcing.CompactPoints.Joint
