/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Rates.Arithmetic
public import TopologyByExample.Forcing.TestSystems.Tables
import TopologyByExample.Forcing.MeasuredTrees.Fronts

/-!
# Simultaneous protection of all light rows

Number the rows in the submodel and the dense sets. A finite initial list
has prescribed cutoffs. At each step give a cutoff to the next row.
On the restricted limit tree, every sufficiently high cone decides the
relevant entry and avoids the corresponding bad decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p q E : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {S : ℕ → ℕ → ℕ → Prop}
  (R : ∀ j, Rows N (measured hV) (S j)) (bad : Set ℕ)

/-- No extension decides a bad value from the prescribed cutoff onwards. -/
def Protects (q : ZFSet.{u}) (j i : ℕ) :=
  ∀ m ≥ i, ∀ w, (measured hV).Le w q → ∀ a : ℕ,
    (R j).K w (zfNat 0) (zfNat m) (zfNat a) → a ∉ bad

theorem protects_of_front {F : Marks} {n : ℕ} (hr : Ready R p F) (hs : tree q ⊆ tree p)
    (hc : ∀ t ∈ tree q, n ≤ t.length → t ∉ Loss R bad p F Set.univ) :
    ∀ x ∈ F, Protects R bad q x.1 x.2 := by
  intro x hx m hm w hw a ha hb
  obtain ⟨L, hL⟩ := hr x hx 0 m
  obtain ⟨t, ht, he⟩ := exists_level hw.mem_left (max L n)
  have hu := ((measured_le hV).mp hw).2.2
  obtain ⟨b, r, hr', hK, h⟩ := hL _ (hs (hu ht)) (by omega)
  have h' := h.mono (hu.trans hs)
  have e := zfNat_injective ((R x.1).uniq (h'.compat hw.mem_left ht hr') ha hK)
  exact hc t (hu ht) (by omega) ⟨_, hx, m, trivial, hm, b, ⟨r, hr', hK, h⟩, e ▸ hb⟩

theorem master_of_light (h : ArithModel V θ N) (hQ : RandomGuess.Has N (measured hV))
    (g : Numbering V E)
    (hR : ∀ j p k m a, (R j).K p k m a ↔ ZFSet.pair p (ZFSet.pair m a) ∈ g.x j)
    (hb : Ar (reals V) fun a ↦ a ∈ bad) (ht : ∀ j, (R j).LightTail bad)
    (hn : p ∈ N) (hp : p ∈ (measured hV).P) {F : Marks} (hi : Budget R bad 0 p F) :
    ∃ q, (measured hV).Le q p ∧ IsNGenericIn V (measured hV) N q ∧
      (∀ x ∈ F, Protects R bad q x.1 x.2) ∧ ∀ j, ∃ i, Protects R bad q j i := by
  have ha := arithClosed_reals (V := V)
  obtain ⟨e⟩ := Numbering.exists_of_model h.model (inter_mem h.model.elem.1 (measured hV).P_mem)
    zfInter_subset_left (ZFSet.mem_inter.mpr ⟨hn, hp⟩)
  obtain ⟨i, rfl⟩ := e.surj (ZFSet.mem_inter.mpr ⟨hn, hp⟩)
  obtain ⟨d, hd⟩ := e.number_dense h.model hQ.carrier
  let C (v : ℕ × Marks) := (Loss R bad (e.x v.1) v.2 Set.univ)ᶜ
  let J (n : ℕ) (v : ℕ × Marks) := Budget R bad n (e.x v.1) v.2
  let Next (n : ℕ) (v w : ℕ × Marks) := J (n+1) w ∧ ∃ i, w.2 = (n,i) :: v.2
  obtain ⟨hc, hj⟩ := ar_budget e R g hR h hQ.carrier hb
  have hr : Ar (reals V) fun p : ℕ × (ℕ × Marks) × ℕ × Marks ↦ Next p.1 p.2.1 p.2.2 := by
    refine Ar.and ha (hj.comp ha (f := fun p : ℕ × (ℕ × Marks) × ℕ × Marks ↦
      (p.1 + 1, p.2.2)) (by arith ha)) ?_
    arith ha
  obtain ⟨q, hq, h0, hs, hf, f, he, ht'⟩ := exists_guarded_fusion ha e.ar_mass
    (C := C) hc (D := fun n j ↦ ∃ z ∈ d.x n, (measured hV).Le (e.x j) z) hd
    (fun j ↦ (e.valid j).nearlyFair) (u := (i,F)) (e.valid _).pos (R := Next) hr (J := J) hi
    (fun n v hv ↦ by
      obtain ⟨hn, hd⟩ := ZFSet.mem_sep.mp (d.hit n)
      obtain ⟨r, hrn, hr, ha, k, hb⟩ := next_budget R bad ht h hQ.carrier hQ.order e
        hn hd (e.inN _) (e.inP _) hv
      obtain ⟨j, rfl⟩ := e.surj (ZFSet.mem_inter.mpr ⟨hrn, hr⟩)
      exact ⟨(j,(n,k) :: v.2), ha, hb, k, rfl⟩)
    (fun _ _ _ _ h ha ↦ by
      obtain ⟨hj, k, hk⟩ := ha
      refine ⟨hj, fun _ hw hv ↦ hw (loss_mono R bad h.1 ?_ List.prefix_rfl hv)⟩
      rw [hk]
      exact List.subset_cons_of_subset _ (List.Subset.refl _))
    (fun _ _ _ _ hh _ hu hv ↦ hh (loss_mono R bad (Set.Subset.refl _) (List.Subset.refl _) hu hv))
    (fun _ v h ↦ (low_iff (e.valid v.1)).mp h.2)
  have hp' := cond_mem_measured hV hq h0
  have htree := tree_cond.{u} hq.1 h0
  have hsafe (n) : ∀ x ∈ (f n).2, Protects R bad (cond q) x.1 x.2 :=
    protects_of_front R bad (ht' n).1.1 (by rw [htree]; exact (ht' n).2.2.1)
      (n := n) (by rw [htree]; exact (ht' n).2.2.2)
  refine ⟨_, (measured_le hV).mpr ⟨hp', hp, by rwa [htree]⟩,
    e.generic_of_front h hQ.order d hp' (by rwa [mass_cond hq.1 h0]),
    by simpa [he] using hsafe 0, fun n ↦ ?_⟩
  obtain ⟨k, hk⟩ := (ht' n).2.1.2
  exact ⟨k, hsafe (n+1) (n,k) (by rw [hk]; exact .head _)⟩

end TopologyByExample.MeasuredTrees.Rows
