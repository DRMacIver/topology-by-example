/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Book
public import TopologyByExample.Forcing.FilledTowers.Hechler.Start
import TopologyByExample.Forcing.QSetIteration.Hit

/-!
# Matching conditions at each kind of stage

A set of early coordinates specifies the bits to change. At the other coordinates the
two copies of an order are paired according to the mathematical objects they represent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.WithHechler

open TransitiveModel Hechler Book

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {A J α β i j : ZFSet.{u}}
  {G H : Set ZFSet.{u}}

open Classical in
/-- The two codes correspond at a single stage. -/
def Pair (D : Code.{u}) (B : Book M) (A J β : ZFSet.{u}) (G H : Set ZFSet.{u}) :
    ZFSet.{u} → ZFSet.{u} → Prop :=
  if β ∈ D.T then Match D β G H
  else if β ∈ aleph1In M.carrier then Coin.Match (β ∈ J)
  else Correspond A β (B.gset β G) (B.gset β H)

theorem Pair.symm (hp : Pair D B A J β G H i j) : Pair D B A J β H G j i := by
  unfold Pair at *
  split_ifs at * <;> exact hp.symm

/-- Agreement of the paired coordinate filters. -/
def Paired (D : Code.{u}) (B : Book M) (A J α : ZFSet.{u}) (G H : Set ZFSet.{u}) : Prop :=
  ∀ β ∈ α, ∀ i ∈ aleph1In M.carrier, ∀ j ∈ aleph1In M.carrier,
    Pair D B A J β (B.res G β) (B.res H β) i j → (i ∈ B.coord G β ↔ j ∈ B.coord H β)

theorem Paired.symm (h : Paired D B A J α G H) : Paired D B A J α H G :=
  fun β hβ i hi j hj hp ↦ (h β hβ j hj i hi hp.symm).symm

theorem paired_res (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hg : IsGeneric (B.poset hα) G) (hh : IsGeneric (B.poset hα) H) :
    Paired D B A J β (B.res G β) (B.res H β) ↔ Paired D B A J β G H := by
  refine forall₂_congr fun δ hδ ↦ ?_
  have hi := B.index_of_mem hβ hδ
  have h := B.subset_of_mem hβ hδ
  rw [coord_res hα hβ hs hg hδ, coord_res hα hβ hs hh hδ, res_res hβ hi h, res_res hβ hi h]

variable (h : WithHechler D B A) (hβ : β ∈ aleph2In M.carrier)
  (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (hh : IsGeneric (B.poset (B.index_lt hβ)) H)
  (he : B.ext β G = B.ext β H) (hr : Related D B β G H)

include h hg hh he hr

theorem transport (J : ZFSet.{u}) :
    Pairing.Transport (aleph1In M.carrier) (B.rel hβ G) (B.rel hβ H) (Pair D B A J β G H) := by
  unfold Pair
  split_ifs with ht ho
  · exact hr.transport h.ok ht h.full h.tower hg hh
  · exact (h.coin β hβ ht ho G hg).transport (h.coin β hβ ht ho H hh) (rel_isPre hβ (h.good hβ) hh)
      omega_subset_aleph1In _
  exact (h.late β hβ ht ho).transport h.list hβ hg hh he (h.good hβ)

theorem start {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (insert β β))
    (hn : Normal D p) (hd : β ∈ dom p) (hj : β ∉ J)
    (hpg : restrict p β ∈ G) (hph : restrict p β ∈ H) :
    ∃ i j, ZFSet.pair i (apply p β) ∈ B.rel hβ G ∧ ZFSet.pair j (apply p β) ∈ B.rel hβ H ∧
      Pair D B A J β G H i j := by
  have hv := ((Tower.cond_spec (B.index_succ hβ) hp).2.2.2 β hd).1
  unfold Pair
  split_ifs with ht ho
  · obtain ⟨n, L, hn⟩ := hn
    exact hr.start h.ok ht h.tower hg hh hp hn hd hpg hph h.full
  · exact ⟨_, _, (rel_isPre hβ (h.good hβ) hg).refl _ hv, (rel_isPre hβ (h.good hβ) hh).refl _ hv,
      Coin.Match.refl hj _⟩
  exact (h.late β hβ ht ho).start h.list hβ hg hh he hv

end TopologyByExample.Forcing.MixedTower.WithHechler
