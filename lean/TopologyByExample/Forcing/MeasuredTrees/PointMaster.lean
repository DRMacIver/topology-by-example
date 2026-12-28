/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Hits
public import TopologyByExample.Forcing.MeasuredTrees.PointStep

/-!
# A master condition for a random point

Enumerate dense sets and names of test sequences in parallel. Each fusion
step handles one of each. The limit is generic over the submodel. It also
fixes thresholds after which every decision misses the point, simultaneously
for the interpreted names with prescribed thresholds and all the new names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.PPointLimit Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {y : ℕ → Bool}
  {d p q θ N : ZFSet.{u}} {S : Set Str} {M : CTM.{u}} {hw : M.carrier ⊆ W}

namespace Numbering

variable (e : Numbering W (N ∩ (measured hw).P))

/-- A numbering of the dense sets, with the arithmetic relation saying that
a given condition in the submodel extends a member of the numbered set. -/
theorem number_dense (hm : Model W θ N) (hp : (measured hw).P ∈ N) :
    ∃ f : Numbering W (ZFSet.sep (measured hw).IsDense N),
      Ar (reals W) fun p : ℕ × ℕ ↦ ∃ z ∈ f.x p.1, (measured hw).Le (e.x p.2) z := by
  have hP := (measured hw).P_mem
  have hl := (measured hw).le_mem
  have hN := hm.elem.1
  have hD : ZFSet.sep (measured hw).IsDense N ∈ W := sep_mem_of_definable
    (by unfold ForcingPoset.IsDense ForcingPoset.Le; zfdef) hN
  obtain ⟨f⟩ := Numbering.exists_of_model hm hD ZFSet.sep_subset
    (ZFSet.mem_sep.mpr ⟨hp, fun _ h ↦ ⟨_, h, (measured hw).le_refl _ h⟩⟩)
  have hf := f.mem
  refine ⟨f, (e.ar (R := fun i p ↦ ∃ D ∈ N, ZFSet.pair i D ∈ f.graph ∧
    ∃ z ∈ D, ZFSet.pair p z ∈ (measured hw).le) (by zfdef)).of_iff fun a ↦ ?_⟩
  exact ⟨fun ⟨D, _, h, hd⟩ ↦ by rwa [f.eq h], fun h ↦
    ⟨_, (ZFSet.mem_sep.mp (f.hit _)).1, f.pair _, h⟩⟩

theorem generic_of_front (h : ArithModel W θ N) (hl : (measured hw).le ∈ N)
    (f : Numbering W (ZFSet.sep (measured hw).IsDense N)) (hq : q ∈ (measured hw).P)
    (hf : ∀ n, Front e.A (fun j ↦ ∃ z ∈ f.x n, (measured hw).Le (e.x j) z) (mass q)) :
    IsNGenericIn W (measured hw) N q := by
  have hne := h.nonempty
  refine ⟨hq, fun D hd _ hD r hr ↦ ?_⟩
  obtain ⟨n, rfl⟩ := f.surj (ZFSet.mem_sep.mpr ⟨hd, hD⟩)
  obtain ⟨b, L, hL⟩ := hf n
  obtain ⟨t, ht, hlt⟩ := exists_level hr.mem_left L
  have hs := ((measured_le hw).mp hr).2.2
  obtain ⟨j, -, ⟨z, hz, hj⟩, h'⟩ := hL t hlt.ge (hs ht)
  have hjn := e.inN j
  have hx : ZFSet.sep (fun z ↦ ZFSet.pair (e.x j) z ∈ (measured hw).le) (f.x n) ∈ N :=
    sep_mem_model h.model hd (by bdef hne)
  obtain ⟨z, hzn, hz⟩ := h.model.pick hx ⟨z, ZFSet.mem_sep.mpr ⟨hz, hj⟩⟩
  obtain ⟨hz, hj⟩ := ZFSet.mem_sep.mp hz
  have hu : BelowAt r t (e.x j) := fun s hu h ↦ h' s hu (hs h)
  obtain ⟨w, hw, hwr, hwj⟩ := hu.compat hr.mem_left ht (e.inP j)
  exact ⟨z, ZFSet.mem_inter.mpr ⟨hz, hzn⟩, w, hw, hwr, hwj.trans hj⟩

/-- Arithmetic presentation of all the remaining rows. -/
theorem ar_good (h : ArithModel W θ N) (hi : (tests V y S d).IsIn W)
    (g : Numbering W (ZFSet.sep
      (Table (measured hw) ZFSet.omega (tests V y S d).A (tests V y S d).W) N)) :
    Ar (reals W) fun p : ℕ × ℕ × ℕ ↦
      (Rows.single h (ZFSet.mem_sep.mp (g.hit p.1)).1 (ZFSet.mem_sep.mp (g.hit p.1)).2).GoodDecision
        e y 0 p.2.1 p.2.2 := by
  have he := e.mem
  have hg := g.mem
  have hb := hi.bad
  have hN := h.model.elem.1
  have ho := omega_mem (M := W)
  refine (ar_three (W := W) (R := fun n m j ↦ ∃ D ∈ N, ZFSet.pair n D ∈ g.graph ∧
    ∃ p ∈ N, ZFSet.pair j p ∈ e.graph ∧ ∃ a ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair m a) ∈ D ∧
      a ∉ (tests V y S d).bad) (by zfdef)).of_iff fun p ↦ ?_
  simp only [exists_mem_omega, mem_testsBad]
  refine ⟨fun ⟨D, _, hd, u, _, hu, h'⟩ ↦ ?_, fun h' ↦
    ⟨_, (ZFSet.mem_sep.mp (g.hit _)).1, g.pair _, _, e.inN _, e.pair _, h'⟩⟩
  rwa [← g.eq hd, ← e.eq hu] at h'

end Numbering

namespace Rows

variable (K : Rows N (measured hw))

theorem clear (e : Numbering W (N ∩ (measured hw).P)) {r m : ℕ} {C : Set Str}
    (hs : tree q ⊆ tree p) (hc : tree q ⊆ C)
    (hf : ∃ L, ∀ t : Str, L ≤ t.length → t ∈ tree p → t ∈ C →
      ∃ j, K.GoodDecision e y r m j ∧ BelowAt p t (e.x j)) :
    ∀ w, (measured hw).Le w q → ∀ a,
      K.K w (zfNat r) (zfNat m) a → a ∉ (tests V y S d).bad := by
  intro w hwq a h'
  obtain ⟨L, hL⟩ := hf
  obtain ⟨t, ht, he⟩ := exists_level hwq.mem_left L
  have hs' := ((measured_le hw).mp hwq).2.2
  obtain ⟨j, ⟨b, hb, hb'⟩, hu⟩ := hL t he.ge (hs (hs' ht)) (hc (hs' ht))
  have ht' : BelowAt w t (e.x j) := fun s h h' ↦ hu s h (hs (hs' h'))
  rw [K.uniq (ht'.compat hwq.mem_left ht (e.inP j)) h' hb, mem_testsBad]
  exact hb'

/-- Preserve a chosen starting threshold and all other names in the submodel. -/
theorem master (h : ArithModel W θ N) (hQ : RandomGuess.Has N (measured hw))
    (hi : (tests V y S d).IsIn W) (hy' : Ar (reals W) fun i ↦ y i = true)
    (hT : (tests V y S d).Mem N) (hG : (tests V y S d).Good N)
    (hn : ∃ D ∈ N, Table (measured hw) ZFSet.omega (tests V y S d).A (tests V y S d).W D)
    (hp : p ∈ (measured hw).P) (hpN : p ∈ N) (hr : K.Reads p) {c i : ℕ}
    (hu : Ar (reals N) fun t : Str × Str ↦ K.guard p c i t.1 t.2)
    (hk : Keeps (K.guard p c i) y (mass p) (share 0 * mass p [])) :
    ∃ q, (measured hw).Le q p ∧ IsNGenericIn W (measured hw) N q ∧
      (∀ r < c, ∀ m ≥ i, ∀ w, (measured hw).Le w q → ∀ a,
        K.K w (zfNat r) (zfNat m) a → a ∉ (tests V y S d).bad) ∧
      (∀ t ∈ N, Table (measured hw) ZFSet.omega (tests V y S d).B (tests V y S d).U t →
        ∀ r, (measured hw).Le r q → ∀ k, ∃ w, (measured hw).Le w r ∧ Hits (tests V y S d) t k w) ∧
      ∀ D ∈ N, Table (measured hw) ZFSet.omega (tests V y S d).A (tests V y S d).W D →
        ∃ k : ℕ, ∀ m ≥ k, ∀ w, (measured hw).Le w q → ∀ a,
          ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ D → a ∉ (tests V y S d).bad := by
  have he := inter_mem h.model.elem.1 (measured hw).P_mem
  obtain ⟨e⟩ := Numbering.exists_of_model h.model he zfInter_subset_left
    (ZFSet.mem_inter.mpr ⟨hpN, hp⟩)
  obtain ⟨b⟩ := Numbering.exists_of_model h.model h.model.elem.1 (fun _ h ↦ h) hpN
  obtain ⟨f, hf⟩ := e.number_dense h.model hQ.carrier
  obtain ⟨D, hd, ht⟩ := hn
  obtain ⟨g⟩ := number_tables h.model hi.A hi.W hd ht
  obtain ⟨a⟩ := number_hits h hQ.carrier hi
  let R (n : ℕ) := single h (ZFSet.mem_sep.mp (g.hit n)).1 (ZFSet.mem_sep.mp (g.hit n)).2
  have hpc := ((mem_measured hw).mp hp).2
  obtain ⟨u, hm, h0, hs, hc, hf⟩ := b.point_fusion e h hy'
    (D := fun n j ↦ (∃ z ∈ f.x n, (measured hw).Le (e.x j) z) ∧
      Hits (tests V y S d) (a.x n.unpair.1) n.unpair.2 (e.x j))
    (Ar.and (arithClosed_reals (V := W)) hf (e.ar_hits a h.model.elem.1 hi)) (e.ar_good h hi g)
    (fun n _ hm h0 _ hu hc hk ↦ (R n).step e h hQ.carrier hQ.order hT hG
      (ZFSet.mem_sep.mp (a.hit n.unpair.1)).1 (ZFSet.mem_sep.mp (a.hit n.unpair.1)).2 n.unpair.2
      (ZFSet.mem_sep.mp (f.hit n)).1 (ZFSet.mem_sep.mp (f.hit n)).2
      (fun _ h h' ↦ ⟨h, h'⟩) hm h0 hu hc hk)
    (mass_mem_submodel h hpN hpc) hpc.pos hu (K.closed_guard _ _ _) hk
  have hq := cond_mem_measured hw hm h0
  have ht := tree_cond.{u} hm.1 h0
  rw [← ht] at hs hc
  refine ⟨_, (measured_le hw).mpr ⟨hq, hp, hs⟩, e.generic_of_front h hQ.order f hq ?_,
    fun r hr' m hm' ↦ K.clear e hs hc ?_, e.hits_of_front a ?_, fun A ha ha' ↦ ?_⟩
  · rw [mass_cond hm.1 h0]
    exact fun n ↦ (hf n).1.weaken (fun _ h ↦ h.1)
  · obtain ⟨L, hL⟩ := K.guard_front e (y := y) h hp hpN hr hr' hm'
    exact ⟨L, fun t hl h ↦ hL t h hl⟩
  · rw [mass_cond hm.1 h0]
    exact fun n ↦ (hf n).1.weaken (fun _ h ↦ h.2)
  obtain ⟨n, rfl⟩ := g.surj (ZFSet.mem_sep.mpr ⟨ha, ha'⟩)
  obtain ⟨k, hk⟩ := (hf n).2
  refine ⟨k, fun m hm' w hwq a hwa ↦ (R n).clear e (r := 0) (m := m)
    (p := cond u) (Set.Subset.refl _) (Set.subset_univ _) ?_ w hwq a hwa⟩
  simp only [BelowAt, ht]
  exact hk m hm'

end Rows

end TopologyByExample.MeasuredTrees
