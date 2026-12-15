/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.OcaBridges
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Final
public import TopologyByExample.Theorems.BetaNatPermutations
public import TopologyByExample.Theorems.BlockPermutations

/-!
# Conjugacy classes of induced autohomeomorphisms of `ℕ*` under `PFA`

If every autohomeomorphism of `ℕ*` is trivial (induced by a bijection between cofinite sets of
`ℕ`), then conjugation by such a map respects the cycle structure of a permutation of `ℕ` off a
finite set (`exists_finite_orbit_transport`). Two questions of K. P. Hart and J. van Mill about
conjugacy in `Aut(ℕ*)` then have negative answers:

* `not_op1745_of_trivial`: the autohomeomorphisms induced by a permutation with one cycle of each
  length `2n` and by one with one cycle of each length `3n` are not conjugate;
* `not_op0989_of_trivial`: two autohomeomorphisms of order `6` with the same (empty) fixed point
  set need not be conjugate: one is induced by a permutation with all cycles of length `6`, the
  other by a permutation with cycles of length `2` and `3`.

Under `PFA` the Open Coloring Axiom holds (`SetTheory.oca_of_pfa`), hence every autohomeomorphism
of `ℕ*` is trivial (`OcaTrivial.trivial_of_ocat`, De Bondt–Farah–Vignati), which gives
`not_op1745_of_pfa` and `not_op0989_of_pfa`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.PfaOca.AutConjugacy

open TopologyByExample.BlockPerm TopologyByExample.BetaNatPerm
open scoped Fin.NatCast

/-! ### Transport of orbits along a trivial conjugacy -/

open scoped Classical in
/-- The map `ℕ → ℕ` extending a bijection `e : A ≃ B` by `0`. -/
noncomputable def extend {A B : Set ℕ} (e : A ≃ B) : ℕ → ℕ :=
  fun n => if h : n ∈ A then (e ⟨n, h⟩ : ℕ) else 0

theorem extend_of_mem {A B : Set ℕ} (e : A ≃ B) {n : ℕ} (h : n ∈ A) :
    extend e n = (e ⟨n, h⟩ : ℕ) := by
  simp [extend, h]

theorem injOn_extend {A B : Set ℕ} (e : A ≃ B) : InjOn (extend e) A := by
  intro a ha b hb hab
  rw [extend_of_mem e ha, extend_of_mem e hb] at hab
  have := e.injective (Subtype.ext hab)
  exact congrArg Subtype.val this

/-- A trivial autohomeomorphism acts on free ultrafilters by the map `extend e`. -/
theorem val_apply_eq_map {A B : Set ℕ} (e : A ≃ B) (hA : Aᶜ.Finite)
    {g : BetaNatRemainder ≃ₜ BetaNatRemainder}
    (hg : ∀ (U : BetaNatRemainder) (S : Set ℕ), S ∈ (g U).val ↔
      (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S)) ∈ U.val)
    (U : BetaNatRemainder) : (g U).val = U.val.map (extend e) := by
  have hAU : A ∈ U.val := U.property (Filter.mem_cofinite.2 hA)
  apply Ultrafilter.coe_injective
  ext S
  have key : (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S)) =
      A ∩ extend e ⁻¹' S := by
    ext n
    constructor
    · rintro ⟨a, ha, rfl⟩
      refine ⟨a.property, ?_⟩
      simpa [extend_of_mem e a.property] using ha
    · rintro ⟨hn, hS⟩
      refine ⟨⟨n, hn⟩, ?_, rfl⟩
      simpa [extend_of_mem e hn] using hS
  have h1 := hg U S
  rw [key] at h1
  rw [Ultrafilter.mem_coe, h1, Ultrafilter.coe_map, Filter.mem_map]
  exact ⟨fun h => (Filter.inter_mem_iff.1 h).2, fun h => Filter.inter_mem hAU h⟩

/-- **Transport of orbits.** If a trivial autohomeomorphism `g` conjugates the autohomeomorphism
induced by `π₁` to the one induced by `π₂`, then outside a finite set of exceptional points every
`π₁`-orbit has the size of some `π₂`-orbit. -/
theorem exists_finite_orbit_transport {π₁ π₂ : Equiv.Perm ℕ}
    {g h₁ h₂ : BetaNatRemainder ≃ₜ BetaNatRemainder} (hg : IsTrivialBetaNatAutohomeo g)
    (hh₁ : ∀ U, (h₁ U).val = U.val.map π₁) (hh₂ : ∀ U, (h₂ U).val = U.val.map π₂)
    (hc : ∀ U, h₂ (g U) = g (h₁ U)) :
    ∃ F : Set ℕ, F.Finite ∧ ∀ x, (∀ j, (⇑π₁)^[j] x ∉ F) →
      ∃ y, (orb π₂ y).ncard = (orb π₁ x).ncard := by
  obtain ⟨A, B, e, hA, -, hge⟩ := hg
  have hgU := val_apply_eq_map e hA hge
  have hmap : ∀ U : BetaNatRemainder,
      U.val.map (π₂ ∘ extend e) = U.val.map (extend e ∘ π₁) := by
    intro U
    have := congrArg Subtype.val (hc U)
    rw [hh₂, hgU, hgU, hh₁] at this
    rw [← Ultrafilter.map_map, ← Ultrafilter.map_map]
    exact this
  have hfin := finite_ne_of_map_eq hmap
  refine ⟨{n | (π₂ ∘ extend e) n ≠ (extend e ∘ π₁) n} ∪ Aᶜ, hfin.union hA, fun x hx => ?_⟩
  have hxA : ∀ j, (⇑π₁)^[j] x ∈ A := fun j => by
    by_contra h
    exact hx j (Or.inr h)
  have hxe : ∀ j, extend e (π₁ ((⇑π₁)^[j] x)) = π₂ (extend e ((⇑π₁)^[j] x)) := fun j => by
    by_contra h
    exact hx j (Or.inl (Ne.symm h))
  have hit : ∀ j, extend e ((⇑π₁)^[j] x) = (⇑π₂)^[j] (extend e x) := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', hxe, ih]
  refine ⟨extend e x, ?_⟩
  have himg : orb π₂ (extend e x) = extend e '' orb π₁ x := by
    ext z
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨(⇑π₁)^[k] x, ⟨k, rfl⟩, hit k⟩
    · rintro ⟨_, ⟨k, rfl⟩, rfl⟩
      exact ⟨k, (hit k).symm⟩
  rw [himg]
  refine Set.InjOn.ncard_image (injOn_extend e |>.mono ?_)
  rintro _ ⟨k, rfl⟩
  exact hxA k

/-! ### Permutations with prescribed cycles -/

/-- The block permutation with one cycle of each length `c * n` (`n ≥ 1`). -/
noncomputable abbrev cyc (c : ℕ) : Equiv.Perm ℕ := blockPerm fun m => c * (m + 1) - 1

theorem cyc_spectrum {c : ℕ} (hc : 0 < c) :
    QagtPartQ3.HasExactCycleSpectrum (cyc c) {k : ℕ | ∃ n : ℕ, 0 < n ∧ k = c * n} := by
  have hinj : Function.Injective (fun m : ℕ => c * (m + 1) - 1) := by
    intro a b h
    have : c * (a + 1) = c * (b + 1) := by
      have ha : 1 ≤ c * (a + 1) := Nat.mul_pos hc (Nat.succ_pos a)
      have hb : 1 ≤ c * (b + 1) := Nat.mul_pos hc (Nat.succ_pos b)
      simp only at h
      omega
    have := Nat.eq_of_mul_eq_mul_left hc this
    omega
  obtain ⟨h1, h2, h3⟩ := blockPerm_spectrum hinj
  have hpos : ∀ m, c * (m + 1) - 1 + 1 = c * (m + 1) := fun m => by
    have : 1 ≤ c * (m + 1) := Nat.mul_pos hc (Nat.succ_pos m)
    omega
  refine ⟨h1, fun x => ?_, fun n hn => ?_⟩
  · obtain ⟨m, hm⟩ := h2 x
    exact ⟨m + 1, Nat.succ_pos _, hm.trans (hpos m)⟩
  · obtain ⟨n', hn', rfl⟩ := hn
    obtain ⟨x, hx, hz⟩ := h3 (n' - 1)
    have hlen : c * (n' - 1 + 1) - 1 + 1 = c * n' := by
      rw [hpos, Nat.sub_add_cancel hn']
    exact ⟨x, hx.trans hlen, fun z hz' => hz z (hz'.trans hlen.symm)⟩

/-! ### The answer to TBE-OP-1745 -/

/-- If all autohomeomorphisms of `ℕ*` are trivial, the autohomeomorphisms induced by a permutation
with one cycle of each length `2n` and one with one cycle of each length `3n` are not conjugate. -/
theorem not_op1745_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h) :
    ¬ QagtPartQ3.HartVanMillEvenAndTripleCyclePermsConjugateCh := by
  intro H
  obtain ⟨k, hk⟩ := H (cyc 2) (cyc 3) (permHomeo (cyc 2)) (permHomeo (cyc 3))
    (cyc_spectrum (by norm_num)) (cyc_spectrum (by norm_num)) (fun U => rfl) (fun U => rfl)
  have hc : ∀ U, permHomeo (cyc 3) (k U) = k (permHomeo (cyc 2) U) := fun U => by
    rw [← hk]
    simp
  obtain ⟨F, hF, hx⟩ := exists_finite_orbit_transport (hT k) (fun U => rfl) (fun U => rfl) hc
  have hM : (range fun t : ℕ => 3 * t).Infinite :=
    Set.infinite_range_of_injective fun a b h => by simpa using h
  obtain ⟨m, ⟨t, rfl⟩, hm⟩ := exists_block_avoiding (l := fun m => 2 * (m + 1) - 1) hF hM
  obtain ⟨y, hy⟩ := hx (enc _ ⟨3 * t, 0⟩) (fun j => by
    rw [blockPerm_iter]
    exact hm _)
  rw [ncard_orb_blockPerm] at hy
  obtain ⟨n, hn, hn'⟩ := (cyc_spectrum (c := 3) (by norm_num)).2.1 y
  have hn'' : (orb (cyc 3) y).ncard = 3 * n := hn'
  rw [hn''] at hy
  omega

/-- Under `PFA`, the autohomeomorphisms of `ℕ*` induced by a permutation with one cycle of each
length `2n` and one with one cycle of each length `3n` are not conjugate. -/
theorem not_op1745_of_pfa (h : SetTheory.PFA) :
    ¬ QagtPartQ3.HartVanMillEvenAndTripleCyclePermsConjugateCh :=
  not_op1745_of_trivial fun g =>
    OcaTrivial.trivial_of_ocat (SetTheory.ocat_of_oca (SetTheory.oca_of_pfa h)) g

/-! ### The answer to TBE-OP-0989 -/

/-- The block lengths `6` (all cycles of length six). -/
noncomputable abbrev six : Equiv.Perm ℕ := blockPerm fun _ => 5

/-- The block lengths `2, 3, 2, 3, …`. -/
noncomputable abbrev twoThree : Equiv.Perm ℕ := blockPerm fun m => if m % 2 = 0 then 1 else 2

private theorem colour_step (n : ℕ) (hn : n = 5 ∨ n = 1 ∨ n = 2) (i : Fin (n + 1)) :
    (i + 1 : Fin (n + 1)).val % 3 ≠ i.val % 3 := by
  rcases hn with rfl | rfl | rfl <;> revert i <;> decide

/-- The colouring of `ℕ` by the position in the block, modulo `3`. -/
noncomputable def colourN (l : ℕ → ℕ) (x : ℕ) : ℕ :=
  ((enc l).symm x).2.val % 3

/-- The colouring as a map to `Fin 3`. -/
noncomputable def colour (l : ℕ → ℕ) (x : ℕ) : Fin 3 :=
  ⟨colourN l x, Nat.mod_lt _ (by norm_num)⟩

private theorem colour_val (l : ℕ → ℕ) (m : ℕ) (i : Fin (l m + 1)) :
    (colour l (enc l ⟨m, i⟩)).val = i.val % 3 := by
  have : colourN l (enc l ⟨m, i⟩) = i.val % 3 := by
    unfold colourN
    rw [Equiv.symm_apply_apply]
  exact this

private theorem colour_ne (l : ℕ → ℕ) (hl : ∀ m, l m = 5 ∨ l m = 1 ∨ l m = 2) (n : ℕ) :
    colour l (blockPerm l n) ≠ colour l n := by
  obtain ⟨m, i, rfl⟩ := exists_enc (l := l) n
  rw [blockPerm_enc]
  intro h
  have := congrArg Fin.val h
  rw [colour_val, colour_val] at this
  exact colour_step (l m) (hl m) i this

private theorem not_fixed (l : ℕ → ℕ) (hl : ∀ m, l m = 5 ∨ l m = 1 ∨ l m = 2)
    (p : BetaNatRemainder) : permHomeo (blockPerm l) p ≠ p := by
  intro hp
  exact map_ne_self_of_coloring (colour l) (colour_ne l hl) p.val
    (congrArg Subtype.val hp)

private theorem order_six (l : ℕ → ℕ) (hl : ∀ m, (l m + 1) ∣ 6)
    (hmoved : ∀ k, 0 < k → k < 6 → ∃ M : Set ℕ, M.Infinite ∧ ∀ m ∈ M, ¬ (l m + 1) ∣ k) :
    QagtPartQ3.HasExactOrderHomeo 6 (permHomeo (blockPerm l)) := by
  refine ⟨by norm_num, fun U => ?_, fun k hk0 hk6 => ?_⟩
  · apply Subtype.ext
    rw [permHomeo_iterate_val]
    have : (⇑(blockPerm l))^[6] = id := by
      funext x
      obtain ⟨m, i, rfl⟩ := exists_enc (l := l) x
      rw [blockPerm_iter]
      have : ((6 : ℕ) : Fin (l m + 1)) = 0 := Fin.natCast_eq_zero.2 (hl m)
      rw [this, add_zero, id]
    rw [this, Ultrafilter.map_id]
  · by_contra hcon
    push Not at hcon
    obtain ⟨M, hM, hnd⟩ := hmoved k hk0 hk6
    refine infinite_moved (l := l) hM hnd (finite_ne_of_map_eq (f := (⇑(blockPerm l))^[k])
      (f' := id) fun U => ?_)
    have := congrArg Subtype.val (hcon U)
    rw [permHomeo_iterate_val] at this
    rw [Ultrafilter.map_id]
    exact this

/-- If all autohomeomorphisms of `ℕ*` are trivial, two autohomeomorphisms of order `6` with the
same fixed point set need not be conjugate. -/
theorem not_op0989_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h) :
    ¬ QagtPartQ3.HartVanMillSameFixedSetFiniteOrderConjugateCh := by
  intro H
  have hl₁ : ∀ m, ((fun _ : ℕ => 5) m) = 5 ∨ (fun _ : ℕ => 5) m = 1 ∨ (fun _ : ℕ => 5) m = 2 :=
    fun _ => Or.inl rfl
  have hl₂ : ∀ m, ((fun m : ℕ => if m % 2 = 0 then 1 else 2) m) = 5 ∨
      (fun m : ℕ => if m % 2 = 0 then 1 else 2) m = 1 ∨
      (fun m : ℕ => if m % 2 = 0 then 1 else 2) m = 2 := fun m => by
    by_cases h : m % 2 = 0 <;> simp [h]
  have o₁ : QagtPartQ3.HasExactOrderHomeo 6 (permHomeo six) :=
    order_six _ (fun _ => dvd_refl _) fun k hk0 hk6 =>
      ⟨univ, Set.infinite_univ, fun m _ h => by
        have := Nat.le_of_dvd hk0 h
        omega⟩
  have o₂ : QagtPartQ3.HasExactOrderHomeo 6 (permHomeo twoThree) := by
    refine order_six _ (fun m => ?_) fun k hk0 hk6 => ?_
    · by_cases h : m % 2 = 0 <;> simp [h]
    · have hr : ∀ r : ℕ, (range fun t : ℕ => 2 * t + r).Infinite := fun r =>
        Set.infinite_range_of_injective fun a b h => by simpa using h
      interval_cases k
      · exact ⟨_, hr 0, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 1, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 0, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 1, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
      · exact ⟨_, hr 0, by
          rintro _ ⟨t, rfl⟩ h
          simp at h⟩
  obtain ⟨k, hk⟩ := H 6 (permHomeo six) (permHomeo twoThree) o₁ o₂ (by
    ext p
    exact ⟨fun h => absurd h (not_fixed _ hl₁ p), fun h => absurd h (not_fixed _ hl₂ p)⟩)
  have hc : ∀ U, permHomeo twoThree (k U) = k (permHomeo six U) := fun U => by
    rw [← hk]
    simp
  obtain ⟨F, hF, hx⟩ := exists_finite_orbit_transport (hT k) (fun U => rfl) (fun U => rfl) hc
  obtain ⟨m, -, hm⟩ := exists_block_avoiding (l := fun _ => 5) hF Set.infinite_univ
  obtain ⟨y, hy⟩ := hx (enc _ ⟨m, 0⟩) (fun j => by
    rw [blockPerm_iter]
    exact hm _)
  rw [ncard_orb_blockPerm] at hy
  obtain ⟨m', i, rfl⟩ := exists_enc (l := fun m : ℕ => if m % 2 = 0 then 1 else 2) y
  rw [ncard_orb_blockPerm] at hy
  by_cases h : m' % 2 = 0 <;> simp [h] at hy

/-- Under `PFA`, two autohomeomorphisms of `ℕ*` of order `6` with the same fixed point set need
not be conjugate. -/
theorem not_op0989_of_pfa (h : SetTheory.PFA) :
    ¬ QagtPartQ3.HartVanMillSameFixedSetFiniteOrderConjugateCh :=
  not_op0989_of_trivial fun g =>
    OcaTrivial.trivial_of_ocat (SetTheory.ocat_of_oca (SetTheory.oca_of_pfa h)) g

end TopologyByExample.OpenProblems.Solutions.PfaOca.AutConjugacy
