/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrBRigidLines

/-!
# Bijections that respect the rigid system of lines are translations

A bijection of the points that maps lines to lines in both directions respects the two kinds of
lines, by the sizes of their intersections. If it fixes the empty set, the lines of the first kind
show by induction on the size that it is induced by an injection of the vertices. This injection
maps codes to codes, so it maps each column to a column, preserves the heights, and preserves the
binary sequence that belongs to the column. Hence it is the identity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Resolved.RigidLines

/-- The bijection maps lines to lines in both directions. -/
@[expose] def Respects (α : Pt ≃ Pt) : Prop :=
  ∀ L, IsLine L → IsLine (α '' L) ∧ IsLine (α.symm '' L)

private theorem Respects.symm {α : Pt ≃ Pt} (h : Respects α) : Respects α.symm :=
  fun L hL ↦ ⟨(h L hL).2, by simpa using (h L hL).1⟩

private theorem kinds_differ {a b : Finset Vertex} (hb : Even b.card) :
    line Sing a ≠ line Code b := by
  intro h
  obtain ⟨M, hM, hne, x, hx, y, hy, z, hz, h1, h2, h3⟩ := code_meets hb
  rw [← h] at hne hx hy hz
  exact sing_meets hM hne hx hy hz h1 h2 h3

private theorem Respects.sing {α : Pt ≃ Pt} (h : Respects α) {a : Finset Vertex}
    (ha : Odd a.card) : ∃ b : Finset Vertex, Odd b.card ∧ α '' line Sing a = line Sing b := by
  obtain ⟨b, ⟨hb, hab⟩ | ⟨hb, hab⟩⟩ := (h _ ⟨a, Or.inl ⟨ha, rfl⟩⟩).1
  · exact ⟨b, hb, hab⟩
  exfalso
  obtain ⟨M, hM, hne, x, hx, y, hy, z, hz, h1, h2, h3⟩ := code_meets hb
  have hs : line Sing a = α.symm '' line Code b := by
    rw [← hab, Equiv.symm_image_image]
  have hin {x : Pt} (hx : x ∈ line Code b ∩ M) : α.symm x ∈ line Sing a ∩ α.symm '' M := by
    rw [hs]
    exact ⟨mem_image_of_mem _ hx.1, mem_image_of_mem _ hx.2⟩
  refine sing_meets (h M hM).2 (fun h' ↦ hne ?_) (hin hx) (hin hy) (hin hz)
    (α.symm.injective.ne h1) (α.symm.injective.ne h2) (α.symm.injective.ne h3)
  rw [hs] at h'
  exact α.symm.injective.image_injective h'

private theorem Respects.code {α : Pt ≃ Pt} (h : Respects α) {b : Finset Vertex}
    (hb : Even b.card) : ∃ d : Finset Vertex, Even d.card ∧ α '' line Code b = line Code d := by
  obtain ⟨a, ⟨ha, hab⟩ | ⟨ha, hab⟩⟩ := (h _ ⟨b, Or.inr ⟨hb, rfl⟩⟩).1
  · exfalso
    obtain ⟨a', -, h'⟩ := h.symm.sing ha
    rw [← hab, Equiv.symm_image_image] at h'
    exact kinds_differ hb h'.symm
  · exact ⟨a, ha, hab⟩

/-- The bijection is induced by an injection of the vertices. -/
private def Induced (α : Pt ≃ Pt) (σ : Vertex → Vertex) : Prop :=
  Function.Injective σ ∧ ∀ x : Pt, (α x).val = x.val.image σ

private theorem exists_induced {α : Pt ≃ Pt} (h : Respects α) (h0 : α zero = zero) :
    ∃ σ, Induced α σ := by
  classical
  choose F hFo hF using fun a : {a : Finset Vertex // Odd a.card} ↦ h.sing a.property
  let Φ (s : Finset Vertex) : Finset Vertex :=
    if hs : Even s.card then (α ⟨s, hs⟩).val else F ⟨s, Nat.not_even_iff_odd.mp hs⟩
  have hΦe (x : Pt) : Φ x.val = (α x).val := dite_eq_left x.property
  have hΦo (a : {a : Finset Vertex // Odd a.card}) : Φ a.val = F a :=
    dite_eq_right (Nat.not_even_iff_odd.mpr a.property)
  have adj (x : Pt) (a : {a : Finset Vertex // Odd a.card}) (hx : x.val ∆ a.val ∈ Sing) :
      Φ x.val ∆ Φ a.val ∈ Sing := by
    have h1 : α x ∈ α '' line Sing a.val := mem_image_of_mem α hx
    rw [hF a] at h1
    rw [hΦe, hΦo]
    exact h1
  have adj' (s : Finset Vertex) (v : Vertex) : ∃ k, Φ s ∆ Φ (s ∆ {v}) = {k} := by
    by_cases hs : Even s.card
    · have hv : Odd (s ∆ {v}).card := by
        rw [symmDiff_comm]
        exact odd_symmDiff (by simp) hs
      obtain ⟨k, hk⟩ := adj ⟨s, hs⟩ ⟨_, hv⟩ ⟨v, (symmDiff_symmDiff_cancel_left _ _).symm⟩
      exact ⟨k, hk.symm⟩
    · have hs := Nat.not_even_iff_odd.mp hs
      obtain ⟨k, hk⟩ := adj ⟨_, even_symmDiff_singleton hs v⟩ ⟨s, hs⟩
        ⟨v, by rw [symmDiff_comm, symmDiff_symmDiff_cancel_left]⟩
      exact ⟨k, by rw [symmDiff_comm]; exact hk.symm⟩
  have hΦ0 : Φ ∅ = ∅ := (hΦe zero).trans (congrArg Subtype.val h0)
  have hone (v : Vertex) : ∃ k, Φ {v} = {k} := by
    obtain ⟨k, hk⟩ := adj' ∅ v
    rw [hΦ0, ← Finset.bot_eq_empty, bot_symmDiff, bot_symmDiff] at hk
    exact ⟨k, hk⟩
  choose σ hσ using hone
  have hinj : Function.Injective σ := by
    intro v w hvw
    let a (v : Vertex) : {a : Finset Vertex // Odd a.card} := ⟨{v}, by simp⟩
    have h1 : F (a v) = F (a w) := by rw [← hΦo, ← hΦo, hσ, hσ, hvw]
    have h2 : α '' line Sing (a v).val = α '' line Sing (a w).val := by rw [hF, hF, h1]
    exact Finset.singleton_injective (line_sing_inj (a v).property (α.injective.image_injective h2))
  have himage (s t : Finset Vertex) : (s ∆ t).image σ = s.image σ ∆ t.image σ :=
    Finset.image_symmDiff s t hinj
  have key : ∀ (n : ℕ) (s : Finset Vertex), s.card = n → Φ s = s.image σ := by
    intro n
    induction n with
    | zero =>
      intro s hs
      rw [Finset.card_eq_zero.mp hs, hΦ0, Finset.image_empty]
    | succ n ih =>
      intro s hs
      by_cases hn : n = 0
      · subst hn
        obtain ⟨v, rfl⟩ := Finset.card_eq_one.mp hs
        rw [hσ, Finset.image_singleton]
      by_contra hne
      have hd (v : Vertex) (hv : v ∈ s) : ∃ k, k ≠ σ v ∧ Φ s ∆ s.image σ = {k, σ v} := by
        have h1 : s ∆ {v} = s.erase v := by
          ext u
          simp only [Finset.mem_symmDiff, Finset.mem_singleton, Finset.mem_erase]
          by_cases huv : u = v
          · simp [huv, hv]
          · simp [huv]
        obtain ⟨k, hk⟩ := adj' s v
        rw [h1, ih (s.erase v) (by rw [Finset.card_erase_of_mem hv, hs]; rfl), ← h1, himage,
          Finset.image_singleton] at hk
        have h2 : Φ s ∆ s.image σ = {k} ∆ {σ v} := by
          rw [← hk, ← symmDiff_assoc, symmDiff_symmDiff_cancel_right]
        have hkv : k ≠ σ v := by
          rintro rfl
          rw [symmDiff_self] at h2
          exact hne (symmDiff_eq_bot.mp h2)
        exact ⟨k, hkv, h2.trans (singleton_symmDiff hkv)⟩
      have hsub : s.image σ ⊆ Φ s ∆ s.image σ := by
        intro u hu
        obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hu
        obtain ⟨k, -, hk⟩ := hd v hv
        rw [hk]
        simp
      obtain ⟨v, hv⟩ : s.Nonempty := Finset.card_pos.mp (by omega)
      obtain ⟨k, hk, hk'⟩ := hd v hv
      have hc : (Φ s ∆ s.image σ).card = 2 := by rw [hk', Finset.card_pair hk]
      have hcs : (s.image σ).card = n + 1 := by rw [Finset.card_image_of_injective _ hinj, hs]
      have hle := Finset.card_le_card hsub
      have heq : s.image σ = Φ s ∆ s.image σ := Finset.eq_of_subset_of_card_le hsub (by omega)
      have hempty : Φ s = ∅ := symmDiff_eq_right.mp heq.symm
      have he : Even s.card := by
        rw [hs, ← hcs, heq, hc]
        decide
      have h1 : α ⟨s, he⟩ = α zero := by
        rw [h0]
        exact Subtype.ext ((hΦe ⟨s, he⟩).symm.trans hempty)
      have h2 : s = ∅ := congrArg Subtype.val (α.injective h1)
      rw [h2] at hs
      simp at hs
  exact ⟨σ, hinj, fun x ↦ (hΦe x).symm.trans (key _ _ rfl)⟩

private theorem code_card {e : Finset Vertex} (he : e ∈ Code) : e.card = 2 ∨ e.card = 6 := by
  obtain ⟨c, n, rfl | ⟨-, rfl⟩⟩ := he <;> simp [card_seg]

private theorem Induced.code {α : Pt ≃ Pt} (h : Respects α) {σ : Vertex → Vertex}
    (hσ : Induced α σ) {e : Finset Vertex} (he : e ∈ Code) : e.image σ ∈ Code := by
  obtain ⟨d, -, hd⟩ := h.code (b := ∅) (by simp)
  have key {e : Finset Vertex} (he : e ∈ Code) : e.image σ ∆ d ∈ Code := by
    let x : Pt := ⟨e, even_card_of_mem_code he⟩
    have h1 : α x ∈ α '' line Code ∅ := by
      refine mem_image_of_mem α ?_
      change e ∆ ⊥ ∈ Code
      rwa [symmDiff_bot]
    rw [hd] at h1
    have h2 : (α x).val ∆ d ∈ Code := h1
    rwa [hσ.2 x] at h2
  suffices d = ∅ by
    have h1 := key he
    rwa [this, ← Finset.bot_eq_empty, symmDiff_bot] at h1
  have hfin : ((fun v : Vertex ↦ v.1) '' (σ ⁻¹' (d : Set Vertex))).Finite :=
    ((d.finite_toSet).preimage hσ.1.injOn).image _
  have hinf : {c : ℕ → Bool | c 0 = true}.Infinite := by
    refine (infinite_range_of_injective (f := fun (c : ℕ → Bool) (n : ℕ) ↦
      Nat.casesOn n true c) fun c d h ↦ funext fun n ↦ congrFun h (n + 1)).mono ?_
    rintro _ ⟨c, rfl⟩
    rfl
  obtain ⟨c, hc, hcd⟩ := hinf.exists_notMem_finite hfin
  have h1 := key (e := seg c 0 6) ⟨c, 0, Or.inr ⟨hc, rfl⟩⟩
  have hdisj : Disjoint ((seg c 0 6).image σ) d := by
    rw [Finset.disjoint_left]
    intro u hu hud
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hu
    exact hcd ⟨v, hud, (mem_seg.mp hv).1⟩
  have h2 : ((seg c 0 6).image σ ∆ d).card = 6 + d.card := by
    rw [hdisj.symmDiff_eq_sup, Finset.card_union_of_disjoint hdisj,
      Finset.card_image_of_injective _ hσ.1, card_seg]
  rcases code_card h1 with h3 | h3
  · omega
  · exact Finset.card_eq_zero.mp (by omega)

/-- Injections of the vertices that preserve codes shift each column upwards. -/
private theorem column {σ : Vertex → Vertex} (hi : Function.Injective σ)
    (hσ : ∀ e ∈ Code, e.image σ ∈ Code) (c : ℕ → Bool) (n : ℕ) :
    σ (c, n) = ((σ (c, 0)).1, (σ (c, 0)).2 + n) := by
  have step (n : ℕ) : (σ (c, n + 1)).1 = (σ (c, n)).1 ∧
      ((σ (c, n + 1)).2 = (σ (c, n)).2 + 1 ∨ (σ (c, n)).2 = (σ (c, n + 1)).2 + 1) := by
    have h1 := hσ (seg c n 2) ⟨c, n, Or.inl rfl⟩
    have hcard : ((seg c n 2).image σ).card = 2 := by
      rw [Finset.card_image_of_injective _ hi, card_seg]
    have h2 : σ (c, n) ∈ (seg c n 2).image σ :=
      Finset.mem_image_of_mem σ (mem_seg.mpr ⟨rfl, le_rfl, by simp⟩)
    have h3 : σ (c, n + 1) ∈ (seg c n 2).image σ :=
      Finset.mem_image_of_mem σ (mem_seg.mpr ⟨rfl, by simp, by simp⟩)
    obtain ⟨c', m, h | ⟨-, h⟩⟩ := h1
    · rw [h] at h2 h3
      have h2 := mem_seg.mp h2
      have h3 := mem_seg.mp h3
      refine ⟨h3.1.trans h2.1.symm, ?_⟩
      have hne : (σ (c, n)).2 ≠ (σ (c, n + 1)).2 := by
        intro h'
        have := hi (Prod.ext (h2.1.trans h3.1.symm) h')
        simp at this
      omega
    · rw [h, card_seg] at hcard
      omega
  have up (n : ℕ) : (σ (c, n + 1)).2 = (σ (c, n)).2 + 1 := by
    by_contra hn
    have down (k : ℕ) : (σ (c, n + k)).2 = (σ (c, n + k + 1)).2 + 1 := by
      induction k with
      | zero => exact (step n).2.resolve_left hn
      | succ k ih =>
        refine (step (n + k + 1)).2.resolve_left fun h ↦ ?_
        have h1 : σ (c, n + k + 1 + 1) = σ (c, n + k) :=
          Prod.ext ((step (n + k + 1)).1.trans (step (n + k)).1) (h.trans ih.symm)
        have h2 : n + k + 1 + 1 = n + k := congrArg Prod.snd (hi h1)
        omega
    have hk (k : ℕ) : (σ (c, n)).2 = (σ (c, n + k)).2 + k := by
      induction k with
      | zero => rfl
      | succ k ih =>
        have := down k
        rw [← add_assoc n k 1]
        omega
    have := hk ((σ (c, n)).2 + 1)
    omega
  induction n with
  | zero => rfl
  | succ n ih =>
    refine Prod.ext ((step n).1.trans (by rw [ih])) ?_
    rw [up n, ih]
    simp [add_assoc]

private theorem bits {σ : Vertex → Vertex} (hi : Function.Injective σ)
    (hσ : ∀ e ∈ Code, e.image σ ∈ Code) (h0 : ∀ c, (σ (c, 0)).2 = 0) (c : ℕ → Bool) (n : ℕ)
    (hc : c n = true) : (σ (c, 0)).1 n = true := by
  have hcol (k : ℕ) : σ (c, k) = ((σ (c, 0)).1, k) := by
    rw [column hi hσ c k, h0 c, zero_add]
  have h1 := hσ (seg c n 6) ⟨c, n, Or.inr ⟨hc, rfl⟩⟩
  have hcard : ((seg c n 6).image σ).card = 6 := by
    rw [Finset.card_image_of_injective _ hi, card_seg]
  obtain ⟨c', m, h | ⟨h', h⟩⟩ := h1
  · rw [h, card_seg] at hcard
    omega
  · have h2 : σ (c, n) ∈ seg c' m 6 :=
      h ▸ Finset.mem_image_of_mem σ (mem_seg.mpr ⟨rfl, le_rfl, by simp⟩)
    have h3 : σ (c, n + 5) ∈ seg c' m 6 :=
      h ▸ Finset.mem_image_of_mem σ (mem_seg.mpr ⟨rfl, by simp, by simp⟩)
    rw [hcol] at h2 h3
    have h2 := mem_seg.mp h2
    have h3 := mem_seg.mp h3
    simp only at h2 h3
    obtain rfl : m = n := by omega
    rw [h2.1]
    exact h'

private theorem eq_id {α : Pt ≃ Pt} (h : Respects α) (h0 : α zero = zero) (x : Pt) : α x = x := by
  obtain ⟨σ, hσ⟩ := exists_induced h h0
  obtain ⟨ρ, hρ⟩ := exists_induced h.symm (α.symm_apply_eq.mpr h0.symm)
  have hσc : ∀ e ∈ Code, e.image σ ∈ Code := fun e he ↦ hσ.code h he
  have hρc : ∀ e ∈ Code, e.image ρ ∈ Code := fun e he ↦ hρ.code h.symm he
  have hcomp (v : Vertex) : ρ (σ v) = v := by
    have h1 (w : Vertex) (hw : v ≠ w) : ρ (σ v) = v ∨ ρ (σ v) = w := by
      let y : Pt := ⟨{v, w}, by rw [Finset.card_pair hw]; decide⟩
      have h2 : ((α.symm (α y)).val : Finset Vertex) = (y.val.image σ).image ρ := by
        rw [hρ.2, hσ.2]
      rw [Equiv.symm_apply_apply] at h2
      have h3 : ρ (σ v) ∈ y.val := by
        rw [h2]
        exact Finset.mem_image_of_mem _ (Finset.mem_image_of_mem _ (by simp [y]))
      simpa [y] using h3
    obtain ⟨c, n⟩ := v
    rcases h1 (c, n + 1) (by simp) with h2 | h2
    · exact h2
    rcases h1 (c, n + 2) (by simp) with h3 | h3
    · exact h3
    · have := h2.symm.trans h3
      simp at this
  have hzero (c : ℕ → Bool) : (σ (c, 0)).2 = 0 ∧ (ρ ((σ (c, 0)).1, 0)).1 = c := by
    have h1 := hcomp (c, 0)
    rw [show σ (c, 0) = ((σ (c, 0)).1, (σ (c, 0)).2) from rfl, column hρ.1 hρc] at h1
    have h2 := congrArg Prod.snd h1
    simp only at h2
    exact ⟨by omega, congrArg Prod.fst h1⟩
  have hcomp' (v : Vertex) : σ (ρ v) = v := by
    have h1 (w : Vertex) (hw : v ≠ w) : σ (ρ v) = v ∨ σ (ρ v) = w := by
      let y : Pt := ⟨{v, w}, by rw [Finset.card_pair hw]; decide⟩
      have h2 : ((α (α.symm y)).val : Finset Vertex) = (y.val.image ρ).image σ := by
        rw [hσ.2, hρ.2]
      rw [Equiv.apply_symm_apply] at h2
      have h3 : σ (ρ v) ∈ y.val := by
        rw [h2]
        exact Finset.mem_image_of_mem _ (Finset.mem_image_of_mem _ (by simp [y]))
      simpa [y] using h3
    obtain ⟨c, n⟩ := v
    rcases h1 (c, n + 1) (by simp) with h2 | h2
    · exact h2
    rcases h1 (c, n + 2) (by simp) with h3 | h3
    · exact h3
    · have := h2.symm.trans h3
      simp at this
  have hzero' (c : ℕ → Bool) : (ρ (c, 0)).2 = 0 := by
    have h1 := hcomp' (c, 0)
    rw [show ρ (c, 0) = ((ρ (c, 0)).1, (ρ (c, 0)).2) from rfl, column hσ.1 hσc] at h1
    have h2 := congrArg Prod.snd h1
    simp only at h2
    omega
  have hcode (c : ℕ → Bool) : (σ (c, 0)).1 = c := by
    funext n
    rw [Bool.eq_iff_iff]
    constructor
    · intro h1
      have := bits hρ.1 hρc hzero' _ n h1
      rwa [(hzero c).2] at this
    · exact bits hσ.1 hσc (fun c ↦ (hzero c).1) c n
  have hσid (v : Vertex) : σ v = v := by
    obtain ⟨c, n⟩ := v
    rw [column hσ.1 hσc, hcode, (hzero c).1, zero_add]
  refine Subtype.ext ?_
  rw [hσ.2, show σ = id from funext hσid, Finset.image_id]

/-- The bijections that respect lines are the translations. -/
theorem Respects.eq_translate {α : Pt ≃ Pt} (h : Respects α) (x : Pt) :
    α x = translate (α zero) x := by
  let β : Pt ≃ Pt := α.trans (translate (α zero))
  have hβ : Respects β := by
    intro L hL
    constructor
    · rw [show β '' L = translate (α zero) '' (α '' L) from image_comp (translate (α zero)) α L]
      exact isLine_translate _ (h L hL).1
    · rw [show β.symm '' L = α.symm '' (translate (α zero) '' L) from
        image_comp α.symm (translate (α zero)) L]
      exact (h _ (isLine_translate _ hL)).2
  have h0 : β zero = zero := Subtype.ext (symmDiff_self (α zero).val)
  have h1 := eq_id hβ h0 x
  exact (translate (α zero)).symm_apply_eq.mpr h1.symm |>.symm ▸ rfl

end TopologyByExample.OpenProblems.Resolved.RigidLines
