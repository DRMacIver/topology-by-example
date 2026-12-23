/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Stems
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Logic.Equiv.Basic

/-!
# Stems which exchange two values of a permutation

A stem can be continued by a permutation `f` in which two values are exchanged. If the two arguments
are separated by a cut of `f`, then the new stem has no new cuts. So it follows `f` on each set
which contains both arguments or neither.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Tower

variable {f g : ℕ → ℕ → Prop} {n : ℕ}

/-- The number `m` is a cut of `f` below which `f` is a stem. -/
theorem isStem_cutoff (hf : Inj f) {C : ℕ} (hC : Cut f C) : IsStem C fun i j ↦ i < C ∧ f i j where
  func h h' := hf.func h.2 h'.2
  inj h h' := hf.inj h.2 h'.2
  lt h := ⟨h.1, (hC.lt_iff hf h.2).mp h.1⟩
  cut i hi := let ⟨j, hj, h⟩ := hC i hi; ⟨j, hj, hi, h⟩

/-- Let `g` be a stem whose height `n` is a cut of the permutation `f`, let finitely many colours of
the numbers, an infinite set `P` and a function `v` be given. Then `g` has a continuation `s` such
that, from `n` on, `s` has only cuts of `f` and preserves the colours with respect to `f`, and there
is one number `i`, which lies in `P`, such that `s i = f j` with `n ≤ j < i`. Moreover `v j < i`. -/
theorem exists_swap (hf : Inj f) (hs : ∀ i, ∃ j, f i j) (hc : ∀ m, ∃ C, m ≤ C ∧ Cut f C)
    (hg : IsStem n g) (hn : Cut f n) {ι : Type*} [Finite ι] (c : ℕ → ι) {P : Set ℕ}
    (hP : P.Infinite) (v : ℕ → ℕ) :
    ∃ (C : ℕ) (s : ℕ → ℕ → Prop) (i j y : ℕ), IsStem C s ∧ (∀ a b, g a b → s a b) ∧
      (∀ m, n ≤ m → Cut s m → Cut f m) ∧ (∀ a, n ≤ a → ∀ b x, s a x → f b x → c a = c b) ∧
      n ≤ j ∧ j < i ∧ i < C ∧ v j < i ∧ i ∈ P ∧ s i y ∧ f j y ∧
      ∀ a, n ≤ a → ∀ b x, s a x → f b x → b < a → a = i := by
  classical
  obtain ⟨k, hk⟩ : ∃ k, {i | i ∈ P ∧ c i = k}.Infinite := by
    by_contra! hno
    refine hP ((Set.finite_iUnion fun k ↦ hno k).subset fun i hi ↦ ?_)
    exact Set.mem_iUnion.mpr ⟨c i, hi, rfl⟩
  obtain ⟨j, ⟨-, hjk⟩, hj⟩ := hk.exists_gt n
  obtain ⟨c', hc', hcc⟩ := hc (max j (v j) + 1)
  obtain ⟨i, ⟨hiP, hik⟩, hi⟩ := hk.exists_gt c'
  obtain ⟨C, hC, hCC⟩ := hc (i + 1)
  let σ : Equiv.Perm ℕ := Equiv.swap i j
  have hσ {a : ℕ} (h : i < a) (b : ℕ) : σ b < a ↔ b < a := by
    simp only [σ, Equiv.swap_apply_def]
    split_ifs <;> omega
  have hσn (b : ℕ) : n ≤ σ b ↔ n ≤ b := by
    simp only [σ, Equiv.swap_apply_def]
    split_ifs <;> omega
  have hcol (b : ℕ) : c (σ b) = c b := by
    simp only [σ, Equiv.swap_apply_def]
    split_ifs with h1 h2
    exacts [h1 ▸ hjk.trans hik.symm, h2 ▸ hik.trans hjk.symm, rfl]
  let G (a b : ℕ) : Prop := a < C ∧ f (σ a) b
  have hGi : Inj G := ⟨fun h h' ↦ hf.func h.2 h'.2, fun h h' ↦ σ.injective (hf.inj h.2 h'.2)⟩
  have hG : IsStem C G := ⟨hGi, fun h ↦ ⟨h.1, (hCC.lt_iff hf h.2).mp ((hσ hC _).mpr h.1)⟩,
    fun a ha ↦ let ⟨b, hb, h⟩ := hCC _ ((hσ hC a).mpr ha); ⟨b, hb, ha, h⟩⟩
  have hσlt {m : ℕ} (hm : m ≤ j) {b : ℕ} (hb : b < m) : σ b = b :=
    Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
  have hGn : Cut G n := fun a ha ↦ by
    obtain ⟨b, hb, h⟩ := hn a ha
    exact ⟨b, hb, by omega, by rwa [hσlt hj.le ha]⟩
  have hcut (m : ℕ) (hm : Cut G m) : Cut f m := by
    rcases lt_or_ge i m with him | him
    · intro a ha
      obtain ⟨b, hb, h⟩ := hm (σ a) ((hσ him a).mpr ha)
      exact ⟨b, hb, by simpa [σ] using h.2⟩
    rcases le_or_gt m j with hmj | hmj
    · intro a ha
      obtain ⟨b, hb, h⟩ := hm a ha
      exact ⟨b, hb, hσlt hmj ha ▸ h.2⟩
    -- the value of `f` at `i` would have two arguments
    exfalso
    obtain ⟨y, hy, hjy⟩ := hm j hmj
    have hσj : σ j = i := Equiv.swap_apply_right i j
    have hiy : f i y := hσj ▸ hjy.2
    have hcy := hcc.le_of_le hf hiy hi.le
    -- all values below the cut `m` are taken below `m`, those from `c'` on by `f`
    have hGm : Cut G c' → False := fun h ↦ by
      obtain ⟨b, hb, h⟩ := h j (by omega)
      exact absurd (hf.func h.2 (hσj.symm ▸ hiy)) (by omega)
    have hc'm : c' < m := by omega
    choose! φ hφ hφf using hm
    have hmap : Set.MapsTo φ (Finset.Ico c' m) ((Finset.Ico c' m).erase y) := fun a ha ↦ by
      simp only [Finset.coe_Ico, Set.mem_Ico, Finset.coe_erase, Set.mem_sdiff,
        Set.mem_singleton_iff] at ha ⊢
      have hσa : σ a = a := Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)
      have h := hσa ▸ (hφf a ha.2).2
      exact ⟨⟨hcc.le_of_le hf h ha.1, hφ a ha.2⟩, fun he ↦
        absurd (hf.inj (he ▸ h) hiy) (by omega)⟩
    have hym : y ∈ Finset.Ico c' m := Finset.mem_Ico.mpr ⟨hcy, hy⟩
    obtain ⟨a, ha, b, hb, hab, he⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
      (Finset.card_erase_lt_of_mem hym) hmap
    rw [Finset.mem_Ico] at ha hb
    refine hab (σ.injective (hf.inj (hφf a ha.2).2 (he ▸ (hφf b hb.2).2)))
  obtain ⟨y, hy⟩ := hs j
  have hσi : σ i = j := Equiv.swap_apply_left i j
  have hnew {a x : ℕ} (ha : n ≤ a) (h : glue n g G a x) : f (σ a) x :=
    h.elim (fun h ↦ absurd (hg.lt h).1 (by omega)) fun h ↦ h.2.2
  refine ⟨C, glue n g G, i, j, y, hg.glue hG hGn, fun _ _ ↦ .inl,
    fun m hm h ↦ hcut m (cut_of_glue hg hGn hm h), fun a ha b x hx hb ↦ ?_, hj.le, by omega,
    by omega, by omega, hiP, .inr ⟨by omega, by omega, hσi.symm ▸ hy⟩, hy,
    fun a ha b x hx hb hlt ↦ ?_⟩
  · rw [← hf.inj (hnew ha hx) hb, hcol]
  · have h := hf.inj (hnew ha hx) hb
    by_contra hai
    simp only [σ, Equiv.swap_apply_def, ite_eq_right hai] at h
    split_ifs at h <;> omega

end TopologyByExample.Forcing.Tower
