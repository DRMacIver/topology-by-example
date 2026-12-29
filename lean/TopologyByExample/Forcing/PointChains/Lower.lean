/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Descent
public import TopologyByExample.Forcing.PointChains.Promises

/-!
# Transferring a descending sequence and taking its lower bound

The sequence of names gives descending sequences in all extensions
with the prescribed trace. In each extension take a limit point of
the common subsequence. The tables for every promise and the constant
tables for each row have been handled. This gives the lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C K N T θ β W t y : ZFSet.{u}} {r : ℕ → ZFSet.{u}}

theorem Bridge.descent (B : Bridge P C θ K G H)
    {Q : ForcingPoset (M.extend P B.source).carrier}
    {R : ForcingPoset (M.extend P B.target).carrier} (A : Diagram Q) (D : Diagram R)
    (hP : Link P K G H Q.P R.P) (hL : Link P K G H Q.le R.le)
    (hr : ∀ n, r n ∈ names P K) (h : Descent A N T (val G) r) : Descent D N T (val H) r := by
  have hl (n) := Link.of_name G H (hr n)
  have he (n) := B.sup_eq A D hP (h.step n).mem_right (hl n)
  refine ⟨fun n ↦ (B.mem_iff (B.pair (hl (n + 1)) (hl n)) hL).mp (h.step n),
    fun t ht f hf i ↦ ?_⟩
  obtain ⟨j, hj, h'⟩ := h.commit t ht f hf i
  refine ⟨j, hj, fun h₀ ↦ ?_⟩
  obtain ⟨k, hk, hf, hfuture⟩ := h' h₀
  refine ⟨k, hk, hf, fun n hn x _ hx hx' ↦ ?_⟩
  rw [← he] at hx hx'
  have hs := ((mem_ctbl A.single.fams.points_mem).mp
    (mem_conds (A.copy.map_mem (h.step n).mem_left)).1).2.1
  exact hfuture n hn x (ZFSet.pair_mem_prod.mp (A.single.fams.points_sub (hs hx))).2 hx hx'

/-- The support of the sequence of names being a ground set suffices
to form the range of its decoded values in every extension. -/
theorem range_mem (hN : Base P C β N) (hKN : K ∈ N) (hG : IsGeneric P G)
    {Q : ForcingPoset (M.extend P hG).carrier} (A : Diagram Q)
    (hW : W ∈ M.carrier) (hs : W ⊆ names P K) (hr : ∀ x, x ∈ W ↔ ∃ n, x = r n)
    (hv : ∀ n, val G (r n) ∈ Q.P) :
    ∃ R ∈ (M.extend P hG).carrier, ∀ x, x ∈ R ↔ ∃ n, x = apply A.π (val G (r n)) :=
  decoded_range hN hKN hG A.coding hW hs hr hv

/-- Commitments to the rows of any actual limit point suffice. -/
theorem common_bound (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C β N)
    (hKN : K ∈ N) (hG : IsGeneric P G) (hk : GenFor P K G) (hn' : GenFor P N G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {Q : ForcingPoset (M.extend P hG).carrier} (A : Diagram Q)
    (hP : Q.P ∈ genericSubmodel P K G) (ht : t ∈ N) (htT : t ∈ T) (htA : t ∈ A.points)
    (hy : Avoids (M.extend P hG).carrier {∅} A.τ A.J (genericSubmodel P K G) y) (hp : Picks y ∅ t)
    (hW : W ∈ M.carrier) (hs : W ⊆ names P K) (hr : ∀ x, x ∈ W ↔ ∃ n, x = r n)
    (h : Descent A N T (val G) r) : ∃ q ∈ Q.P, ∀ x ∈ W, Q.Le q (val G x) := by
  let d (n : ℕ) := apply A.π (val G (r n))
  have hK' := lift_model hK hG hk h1
  have hname (n) := hs ((hr _).mpr ⟨n, rfl⟩)
  have hv (n) := (h.step n).mem_right
  have hd (n) : d n ∈ A.single.poset.P := A.copy.map_mem (hv n)
  have hdK (n) : d n ∈ genericSubmodel P K G := by
    obtain ⟨hrK, hn⟩ := mem_names.mp (hname n)
    exact A.map_model hK' hP (hv n) ((mem_genericSubmodel_iff P hG.one_mem).mpr
      ⟨_, hrK, hn, rfl⟩)
  have hle (n) : A.single.poset.Le (d (n + 1)) (d n) :=
    (A.copy.le_iff _ (hv (n + 1)) _ (hv n)).mp (h.step n)
  have hmono {i j : ℕ} (hij : i ≤ j) : A.single.poset.Le (d j) (d i) := by
    induction j, hij using Nat.le_induction with
    | base => exact .refl (hd i)
    | succ j _ ih => exact (hle j).trans ih
  obtain ⟨R, hR, he⟩ := range_mem hN hKN hG A hW hs hr hv
  obtain ⟨q, hq, hlow, -⟩ := A.single.bound hK' hR he hy.1 hp hd hdK hle
    (fun k hk ↦ by
      have hkN := hN.model.countable_subset (hN.model.omega_mem hKN) isCountableIn_omega hk
      have hs : ({k} : ZFSet.{u}) ∈ N := hN.model.finite_mem hkN
        ((Set.finite_singleton k).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
        fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hkN
      obtain ⟨j, -, h⟩ := h.commit t htT _ (hN.model.prod_mem hKN hs) 0
      obtain ⟨i, _, hi, hi'⟩ := h ⟨k, hk, ZFSet.pair_mem_prod.mpr
        ⟨(mem_names.mp (hname j)).1, ZFSet.mem_singleton.mpr rfl⟩⟩
      obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hi).2
      exact ⟨j, hi'⟩) fun n O hO ↦ by
        obtain ⟨f, hf, he⟩ := ground_table hn hK hN hKN hG hk hn' h1 A hP ht (hd n) (hdK n) hO
        obtain ⟨j, hj, h⟩ := h.commit t htT f hf n
        obtain ⟨k, hk, hkeep⟩ := A.single.exists_keeps hK' hy hp htA (hdK j) (hmono hj.le) hO
        obtain ⟨l, hl, hh, hl'⟩ := h ⟨k, hk, (he _ (hname j) (hv j) k hk).mpr hkeep⟩
        exact ⟨j, hj.le, l, hl, (he _ (hname j) (hv j) l hl).mp hh, hl'⟩
  obtain ⟨q, hqQ, rfl⟩ := A.copy.onto q hq
  refine ⟨q, hqQ, fun x hx ↦ ?_⟩
  obtain ⟨n, rfl⟩ := (hr x).mp hx
  exact (A.copy.le_iff _ hqQ _ (hv n)).mpr (hlow n)

end TopologyByExample.Forcing.PointProduct.Single
