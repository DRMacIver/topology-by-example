/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.RowRead

/-!
# Stopping and resuming a coding step

Following a canonical walk keeps all string and avoidance commitments of the current stage.
Thus two ordinary steps, with a finite walk between them, count as a single step. The second
step has its stem above the end of the walk and preserves values read there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open RowHitting

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r θ N Y E D H : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {Q : ForcingPoset W}
  {S : Set Str} {z z' : ℕ → ℕ → Bool} {f e e' : ℕ → Prop} {b : Set ℕ}

variable {k c a c' a' : ℕ} {s : CodeState} {u t w : Seq}

private theorem get_of_prefix {v : Str} {n : ℕ}
    (h : t <+: w) (hn : n < t.length) (hv : w[n]? = some v) : t[n]? = some v := by
  obtain ⟨r, rfl⟩ := h
  rwa [List.getElem?_append_left hn] at hv

/-- Compose two steps through a walk at the intermediate node. -/
theorem StepTo.join {P : ZFSet.{u}} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ}
    (hP : IsCodes V W x Z P) (h : StepTo V P S z z' f e b k s c a u)
    (hw : IsWalk (treeOf (row b c)) (strings (row b a)) u t)
    (h' : StepTo V P S z z' f e b k (c, a, t) c' a' w) :
    StepTo V P S z z' f e b k s c' a' w := by
  have htw : t <+: w := h'.above
  refine ⟨h'.le.trans h.le, (h.above.trans hw.1).trans htw, h'.big, h'.carries,
    fun r hr ↦ h.stem r (h'.le hr), fun n v hn hv ↦ ?_, h'.miss, h'.keep⟩
  rcases Nat.lt_or_ge n t.length with ht | ht
  · have htv := get_of_prefix htw ht hv
    rcases Nat.lt_or_ge n u.length with hu | hu
    · exact h.term n v hn (get_of_prefix hw.1 hu htv)
    have hplus := hw.term hu htv
    have hlen := ((hP.mem _).mp h.carries.mem).2.2.length_get (hw.mem h.carries.node) htv
    have hl : u.length ≤ v.length := hlen.symm ▸ hu.trans (le_len n).le
    refine ⟨h.carries.sub v hplus hl, fun j hj hf he ↦
      h.carries.free v hplus hl j (by omega) hf ?_⟩
    rw [hlen]
    exact he
  · exact h'.term n v ht hv


/-- A coding step can meet a dense requirement and serve a row table simultaneously. -/
theorem step_hit (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q)
    (hPN : Q.P ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hL : Lists V W N Q.P (points V U) (indices V Y) S z z' f e e' b)
    (hs : CodeCarries V Q.P S z f b k s)
    (ht : TabledIn N (readsRow Q E D)) (hD : SetTable Q E D)
    (hit : ∀ A ∈ N, MeetsSet E A → ∃ i ∈ A, i ∈ H)
    {K : ZFSet.{u} → Prop} (hK : BDef N fun ρ ↦ K (ρ 1))
    (hd : ∀ p ∈ Q.P, ∃ p' ∈ Q.P, p' ⊆ p ∧ K p') :
    ∃ c a u, StepTo V Q.P S z z' f e b k s c a u ∧ K (natSet (row b c)) ∧
      ∃ p ∈ Q.P, natSet (row b c) ⊆ p ∧ ∃ i ∈ H, ZFSet.pair p i ∈ D := by
  obtain ⟨R, hR, hread⟩ := ht.reads hm hP hPN 1
  obtain ⟨c, a, u, hcu, hrc⟩ := hs.exists_stepTo hm hP hPN hPV hL hR (fun p hp ↦ by
    obtain ⟨G, rfl⟩ := exists_natSet (hP.omega p hp)
    obtain ⟨F, hFG, hF, hr⟩ := dense_readsRow h hc hm hY hP hle ht hD hp
    exact ⟨_, hF, natSet_mono hFG, (hread _ hF).mpr hr⟩)
  have hu := hcu.carries
  obtain ⟨t, hw, p, hp, htp, hhit⟩ := exists_walk_hit hm hP hPN ht hit
    ((hL.rows _).mpr ⟨c, rfl⟩) ((hL.rows _).mpr ⟨a, rfl⟩)
    hu.mem hu.node hu.within ((hread _ hu.mem).mp hrc)
  have ht' : CodeCarries V Q.P S z f b k (c, a, t) :=
    hu.move (Nat.le_succ _) (hw.mem hu.node) hw.1.length_le
  obtain ⟨c', a', w, hcw, hK'⟩ := ht'.exists_stepTo hm hP hPN hPV hL hK hd
  have hcut : row b c' ⊆ cut (row b c) t := by
    refine hP.subset hcw.carries.mem ?_
    rw [treeOf_cut]
    exact fun s hs ↦ ⟨hcw.le hs, hcw.stem s hs⟩
  exact ⟨_, _, _, hcu.join hP hw hcw, hK', p, hp, fun _ hx ↦ htp (natSet_mono hcut hx), hhit⟩

end TopologyByExample.Forcing.RandomGuess
