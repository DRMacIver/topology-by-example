/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Step
public import TopologyByExample.Forcing.PointKept.Formula
public import TopologyByExample.Forcing.PointKept.Seq
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Model.Naturals

/-!
# The meaning of the formulas for steps

For the poset of trees with big sets of labels the formulas for conditions, steps and decisions of
names have the expected meaning.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H S S' F F' G a p t r α : ZFSet.{u}} {l : ℕ → ℕ} {i j k m n d : ℕ}

/-- The environment for the poset of trees, with a large transitive set `H`. -/
noncomputable def env (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y H : ZFSet.{u}) :
    Env.{u} := ⟨D.conds V T Y, H, D.full, D.β, D.E, aleph1In M, T, Y⟩

/-- The set of lengths. -/
theorem mem_lengths (ht : t ∈ natSeqs.{u}) {x : ZFSet.{u}} :
    ZFSet.pair t x ∈ lengths ↔ x = zfNat (lh t) := by
  rw [← dom_eq ht]
  refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨t, ht, x, h ▸ dom_eq ht ▸ zfNat_mem_omega _, rfl, h⟩⟩
  rintro ⟨_, -, _, -, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- The formula for extensions of nodes. -/
theorem snoc_iff (hp : p ⊆ natSeqs.{u}) (ht : t ∈ natSeqs.{u}) :
    Env.Snoc p t (zfNat d) ↔ snoc t (zfNat d) ∈ p := by
  constructor
  · rintro ⟨s, hs, h⟩
    obtain ⟨_, -, _, -, he, _, -, _, -, rfl, h1⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨h2, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [h2, ← h1]
    exact hs
  · intro h
    exact ⟨_, h, ZFSet.mem_pairSep.mpr ⟨t, ht, _, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega d, hp h⟩, rfl, _, zfNat_mem_omega d, _, hp h, rfl, rfl⟩⟩

/-- Statements about the length of a node. -/
theorem forall_length (ht : t ∈ natSeqs.{u}) {Q : ZFSet.{u} → Prop} :
    (∀ j ∈ ZFSet.omega.{u}, ZFSet.pair t j ∈ lengths → Q j) ↔ Q (zfNat (lh t)) :=
  ⟨fun h ↦ h _ (zfNat_mem_omega _) ((mem_lengths ht).mpr rfl),
    fun h _ _ hj ↦ (mem_lengths ht).mp hj ▸ h⟩

/-- The formula for big sets of labels. -/
theorem bigFrom_iff (hp : p ∈ V) (hpf : p ⊆ D.full)
    (hH : ∀ O ∈ V, O ⊆ ZFSet.omega → O ∈ H) :
    (env D V T Y H).BigFrom p (zfNat n) (zfNat k) ↔
      ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n (nums (lab p t)) := by
  have hps : p ⊆ natSeqs := fun _ h ↦ full_sub (hpf h)
  refine forall₂_congr fun t ht ↦ (forall_length (hps ht)).trans ?_
  refine imp_congr zfNat_subset_iff (imp_congr_right fun _ ↦ ?_)
  constructor
  · rintro ⟨O, -, hO, h1, h2⟩
    have : nums (lab p t) = nums O := Set.ext fun d ↦ mem_nums_lab.trans
      ((snoc_iff hps (hps ht)).symm.trans ⟨h2 _ (zfNat_mem_omega d), fun h ↦ (h1 _ h).2⟩)
    exact this ▸ ((D.mem_β _ _ _).mp hO).2
  · intro h
    refine ⟨lab p t, hH _ (lab_mem hp (trans hp ht)) ZFSet.sep_subset, (D.mem_β _ _ _).mpr
      ⟨fun z hz ↦ ?_, h⟩, fun d hd ↦ ?_, fun d hd h ↦ ?_⟩
    · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hz).1
      exact zfNat_mem_iff.mpr (lt_of_lab hpf ht hz)
    · obtain ⟨hd, h⟩ := ZFSet.mem_sep.mp hd
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      exact ⟨hd, (snoc_iff hps (hps ht)).mpr h⟩
    · obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      exact ZFSet.mem_sep.mpr ⟨hd, (snoc_iff hps (hps ht)).mp h⟩

/-- The formula for right labels. -/
theorem right_iff_right (hα : α ∈ aleph1In M) :
    (env D V T Y H).Right α (zfNat j) (zfNat d) ↔ D.Right Y α j d := by
  constructor
  · rintro ⟨q, -, rfl, h1, h2⟩
    exact ⟨h1, h2⟩
  · exact fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hα, zfNat_mem_omega j⟩, rfl, h.1, h.2⟩

/-- **The formula for conditions.** -/
theorem cond_iff (hp : p ∈ V) (hH : ∀ O ∈ V, O ⊆ ZFSet.omega → O ∈ H) :
    (env D V T Y H).Cond p ↔ D.IsCond T Y p := by
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    have hpf : p ⊆ D.full := fun t ht ↦ h1 t ht
    have hps : p ⊆ natSeqs := fun _ h ↦ full_sub (hpf h)
    refine ⟨hpf, h2, fun t ht s hs hst ↦ h3 t ht s (full_down (hpf ht) hs hst) fun _ h ↦ hst h,
      fun t ht ↦ ?_, fun n ↦ ?_, fun α hα ↦ ?_⟩
    · obtain ⟨d, h⟩ := exists_mem_omega.mp (h4 t ht)
      exact ⟨d, (snoc_iff hps (hps ht)).mp h⟩
    · obtain ⟨k, h⟩ := exists_mem_omega.mp (h5 _ (zfNat_mem_omega n))
      exact ⟨k, (bigFrom_iff hp hpf hH).mp h⟩
    · obtain ⟨k, h⟩ := exists_mem_omega.mp (h6 α hα)
      refine ⟨k, fun t ht hk hT ↦ ?_⟩
      obtain ⟨d, h7, h8⟩ := exists_mem_omega.mp
        ((forall_length (hps ht)).mp (h t ht) (zfNat_subset_iff.mpr hk) hT)
      exact ⟨d, (snoc_iff hps (hps ht)).mp h7, (right_iff_right hα).mp h8⟩
  · intro h
    have hps : p ⊆ natSeqs := fun _ h' ↦ full_sub (h.sub h')
    refine ⟨fun t ht ↦ h.sub ht, h.ne, fun t ht s hs hst ↦ h.down t ht s (full_sub hs)
      fun y hy ↦ hst y hy, fun t ht ↦ ?_, fun n hn ↦ ?_, fun α hα ↦ ?_⟩
    · obtain ⟨d, hd⟩ := h.next t ht
      exact ⟨_, zfNat_mem_omega d, (snoc_iff hps (hps ht)).mpr hd⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, hk⟩ := h.big n
      exact ⟨_, zfNat_mem_omega k, (bigFrom_iff hp h.sub hH).mpr hk⟩
    · obtain ⟨k, hk⟩ := h.right α hα
      refine ⟨_, zfNat_mem_omega k, fun t ht ↦ (forall_length (hps ht)).mpr fun hkt hT ↦ ?_⟩
      obtain ⟨d, h7, h8⟩ := hk t ht (zfNat_subset_iff.mp fun _ h ↦ hkt _ h) hT
      exact ⟨_, zfNat_mem_omega d, (snoc_iff hps (hps ht)).mpr h7, (right_iff_right hα).mpr h8⟩

/-- **The formula for steps.** -/
theorem isStep_iff (hS : D.IsCond T Y S) (hS' : D.IsCond T Y S') (hSV : S' ∈ V)
    (ha : a ⊆ aleph1In M) (hH : ∀ O ∈ V, O ⊆ ZFSet.omega → O ∈ H) :
    (env D V T Y H).IsStep S a (zfNat n) (zfNat k) S' ↔ D.Step T Y S a n k S' := by
  have hs : S ⊆ natSeqs := fun _ h ↦ full_sub (hS.sub h)
  have hs' : S' ⊆ natSeqs := fun _ h ↦ full_sub (hS'.sub h)
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨hS', fun t ht ↦ h1 t ht, fun t ht hl ↦ (forall_length (hs ht)).mp (h2 t ht)
      (zfNat_subset_iff.mpr hl), (bigFrom_iff hSV hS'.sub hH).mp h3, fun t ht hl hT d hd α hα ↦ ?_⟩
    exact (right_iff_right (ha hα)).mp ((forall_length (hs' ht)).mp (h4 t ht)
      (zfNat_subset_iff.mpr hl) hT _ (zfNat_mem_omega d)
        ((snoc_iff hs' (hs' ht)).mpr (mem_nums_lab.mp hd)) α hα)
  · intro h
    refine ⟨fun t ht ↦ h.sub ht, fun t ht ↦ (forall_length (hs ht)).mpr fun hl ↦
      h.low t ht (zfNat_subset_iff.mp fun _ h ↦ hl _ h), (bigFrom_iff hSV hS'.sub hH).mpr h.big,
      fun t ht ↦ (forall_length (hs' ht)).mpr fun hl hT d hd h1 α hα ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    exact (right_iff_right (ha hα)).mpr (h.right t ht (zfNat_subset_iff.mp fun _ h ↦ hl _ h) hT d
      (mem_nums_lab.mpr ((snoc_iff hs' (hs' ht)).mp h1)) α hα)

/-- The formula for decisions. -/
theorem dec_iff (hMV : M ⊆ V) (hv : D.Valid V) (hS : S ∈ D.conds V T Y) :
    (env D V T Y H).Dec S G (ZFSet.pair (zfNat i) (zfNat j)) (zfNat m) ↔ DecidesAt S G i j m := by
  have hs : S ⊆ natSeqs := fun _ h ↦ full_sub (((mem_conds_of_valid hMV hv).mp hS).2.sub h)
  refine forall₂_congr fun v hvS ↦ ?_
  rw [mem_lengths (hs hvS), zfNat_injective.eq_iff, eq_comm]
  refine imp_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨c, -, hc, h⟩
    exact eq_cone_iff.mpr hc ▸ h
  · exact fun h ↦ ⟨_, cone_mem_conds hMV hv hS hvS, eq_cone_iff.mp rfl, h⟩

/-- The formula for decisions at all places. -/
theorem decAll_iff (hMV : M ⊆ V) (hv : D.Valid V) (hS : S ∈ D.conds V T Y) :
    (env D V T Y H).DecAll S G ↔ ∀ i j, ∃ m, DecidesAt S G i j m := by
  constructor
  · intro h i j
    obtain ⟨m, hm⟩ := exists_mem_omega.mp
      (h _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩))
    exact ⟨m, (dec_iff hMV hv hS).mp hm⟩
  · intro h x hx
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨m, hm⟩ := h i j
    exact ⟨_, zfNat_mem_omega m, (dec_iff hMV hv hS).mpr hm⟩

/-- A good step: the condition `S'` is a step from `S` to the level `k`, all rows below `L` of the
tables in `F` are decided by `S` at this level, and `S'` decides the new table `G` as well. -/
structure Good (D : Params M) (T Y S F a : ZFSet.{u}) (n : ℕ) (G : ZFSet.{u}) (L k : ℕ)
    (S' F' : ZFSet.{u}) : Prop where
  lt : L < k
  mem : ∀ z, z ∈ F' ↔ z ∈ F ∨ z = ZFSet.pair (zfNat L) G
  step : D.Step T Y S a n k S'
  below : ∀ j < L, ∀ i ≤ j, ∀ (L' : ℕ) (G' : ZFSet.{u}), ZFSet.pair (zfNat L') G' ∈ F →
    DecidesAt S G' i j k
  all : ∀ i j, ∃ m, DecidesAt S' G i j m

/-- The formula for the addition of a table. -/
theorem adds_iff {L : ZFSet.{u}} :
    Env.Adds F L G F' ↔ ∀ z, z ∈ F' ↔ z ∈ F ∨ z = ZFSet.pair L G := by
  constructor
  · rintro ⟨h1, h2, h3⟩ z
    refine ⟨h1 z, ?_⟩
    rintro (h | rfl)
    exacts [h2 z h, h3]
  · exact fun h ↦ ⟨fun z ↦ (h z).mp, fun z hz ↦ (h z).mpr (.inl hz), (h _).mpr (.inr rfl)⟩

/-- **The formula for good steps.** -/
theorem entry_iff_good (hMV : M ⊆ V) (hv : D.Valid V) (hS : S ∈ D.conds V T Y)
    (hS' : S' ∈ D.conds V T Y) (ha : a ⊆ aleph1In M) (hF : ∀ L G, ZFSet.pair L G ∈ F → G ∈ H)
    (hH : ∀ O ∈ V, O ⊆ ZFSet.omega → O ∈ H) {L : ℕ} :
    (env D V T Y H).Entry S F a (zfNat n) G (zfNat L) (zfNat k) S' F' ↔
      Good D T Y S F a n G L k S' F' := by
  have hSc := ((mem_conds_of_valid hMV hv).mp hS).2
  obtain ⟨hSV, hSc'⟩ := (mem_conds_of_valid hMV hv).mp hS'
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨zfNat_mem_iff.mp h1, adds_iff.mp h2, (isStep_iff hSc hSc' hSV ha hH).mp h3,
      fun j hj i hi L' G' h ↦ ?_, (decAll_iff hMV hv hS').mp h5⟩
    exact (dec_iff hMV hv hS).mp (h4 _ (zfNat_mem_iff.mpr hj) _ (zfNat_mem_omega i)
      (zfNat_subset_iff.mpr hi) _ (zfNat_mem_omega L') G' (hF _ _ h) h _
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩) rfl)
  · intro h
    refine ⟨zfNat_mem_iff.mpr h.lt, adds_iff.mpr h.mem, (isStep_iff hSc hSc' hSV ha hH).mpr h.step,
      ?_, (decAll_iff hMV hv hS').mpr h.all⟩
    rintro j hj i hi hij L' hL G' - hG _ - rfl
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hj
      (zfNat_mem_omega L))
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨L', rfl⟩ := mem_omega_iff.mp hL
    exact (dec_iff hMV hv hS).mpr
      (h.below j (zfNat_mem_iff.mp hj) i (zfNat_subset_iff.mp fun _ h ↦ hij _ h) L' G' hG)

end TopologyByExample.Forcing.PointKept
