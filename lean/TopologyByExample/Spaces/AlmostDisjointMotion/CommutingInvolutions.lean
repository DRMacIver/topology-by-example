/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.MarkedFrame
import Mathlib.Tactic

/-!
# Commuting involutions and the first kernel

Above every level there is an involution that commutes with the finite group of that level and fixes
finitely many prescribed points. The kernel of the retraction to the first group has the same
motions, and its first finite group is trivial.

The construction of transpositions adapts the corresponding argument in `MotionFrame`,
written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

open Schedules

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}

/-- Above every level there is a commuting involution fixing given points. -/
def Extra (Φ : Relative G X) : Prop :=
  ∀ n (E : Set X), E.Finite → ∃ s : G, Φ.ret n s = 1 ∧ s ≠ 1 ∧ s * s = 1 ∧
    (∀ g ∈ Φ.lev n, Commute s g) ∧ ∀ x ∈ E, s • x = x

namespace Marked

theorem at_zero (g : Lim) : ret 0 g = 1 ∨ ret 0 g = flip := by
  have h : ∀ p : Equiv.Perm Bool, p = 1 ∨ p = Equiv.swap false true := by
    intro p
    have hn := p.injective.ne (show false ≠ true by decide)
    cases e : p false <;> cases f : p true
    · exact absurd (e.trans f.symm) hn
    · left; ext b; cases b <;> simp [e, f]
    · right; ext b; cases b <;> simp [e, f]
    · exact absurd (e.trans f.symm) hn
  rcases h (g.val 0) with h' | h'
  · exact .inl (eq_of_lev (follows_cut 0 g) (one_mem _) h')
  · exact .inr (eq_of_lev (follows_cut 0 g) (show flip ∈ lev 0 from follows_cut _ _) h')

theorem pair_exists (n : ℕ) (E : Set Points) (hE : E.Finite) :
    ∃ a ∉ E, ∃ b ∉ E, a ≠ b ∧ ∀ g ∈ lev n,
      (g • a = a ∧ g • b = b) ∨ (g • a = b ∧ g • b = a) := by
  have hf : flip ∈ lev n := lev_mono (Nat.zero_le n) (show flip ∈ lev 0 from follows_cut _ _)
  obtain ⟨a, ha, hs⟩ := exists_stabilizer n (lev n ⊓ (ret 0).ker) inf_le_left inf_le_right _
    (hE.union (hE.smul_set (a := flip⁻¹)))
  have hne : a ≠ flip • a := (free a).symm
  refine ⟨a, fun h ↦ ha (.inl h), flip • a, fun h ↦ ha (.inr ?_), hne, ?_⟩
  · exact mem_smul_set_iff_inv_smul_mem.2 (by rwa [inv_inv])
  have horb (g : Lim) (hg : g ∈ lev n) : g • a = a ∨ g • a = flip • a := by
    rcases at_zero g with h | h
    · exact .inl ((hs g hg).2 ⟨hg, h⟩)
    right
    have hm := mul_mem (inv_mem hf) hg
    have he : ret 0 (flip⁻¹ * g) = 1 := by
      rw [map_mul, map_inv, h, show ret 0 flip = flip from frame.ret_eq 0 flip
        (follows_cut _ _), inv_mul_cancel]
    have he' := (hs _ hm).2 ⟨hm, he⟩
    rwa [mul_smul, inv_smul_eq_iff] at he'
  intro g hg
  have hn := (MulAction.injective g).ne hne
  have hb := horb _ (mul_mem hg hf)
  rw [mul_smul] at hb
  rcases horb _ hg with h | h <;> rcases hb with h' | h'
  · exact absurd (h.trans h'.symm) hn
  · exact .inl ⟨h, h'⟩
  · exact .inr ⟨h, h'⟩
  · exact absurd (h.trans h'.symm) hn

theorem extra : Extra frame := by
  classical
  intro n E hE
  obtain ⟨a, ha, b, hb, hab, hpair⟩ := pair_exists n E hE
  obtain ⟨N, ⟨hnN, ⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩⟩, hN⟩ := (((eventually_ge_atTop n).and
    ((eventually_born a).and (eventually_born b))).and
      ((hE.eventually_all).2 fun p _ ↦ eventually_born p)).exists
  let σ : Equiv.Perm (Pt N) := Equiv.swap (x N) (y N)
  let t : Lim := ⟨jump N σ, fun _ ↦ rfl, N + 1, follows_jump N σ⟩
  have ht (z : ∀ n, Pt n) (hz : Stays N z) (w : ∀ n, Pt n) (hw : Stays N w)
      (h : σ (z N) = w N) : t • Points.mk z ⟨N, hz⟩ = .mk w ⟨N, hw⟩ := by
    rw [smul_mk]
    refine (mk_eq_iff (stays_act (follows_jump N σ) (hz.mono N.le_succ))
      (hw.mono N.le_succ)).2 ?_
    rw [hz N le_rfl, hw N le_rfl, act_old, perm_jump, h]
  have ht' : t ∈ lev (N + 1) := follows_jump _ _
  have he : t.val N = 1 := jump_eq_one _ le_rfl
  have hp : perm N (t.val (N + 1)) = σ := perm_jump _ _
  refine ⟨t, Subtype.ext (funext (cut_jump hnN σ)), ?_, ?_, ?_, ?_⟩
  · intro e
    have h := ht x hx y hy (Equiv.swap_apply_left _ _)
    rw [e, one_smul] at h
    exact hab h
  · apply eq_of_lev (mul_mem ht' ht') (one_mem _)
    change t.val (N + 1) * t.val (N + 1) = 1
    apply gr_ext
    · rw [map_mul, map_one, t.property.1, he, one_mul]
    · rw [map_mul, map_one, hp]
      exact Equiv.swap_mul_self _ _
  · intro g hg
    have hg' := lev_mono hnN hg
    have hg'' := lev_mono N.le_succ hg'
    apply eq_of_lev (mul_mem ht' hg'') (mul_mem hg'' ht')
    change t.val (N + 1) * g.val (N + 1) = g.val (N + 1) * t.val (N + 1)
    apply gr_ext
    · rw [map_mul, map_mul, t.property.1, he, one_mul, mul_one]
    · rw [map_mul, map_mul, hp, hg' N le_rfl]
      unfold σ
      rw [Equiv.mul_swap_eq_swap_mul]
      have ax := stays_act hg' hx
      have ay := stays_act hg' hy
      rcases hpair _ hg with ⟨h, k⟩ | ⟨h, k⟩
      · rw [show act N (g.val N) (x N) = x N from (mk_eq_iff ax hx).1 h,
          show act N (g.val N) (y N) = y N from (mk_eq_iff ay hy).1 k]
      · rw [show act N (g.val N) (x N) = y N from (mk_eq_iff ax hy).1 h,
          show act N (g.val N) (y N) = x N from (mk_eq_iff ay hx).1 k, Equiv.swap_comm]
  · intro p hp
    obtain ⟨z, hz, rfl⟩ := hN p hp
    refine ht z hz z hz (Equiv.swap_apply_of_ne_of_ne (fun h ↦ ha ?_) fun h ↦ hb ?_)
    · rwa [(mk_eq_iff hx hz).2 h.symm]
    · rwa [(mk_eq_iff hy hz).2 h.symm]

end Marked

namespace Many

/-- The kernel of the first retraction, with the induced levels and retractions. -/
def core (Φ : Relative G X) : Relative (Φ.ret 0).ker X where
  lev n := (Φ.lev n).comap (Φ.ret 0).ker.subtype
  ret n := ((Φ.ret n).comp (Φ.ret 0).ker.subtype).codRestrict (Φ.ret 0).ker fun g ↦ by
    change Φ.ret 0 (Φ.ret n g.val) = 1
    rw [Φ.ret_ret 0 n (Nat.zero_le n)]
    exact g.property
  mono _ _ h _ hg := Φ.mono h hg
  fin n := (Φ.fin n).preimage (Subtype.val_injective.injOn)
  exh g := Φ.exh g
  ret_mem _ _ := Φ.ret_mem _ _
  ret_eq _ _ hg := Subtype.ext (Φ.ret_eq _ _ hg)
  ret_ret _ _ h _ := Subtype.ext (Φ.ret_ret _ _ h _)
  rich n H hl _ E hf := by
    have hl' : H.map (Φ.ret 0).ker.subtype ≤ Φ.lev n := (Subgroup.map_le_iff_le_comap).2 hl
    have hk : H.map (Φ.ret 0).ker.subtype ≤ (Φ.ret 0).ker := by
      rintro _ ⟨g, -, rfl⟩
      exact g.property
    obtain ⟨x, hx, hp⟩ := Φ.rich n _ hl' hk E hf
    refine ⟨x, hx, fun g hg ↦ (hp g.val hg).trans ?_⟩
    constructor
    · rintro ⟨k, hk, he⟩
      exact (show k = g from Subtype.ext he) ▸ hk
    · exact fun h ↦ ⟨g, h, rfl⟩
  swap E hf a ha b hb n := by
    obtain ⟨t, ht, he, hs⟩ := Φ.swap E hf a ha b hb n
    have hk : Φ.ret 0 t = 1 := by
      rw [← Φ.ret_ret 0 n (Nat.zero_le n), ht, map_one]
    exact ⟨⟨t, hk⟩, Subtype.ext ht, he, hs⟩

theorem core_zero (Φ : Relative G X) (g : (Φ.ret 0).ker) : (core Φ).ret 0 g = 1 :=
  Subtype.ext g.property

theorem core_extra (he : Extra Φ) : Extra (core Φ) := by
  intro n E hf
  obtain ⟨s, hs, hn, h2, hc, hf⟩ := he n E hf
  have hk : Φ.ret 0 s = 1 := by
    rw [← Φ.ret_ret 0 n (Nat.zero_le n), hs, map_one]
  exact ⟨⟨s, hk⟩, Subtype.ext hs, fun h ↦ hn (congrArg Subtype.val h), Subtype.ext h2,
    fun g hg ↦ Subtype.ext (hc g.val hg).eq, hf⟩

end Many

end

end TopologyByExample.AlmostDisjointMotion
