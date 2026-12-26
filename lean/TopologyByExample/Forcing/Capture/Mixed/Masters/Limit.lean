/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Earlier

/-!
# A tower without a last member

Work with the conditions belonging to some member of the tower and
already generic for every model not containing them. The internal
step for earlier models makes genericity dense in this pool for each
member separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open NoNewReals (IsChain)

/-- Conditions ready to be extended along the tower. -/
def ready (P : ForcingPoset V) (ha : A ∈ V) (T : ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ ∀ K ∈ T, q ∈ K ∨ Master (poset P ha) P K q)
    (conditions P A ∩ ZFSet.sUnion T)

/-- Membership in the pool along a tower. -/
theorem mem_ready {ha : A ∈ V} : q ∈ ready P ha T ↔
    (q ∈ conditions P A ∧ ∃ K ∈ T, q ∈ K) ∧ ∀ K ∈ T, q ∈ K ∨ Master (poset P ha) P K q := by
  rw [ready, ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sUnion]

/-- These conditions and the tower union give a fusion pool. -/
theorem tower_pool (P : ForcingPoset V) (ha : A ∈ V) (ht : IsChain V θ T)
    (hγ : γ ∈ aleph1In V) (hh : ∀ K ∈ T, Model.height V K ⊆ γ) :
    Pool P A (ZFSet.sUnion T) (ready P ha T) γ := by
  have hv := sUnion_mem ht.mem
  have hc : IsCountableIn V (ZFSet.sUnion T) :=
    isCountableIn_sUnion_of_isCountableIn ht.mem ht.countable fun _ hk ↦
      (ht.model _ hk).elem.2.1
  have ht' := ht.mem
  have hd : Definable1 V fun q ↦ ∀ K ∈ T, q ∈ K ∨ Master (poset P ha) P K q := by
    zfdef [def_master (poset P ha) P]
  refine ⟨ha, hv, hc, sep_mem_of_definable hd (inter_mem (conditions_mem P ha) hv),
    fun _ h ↦ (mem_ready.mp h).1.1, hγ, fun _ hp ↦ ?_⟩
  obtain ⟨K, hk, hpk⟩ := (mem_ready.mp hp).1.2
  exact ⟨_, _, ht.model _ hk, hpk, fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, hk, h⟩, hh _ hk⟩

/-- For a tower without last member each model requirement is dense in the pool. -/
theorem Earlier.step {ha : A ∈ V} (he : Earlier P ha T γ) (ht : IsChain V θ T)
    (hno : ∀ K ∈ T, ∃ L ∈ T, K ∈ L) (hk : K ∈ T)
    (hp : p ∈ ready P ha T) (hb : B ∈ fins V) (hl : Level B γ) (hc : Clear p B) :
    ∃ q ∈ ready P ha T, Further q p ∧ Clear q B ∧ Master (poset P ha) P K q := by
  obtain ⟨⟨hpc, N, hn, hpn⟩, hpg⟩ := mem_ready.mp hp
  obtain ⟨L, hL, hKL, hNL⟩ := ht.exists_common hno hk hn
  have hpl := ht.subset hn hL hNL hpn
  obtain ⟨q, hql, hqp, hqb, hqg⟩ := he _ hL _ hpc hpl B hb hl hc
  have hg (N) (hN : N ∈ T) (hnl : N ∈ L) : Master (poset P ha) P N q :=
    (hpg N hN).elim (hqg N hN hnl) fun h ↦ h.mono hqp
  refine ⟨q, mem_ready.mpr ⟨⟨hqp.mem_left, L, hL, hql⟩, fun N hN ↦ ?_⟩,
    (poset_le.mp hqp).2.2, hqb, hg K hk hKL⟩
  rcases ht.total N hN L hL with h | rfl | h
  exacts [.inr (hg N hN h), .inl hql, .inl (ht.subset hL hN h hql)]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Common master at a limit of the tower. -/
theorem Sound.tower_limit (h : Sound P A) (hf : Quiet P) (ht : IsChain M.carrier θ T)
    (hγ : γ ∈ aleph1In M.carrier) (hh : ∀ K ∈ T, Model.height M.carrier K ⊆ γ)
    (he : Earlier P h.mem T γ) (hno : ∀ K ∈ T, ∃ L ∈ T, K ∈ L)
    (hp : p ∈ ready P h.mem T) (hb : B ∈ fins M.carrier) (hl : Level B γ)
    (hc : Clear p B) :
    ∃ q, (poset P h.mem).Le q p ∧ Short q γ ∧ Clear q B ∧
      ∀ K ∈ T, Master (poset P h.mem) P K q := by
  let X := ZFSet.sep (fun c ↦ Lev c γ) (nodes M.carrier)
  have hγv := trans (aleph1In_mem (M := M.carrier)) hγ
  have hx : X ∈ M.carrier := sep_mem_of_definable (by zfdef [def_lev]) nodes_mem
  have hx' {B} : B ∈ b3FinSubsetsIn M.carrier X ↔ B ∈ fins M.carrier ∧ Level B γ := by
    rw [mem_finSubsetsIn_iff hx, mem_fins]
    exact ⟨fun h ↦ ⟨⟨fun _ hc ↦ (ZFSet.mem_sep.mp (h.1 hc)).1, h.2⟩,
      fun _ hc ↦ (ZFSet.mem_sep.mp (h.1 hc)).2⟩, fun h ↦
        ⟨fun _ hc ↦ ZFSet.mem_sep.mpr ⟨h.1.1 hc, h.2 _ hc⟩, h.1.2⟩⟩
  have hpool := tower_pool P h.mem ht hγ hh
  have hd : Definable3 M.carrier fun K q _ ↦ Master (poset P h.mem) P K q := by
    zfdef [def_master (poset P h.mem) P]
  obtain ⟨D, hd, hD⟩ := schedule hpool.mem hx ht.mem ht.countable hd
    fun K hk p hp B hb hc ↦ by
      obtain ⟨hB, hl⟩ := hx'.mp hb
      obtain ⟨q, hq, hqp, hqb, hqm⟩ := he.step ht hno hk hp hB hl hc
      exact ⟨_, hq, hqp, _, hb, fun _ h ↦ h, hqb, hqm⟩
  obtain ⟨Q, hQ, hr⟩ := hpool.fuse h hf hx (fun _ h ↦
    ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, (ZFSet.mem_sep.mp h).2.1⟩)
    hp (hx'.mpr ⟨hb, hl⟩) hc hd
  refine ⟨_, hr.below hQ.start, hr.short, hr.clear hQ.protects, fun K hk ↦ ?_⟩
  obtain ⟨q, hq, -, _, -, hm, -⟩ := hD hQ _ hk _ hQ.start
  exact hm.mono (hr.below hq)

end TopologyByExample.Forcing.CaptureMarks
