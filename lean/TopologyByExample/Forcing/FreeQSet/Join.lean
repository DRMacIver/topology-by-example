/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Attach

/-!
# Agreement after adjoining one coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

/-- Agreement on conditions transfers to agreement on the submodel at a coordinate,
by testing the singleton condition at that coordinate. -/
theorem Agrees.coord (ha : Agrees K G) (hk : Frame B e T A θ K ξ)
    (hα : B.Index α) (hg : ∀ i, IsGeneric (B.poset hα) (G i)) (i j : ι)
    (hβ : β ∈ α) (hb : β ∈ K) (ht : t ∈ K ∩ aleph1In M.carrier)
    (hi : t ∈ B.coord (G i) β) : t ∈ B.coord (G j) β := by
  have hu := B.index_subset hα hβ
  have hs : insert β β ⊆ α := fun _ hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun he ↦ he.symm ▸ hβ) (fun hy ↦ B.subset_of_mem hα hβ hy)
  obtain ⟨htk, hto⟩ := ZFSet.mem_inter.mp ht
  have hp : ({ZFSet.pair β t} : ZFSet.{u}) ∈ fsDomain M.carrier α :=
    domain_mono hα (B.index_succ hu) hs
      (B.insert_mem_domain hu (empty_mem_fsDomain (B.index_mem (B.index_lt hu))) hto)
  have hpi : ({ZFSet.pair β t} : ZFSet.{u}) ∈ G i := by
    refine (mem_iff_coord hα (hg i) hp).mpr fun γ a hx ↦ ?_
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hx)
    exact hi
  exact mem_coord.mpr ⟨hto, _, ha i j _ (hk.singleton (hk.pair hb htk)) hpi,
    ZFSet.mem_singleton.mpr rfl⟩

variable {hβ : β ∈ aleph2In M.carrier} {H : ι → Set ZFSet.{u}} {g : ι → ZFSet.{u}}

/-- A family of generic filters obtained by combining a prefix with a last coordinate. -/
structure Joined (B : Book M) (hβ : β ∈ aleph2In M.carrier) (G : ι → Set ZFSet.{u})
    (g : ι → ZFSet.{u}) (H : ι → Set ZFSet.{u}) : Prop where
  generic : ∀ i, IsGeneric (B.poset (B.index_succ hβ)) (H i)
  res : ∀ i, B.res (H i) β = G i
  coord : ∀ i, B.coord (H i) β = g i

theorem Joined.agree (hj : Joined B hβ G g H)
    (hg : Realises B e T A K ξ m c (B.index_lt hβ) p G)
    (hl : Last B e T A K ξ m c hβ G g) (hk : Frame B e T A θ K ξ) : Agrees K H := by
  intro i j
  refine hk.transfer (B.index_succ hβ) (hj.generic i) (hj.generic j) fun γ hγ hb t ht ↦ ?_
  rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
  · rw [hj.coord, hj.coord]
    exact hl.agree hb i j t ht
  have hr (i) := coord_res (B.index_succ hβ) (B.index_lt hβ) (subset_insert_self β)
    (hj.generic i) hγ
  rw [← hr, ← hr j, hj.res, hj.res]
  exact hg.agree.coord hk _ hg.generic i j hγ hb ht

theorem Joined.mem (hj : Joined B hβ G g H) (i : ι) {a : ZFSet.{u}}
    (ha : a ∈ fsDomain M.carrier (insert β β))
    (hp : restrict a β ∈ G i) (hv : apply a β ∈ g i) : a ∈ H i := by
  rw [← hj.res i] at hp
  refine mem_of_top hβ (hj.generic i) ha hp.1 fun x hx ↦ ?_
  rw [hj.coord, ← (pair_mem_condition (B.index_succ hβ) ha hx).2.2.2]
  exact hv

theorem Joined.parts (hj : Joined B hβ G g H) (hl : Last B e T A K ξ m c hβ G g)
    (i : ι) {a : ZFSet.{u}} (ha : a ∈ H i) : restrict a β ∈ G i ∧ apply a β ∈ g i := by
  have hi := B.index_succ hβ
  have hg := hj.generic i
  refine ⟨?_, ?_⟩
  · rw [← hj.res]
    exact restrict_mem_res hi (B.index_lt hβ) (subset_insert_self β) hg ha
  by_cases hd : β ∈ dom a
  · rw [← hj.coord]
    exact (mem_iff_coord hi hg (hg.subset ha)).mp ha _ _ (dom_apply hi (hg.subset ha) hd).2
  rw [apply_eq_empty_of_notMem_dom hd]
  exact (hl.generic i).zero

/-- A cofinal supply of matching conditions in each of the two steps gives
cofinally many aligned conditions in their composition. -/
theorem Joined.realises (hj : Joined B hβ G g H)
    (h : Setup B R e T A) (hk : Frame B e T A θ K ξ)
    (hp : ∀ i, p i ∈ fsDomain M.carrier (insert β β))
    (hg : Realises B e T A K ξ m c (B.index_lt hβ) (earlier p β) G)
    (hl : Last B e T A K ξ m c hβ G g) (hm : ∀ i, column p β i ∈ g i) :
    Realises B e T A K ξ m c (B.index_succ hβ) p H := by
  refine ⟨hj.generic, fun i ↦ hj.mem i (hp i) (hg.mem i) (hm i), hj.agree hg hl hk,
    fun q hq ↦ ?_⟩
  have hparts i := hj.parts hl i (hq i)
  obtain ⟨x, hx, hle, hr⟩ := hl.cofinal (column q β) fun i ↦ (hparts i).2
  have hxo i := (hl.generic i).sub (hx i)
  choose a ha hv using fun i ↦ can_append (hβ := hβ) (hg.generic i)
    ((hj.generic i).subset (hq i)) (hparts i).1 (hxo i) (hle i)
  obtain ⟨y, hy, hy', hal⟩ := hr.attach (hβ := hβ) h hk hg hxo ha
  have hym i := (hg.generic i).subset (hy i)
  refine ⟨append y β x, fun i ↦ hj.mem i (append_mem B hβ hym hxo i) ?_ ?_,
    fun i ↦ hv i _ (hy' i), hal⟩
  · change earlier (append y β x) β i ∈ G i
    rw [earlier_append B hβ hym hxo]
    exact hy i
  · change column (append y β x) β i ∈ g i
    rw [column_append B hβ hym hxo]
    exact hx i

end TopologyByExample.Forcing.FreeQSet
