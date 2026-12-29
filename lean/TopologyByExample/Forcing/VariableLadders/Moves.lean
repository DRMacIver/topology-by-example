/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Step
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Playing through all dense requests in a model

At a stage devoted to z we meet z if it is dense, and put z on
the active list for the next stage if it is a free strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {Q X I K θ F H p a b J L q z e M : ZFSet.{u}}

/-- The requirements for one move of the construction. -/
def Move (D : Edges.{u}) (Q X I e z p J q L : ZFSet.{u}) : Prop :=
  p ⊆ q ∧ J ⊆ L ∧ (z ∈ I → z ∈ L) ∧ (DenseFor Q z → q ∈ z) ∧
  (∃ β ∈ e, q ⊆ ZFSet.prod (ZFSet.prod X β) ZFSet.omega) ∧ (e ∈ D.E → D.Protected e J p q)

theorem FreeOn.move (h : FreeOn V Q X I) (hv : D.Valid V)
    (hf : Offers V Q F) (hh : Heights V Q X I F H)
    (hK : Model V θ K) (hF : F ∈ K) (hH : H ∈ K) (hQ : Q ∈ K)
    (hz : z ∈ K) (hp : p ∈ Q ∩ K) (hj : J ∈ finSubsetsIn V (I ∩ K)) :
    ∃ q ∈ Q ∩ K, ∃ L ∈ finSubsetsIn V (I ∩ K), Move D Q X I (Model.height V K) z p J q L := by
  have ha : ∃ A ∈ powersetIn V Q, A ∈ K ∧ (DenseFor Q z → A = z) := by
    by_cases hd : DenseFor Q z
    · exact ⟨z, (mem_powersetIn h.mem).mpr ⟨hK.trans hz, hd.1⟩, hz, fun _ ↦ rfl⟩
    · exact ⟨Q, (mem_powersetIn h.mem).mpr ⟨h.mem, fun _ hx ↦ hx⟩, hQ, fun he ↦ (hd he).elim⟩
  obtain ⟨A, ha, hak, he⟩ := ha
  obtain ⟨hp', hpk⟩ := ZFSet.mem_inter.mp hp
  obtain ⟨q, hq, hqk, hsub, hd, ⟨β, hb, hbelow⟩, ht⟩ :=
    h.step hv hf hh hK hF hH hp' hpk ha hak hj
  have hl : ∃ L ∈ finSubsetsIn V (I ∩ K), J ⊆ L ∧ (z ∈ I → z ∈ L) := by
    by_cases hi : z ∈ I
    · exact ⟨_, insert_mem_finSubsetsIn (inter_mem h.free_mem hK.elem.1)
        (ZFSet.mem_inter.mpr ⟨hi, hz⟩) hj, fun _ hx ↦ ZFSet.mem_insert_iff.mpr (.inr hx),
        fun _ ↦ ZFSet.mem_insert_iff.mpr (.inl rfl)⟩
    · exact ⟨J, hj, fun _ hx ↦ hx, fun hm ↦ (hi hm).elim⟩
  obtain ⟨L, hl, hs, ha⟩ := hl
  refine ⟨q, ZFSet.mem_inter.mpr ⟨hq, hqk⟩, L, hl, hsub, hs, ha, fun h ↦ ?_, ⟨β, hb, ?_⟩, ht⟩
  · obtain rfl := he h
    exact hd h
  intro w hw
  obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp (h.typed _ hq hw)
  obtain ⟨c, hc, y, _, rfl⟩ := ZFSet.mem_prod.mp hu
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hbelow _ _ _ hw⟩, hv⟩

/-- A move on ordered pairs of an assignment and a set of strips. -/
def Jump (D : Edges.{u}) (Q X I e M z a b : ZFSet.{u}) : Prop :=
  ∀ p ∈ Q, ∀ J ∈ M, ∀ q ∈ Q, ∀ L ∈ M, a = ZFSet.pair p J → b = ZFSet.pair q L →
    Move D Q X I e z p J q L

theorem FreeOn.play (h : FreeOn V Q X I) (hv : D.Valid V)
    (hf : Offers V Q F) (hh : Heights V Q X I F H)
    (hK : Model V θ K) (hF : F ∈ K) (hH : H ∈ K) (hQ : Q ∈ K)
    (hp : p ∈ Q ∩ K) :
    ∃ U ∈ V, ∃ r s v : ℕ → ZFSet.{u}, (∀ q, q ∈ U ↔ ∃ n, q = r n) ∧
      (∀ n, r n ∈ Q ∩ K) ∧ r 0 = p ∧
      (∀ n, Move D Q X I (Model.height V K) (v n) (r n) (s n) (r (n+1)) (s (n+1))) ∧
      ∀ z ∈ K, ∃ n, v n = z := by
  let M := finSubsetsIn V (I ∩ K)
  have hm := inter_mem h.free_mem hK.elem.1
  have hM : M ∈ V := finSubsetsIn_mem hm
  have hA := prod_mem (inter_mem h.mem hK.elem.1) hM
  have hR : Definable3 V (Jump D Q X I (Model.height V K) M) := by
    have hq := h.mem
    have hx := h.all_mem
    have hi := h.free_mem
    have he := trans aleph1In_mem hK.height_mem
    have hs := hv.index_mem
    have hl := hv.ladder_mem
    have hf' := hv.cuts
    unfold Jump Move DenseFor Edges.Protected Edges.cut Edges.tip
    zfdef
  obtain ⟨f, hfm, _, t, v, hrt, htm, ht0, htv, hvt⟩ :=
    TreePoset.exists_run hA (ZFSet.pair_mem_prod.mpr ⟨hp, empty_mem_finSubsetsIn hm⟩)
      hK.elem.1 hK.elem.2.1 hQ hR fun z hz a ha ↦ by
        obtain ⟨p, hp, J, hj, rfl⟩ := ZFSet.mem_prod.mp ha
        obtain ⟨q, hq, L, hl, he⟩ := h.move hv hf hh hK hF hH hQ hz hp hj
        refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, hl⟩, fun _ _ _ _ _ _ _ _ h₁ h₂ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
        exact he
  choose r hr s hs ht using fun n ↦ ZFSet.mem_prod.mp (htm n)
  refine ⟨_, dom_mem (ran_mem hfm), r, s, v, fun q ↦ ?_, hr, ?_, fun n ↦ ?_, fun z hz ↦ ?_⟩
  · constructor
    · intro hq
      obtain ⟨w, hw⟩ := mem_dom.mp hq
      obtain ⟨n, hn⟩ := (hrt _).mp hw
      exact ⟨n, (ZFSet.pair_inj.mp (hn.trans (ht n))).1⟩
    · rintro ⟨n, rfl⟩
      exact mem_dom.mpr ⟨s n, (hrt _).mpr ⟨n, (ht n).symm⟩⟩
  · exact (ZFSet.pair_inj.mp ((ht 0).symm.trans ht0)).1
  · exact htv n _ (ZFSet.mem_inter.mp (hr n)).1 _ (hs n) _
      (ZFSet.mem_inter.mp (hr (n+1))).1 _ (hs (n+1)) (ht n) (ht (n+1))
  · obtain ⟨n, -, hn⟩ := hvt z hz 0
    exact ⟨n, hn⟩

end TopologyByExample.Forcing.VariableLadders
