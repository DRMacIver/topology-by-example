/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Stages
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# The successor levels

At a successor take both immediate extensions of each node on the preceding
level. They form a countable family still closed under prefix replacement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}

/-- Replacing an initial segment commutes with appending a digit. -/
theorem patch_append (ho : ZFSet.IsOrdinal α) (hp : Bin (dom p) p) (hy : Bin α y)
    (hs : dom p ⊆ α) (ha : a ∈ zfNat.{u} 2) :
    insert (ZFSet.pair α a) (patch p y) = patch p (insert (ZFSet.pair α a) y) := by
  have hb : Bin (insert α α) (insert (ZFSet.pair α a) y) := insert_bin_isFunc ho hy ha
  apply eq_of_sub (insert_bin_isFunc ho (patch_bin hp hy hs) ha)
    (patch_bin hp hb (fun _ h ↦ ZFSet.mem_insert_of_mem _ (hs h)))
  intro z hz
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · exact (mem_splice hb).mpr (.inr ⟨ZFSet.mem_insert _ _, fun h ↦ ZFSet.mem_irrefl _ (hs h)⟩)
  exact patch_mono hp hy hb hs (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hz

/-- A successor level satisfies the step requirements. -/
theorem Built.step_succ (H : Built M (insert α α) P) (hc : IsCountableIn M P)
    (D e : ZFSet.{u}) : ∃ L ∈ M, Step M D e (insert α α) P L := by
  have hα := H.sub (ZFSet.mem_insert α α)
  have ha := trans aleph1In_mem hα
  have ho := isOrdinal_aleph1In.mem hα
  have hs := succ_mem hα
  have hP := H.mem
  have hB := binSeqsIn_mem (M := M)
  have hbin := definable_bin (M := M)
  let L := ZFSet.sep (fun b ↦ ∃ t ∈ P, Bin α t ∧ ∃ a ∈ zfNat.{u} 2,
    b = insert (ZFSet.pair α a) t) (binSeqsIn M)
  have hL : L ∈ M := sep_mem_of_definable (by zfdef [hbin]) hB
  have hin (t) (ht : t ∈ P) (hb : Bin α t) (a) (hz : a ∈ zfNat.{u} 2) :
      insert (ZFSet.pair α a) t ∈ L :=
    ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr ⟨insert_mem
      (pair_mem ha (trans zfNat_two_mem hz)) (trans hP ht), _, hs,
      insert_bin_isFunc ho hb hz⟩, t, ht, hb, a, hz, rfl⟩
  have hcount : IsCountableIn M L := by
    let R (b w : ZFSet.{u}) := ∃ t ∈ P, ∃ a ∈ zfNat.{u} 2,
      w = ZFSet.pair t a ∧ b = insert (ZFSet.pair α a) t
    have hR : Definable2 M R := by zfdef
    have h₂ := zfNat_two_mem (M := M)
    have hi : HasInjectionIn M L (ZFSet.prod P (zfNat.{u} 2)) := by
      refine hasInjectionIn_of_selector hL (prod_mem hP h₂) hR (fun b hb ↦ ?_) ?_
      · obtain ⟨-, t, ht, -, a, ha, rfl⟩ := ZFSet.mem_sep.mp hb
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, ha⟩, t, ht, a, ha, rfl, rfl⟩
      rintro _ _ _ _ w _ ⟨t, -, a, -, rfl, rfl⟩ ⟨t', -, a', -, h, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rfl
    exact hasInjectionIn_trans hL (prod_mem hP h₂) omega_mem hi (isCountableIn_prod hP h₂ hc
      (hasInjectionIn_of_subset h₂ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))))
  have htop {β} (hβ : β ∈ insert α α) : β ⊆ α := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact subset_rfl
    exact ho.isTransitive _ h
  have hn (h : ∀ β ∈ insert α α, insert β β ∈ insert α α) : False :=
    ZFSet.mem_irrefl _ (h α (ZFSet.mem_insert α α))
  refine ⟨L, hL, ⟨hcount, ?_, fun b hb ↦ ?_, fun β _ he ↦ ?_,
    fun h ↦ (hn h).elim⟩, fun _ h ↦ (hn h).elim⟩
  · obtain ⟨t, ht, htb⟩ := H.node (ZFSet.mem_insert α α)
    have h0 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
    exact fun he ↦ ZFSet.notMem_empty _ (he ▸ hin t ht htb _ h0)
  · obtain ⟨-, t, ht, htb, a, hₐ, rfl⟩ := ZFSet.mem_sep.mp hb
    refine ⟨insert_bin_isFunc ho htb hₐ, fun β hβ ↦ ?_, fun p hp ↦ ?_⟩
    · have hb := htop hβ
      exact ⟨_, H.cut_le ht hβ (by rw [htb.dom_eq]; exact hb), restrictBin_isFunc hb htb,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ (restrictBin_subset _ _ h)⟩
    have hs := htop (H.height hp)
    exact ⟨_, hin _ (H.patching _ hp _ ht (by rw [htb.dom_eq]; exact hs))
      (patch_bin (H.bin hp) htb hs) _ hₐ, patch_append ho (H.bin hp) htb hs hₐ⟩
  obtain rfl := insert_self_inj he
  exact hin

end TopologyByExample.Forcing.SelfTree
